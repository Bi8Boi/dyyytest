// ============================================================================
//  DY778RECoordinator.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778RECoordinator : NSObject
//  Layout    : Binary Class @ 0x8868f8 | Instance Size: 96968 bytes
//  Members   : 66 ivars, 65 properties, 216 methods, 109 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: AWEUserService, BDXLynxSwiperItem, BDXLynxSwiperView, BDXPopupViewController, DAITheme, DY778RECard, DY778RELease, DY778REModernPage (+46 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x32b7d8..0x32b968]
DYVal hook_or_fn_0x32b7d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v3, v30;
    double d0 = 0.0, d9 = 0.0;
    r1 = [(id)arg0 viewIfLoaded];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x32b82c;
    r3 = [(id)r1 bounds];
    r4 = DY_SDK_CALL(CGRectIsEmpty, r3, v30, arg2, arg3);
    if ((r4 & 1)) goto label_0x32b82c;
    r5 = [(id)arg0 isBeingDismissed];
    if (!(r5 & 1)) goto label_0x32b848;

label_0x32b830: ;
    return 0;
    r6 = [(id)arg0 isMovingFromParentViewController];
    if ((r6 & 1)) goto label_0x32b830;
    if (!r1) goto label_0x32b898;
    r7 = [(id)r1 isHidden];
    if ((r7 & 1)) goto label_0x32b82c;
    r8 = [(id)r1 alpha];
    if (d0 > 0.05) goto label_0x32b82c;
    r9 = [(id)r1 superview];
    if (r9) goto label_0x32b868;
    r10 = [(id)r1 bounds];
    r11 = [(id)r1 window];
    r12 = [(id)r1 convertRect:r11 toView:v3];
    r13 = [(id)r1 window];
    r14 = [(id)r13 bounds];
    r15 = DY_SDK_CALL(CGRectIntersection, r14, r11);
    r16 = DY_SDK_CALL(CGRectIsNull, r13, r11);
    if ((r16 & 1)) goto label_0x32b830;
    r17 = [(id)r1 bounds];
    r18 = [(id)r1 window];
    r19 = [(id)r18 bounds];
    if (d9 < (d0 * 0.85)) goto label_0x32b830;
    r20 = [(id)r1 bounds];
    r21 = [(id)r1 window];
    r22 = [(id)r21 bounds];
    goto label_0x32b834;

label_0x32b82c: ;
label_0x32b834: ;
label_0x32b848: ;
label_0x32b868: ;
label_0x32b898: ;
    return (DYVal)DYVal();
}

// [0x32b968..0x32b9dc]
DYVal hook_or_fn_0x32b968(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x32b9c4;

label_0x32b988: ;
    r1 = [(id)arg0 presentedViewController];
    if (r1) goto label_0x32b9c0;
    r2 = [(id)arg0 parentViewController];
    if (!r2) goto label_0x32b9c4;
    goto label_0x32b988;

label_0x32b9c0: ;

label_0x32b9c4: ;
    return (r2 != 0);
}

// [0x32b9dc..0x32bb1c]
DYVal hook_or_fn_0x32b9dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (arg0 hi 19) goto label_0x32bab4;
    return ((0x32ba14 + (0x5c2347[arg0] << 2)))(arg0, arg1, arg2, arg3);
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;
    r1 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", arg1, arg2, arg3);
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;

label_0x32bab4: ;
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;
    goto label_0x32bb10;

label_0x32bb10: ;
    return @"正在查看官方红包，当前页面继续自动处理";
}

// [0x32bb1c..0x32bb88] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x32bb1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x32bb48;
    goto label_0x32bb78;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x32bb70;
    r5 = [(id)arg0 stringValue];
    goto label_0x32bb78;

label_0x32bb70: ;
    return @"";

label_0x32bb48: ;
label_0x32bb78: ;
    return (DYVal)DYVal();
}

// [0x32bb88..0x32bfdc]
DYVal hook_or_fn_0x32bb88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal v0;
    if (!arg0) goto label_0x32bbe4;
    if (!(*arg0)) goto label_0x32bc18;
    if (!(arg1 & 1)) goto label_0x32bbf8;

label_0x32bba8: ;
    r1 = hook_or_fn_0x32c07c(arg0, "免费且无需条件");
    if ((r1 & 1)) goto label_0x32bbd4;
    r2 = hook_or_fn_0x32c07c(arg0, "免费无条件领取");
    if ((r2 & 1)) goto label_0x32bbd4;
    r3 = hook_or_fn_0x32c07c(arg0, "免费领取，无需任何条件");
    if (!(r3 & 1)) goto label_0x32bc2c;

label_0x32bbd4: ;

label_0x32bbdc: ;
    goto label_0x32bc20;

label_0x32bbe4: ;
    goto label_0x32bc28;

label_0x32bbf8: ;
    r4 = hook_or_fn_0x32c07c(arg0, "规则");
    if ((r4 & 1)) goto label_0x32bc18;
    r5 = hook_or_fn_0x32c07c(arg0, "红包规则");
    if (!(r5 & 1)) goto label_0x32bba8;

label_0x32bc20: ;
    return v0;

label_0x32bc2c: ;
    r6 = hook_or_fn_0x32c07c(arg0, "免费");
    if ((r6 & 1)) goto label_0x32bc68;
    r7 = hook_or_fn_0x32c07c(arg0, "免费红包");
    if ((r7 & 1)) goto label_0x32bc68;
    r8 = hook_or_fn_0x32c07c(arg0, "免费普通红包");
    if ((r8 & 1)) goto label_0x32bc68;
    r9 = hook_or_fn_0x32c07c(arg0, "免费领取");
    if (!(r9 & 1)) goto label_0x32bc74;

label_0x32bc68: ;
    goto label_0x32bbdc;

label_0x32bc74: ;
    r10 = hook_or_fn_0x32c07c(arg0, "无需条件");
    if ((r10 & 1)) goto label_0x32bcc4;
    r11 = hook_or_fn_0x32c07c(arg0, "无需任何条件");
    if ((r11 & 1)) goto label_0x32bcc4;
    r12 = hook_or_fn_0x32c07c(arg0, "无需额外条件");
    if ((r12 & 1)) goto label_0x32bcc4;
    r13 = hook_or_fn_0x32c07c(arg0, "无参与条件");
    if ((r13 & 1)) goto label_0x32bcc4;
    r14 = hook_or_fn_0x32c07c(arg0, "无条件领取");
    if (!(r14 & 1)) goto label_0x32bcd0;
    goto label_0x32bc20;

label_0x32bcd0: ;
    r15 = hook_or_fn_0x32c07c(arg0, "开奖时需在直播间");
    if ((r15 & 1)) goto label_0x32bc18;
    r16 = hook_or_fn_0x32c07c(arg0, "开奖时需在直播间内");
    if ((r16 & 1)) goto label_0x32bc18;
    r17 = hook_or_fn_0x32c07c(arg0, "随机开奖，开奖时需在直播间");
    if ((r17 & 1)) goto label_0x32bc18;
    r18 = hook_or_fn_0x32c07c(arg0, "随机开奖,开奖时需在直播间");
    if ((r18 & 1)) goto label_0x32bc18;
    r19 = hook_or_fn_0x32c07c(arg0, "送小心心💞抢红包");
    if ((r19 & 1)) goto label_0x32bd70;
    r20 = hook_or_fn_0x32c07c(arg0, "送小心心抢红包");
    if ((r20 & 1)) goto label_0x32bd70;
    r21 = hook_or_fn_0x32c07c(arg0, "送人气票抢红包");
    if ((r21 & 1)) goto label_0x32bd70;
    r22 = hook_or_fn_0x32c07c(arg0, "送人气票可抢红包");
    if ((r22 & 1)) goto label_0x32bd70;
    r23 = hook_or_fn_0x32c07c(arg0, "送1个人气票可抢红包");
    if ((r23 & 1)) goto label_0x32bd70;
    r24 = hook_or_fn_0x32c07c(arg0, "送人气票礼物可抢红包");
    if (!(r24 & 1)) goto label_0x32bd78;
    goto label_0x32bc20;

label_0x32bd78: ;
    r25 = hook_or_fn_0x32c098(arg0);
    if (!(r25 & 1)) goto label_0x32bd8c;
    goto label_0x32bc20;
    r26 = DY_SDK_CALL(strstr, arg0, "付费");
    if (r26) goto label_0x32be3c;
    r27 = DY_SDK_CALL(strstr, arg0, "支付");
    if (r27) goto label_0x32be3c;
    r28 = DY_SDK_CALL(strstr, arg0, "充值");
    if (r28) goto label_0x32be3c;
    r29 = DY_SDK_CALL(strstr, arg0, "送礼");
    if (r29) goto label_0x32be3c;
    r30 = DY_SDK_CALL(strstr, arg0, "消耗");
    if (r30) goto label_0x32be3c;
    r31 = DY_SDK_CALL(strstr, arg0, "扣除");
    if (r31) goto label_0x32be3c;
    r32 = DY_SDK_CALL(strstr, arg0, "购买");
    if (r32) goto label_0x32be3c;
    r33 = DY_SDK_CALL(strstr, arg0, "花费");
    if (r33) goto label_0x32be3c;
    r34 = DY_SDK_CALL(strstr, arg0, "开通");
    if (r34) goto label_0x32be3c;
    r35 = DY_SDK_CALL(strstr, arg0, "送小心心");
    if (r35) goto label_0x32be3c;
    r36 = DY_SDK_CALL(strstr, arg0, "送人气票");
    if (r36) goto label_0x32be3c;
    r37 = DY_SDK_CALL(strstr, arg0, "赠送人气票");
    if (!r37) goto label_0x32be48;
    goto label_0x32bc20;
    r38 = DY_SDK_CALL(strstr, arg0, "需");
    if (!r38) goto label_0x32be78;
    r39 = DY_SDK_CALL(strstr, arg0, "钻");
    if (r39) goto label_0x32be3c;
    r40 = DY_SDK_CALL(strstr, arg0, "抖币");
    if (r40) goto label_0x32be3c;
    r41 = DY_SDK_CALL(strstr, arg0, "人气票");
    if (r41) goto label_0x32be3c;
    r42 = DY_SDK_CALL(strstr, arg0, "粉丝");
    if (r42) goto label_0x32be88;
    r43 = DY_SDK_CALL(strstr, arg0, "灯牌");
    if (!r43) goto label_0x32be94;
    goto label_0x32bc20;
    r44 = DY_SDK_CALL(strstr, arg0, "关注");
    if (!r44) goto label_0x32bed8;
    if (!(arg1 & 1)) goto label_0x32beac;
    goto label_0x32bc20;
    r45 = hook_or_fn_0x32c07c(arg0, "关注");
    if ((r45 & 1)) goto label_0x32bed8;
    r46 = hook_or_fn_0x32c07c(arg0, "已关注");
    if ((r46 & 1)) goto label_0x32bed8;
    r47 = hook_or_fn_0x32c07c(arg0, "+关注");
    if (!r47) goto label_0x32bea0;
    r48 = DY_SDK_CALL(strstr, arg0, "任务");
    if (r48) goto label_0x32bf28;
    r49 = DY_SDK_CALL(strstr, arg0, "分享");
    if (r49) goto label_0x32bf28;
    r50 = DY_SDK_CALL(strstr, arg0, "评论");
    if (r50) goto label_0x32bf28;
    r51 = DY_SDK_CALL(strstr, arg0, "口令");
    if (r51) goto label_0x32bf28;
    r52 = DY_SDK_CALL(strstr, arg0, "观看满");
    if (r52) goto label_0x32bf28;
    r53 = DY_SDK_CALL(strstr, arg0, "邀请");
    if (!r53) goto label_0x32bf34;
    goto label_0x32bc20;

label_0x32bf34: ;
    if ((arg1 & 1)) goto label_0x32bfd0;
    r54 = DY_SDK_CALL(strstr, arg0, "条件");
    if (r54) goto label_0x32bfd0;
    r55 = DY_SDK_CALL(strstr, arg0, "规则");
    if (r55) goto label_0x32bfd0;
    r56 = DY_SDK_CALL(strstr, arg0, "要求");
    if (r56) goto label_0x32bfd0;
    r57 = DY_SDK_CALL(strstr, arg0, "需要");
    if (r57) goto label_0x32bfd0;
    r58 = DY_SDK_CALL(strstr, arg0, "非免费");
    if (r58) goto label_0x32bfd0;
    r59 = DY_SDK_CALL(strstr, arg0, "不免费");
    if (r59) goto label_0x32bfd0;
    r60 = DY_SDK_CALL(strstr, arg0, "登录");
    if (r60) goto label_0x32bfd0;
    r61 = DY_SDK_CALL(strstr, arg0, "验证");
    if (r61) goto label_0x32bfd0;
    r62 = DY_SDK_CALL(strstr, arg0, "认证");
    if (r62) goto label_0x32bfd0;
    r63 = DY_SDK_CALL(strstr, arg0, "绑定");
    if (r63) goto label_0x32bfd0;
    r64 = DY_SDK_CALL(strstr, arg0, "门槛");
    if (r64) goto label_0x32bfd0;
    r65 = DY_SDK_CALL(strstr, arg0, "等级");
    if (!r65) goto label_0x32bc18;
    goto label_0x32bc20;

label_0x32bc18: ;
label_0x32bc28: ;
label_0x32bcc4: ;
label_0x32bd70: ;
label_0x32bd8c: ;
label_0x32be3c: ;
label_0x32be48: ;
label_0x32be78: ;
label_0x32be88: ;
label_0x32be94: ;
label_0x32bea0: ;
label_0x32beac: ;
label_0x32bed8: ;
label_0x32bf28: ;
label_0x32bfd0: ;
    return (DYVal)DYVal();
}

// [0x32bfdc..0x32c070]
DYVal hook_or_fn_0x32bfdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v10, v12, v9, w13, w9;
    if (!(v10 & 1)) goto label_0x32c020;
    if (!((v9 != 6) ? 0 : w9)) goto label_0x32c02c;
    if ((arg1 & 1)) goto label_0x32c02c;

label_0x32c020: ;
    if (v12) goto label_0x32c040;

label_0x32c024: ;
    goto label_0x32c05c;

label_0x32c02c: ;
    if (!v12) goto label_0x32c024;

label_0x32c040: ;
    if (v12 == 4) goto label_0x32c058;
    if (w13) goto label_0x32c05c;

label_0x32c058: ;

label_0x32c05c: ;
    return v0;
}

// [0x32c070..0x32c07c]
DYVal hook_or_fn_0x32c070(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x190cc4(@"redEnvelope.enabled", arg1, arg2, arg3);
}

// [0x32c07c..0x32c098]
DYVal hook_or_fn_0x32c07c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!arg0) goto label_0x32c094;
    r1 = DY_SDK_CALL(strcmp, arg0, arg1, arg2, arg3);

label_0x32c094: ;
    return v0;
}

// [0x32c098..0x32c178]
DYVal hook_or_fn_0x32c098(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    if (!arg0) goto label_0x32c160;
    if ((*arg0) != 0xe6) goto label_0x32c0c8;
    if (arg0[0x1] != 0x8a) goto label_0x32c0c8;
    goto label_0x32c0cc;

label_0x32c0c8: ;

label_0x32c0cc: ;
    r1 = hook_or_fn_0x32c07c((arg0 + 0), "需1钻");
    if ((r1 & 1)) goto label_0x32c15c;
    r2 = hook_or_fn_0x32c07c((arg0 + 0), "需支付1钻");
    if ((r2 & 1)) goto label_0x32c15c;
    r3 = hook_or_fn_0x32c07c((arg0 + 0), "(需1钻)");
    if ((r3 & 1)) goto label_0x32c15c;
    r4 = hook_or_fn_0x32c07c((arg0 + 0), "(需支付1钻)");
    if ((r4 & 1)) goto label_0x32c15c;
    r5 = hook_or_fn_0x32c07c((arg0 + 0), "（需1钻）");
    if ((r5 & 1)) goto label_0x32c15c;
    r6 = hook_or_fn_0x32c07c((arg0 + 0), "（需支付1钻）");
    if ((r6 & 1)) goto label_0x32c15c;
    r7 = hook_or_fn_0x32c07c((arg0 + 0), "需1钻石");
    if ((r7 & 1)) goto label_0x32c15c;
    r8 = hook_or_fn_0x32c07c((arg0 + 0), "需支付1钻石");
    if ((r8 & 1)) goto label_0x32c15c;
    r9 = hook_or_fn_0x32c07c((arg0 + 0), "需1抖钻");
    if (!(r9 & 1)) goto label_0x32c168;

label_0x32c15c: ;

label_0x32c160: ;
    return v0;
    return hook_or_fn_0x32c07c((arg0 + 0), "需支付1抖钻");

label_0x32c168: ;
    return (DYVal)DYVal();
}

// [0x32c178..0x32c260] // Refs: AWEUserService
DYVal hook_or_fn_0x32c178(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0xf;
    DYVal w1;
    r1 = hook_or_fn_0x302ae4(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x32c24c;
    r2 = hook_or_fn_0x32c4e4(DY_SDK_CALL(NSClassFromString, @"AWEUserService"), @"sharedService", "@", "");
    if (!r2) goto label_0x32c24c;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"sharedService", @"sharedService", "@", "");
    r4 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r3, "@");
    r5 = hook_or_fn_0x32c5fc(r4, @"isLogin", &local_0xf, "");
    if (!(0 & 1)) goto label_0x32c22c;
    r6 = hook_or_fn_0x191df0(r5, @"isLogin", &local_0xf, "");
    r7 = hook_or_fn_0x32c638(r6, @"isLogin", &local_0xf, "");
    goto label_0x32c230;

label_0x32c22c: ;
    goto label_0x32c250;
    goto label_0x32c23c;

label_0x32c23c: ;
    if (w1 != 1) goto label_0x32c25c;
    r8 = DY_SDK_CALL(objc_begin_catch);
    r9 = DY_SDK_CALL(objc_end_catch, r8);

label_0x32c24c: ;

label_0x32c250: ;
    return 1;

label_0x32c25c: ;
    r10 = __Unwind_Resume();

label_0x32c230: ;
    return (DYVal)DYVal();
}

// [0x32c260..0x32c288]
DYVal hook_or_fn_0x32c260(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) step:arg1];
    return *(arg0 + 0x20);
}

// [0x32c288..0x32c374]
DYVal hook_or_fn_0x32c288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    if (!*(arg0 + 0x20)) goto label_0x32c364;
    if (!*(arg0 + 0x28)) goto label_0x32c364;
    r1 = [(id)*(arg0 + 0x28) automatic];
    r2 = [(id)r1 isOn];
    if (!r2) goto label_0x32c2d4;
    r3 = hook_or_fn_0x32c178(r2, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x32c348;
    goto label_0x32c354;

label_0x32c2d8: ;
    r4 = [(id)*(arg0 + 0x28) automatic];
    r5 = [(id)r4 isOn];
    if (!r5) goto label_0x32c300;
    r6 = hook_or_fn_0x32c3c4((*(arg0 + 0x20) + 8));
    goto label_0x32c340;
    r7 = [(id)*(arg0 + 0x20) closeRoomQuiet];
    r8 = [(id)*(arg0 + 0x20) closeOwnedPanel];
    r9 = [(id)*(arg0 + 0x20) lease];
    r10 = [(id)r9 setCancelled:1];
    r11 = hook_or_fn_0x32c44c((*(arg0 + 0x20) + 8), 16, 1);
    *(arg0 + 0x20)[0x17900] = 16;
    r12 = [(id)*(arg0 + 0x20) refresh];
    goto label_0x32c364;

label_0x32c348: ;
    r13 = hook_or_fn_0x2dba94();
    if (!(r13 & 1)) goto label_0x32c2d8;

label_0x32c354: ;
    r14 = hook_or_fn_0x192488(@"当前隐身或游客身份下自动参与暂时暂停，原设置会在恢复账号身份后继续");
    r15 = [(id)*(arg0 + 0x20) render];
    return *(arg0 + 0x20);

label_0x32c2d4: ;
label_0x32c300: ;
label_0x32c340: ;
label_0x32c364: ;
    return (DYVal)DYVal();
}

// [0x32c374..0x32c3c4]
DYVal hook_or_fn_0x32c374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x20) panel];
    if (r1 != *(arg0 + 0x28)) goto label_0x32c3b4;
    r2 = [(id)*(arg0 + 0x20) setPanel:0];
    r3 = [(id)*(arg0 + 0x20) render];
    return *(arg0 + 0x20);

label_0x32c3b4: ;
    return (DYVal)DYVal();
}

// [0x32c3c4..0x32c44c]
DYVal hook_or_fn_0x32c3c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    *((arg0 + 0x17000) + 0x8f8) = 0;
    if (!(arg0 + 0x17000)[0x8f8]) goto label_0x32c444;
    if (!(arg0 + 0x17000)[0x800]) goto label_0x32c444;

label_0x32c3f4: ;
    r1 = hook_or_fn_0x32c49c(arg0, ((arg0 + 0x120) - 0x120));
    if (!r1) goto label_0x32c438;
    if ((arg0 + 0x120)[0x1c]) goto label_0x32c438;
    if ((arg0 + 0x120)[0x4] != (arg0 + 0x17000)[0x8f8]) goto label_0x32c438;
    if ((arg0 + 0x120)[0x18] hi 1) goto label_0x32c438;
    if ((*(arg0 + 0x120)) != 7) goto label_0x32c438;
    *(arg0 + 0x120) = 0;

label_0x32c438: ;
    if (((arg0 + 0x17000)[0x800] - 1)) goto label_0x32c3f4;

label_0x32c444: ;
    return v0;
}

// [0x32c44c..0x32c49c]
DYVal hook_or_fn_0x32c44c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v8;
    *((arg0 + 0x17000) + 0x8c8) = ((arg0 + 0x17000)[0x8c8] + 1);
    *((arg0 + 0x17000) + 0x8dc) = 0;
    *((arg0 + 0x17000) + 0x8f4) = arg1;
    if ((((arg0 + 0x17000)[0x8d8] >> 31) & 1)) goto label_0x32c490;
    if (((arg0 + 0x17000)[0x8d8][0x120] - 3) < 5) goto label_0x32c490;
    *((arg0 + 0x17000)[0x8d8] + 0x120) = 7;
    *((arg0 + 0x17000)[0x8d8] + 0x124) = arg1;

label_0x32c490: ;
    *(v8 + 0x8d8) = -1;
    return v0;
}

// [0x32c49c..0x32c4e4]
DYVal hook_or_fn_0x32c49c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DY_SDK_CALL(strcmp, ((arg0 + 0x17000) + 0x808), arg1, arg2, arg3);
    if (!r1) goto label_0x32c4c4;
    goto label_0x32c4dc;

label_0x32c4c4: ;
    r2 = DY_SDK_CALL(strcmp, ((arg0 + 0x17000) + 0x868), (arg1 + 0x60));

label_0x32c4dc: ;
    return v0;
}

// [0x32c4e4..0x32c5fc]
DYVal hook_or_fn_0x32c4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal w1, w8, w9;
    if (!arg0) goto label_0x32c5e0;
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = [(id)arg0 methodSignatureForSelector:r1];
    if (!r2) goto label_0x32c5b8;
    r3 = [(id)r2 numberOfArguments];
    r4 = DY_SDK_CALL(strlen, arg3, arg1, r1, arg3);
    if (r3 != (r4 + 2)) goto label_0x32c5b8;
    r5 = [(id)r2 methodReturnType];
    r6 = hook_or_fn_0x32c6cc(r5, arg1, r1, arg3);
    r7 = DY_SDK_CALL(strchr, arg2, (*r6), r1, arg3);
    if (!r7) goto label_0x32c5b8;
    r8 = DY_SDK_CALL(strlen, arg3, (*r6), r1, arg3);
    if (0 >= r8) goto label_0x32c5c4;
    r9 = [(id)r2 getArgumentTypeAtIndex:(0 + 2)];
    r10 = hook_or_fn_0x32c6cc(r9, (*r6), (0 + 2), arg3);
    if (arg3[0] == 0x71) goto label_0x32c59c;
    if (arg3[0] != 0x42) goto label_0x32c5a8;
    if ((*r10) == 0x42) goto label_0x32c5b0;
    if ((*r10) != 0x63) goto label_0x32c5b8;
    goto label_0x32c5b0;
    if ((*r10) != 0x51) goto label_0x32c5b8;
    goto label_0x32c5b0;

label_0x32c5a8: ;
    if (w8 != w9) goto label_0x32c5b8;

label_0x32c5b0: ;
    goto label_0x32c554;

label_0x32c5b8: ;
    goto label_0x32c5e4;

label_0x32c5c4: ;
    goto label_0x32c5bc;
    goto label_0x32c5d0;

label_0x32c5d0: ;
    if (w1 != 1) goto label_0x32c5f8;
    r11 = DY_SDK_CALL(objc_begin_catch);
    r12 = DY_SDK_CALL(objc_end_catch, r11);

label_0x32c5e0: ;
    return 0;

label_0x32c5f8: ;
    r13 = __Unwind_Resume();

label_0x32c554: ;
label_0x32c59c: ;
label_0x32c5bc: ;
label_0x32c5e4: ;
    return (DYVal)DYVal();
}

// [0x32c5fc..0x32c638]
DYVal hook_or_fn_0x32c5fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x336ba8(arg0, arg1, arg2, arg3);
    *arg2 = (r1 != 0);
    r2 = [(id)r1 boolValue];
    return r2;
}

// [0x32c638..0x32c678]
DYVal hook_or_fn_0x32c638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x32bb1c(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 UTF8String];
    r3 = hook_or_fn_0x32c678(r2, arg1, arg2, arg3);
    return ((r3 != 0) ? r1 : 0);
}

// [0x32c678..0x32c6cc]
DYVal hook_or_fn_0x32c678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v10;
    if (!arg0) goto label_0x32c6b4;
    if (!(*arg0)) goto label_0x32c6b4;

label_0x32c688: ;
    if (v10 == 0x60) goto label_0x32c6b4;
    if (!v0[v10]) goto label_0x32c6bc;
    if (v0[v10] < 33) goto label_0x32c6b8;
    if (v0[v10] == 0x7f) goto label_0x32c6b8;
    goto label_0x32c688;

label_0x32c6b4: ;
    return 0;

label_0x32c6bc: ;
    goto label_0x32c6b8;

label_0x32c6b8: ;
    return (DYVal)DYVal();
}

// [0x32c6cc..0x32c70c]
DYVal hook_or_fn_0x32c6cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x32c6fc;

label_0x32c6e4: ;
    if (!(*arg0)) goto label_0x32c700;
    r1 = DY_SDK_CALL(memchr, "rnNoORV", (*arg0), 8);
    if (!r1) goto label_0x32c700;
    if ((arg0 + 1)) goto label_0x32c6e4;

label_0x32c6fc: ;

label_0x32c700: ;
    return "";
}

// [0x32c70c..0x32c758]
DYVal hook_or_fn_0x32c70c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal tmp1;
    DYVal cond, v8, v9, w8;
    tmp1 = ((v9 == 0x1000000) ? 4 : ((v8 == 0) ? ((v8 == 0) ? (cond != 0) : w8) : ((v8 != 0) ? 0 : 4)));
    return tmp1;
}

// [0x32c758..0x32c828]
DYVal hook_or_fn_0x32c758(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v8, v9;
    r1 = hook_or_fn_0x32c678(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x32c800;
    r2 = hook_or_fn_0x32c678(arg2, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x32c800;
    r3 = DY_SDK_CALL(strcmp, (arg0 + 0x17808), arg1, arg2, arg3);
    if (r3) goto label_0x32c7b0;
    r4 = DY_SDK_CALL(strcmp, ((arg0 + 0x17000) + 0x868), arg2, arg2, arg3);
    if (!r4) goto label_0x32c810;
    r5 = hook_or_fn_0x32c44c(arg0, 12, arg2, arg3);
    r6 = ___strcpy_chk((arg0 + 0x17808), arg1, 96, arg3);
    r7 = ___strcpy_chk(((arg0 + 0x17000) + 0x868), arg2, 96, arg3);
    *((arg0 + 0x17000) + 0x8f8) = 0;
    if (!(arg0 + 0x17000)[0x800]) goto label_0x32c7f0;

label_0x32c7e0: ;
    *v9 = 0;
    if ((v8 - 1)) goto label_0x32c7e0;

label_0x32c7f0: ;
    *((arg0 + 0x17000) + 0x8dc) = 1;
    *((arg0 + 0x17000) + 0x8f4) = 0;
    goto label_0x32c808;
    r8 = hook_or_fn_0x32c44c(arg0, 12);

label_0x32c808: ;
    return v0;

label_0x32c810: ;
    if (!(arg0 + 0x17000)[0x8f8]) goto label_0x32c7f0;
    *((arg0 + 0x17000) + 0x8dc) = 0;
    *((arg0 + 0x17000) + 0x8f4) = (arg0 + 0x17000)[0x8f8];
    goto label_0x32c808;

label_0x32c7b0: ;
label_0x32c800: ;
    return (DYVal)DYVal();
}

// [0x32c828..0x32c8bc]
DYVal hook_or_fn_0x32c828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v10, v8;
    double d0 = 0.0;
    if ((((arg0 + 0x17000)[0x8d8] >> 31) & 1)) goto label_0x32c880;
    if (v10 != -1) goto label_0x32c880;
    if ((arg0 + 0x17000)[0x8f0] != 1) goto label_0x32c884;
    if (d0 >= (arg0 + 0x17000)[0x8e8]) goto label_0x32c884;

label_0x32c880: ;
    return v0;

label_0x32c884: ;
    if (!v8[0x13c]) goto label_0x32c898;

label_0x32c894: ;
    return hook_or_fn_0x32c8bc();

label_0x32c898: ;
    if ((v8[0x120] - 3) < 5) goto label_0x32c894;
    if (!v8[0x138]) goto label_0x32c894;
    *(v8 + 0x138) = (v8[0x138] - 1);
    return hook_or_fn_0x32c8bc();
}

// [0x32c8bc..0x32c978]
DYVal hook_or_fn_0x32c8bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v10, v8, v9;
    double d0 = 0.0;
    if ((((arg0 + 0x17000)[0x8d8] >> 31) & 1)) goto label_0x32c974;
    if (v10 != -1) goto label_0x32c974;
    if ((arg0 + 0x17000)[0x8f0] != 1) goto label_0x32c914;
    if (d0 < (arg0 + 0x17000)[0x8e8]) goto label_0x32c974;

label_0x32c914: ;
    if ((v9[0x120] - 3) < 5) goto label_0x32c954;
    *(v9 + 0x120) = ((v9[0x138] < 2) ? 0 : 6);
    *(v9 + 0x124) = 12;
    *(v9 + 0x160) = (d0 + 4);

label_0x32c954: ;
    *(v8 + 0x8d8) = -1;
    *(v8 + 0x8e8) = d0;
    *(v8 + 0x8f0) = 1;
    *(v8 + 0x8d0) = (v8[0x8d0] + 1);

label_0x32c974: ;
    return v0;
}

// [0x32c978..0x32cad0] // Refs: UIView
DYVal hook_or_fn_0x32c978(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x336af8(arg0, @"kitView", arg2, arg3);
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x32c9e0;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x32cacc;
    return r1;
    r4 = [@[@"rawView", @"view"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x32ca4c;

label_0x32ca00: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x32ca10;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"rawView", @"view"]);
    r6 = hook_or_fn_0x336af8(r1, (*v8)[0]);
    r7 = [UIView class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7);
    if ((r8 & 1)) goto label_0x32c9c4;
    if ((0 + 1) < r4) goto label_0x32ca04;
    r9 = [@[@"rawView", @"view"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x32ca00;
    r10 = [UIView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r10, &local_0x0, &local_0x48);
    if (!(r11 & 1)) goto label_0x32ca64;
    goto label_0x32c9c4;

label_0x32ca64: ;
    r12 = hook_or_fn_0x32f890(arg0);
    if (!r12) goto label_0x32ca94;
    r13 = [(id)r12 viewIfLoaded];
    goto label_0x32cac4;
    r14 = hook_or_fn_0x336af8(arg0, @"view");
    r15 = [UIView class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15);
    goto label_0x32c9c4;

label_0x32cacc: ;

label_0x32c9c4: ;
label_0x32c9e0: ;
label_0x32ca04: ;
label_0x32ca10: ;
label_0x32ca4c: ;
label_0x32ca94: ;
label_0x32cac4: ;
    return (DYVal)DYVal();
}

// [0x32cad0..0x32cb5c]
DYVal hook_or_fn_0x32cad0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", arg1, arg2, arg3);
    r2 = hook_or_fn_0x32f4b8(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x32cb28;
    if (257 != 1) goto label_0x32cb28;
    r3 = [(id)arg2 incompatibleLabel];
    if ((r3 & 1)) goto label_0x32cb28;
    r4 = hook_or_fn_0x32f644(r2, arg1, 1, arg3);
    r5 = hook_or_fn_0x32f644(arg0, arg1, r1, arg3);
    r6 = hook_or_fn_0x32f67c(r5, arg1, r4, arg1);
    return r6;

label_0x32cb28: ;
    return (DYVal)DYVal();
}

// [0x32cb5c..0x32cba0]
DYVal hook_or_fn_0x32cb5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x32f44c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x32cb98;
    if (arg1[0x10][0x120] != 1) goto label_0x32cb98;
    *(arg1[0x10] + 0x120) = 2;

label_0x32cb98: ;
    return v0;
}

// [0x32cba0..0x32d220] // Refs: DY778REScan, DY778RETarget, LynxView, NSArray
DYVal hook_or_fn_0x32cba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94;
    DYVal local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v8;
    r1 = [DY778REScan new];
    r2 = [NSMutableArray new];
    r3 = [(id)r1 setTargets:r2];
    r4 = [UIView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, r2, arg3);
    if (!(r5 & 1)) goto label_0x32d204;
    r6 = [(id)arg0 window];
    if (!r6) goto label_0x32d204;
    r7 = [(id)r1 setComplete:1];
    r8 = [NSMutableArray arrayWithObject:arg0];
    r9 = [NSMutableArray new];
    r10 = [NSHashTable hashTableWithOptions:512];
    r11 = [(id)r8 count];
    if (!r11) goto label_0x32cde0;
    if (0 == 0x28a) goto label_0x32cde0;
    r12 = [(id)r8 lastObject];
    r13 = [(id)r8 removeLastObject];
    r14 = hook_or_fn_0x32dfe8(r12, arg0, 512, arg3);
    if (!r14) goto label_0x32cdd4;
    if (!DY_SDK_CALL(NSClassFromString, @"LynxView")) goto label_0x32cca0;
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, DY_SDK_CALL(NSClassFromString, @"LynxView"), 512, arg3);
    if (!(r15 & 1)) goto label_0x32cca0;
    r16 = [(id)r9 addObject:r12];
    goto label_0x32cdd4;

label_0x32cca0: ;
    r17 = [(id)r12 subviews];
    r18 = [(id)r8 addObjectsFromArray:r17];
    r19 = hook_or_fn_0x32e760(r12, r17);
    r20 = hook_or_fn_0x32e854(r19, r17);
    r21 = hook_or_fn_0x32e904(r1, r20, r17);
    r22 = [(id)r20 UTF8String];
    r23 = hook_or_fn_0x32e9f8(r22, r20, r17);
    if (!r23) goto label_0x32cdd0;
    r24 = [(id)r1 proof];
    r25 = [(id)r1 setProof:r17];
    if (!r12) goto label_0x32cdcc;

label_0x32cd20: ;
    r26 = [UIControl class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r26);
    if ((r27 & 1)) goto label_0x32cd5c;
    if (r12 == arg0) goto label_0x32cdcc;
    r28 = [(id)r12 superview];
    if (!r28) goto label_0x32cdcc;
    goto label_0x32cd20;
    r29 = [(id)r28 allControlEvents];
    if (!((r12 == arg0) ? arg0 : 64)) goto label_0x32cdc8;
    r30 = [(id)r10 containsObject:r28];
    if ((r30 & 1)) goto label_0x32cdc8;
    r31 = [(id)r10 addObject:r28];
    r32 = [DY778RETarget new];
    r33 = [(id)r32 setControl:r28];
    r34 = [(id)r32 setView:r28];
    r35 = [(id)r32 setEvent:((r12 == arg0) ? arg0 : 64)];
    r36 = [(id)r1 targets];
    r37 = [(id)r36 addObject:r32];

label_0x32cdd4: ;
    goto label_0x32cc50;
    r38 = [(id)r8 count];
    if (!r38) goto label_0x32cdf4;
    r39 = [(id)r1 setComplete:0];
    r40 = [NSMutableArray new];
    r41 = [(id)r9 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (!r41) goto label_0x32d1d0;

label_0x32ce2c: ;

label_0x32ce34: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x32ce48;
    r42 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x32ce48: ;
    r43 = hook_or_fn_0x336af8(v8[0], @"templateRender");
    r44 = hook_or_fn_0x336af8(r43, @"uiOwner");
    r45 = hook_or_fn_0x336af8(r44, @"rootUI");
    if (!r45) goto label_0x32cea4;
    goto label_0x32cef8;

label_0x32cea4: ;
    r46 = hook_or_fn_0x336af8(v8[0], @"rendererContext");
    r47 = hook_or_fn_0x336af8(r46, @"uiContext");
    r48 = hook_or_fn_0x336af8(r47, @"rootUI");
    r49 = hook_or_fn_0x32eaa0(r48, @"rootUI");
    if (!r49) goto label_0x32cf30;
    r50 = [(id)r40 count];
    r51 = [(id)r49 count];
    if ((r51 + r50) < 0x4b1) goto label_0x32cf40;
    r52 = [(id)r1 setComplete:0];
    goto label_0x32d1ac;

label_0x32cf40: ;
    r53 = [(id)r40 addObjectsFromArray:r49];
    r54 = [NSMutableArray arrayWithObject:r48];
    r55 = [NSHashTable hashTableWithOptions:512];
    r56 = [(id)r54 count];
    if (!r56) goto label_0x32d188;
    if (0 == 0x3e8) goto label_0x32d188;
    r57 = [(id)r54 lastObject];
    r58 = [(id)r54 removeLastObject];
    r59 = [(id)r55 containsObject:r57];
    if (!r59) goto label_0x32cfbc;
    r60 = [(id)r1 setComplete:0];
    goto label_0x32d17c;

label_0x32cfbc: ;
    r61 = [(id)r55 addObject:r57];
    r62 = hook_or_fn_0x336af8(r57, @"children", r57);
    r63 = [NSArray class];
    r64 = DY_SDK_CALL(objc_opt_isKindOfClass, r62, r63, r57);
    if (!(r64 & 1)) goto label_0x32cfec;
    r65 = [(id)r54 addObjectsFromArray:r62];

label_0x32cfec: ;
    r66 = hook_or_fn_0x336af8(r57, @"view");
    r67 = hook_or_fn_0x32dfe8(r66, arg0);
    if (!r67) goto label_0x32d174;
    r68 = hook_or_fn_0x33f8b0(r57, arg0);
    r69 = hook_or_fn_0x32e904(r1, r68);
    r70 = [(id)r68 UTF8String];
    r71 = hook_or_fn_0x32e9f8(r70, r68);
    if (!r71) goto label_0x32d16c;
    r72 = [(id)r1 proof];
    r73 = [(id)r1 setProof:v2];
    if (!r57) goto label_0x32d15c;

label_0x32d060: ;
    if (0 hi 5) goto label_0x32d15c;
    r74 = hook_or_fn_0x32e434(r57);
    r75 = [(id)r74 length];
    if (r75) goto label_0x32d0b8;
    if (r57 == r48) goto label_0x32d15c;
    r76 = hook_or_fn_0x336af8(r57, @"parent");
    if (!r76) goto label_0x32d15c;
    goto label_0x32d060;

label_0x32d0b8: ;
    r77 = hook_or_fn_0x336af8(r76, @"view");
    r78 = hook_or_fn_0x32dfe8(r77, arg0);
    if (!r78) goto label_0x32d154;
    r79 = [(id)r10 containsObject:r76];
    if ((r79 & 1)) goto label_0x32d154;
    r80 = [(id)r10 containsObject:r77];
    if ((r80 & 1)) goto label_0x32d154;
    r81 = [(id)r10 addObject:r76];
    r82 = [(id)r10 addObject:r77];
    r83 = [DY778RETarget new];
    r84 = [(id)r83 setLynxUI:r76];
    r85 = [(id)r83 setView:r77];
    r86 = [(id)r83 setEventName:r76];
    r87 = [(id)r1 targets];
    r88 = [(id)r87 addObject:r83];

label_0x32d17c: ;
    goto label_0x32cf7c;
    r89 = [(id)r54 count];
    if (!r89) goto label_0x32d19c;
    r90 = [(id)r77 setComplete:0];
    if ((0 + 1) < r41) goto label_0x32ce34;
    r91 = [(id)r9 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (r91) goto label_0x32ce2c;
    r92 = [(id)r9 count];
    if (!r92) goto label_0x32d1ec;
    r93 = hook_or_fn_0x32ebc4(r77, r76, r40, &local_0xc0);

label_0x32d1ec: ;
    r94 = hook_or_fn_0x32ef90(r77);
    if ((*stack_chk_guard) != v8) goto label_0x32d21c;
    return r77;

label_0x32d21c: ;

label_0x32cc50: ;
label_0x32cd5c: ;
label_0x32cdc8: ;
label_0x32cdcc: ;
label_0x32cdd0: ;
label_0x32cde0: ;
label_0x32cdf4: ;
label_0x32cef8: ;
label_0x32cf30: ;
label_0x32cf7c: ;
label_0x32d154: ;
label_0x32d15c: ;
label_0x32d16c: ;
label_0x32d174: ;
label_0x32d188: ;
label_0x32d19c: ;
label_0x32d1ac: ;
label_0x32d1d0: ;
label_0x32d204: ;
    return (DYVal)DYVal();
}

// [0x32d220..0x32d650]
DYVal hook_or_fn_0x32d220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal v29;
    if (!*(arg0 + 0x40)) goto label_0x32d3c8;
    r1 = [(id)*(arg0 + 0x40) actionGate];
    if (!r1) goto label_0x32d258;
    r2 = [(id)*(arg0 + 0x40) cancel:r1];
    goto label_0x32d3c8;
    r3 = [(id)*(arg0 + 0x40) matches:arg0[0x20]];
    if (!r3) goto label_0x32d3c8;
    r4 = [(id)*(arg0 + 0x40) panelFor:arg0[0x20]];
    if (r4 == arg0[0x28]) goto label_0x32d288;
    goto label_0x32d3c8;

label_0x32d288: ;
    r5 = [(id)*(arg0 + 0x40) models];
    r6 = [arg0[0x20] box];
    r7 = [(id)r5 objectForKeyedSubscript:r6];
    r8 = [(id)*(arg0 + 0x40) nativeReady:r7];
    if (!r8) goto label_0x32d3c8;
    r9 = hook_or_fn_0x32cba0(arg0[0x30], r7);
    r10 = [(id)r9 complete];
    if (!r10) goto label_0x32d3bc;
    r11 = [(id)r9 failed];
    if ((r11 & 1)) goto label_0x32d3bc;
    r12 = [(id)r9 visiblePrice];
    r13 = [arg0[0x38] visiblePrice];
    if (r12 != r13) goto label_0x32d3bc;
    r14 = [(id)r9 targets];
    r15 = [(id)r14 count];
    if (r15 != 1) goto label_0x32d3b8;
    r16 = [(id)r9 targets];
    r17 = [(id)r16 firstObject];
    r18 = [(id)r17 view];
    r19 = [arg0[0x38] targets];
    r20 = [(id)r19 firstObject];
    r21 = [(id)r20 view];
    if (r18 == r21) goto label_0x32d3e8;

label_0x32d3bc: ;
    goto label_0x32d3cc;

label_0x32d3c8: ;
    return 0;

label_0x32d3e8: ;
    r22 = [(id)r9 targets];
    r23 = [(id)r22 firstObject];
    r24 = [(id)r23 lynxUI];
    r25 = [0[0x38] targets];
    r26 = [(id)r25 firstObject];
    r27 = [(id)r26 lynxUI];
    if (r24 == r27) goto label_0x32d46c;
    goto label_0x32d590;

label_0x32d46c: ;
    r28 = [(id)r9 targets];
    r29 = [(id)r28 firstObject];
    r30 = [(id)r29 eventTarget];
    r31 = [0[0x38] targets];
    r32 = [(id)r31 firstObject];
    r33 = [(id)r32 eventTarget];
    if (r30 == r33) goto label_0x32d4e8;
    goto label_0x32d570;
    r34 = [(id)r9 targets];
    r35 = [(id)r34 firstObject];
    r36 = [(id)r35 control];
    r37 = [0[0x38] targets];
    r38 = [(id)r37 firstObject];
    r39 = [(id)r38 control];

label_0x32d570: ;

label_0x32d590: ;
    if (((r36 != r39) & 1)) goto label_0x32d3bc;
    r40 = [(id)*(arg0 + 0x40) models];
    r41 = [0[0x20] box];
    r42 = [(id)r40 objectForKeyedSubscript:r41];
    r43 = hook_or_fn_0x337f60(r42, r41);
    r44 = hook_or_fn_0x32cad0(r43, r9);
    if (!0[0x20]) goto label_0x32d630;
    r45 = [0[0x20] token];
    goto label_0x32d638;

label_0x32d630: ;

label_0x32d638: ;
    r46 = [(id)*(arg0 + 0x40) commitToken:(v29 - 0x70) proof:r44];
    goto label_0x32d3c0;

label_0x32d258: ;
label_0x32d3b8: ;
label_0x32d3c0: ;
label_0x32d3cc: ;
label_0x32d4e8: ;
    return (DYVal)DYVal();
}

// [0x32d650..0x32dcdc] // Refs: LynxTouchEvent, NSDate, NSNumber, UIView
DYVal hook_or_fn_0x32d650(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal v0, v3, v4, v5, v6;
    double d0 = 0.0;
    r1 = [(id)arg0 view];
    r2 = hook_or_fn_0x32dfe8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x32d80c;
    r3 = [(id)arg0 control];
    if (!r3) goto label_0x32d6f8;
    r4 = [(id)arg0 view];
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetMidX, r5, arg1, arg2, arg3);
    r7 = [(id)arg0 view];
    r8 = [(id)r7 bounds];
    r9 = DY_SDK_CALL(CGRectGetMidY, r8, arg1, arg2, arg3);
    goto label_0x32d704;

label_0x32d6f8: ;
    r10 = [(id)arg0 pointInView];
    r11 = [(id)arg0 view];
    r12 = [(id)arg0 view];
    r13 = [(id)r12 window];
    r14 = [(id)r11 convertPoint:r13 toView:v3];
    if (!arg2) goto label_0x32d78c;
    r15 = [(id)arg2 ownsView:arg1];
    if (!r15) goto label_0x32d80c;
    r16 = [(id)arg0 view];
    r17 = [(id)arg2 ownsView:r16];
    if (!(r17 & 1)) goto label_0x32d80c;
    goto label_0x32d848;

label_0x32d78c: ;
    r18 = [(id)arg0 view];
    r19 = [(id)r18 window];
    r20 = [(id)r19 hitTest:0 withEvent:v3];
    r21 = [(id)arg0 view];
    if (r20 == r21) goto label_0x32d840;
    r22 = [(id)arg0 view];
    r23 = [(id)r20 isDescendantOfView:r22];
    if ((r23 & 1)) goto label_0x32d848;

label_0x32d80c: ;
    return 0;

label_0x32d848: ;
    r24 = [(id)arg0 control];
    if (!r24) goto label_0x32d8fc;
    r25 = [(id)arg0 control];
    r26 = [(id)r25 isEnabled];
    if (!r26) goto label_0x32d964;
    r27 = [(id)arg0 control];
    r28 = [(id)r27 isUserInteractionEnabled];
    if (!r28) goto label_0x32d960;
    r29 = [(id)arg0 control];
    r30 = [(id)r29 allControlEvents];
    r31 = [(id)arg0 event];
    if (!r30) goto label_0x32d80c;
    r32 = (arg3[0x10])(arg3);
    if (!r32) goto label_0x32d80c;
    r33 = [(id)arg0 control];
    r34 = [(id)arg0 event];
    r35 = [(id)r33 sendActionsForControlEvents:r34];
    goto label_0x32dbd4;

label_0x32d8fc: ;
    r36 = [(id)v0 lynxUI];
    r37 = [(id)arg0 eventTarget];
    r38 = hook_or_fn_0x336af8(r36, @"context");
    r39 = hook_or_fn_0x336af8(r38, @"eventEmitter");
    if (!r39) goto label_0x32d96c;
    goto label_0x32d9a0;

label_0x32d964: ;
    goto label_0x32dbd4;

label_0x32d96c: ;
    r40 = hook_or_fn_0x336af8(r38, @"eventHandler");
    r41 = hook_or_fn_0x336af8(r40, @"eventEmitter");
    if (!r37) goto label_0x32dbc4;
    r42 = hook_or_fn_0x32e160(arg0, arg1);
    if (!r42) goto label_0x32dbc4;
    r43 = hook_or_fn_0x32e2a0(r36, arg1);
    if (!r43) goto label_0x32dbc4;
    r44 = hook_or_fn_0x32e2a0(r37, arg1);
    if (!r44) goto label_0x32dbc4;
    r45 = hook_or_fn_0x32e434(r36, arg1);
    r46 = [(id)arg0 eventName];
    r47 = [(id)r45 isEqual:r46];
    if (!r47) goto label_0x32dbdc;
    r48 = DY_SDK_CALL(NSSelectorFromString, @"initWithName:targetTag:", r46, r46);
    r49 = hook_or_fn_0x32e4fc(DY_SDK_CALL(NSClassFromString, @"LynxTouchEvent"), r48, "@", "@q");
    if (!r49) goto label_0x32dbdc;
    r50 = hook_or_fn_0x32c4e4(r37, @"signature", "qQ", "");
    if (!r50) goto label_0x32dbdc;
    r51 = hook_or_fn_0x32c4e4(r41, @"dispatchTouchEvent:", "Bc", "@");
    if (!r51) goto label_0x32dbc4;
    r52 = DY_SDK_CALL(NSSelectorFromString, @"signature", @"dispatchTouchEvent:", "Bc", "@");
    r53 = objc_msgSend(r37, r52, "Bc");
    r54 = DY_SDK_CALL(NSSelectorFromString, @"initWithName:targetTag:clientPoint:pagePoint:viewPoint:", r52, "Bc", "@");
    r55 = hook_or_fn_0x32e4fc(DY_SDK_CALL(NSClassFromString, @"LynxTouchEvent"), r54, "@", "@q{{{");
    if (!r55) goto label_0x32dbf0;
    r56 = hook_or_fn_0x336af8(r38, @"eventHandler", "@", "@q{{{");
    r57 = hook_or_fn_0x336af8(r56, @"rootView", "@", "@q{{{");
    r58 = [UIView class];
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, r57, r58, "@", "@q{{{");
    if ((r59 & 1)) goto label_0x32db0c;

label_0x32db0c: ;
    r60 = [(id)arg0 view];
    r61 = [(id)r60 convertPoint:arg1 toView:v3];
    r62 = hook_or_fn_0x336af8(r37, @"view", arg1);
    r63 = [UIView class];
    r64 = DY_SDK_CALL(objc_opt_isKindOfClass, r62, r63, arg1);
    if (!(r64 & 1)) goto label_0x32dc18;
    r65 = hook_or_fn_0x32dfe8(r62, arg1, arg1);
    if (!r65) goto label_0x32dc18;
    r66 = [(id)arg0 view];
    r67 = [(id)r66 convertPoint:r62 toView:v3];
    r68 = [(id)arg0 eventName];
    r69 = [[DY_SDK_CALL(NSClassFromString, @"LynxTouchEvent") alloc] initWithName:r68 targetTag:r53 clientPoint:v4 pagePoint:v5 viewPoint:v6];
    goto label_0x32dc20;

label_0x32dbc4: ;
    goto label_0x32d810;

label_0x32dbe0: ;
    goto label_0x32dbc8;
    r70 = [(id)arg0 eventName];
    r71 = [[0 alloc] initWithName:r70 targetTag:arg1];
    goto label_0x32dc30;

label_0x32dc18: ;
    if (!(0 & 1)) goto label_0x32dcd4;

label_0x32dc30: ;
    if (!0) goto label_0x32dbe8;
    r72 = hook_or_fn_0x190f6c(0, @"eventTarget", r37);
    if (!r72) goto label_0x32dcd4;
    r73 = [NSDate date];
    r74 = [(id)r73 timeIntervalSince1970];
    r75 = [NSNumber numberWithDouble:d0];
    r76 = hook_or_fn_0x190f6c(0, @"timestamp", r75);
    if (!r76) goto label_0x32dbe0;
    r77 = hook_or_fn_0x32e160(arg0, arg1, r75);
    if (!r77) goto label_0x32dbe0;
    r78 = (arg3[0x10])(arg3, arg1, r75);
    if (!r78) goto label_0x32dbe0;
    r79 = DY_SDK_CALL(NSSelectorFromString, @"dispatchTouchEvent:", arg1, r75);
    r80 = objc_msgSend(r41, r79, 0);
    goto label_0x32dbe8;

label_0x32dcd4: ;
    goto label_0x32dbe8;

label_0x32d704: ;
label_0x32d810: ;
label_0x32d840: ;
label_0x32d960: ;
label_0x32d9a0: ;
label_0x32dbc8: ;
label_0x32dbd4: ;
label_0x32dbdc: ;
label_0x32dbe8: ;
label_0x32dbf0: ;
label_0x32dc20: ;
    return (DYVal)DYVal();
}

// [0x32dcdc..0x32de20]
DYVal hook_or_fn_0x32dcdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v21, v8, w8;
    double d8 = 0.0;
    if ((arg0 + 0x17000)[0x8dc] != 1) goto label_0x32ddcc;
    if (((arg1 >> 31) & 1)) goto label_0x32ddd0;
    if (!(((arg0 + 0x17000)[0x8d8] >> 31) & 1)) goto label_0x32ddd0;
    if ((arg0 + 0x17000)[0x8dc] ls 1) goto label_0x32ddcc;
    if ((arg0 + 0x17000)[0x800] != -1) goto label_0x32ddcc;
    if ((arg0 + 0x17000)[0x8f0] != 1) goto label_0x32dd5c;
    if (d8 < (arg0 + 0x17000)[0x8e8]) goto label_0x32ddcc;

label_0x32dd5c: ;
    if (v21[0x148] != 1) goto label_0x32ddcc;
    r1 = hook_or_fn_0x32c49c(v21);
    if (!r1) goto label_0x32ddcc;
    if ((v21[0x120] - 3) < 5) goto label_0x32ddcc;
    if ((v21[0x12c] - 2) hi 5) goto label_0x32dda8;
    if (((v21[0x12c] - 2) & 1)) goto label_0x32ddcc;
    r2 = hook_or_fn_0x32df78(v21, v21);
    if (!r2) goto label_0x32ddcc;
    if (v21[0x138] hi 1) goto label_0x32ddcc;
    if (d8 <= v21[0x160]) goto label_0x32dddc;

label_0x32ddcc: ;

label_0x32ddd0: ;
    return v8;

label_0x32dddc: ;
    *(v21 + 0x138) = (w8 + 1);
    *(v21 + 0x120) = 4.94066e-324;
    *((arg0 + 0x17000) + 0x8d8) = arg1;
    *((arg0 + 0x17000) + 0x8e8) = d8;
    *((arg0 + 0x17000) + 0x8e0) = d8;
    *((arg0 + 0x17000) + 0x8f0) = 1;
    *((arg0 + 0x17000) + 0x8d0) = ((arg0 + 0x17000)[0x8d0] + 1);
    goto label_0x32ddd0;

label_0x32dda8: ;
    return (DYVal)DYVal();
}

// [0x32de20..0x32df04]
DYVal hook_or_fn_0x32de20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!*(arg0 + 0x20)) goto label_0x32de68;
    if (!*(arg0 + 0x28)) goto label_0x32de70;
    r1 = [(id)*(arg0 + 0x20) actionGate];
    if (!r1) goto label_0x32de78;
    goto label_0x32deec;

label_0x32de68: ;
    goto label_0x32def4;

label_0x32de70: ;
    goto label_0x32def0;
    r2 = [(id)*(0 + 0x20) matches:*(0 + 0x28)];
    if (!r2) goto label_0x32dea8;
    r3 = [(id)*(0 + 0x28) resultOnly];
    if (!(r3 & 1)) goto label_0x32deb0;
    goto label_0x32dee0;

label_0x32dea8: ;
    goto label_0x32dee4;
    r4 = [(id)*(0 + 0x28) box];
    r5 = [(id)*(0 + 0x20) authorizedBox:r4];
    return r5;

label_0x32de78: ;
label_0x32deb0: ;
label_0x32dee0: ;
label_0x32dee4: ;
label_0x32deec: ;
label_0x32def0: ;
label_0x32def4: ;
    return (DYVal)DYVal();
}

// [0x32df04..0x32df78]
DYVal hook_or_fn_0x32df04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] fragment];
    r2 = DY_SDK_CALL(NSSelectorFromString, @"showRedEnvelopeViewWith:", arg1, arg2, arg3);
    r3 = [arg0[0x28] models];
    r4 = [(id)r3 objectForKeyedSubscript:arg0[0x30]];
    r5 = objc_msgSend(r1, r2, r4);
    return r1;
}

// [0x32df78..0x32dfe8]
DYVal hook_or_fn_0x32df78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v8, w9;
    if (v8 > 9218868437227405311) goto label_0x32dfa4;
    if (!(arg0[0x149] & 1)) goto label_0x32dfa4;
    if (!(arg0[0x14c] & 1)) goto label_0x32dfb8;
    goto label_0x32dfe4;

label_0x32dfa4: ;
    if (!w9) goto label_0x32dfe4;
    if (!(v0[0x14c] & 1)) goto label_0x32dfcc;
    goto label_0x32dfe4;

label_0x32dfb8: ;

label_0x32dfcc: ;
    return v0;

label_0x32dfe4: ;
    return (DYVal)DYVal();
}

// [0x32dfe8..0x32e160] // Refs: UIView
DYVal hook_or_fn_0x32dfe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v3, v30;
    double d0 = 0.0, d10 = 0.0, d12 = 0.0, d8 = 0.0;
    r1 = [UIView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x32e040;
    r3 = [(id)arg0 window];
    if (!r3) goto label_0x32e144;
    r4 = [(id)arg0 isDescendantOfView:arg1];
    if (!r4) goto label_0x32e144;
    r5 = [(id)arg0 bounds];
    r6 = DY_SDK_CALL(CGRectIsEmpty, r5, r1, arg1, arg3);
    if (!(r6 & 1)) goto label_0x32e048;

label_0x32e040: ;
    goto label_0x32e14c;
    if (!arg0) goto label_0x32e08c;
    r7 = [(id)arg0 isHidden];
    if ((r7 & 1)) goto label_0x32e144;
    r8 = [(id)arg0 alpha];
    if (d0 > 0.05) goto label_0x32e144;
    r9 = [(id)arg0 superview];
    if (r9) goto label_0x32e05c;
    r10 = [(id)arg0 bounds];
    r11 = [(id)arg0 convertRect:arg1 toView:v3];
    r12 = [(id)arg1 bounds];
    r13 = DY_SDK_CALL(CGRectIntersection, r12, arg1);
    r14 = DY_SDK_CALL(CGRectIsNull, r13, arg1);
    if ((r14 & 1)) goto label_0x32e14c;
    if (0.05 > 4) goto label_0x32e14c;
    r15 = [(id)arg0 superview];

label_0x32e0d4: ;
    if (!r15) goto label_0x32e148;
    if (r15 == arg1) goto label_0x32e148;
    r16 = [(id)r15 clipsToBounds];
    if (!r16) goto label_0x32e128;
    r17 = [(id)arg0 bounds];
    r18 = [(id)arg0 convertRect:r15 toView:v3];
    r19 = [(id)r15 bounds];
    r20 = DY_SDK_CALL(CGRectIntersection, r19, r15);
    r21 = DY_SDK_CALL(CGRectIsNull, r20, r15);
    if ((r21 & 1)) goto label_0x32e144;
    if (d10 > (d8 * d12)) goto label_0x32e144;

label_0x32e128: ;
    r22 = [(id)r15 superview];
    goto label_0x32e0d4;

label_0x32e144: ;
    return 0;

label_0x32e048: ;
label_0x32e05c: ;
label_0x32e08c: ;
label_0x32e148: ;
label_0x32e14c: ;
    return (DYVal)DYVal();
}

// [0x32e160..0x32e2a0] // Refs: NSArray
DYVal hook_or_fn_0x32e160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = [(id)arg0 lynxUI];
    r2 = [(id)arg0 view];
    r3 = [(id)arg0 pointInView];
    r4 = hook_or_fn_0x32e5ec(r1, r2, arg1, arg3);
    if (!r4) goto label_0x32e1e8;
    r5 = [(id)arg0 eventTarget];
    if (r4 == r5) goto label_0x32e1f0;
    goto label_0x32e27c;

label_0x32e1e8: ;
    goto label_0x32e280;

label_0x32e1f0: ;
    r6 = [(id)arg0 eventName];
    r7 = [(id)arg0 lynxUI];
    r8 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r9 = [(id)arg0 cardNodes];
    r10 = hook_or_fn_0x341054(r4, r6, r8, r9);
    r11 = [(id)arg0 lynxUI];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x32e29c;
    return (r10 == r11);

label_0x32e29c: ;

label_0x32e27c: ;
label_0x32e280: ;
    return (DYVal)DYVal();
}

// [0x32e2a0..0x32e434] // Refs: NSDictionary, NSNull
DYVal hook_or_fn_0x32e2a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x336af8(arg0, @"lynxProps", arg2, arg3);
    if (!r1) goto label_0x32e2e4;
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x32e410;

label_0x32e2e4: ;
    r4 = [@[@"disabled", @"aria-disabled", @"ariaDisabled"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x32e3bc;

label_0x32e318: ;
    if ((*v8) == (*v8)) goto label_0x32e328;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"disabled", @"aria-disabled", @"ariaDisabled"]);
    r6 = [(id)r1 objectForKeyedSubscript:(*v8)[0]];
    if (!r6) goto label_0x32e384;
    r7 = [NSNull null];
    if (r6 == r7) goto label_0x32e37c;
    r8 = [(id)r6 isEqual:kCFBooleanFalse];
    if ((r8 & 1)) goto label_0x32e37c;
    r9 = [(id)r6 isEqual:@"false"];
    if (!(r9 & 1)) goto label_0x32e390;
    if ((0 + 1) < r4) goto label_0x32e31c;
    goto label_0x32e3b0;

label_0x32e390: ;
    r10 = [(id)r6 isEqual:@"0"];
    if (!(r10 & 1)) goto label_0x32e404;
    goto label_0x32e384;
    r11 = [@[@"disabled", @"aria-disabled", @"ariaDisabled"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r11) goto label_0x32e318;

label_0x32e3bc: ;
    r12 = hook_or_fn_0x336af8(arg0, @"lynxAccessibilityStatus");
    r13 = hook_or_fn_0x32bb1c(r12, @"lynxAccessibilityStatus");
    r14 = [(id)r13 isEqual:@"disabled"];
    goto label_0x32e414;

label_0x32e404: ;
    goto label_0x32e414;

label_0x32e410: ;
    if ((*stack_chk_guard) != v8) goto label_0x32e430;
    return 0;

label_0x32e430: ;

label_0x32e31c: ;
label_0x32e328: ;
label_0x32e37c: ;
label_0x32e384: ;
label_0x32e3b0: ;
label_0x32e414: ;
    return (DYVal)DYVal();
}

// [0x32e434..0x32e4fc] // Refs: NSDictionary
DYVal hook_or_fn_0x32e434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x336af8(arg0, @"eventSet", arg2, arg3);
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x32e4d4;
    r4 = [@[@"tap", @"click"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x32e4d4;

label_0x32e494: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x32e4a4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"tap", @"click"]);
    r6 = [(id)r1 objectForKeyedSubscript:(*v8)[0]];
    if (r6) goto label_0x32e4dc;
    if ((0 + 1) < r4) goto label_0x32e498;
    r7 = [@[@"tap", @"click"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x32e494;

label_0x32e4d4: ;
    goto label_0x32e4e0;
    if ((*stack_chk_guard) != v8) goto label_0x32e4f8;
    return 0;

label_0x32e4f8: ;

label_0x32e498: ;
label_0x32e4a4: ;
label_0x32e4dc: ;
label_0x32e4e0: ;
    return (DYVal)DYVal();
}

// [0x32e4fc..0x32e5ec]
DYVal hook_or_fn_0x32e4fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    DYVal cond, stack_chk_guard, v0, v8, w8, w9;
    if (!arg0) goto label_0x32e5cc;
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x32e5cc;
    r2 = DY_SDK_CALL(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(strlen, arg3, arg1, arg2, arg3);
    if (cond != 0) goto label_0x32e5c8;
    r4 = DY_SDK_CALL(method_getReturnType, r1, &local_0x0, 64, arg3);
    r5 = hook_or_fn_0x32c6cc(&local_0x0, &local_0x0, 64, arg3);
    if (!(*r5)) goto label_0x32e5c8;
    r6 = DY_SDK_CALL(strchr, arg2, (*r5), 64, arg3);
    if (!r6) goto label_0x32e5cc;

label_0x32e55c: ;
    r7 = DY_SDK_CALL(strlen, arg3);
    if (r7 ls (2 - 2)) goto label_0x32e5e0;
    r8 = DY_SDK_CALL(method_getArgumentType, r1, 2, &local_0x0, 64);
    r9 = hook_or_fn_0x32c6cc(&local_0x0, 2, &local_0x0, 64);
    if (arg3[(2 - 2)] == 0x71) goto label_0x32e5ac;
    if (arg3[(2 - 2)] != 0x42) goto label_0x32e5b8;
    if ((*r9) == 0x42) goto label_0x32e5c0;
    if ((*r9) != 0x63) goto label_0x32e5c8;
    goto label_0x32e5c0;
    if ((*r9) != 0x51) goto label_0x32e5c8;
    goto label_0x32e5c0;

label_0x32e5b8: ;
    if (w8 != w9) goto label_0x32e5c8;

label_0x32e5c0: ;
    goto label_0x32e55c;

label_0x32e5c8: ;

label_0x32e5cc: ;
    if ((*stack_chk_guard) != v8) goto label_0x32e5e8;
    return v0;

label_0x32e5e0: ;
    goto label_0x32e5cc;

label_0x32e5e8: ;

label_0x32e5ac: ;
    return (DYVal)DYVal();
}

// [0x32e5ec..0x32e760] // Refs: UIView
DYVal hook_or_fn_0x32e5ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v10, v30, v8;
    r1 = hook_or_fn_0x32dfe8(arg1, arg2, arg2, v30);
    if (!r1) goto label_0x32e744;
    if (((v8 > 9218868437227405311) & 1)) goto label_0x32e744;
    if (((v10 > 9218868437227405311) & 1)) goto label_0x32e744;
    r2 = hook_or_fn_0x336af8(arg0, @"context", arg2, v30);
    r3 = hook_or_fn_0x336af8(r2, @"eventHandler", arg2, v30);
    r4 = hook_or_fn_0x336af8(r3, @"rootView", arg2, v30);
    r5 = [UIView class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, arg2, v30);
    if (!(r6 & 1)) goto label_0x32e734;
    r7 = hook_or_fn_0x32dfe8(r4, arg2, arg2, v30);
    if (!r7) goto label_0x32e734;
    r8 = [(id)arg1 isDescendantOfView:r4];
    if (!r8) goto label_0x32e734;
    r9 = hook_or_fn_0x32c4e4(r3, @"hitTestInner:withEvent:", "@", "{@");
    if (!r9) goto label_0x32e734;
    r10 = [(id)arg1 convertPoint:r4 toView:"{@"];
    r11 = [(id)r4 bounds];
    r12 = DY_SDK_CALL(CGRectContainsPoint, r11, @"hitTestInner:withEvent:", r4, "{@");
    if (!r12) goto label_0x32e734;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"hitTestInner:withEvent:", @"hitTestInner:withEvent:", r4, "{@");
    r14 = objc_msgSend(r3, r13, 0);
    goto label_0x32e738;
    if (r13 != 1) goto label_0x32e75c;
    r15 = DY_SDK_CALL(objc_begin_catch, r14, r13, 0, "{@");
    r16 = DY_SDK_CALL(objc_end_catch, r15, r13, 0, "{@");

label_0x32e734: ;
    return 0;

label_0x32e75c: ;
    r17 = __Unwind_Resume();

label_0x32e738: ;
label_0x32e744: ;
    return (DYVal)DYVal();
}

// [0x32e760..0x32e854] // Refs: UIButton, UILabel
DYVal hook_or_fn_0x32e760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [UIButton class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x32e7b0;
    r3 = [(id)arg0 currentTitle];
    if (!r3) goto label_0x32e7f0;
    goto label_0x32e840;

label_0x32e7b0: ;
    r4 = [UILabel class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x32e7d8;
    r6 = [(id)arg0 text];
    goto label_0x32e7e8;

label_0x32e7d8: ;
    r7 = [(id)arg0 accessibilityLabel];

label_0x32e7e8: ;
    goto label_0x32e844;

label_0x32e7f0: ;
    r8 = [(id)arg0 currentAttributedTitle];
    r9 = [(id)r8 string];
    if (!r9) goto label_0x32e824;
    goto label_0x32e838;

label_0x32e824: ;
    r10 = [(id)arg0 accessibilityLabel];
    return r10;

label_0x32e838: ;
label_0x32e840: ;
label_0x32e844: ;
    return (DYVal)DYVal();
}

// [0x32e854..0x32e904] // Refs: NSAttributedString, NSCharacterSet
DYVal hook_or_fn_0x32e854(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSAttributedString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x32e898;
    r3 = [(id)arg0 string];

label_0x32e898: ;
    r4 = hook_or_fn_0x32bb1c(r3);
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r4 componentsSeparatedByCharactersInSet:r5];
    r7 = [(id)r6 componentsJoinedByString:@""];
    return r7;
}

// [0x32e904..0x32e9f8]
DYVal hook_or_fn_0x32e904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = [@[@"人气票已送出", @"已送出人气票", @"已送出1个人气票", @"已送出1张人气票", @"已送出一张人气票", @"已送1张人气票", @"人气票已达成", @"人气票任务已完成"] containsObject:arg1];
    if (!r1) goto label_0x32e938;
    r2 = [(id)arg0 setTicketSatisfied:1];
    goto label_0x32e9bc;

label_0x32e938: ;
    r3 = [@[@"免费领取", @"免费无条件领取"] containsObject:arg1];
    if (!r3) goto label_0x32e950;
    r4 = [(id)arg0 setExplicitlyFree:1];
    r5 = hook_or_fn_0x32f080(arg0, arg1, 1);
    r6 = [(id)arg1 UTF8String];
    r7 = hook_or_fn_0x32f038(r6, arg1, 1);
    r8 = [(id)arg1 UTF8String];
    r9 = hook_or_fn_0x32c098(r8, arg1, 1);
    if (!r9) goto label_0x32e980;
    r10 = [(id)arg0 setVisiblePrice:1];

label_0x32e980: ;
    if ((r7 & 1)) goto label_0x32e9b4;
    r11 = [(id)arg1 isEqual:@"抢"];
    if ((r11 & 1)) goto label_0x32e9b4;
    r12 = [(id)arg1 isEqual:@"抢红包"];
    if ((r12 & 1)) goto label_0x32e9b4;
    r13 = [(id)arg1 isEqual:@"立即抢"];
    if (!r13) goto label_0x32e9cc;
    r14 = [(id)arg0 setRushLabel:1];
    return arg0;
    r15 = [(id)arg1 UTF8String];
    r16 = hook_or_fn_0x32e9f8(r15, 1);
    if ((r16 & 1)) goto label_0x32e9ec;
    r17 = [(id)arg1 containsString:@"免费"];
    if (!r17) goto label_0x32e9bc;
    r18 = [(id)arg0 setIncompatibleLabel:1];
    goto label_0x32e9bc;

label_0x32e950: ;
label_0x32e9b4: ;
label_0x32e9bc: ;
label_0x32e9cc: ;
label_0x32e9ec: ;
    return (DYVal)DYVal();
}

// [0x32e9f8..0x32eaa0]
DYVal hook_or_fn_0x32e9f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x32c07c(arg0, "抢", arg2, arg3);
    if ((r1 & 1)) goto label_0x32ea80;
    r2 = hook_or_fn_0x32f038(arg0, "抢", arg2, arg3);
    if ((r2 & 1)) goto label_0x32ea80;
    r3 = hook_or_fn_0x32c07c(arg0, "抢红包", arg2, arg3);
    if ((r3 & 1)) goto label_0x32ea80;
    r4 = hook_or_fn_0x32c07c(arg0, "立即抢", arg2, arg3);
    if ((r4 & 1)) goto label_0x32ea80;
    r5 = hook_or_fn_0x32c07c(arg0, "领取", arg2, arg3);
    if ((r5 & 1)) goto label_0x32ea80;
    r6 = hook_or_fn_0x32c07c(arg0, "立即领取", arg2, arg3);
    if ((r6 & 1)) goto label_0x32ea80;
    r7 = hook_or_fn_0x32c07c(arg0, "领取红包", arg2, arg3);
    if ((r7 & 1)) goto label_0x32ea80;
    r8 = hook_or_fn_0x32c07c(arg0, "免费领取", arg2, arg3);
    if (!(r8 & 1)) goto label_0x32ea8c;

label_0x32ea80: ;
    return 1;
    return hook_or_fn_0x32c07c(arg0, "免费无条件领取");

label_0x32ea8c: ;
    return (DYVal)DYVal();
}

// [0x32eaa0..0x32ebc4] // Refs: NSArray, NSHashTable, NSMutableArray
DYVal hook_or_fn_0x32eaa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    if (!arg0) goto label_0x32eb80;
    r1 = [NSMutableArray arrayWithObject:arg0];
    r2 = [NSMutableArray new];
    r3 = [NSHashTable hashTableWithOptions:512];
    r4 = [(id)r1 count];
    if (!r4) goto label_0x32eb88;
    r5 = [(id)r2 count];
    if (r5 hi 0x4af) goto label_0x32eb88;
    r6 = [(id)r1 lastObject];
    r7 = [(id)r1 removeLastObject];
    r8 = [(id)r3 containsObject:r6];
    if ((r8 & 1)) goto label_0x32eba0;
    r9 = [(id)r3 addObject:r6];
    r10 = [(id)r2 addObject:r6];
    r11 = hook_or_fn_0x336af8(r6, @"children", r6, arg3);
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, r6, arg3);
    if (!(r13 & 1)) goto label_0x32eb74;
    r14 = [(id)r11 count];
    if (r14 hi 0x4b0) goto label_0x32eb9c;
    r15 = [(id)r1 addObjectsFromArray:r11];
    goto label_0x32eb00;

label_0x32eb80: ;
    goto label_0x32ebb4;
    r16 = [(id)r1 count];
    goto label_0x32eba8;
    return 0;

label_0x32eb00: ;
label_0x32eb74: ;
label_0x32eb88: ;
label_0x32eb9c: ;
label_0x32eba0: ;
label_0x32eba8: ;
label_0x32ebb4: ;
    return (DYVal)DYVal();
}

// [0x32ebc4..0x32ef90] // Refs: DY778RETarget, NSHashTable, NSMutableArray
DYVal hook_or_fn_0x32ebc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [(id)arg0 targets];
    r2 = [(id)r1 copy];
    r3 = [(id)r2 count];
    r4 = [(id)arg0 setRawTargets:r3];
    r5 = [(id)r2 count];
    if (r5 < 0x41) goto label_0x32ec44;
    r6 = [(id)arg0 targets];
    r7 = [(id)r6 removeAllObjects];
    r8 = [(id)arg0 setComplete:0];
    goto label_0x32ef68;

label_0x32ec44: ;
    r9 = [NSMutableArray new];
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0x100) count:16];
    if (!r10) goto label_0x32ecd0;

label_0x32ec70: ;
    if ((*v8) == (*v8)) goto label_0x32ec80;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x32ec80: ;
    r12 = [v8[0] lynxUI];
    if (!r12) goto label_0x32ecb8;
    r13 = [v8[0] lynxUI];
    r14 = [(id)r9 addObject:r13];
    if ((0 + 1) < r10) goto label_0x32ec74;
    r15 = [(id)r2 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0x100) count:16];
    if (r15) goto label_0x32ec70;
    r16 = [NSMutableArray new];
    r17 = [NSHashTable hashTableWithOptions:512];
    r18 = [(id)r2 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r18) goto label_0x32ef48;

label_0x32ed0c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x32ed1c;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x32ed1c: ;
    r20 = [v8[0] control];
    if (!r20) goto label_0x32ed44;
    r21 = [(id)r16 addObject:v8[0]];
    goto label_0x32eef8;

label_0x32ed44: ;
    r22 = [v8[0] view];
    r23 = [(id)r22 bounds];
    r24 = DY_SDK_CALL(CGRectGetMidX, r23);
    r25 = [v8[0] view];
    r26 = [(id)r25 bounds];
    r27 = DY_SDK_CALL(CGRectGetMidY, r26);
    r28 = [v8[0] lynxUI];
    r29 = [v8[0] view];
    r30 = hook_or_fn_0x32e5ec(r28, r29, arg1);
    r31 = [v8[0] eventName];
    r32 = hook_or_fn_0x341054(r30, r31, r9, arg2);
    if (!r32) goto label_0x32eee0;
    r33 = hook_or_fn_0x32e2a0(r30, r31, r9, arg2);
    if (!r33) goto label_0x32eee0;
    r34 = hook_or_fn_0x32e2a0(r32, r31, r9, arg2);
    if (!(r34 & 1)) goto label_0x32eee0;
    r35 = [(id)r17 containsObject:r32];
    if ((r35 & 1)) goto label_0x32eef0;
    r36 = hook_or_fn_0x336af8(r32, @"view", r32, arg2);
    r37 = hook_or_fn_0x32dfe8(r36, arg1, r32, arg2);
    if (!(r37 & 1)) goto label_0x32ef04;
    r38 = [DY778RETarget new];
    r39 = [(id)r38 setLynxUI:r32];
    r40 = [(id)r38 setEventTarget:r30];
    r41 = [v8[0] eventName];
    r42 = [(id)r38 setEventName:r41];
    r43 = [(id)r38 setView:r36];
    r44 = [(id)r38 setCardNodes:arg2];
    r45 = [v8[0] view];
    r46 = [(id)r45 convertPoint:r36 toView:arg2];
    r47 = [(id)r38 setPointInView:r36];
    r48 = [(id)r36 bounds];
    r49 = [(id)r38 pointInView];
    r50 = DY_SDK_CALL(CGRectContainsPoint, r49, arg1, r36, arg2);
    if (!r50) goto label_0x32ef18;
    r51 = hook_or_fn_0x32e160(r38, arg1, r36, arg2);
    if (!(r51 & 1)) goto label_0x32ef18;
    r52 = [(id)r17 addObject:r32];
    r53 = [(id)r16 addObject:r38];
    goto label_0x32ef2c;
    r54 = [(id)arg0 hitMisses];
    r55 = [(id)arg0 setHitMisses:(r54 + 1)];
    if ((0 + 1) < r18) goto label_0x32ed10;
    goto label_0x32ef38;
    r56 = [(id)arg0 hitMisses];
    r57 = [(id)arg0 setHitMisses:(r56 + 1)];
    goto label_0x32ef30;
    r58 = [(id)arg0 hitMisses];
    r59 = [(id)arg0 setHitMisses:(r58 + 1)];
    goto label_0x32eef0;

label_0x32ef38: ;
    r60 = [(id)r2 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r60) goto label_0x32ed0c;
    r61 = [(id)arg0 setTargets:r16];
    if ((*stack_chk_guard) != v8) goto label_0x32ef8c;
    return arg0;

label_0x32ef8c: ;

label_0x32ec74: ;
label_0x32ecb8: ;
label_0x32ecd0: ;
label_0x32ed10: ;
label_0x32eee0: ;
label_0x32eef0: ;
label_0x32eef8: ;
label_0x32ef04: ;
label_0x32ef18: ;
label_0x32ef2c: ;
label_0x32ef30: ;
label_0x32ef48: ;
label_0x32ef68: ;
    return (DYVal)DYVal();
}

// [0x32ef90..0x32f038]
DYVal hook_or_fn_0x32ef90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v8;
    r1 = [(id)arg0 complete];
    if (!r1) goto label_0x32f02c;
    r2 = [(id)arg0 failed];
    if ((r2 & 1)) goto label_0x32f02c;
    r3 = [(id)arg0 targets];
    r4 = [(id)r3 count];
    if (r4 != 1) goto label_0x32f028;
    r5 = [(id)arg0 conditionText];
    r6 = [(id)r5 length];
    if (r6) goto label_0x32f024;
    r7 = [(id)arg0 proof];
    if (v8) goto label_0x32f024;
    r8 = [(id)arg0 proof];
    if (((arg1 >> 24) & 1)) goto label_0x32f02c;
    r9 = [(id)arg0 proof];
    r10 = [(id)arg0 setProof:r9];
    goto label_0x32f02c;

label_0x32f02c: ;
    return arg0;

label_0x32f024: ;
label_0x32f028: ;
    return (DYVal)DYVal();
}

// [0x32f038..0x32f080]
DYVal hook_or_fn_0x32f038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x32c098(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x32f078;
    if ((*arg0) != 0xe6) goto label_0x32f074;
    if (arg0[0x1] != 0x8a) goto label_0x32f074;
    goto label_0x32f078;

label_0x32f074: ;

label_0x32f078: ;
    return v0;
}

// [0x32f080..0x32f44c]
DYVal hook_or_fn_0x32f080(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v1, v8;
    if (!arg0) goto label_0x32f3b8;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x32f3b8;
    r2 = hook_or_fn_0x3407c4(arg1, arg1, arg2, arg3);
    if (r2 != 5) goto label_0x32f0c4;
    r3 = [(id)arg0 setFailed:1];
    r4 = [(id)arg1 UTF8String];
    r5 = hook_or_fn_0x32c098(r4, arg1, 1, arg3);
    if (!r5) goto label_0x32f0e0;

label_0x32f0e0: ;
    r6 = [@"需1钻" containsString:@"；"];
    if (!r6) goto label_0x32f16c;
    r7 = [@"需1钻" componentsSeparatedByString:@"；"];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r8) goto label_0x32f158;

label_0x32f11c: ;
    if ((*v8) == (*v8)) goto label_0x32f12c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] UTF8String];
    r11 = hook_or_fn_0x32c098(r10);
    if (!r11) goto label_0x32f168;
    if ((0 + 1) < r8) goto label_0x32f120;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r12) goto label_0x32f11c;
    r13 = [@"需1钻" UTF8String];
    if (!r13) goto label_0x32f394;
    if (!(*r13)) goto label_0x32f394;
    r14 = hook_or_fn_0x32e9f8(r13, &local_0x10, &local_0x58);
    if ((r14 & 1)) goto label_0x32f394;
    r15 = hook_or_fn_0x32bb88(r13, 0, &local_0x10, &local_0x58);
    if (((r15 >> 8) & 1)) goto label_0x32f394;
    r16 = DY_SDK_CALL(strstr, r13, "需在直播间", &local_0x10, &local_0x58);
    if (r16) goto label_0x32f1bc;
    r17 = DY_SDK_CALL(strstr, r13, "需要在直播间", &local_0x10, &local_0x58);
    if (!r17) goto label_0x32f21c;

label_0x32f1bc: ;
    r18 = DY_SDK_CALL(strstr, r13, "灯牌");
    if (r18) goto label_0x32f21c;
    r19 = DY_SDK_CALL(strstr, r13, "粉丝");
    if (r19) goto label_0x32f21c;
    r20 = DY_SDK_CALL(strstr, r13, "钻");
    if (r20) goto label_0x32f21c;
    r21 = DY_SDK_CALL(strstr, r13, "关注");
    if (r21) goto label_0x32f21c;
    r22 = DY_SDK_CALL(strstr, r13, "条件");
    if (r22) goto label_0x32f21c;
    r23 = DY_SDK_CALL(strstr, r13, "等级");
    if (!r23) goto label_0x32f394;

label_0x32f21c: ;
    r24 = DY_SDK_CALL(strstr, r13, "条件");
    if (r24) goto label_0x32f2dc;
    r25 = DY_SDK_CALL(strstr, r13, "要求");
    if (r25) goto label_0x32f2dc;
    r26 = DY_SDK_CALL(strstr, r13, "需");
    if (r26) goto label_0x32f2dc;
    r27 = DY_SDK_CALL(strstr, r13, "需要");
    if (r27) goto label_0x32f2dc;
    r28 = DY_SDK_CALL(strstr, r13, "粉丝团");
    if (r28) goto label_0x32f2dc;
    r29 = DY_SDK_CALL(strstr, r13, "灯牌");
    if (r29) goto label_0x32f2dc;
    r30 = DY_SDK_CALL(strstr, r13, "关注后");
    if (r30) goto label_0x32f2dc;
    r31 = DY_SDK_CALL(strstr, r13, "等级");
    if (r31) goto label_0x32f2dc;
    r32 = DY_SDK_CALL(strstr, r13, "门槛");
    if (r32) goto label_0x32f2dc;
    r33 = DY_SDK_CALL(strstr, r13, "口令");
    if (r33) goto label_0x32f2dc;
    r34 = DY_SDK_CALL(strstr, r13, "任务");
    if (r34) goto label_0x32f2dc;
    r35 = DY_SDK_CALL(strstr, r13, "付费");
    if (!r35) goto label_0x32f404;
    r36 = [(id)arg0 proof];
    r37 = hook_or_fn_0x32bb88(r13, 1);
    r38 = hook_or_fn_0x32bfdc(r36, "付费", r37, 1);
    r39 = [(id)arg0 setProof:r38];

label_0x32f300: ;
    r40 = [(id)arg0 conditionText];
    r41 = [(id)r40 containsString:@"需1钻"];
    if (r41) goto label_0x32f3f8;
    r42 = [(id)arg0 conditionText];
    r43 = [(id)r42 length];
    r44 = [@"需1钻" length];
    if ((r44 + r43) hi 0x1ff) goto label_0x32f3b8;
    r45 = [(id)arg0 conditionText];
    r46 = [(id)r45 length];
    if (!r46) goto label_0x32f3e0;
    r47 = [(id)arg0 conditionText];
    r48 = [(id)r47 stringByAppendingFormat:@"；%@"];
    goto label_0x32f3e4;
    r49 = [(id)arg0 proof];
    r50 = hook_or_fn_0x32bb88(r45, 0, @"；%@");
    r51 = hook_or_fn_0x32bfdc(r49, v1, r50, 0);
    r52 = [(id)arg0 setProof:r51];
    if ((*stack_chk_guard) != v8) goto label_0x32f400;
    return arg0;

label_0x32f3e0: ;
    r53 = [(id)arg0 setConditionText:@"需1钻"];
    if (!r49) goto label_0x32f3f8;
    goto label_0x32f3b8;

label_0x32f400: ;

label_0x32f404: ;
    r54 = DY_SDK_CALL(strstr, r45, "送礼");
    r55 = [(id)arg0 proof];
    r56 = hook_or_fn_0x32bb88(r45, (r54 != 0));
    r57 = hook_or_fn_0x32bfdc(r55, "送礼", r56, (r54 != 0));
    r58 = [(id)arg0 setProof:r57];
    if (r54) goto label_0x32f300;
    goto label_0x32f3b8;

label_0x32f0c4: ;
label_0x32f120: ;
label_0x32f12c: ;
label_0x32f158: ;
label_0x32f168: ;
label_0x32f16c: ;
label_0x32f2dc: ;
label_0x32f394: ;
label_0x32f3b8: ;
label_0x32f3e4: ;
label_0x32f3f8: ;
    return (DYVal)DYVal();
}

// [0x32f44c..0x32f4b8]
DYVal hook_or_fn_0x32f44c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if ((arg0 + 0x17000)[0x8dc] != 1) goto label_0x32f4b4;
    if ((*arg1) != (arg0 + 0x17000)[0x8c8]) goto label_0x32f4b4;
    if (arg1[0x8] != (arg0 + 0x17000)[0x8d0]) goto label_0x32f4b4;
    if (((arg1[0x10] >> 31) & 1)) goto label_0x32f4b4;
    if (arg1[0x10] != (arg0 + 0x17000)[0x8d8]) goto label_0x32f4b4;
    if ((arg0 + 0x17000)[0x800] ls arg1[0x10]) goto label_0x32f4b4;
    if (arg1[0x148] != 1) goto label_0x32f4b4;
    return hook_or_fn_0x32c49c(arg0, arg1, arg2, arg3);
    return 0;

label_0x32f4b4: ;
    return (DYVal)DYVal();
}

// [0x32f4b8..0x32f644]
DYVal hook_or_fn_0x32f4b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v1, v30;
    r1 = hook_or_fn_0x32f7e8(arg0, v30, arg2, arg3);
    if (!(r1 & 1)) goto label_0x32f508;
    goto label_0x32f608;
    r2 = [(id)arg0 complete];
    if (!r2) goto label_0x32f518;
    r3 = [(id)arg0 failed];
    if (!(r3 & 1)) goto label_0x32f520;

label_0x32f518: ;
    goto label_0x32f554;

label_0x32f520: ;
    r4 = [(id)arg0 targets];
    r5 = [(id)r4 count];
    if (r5 != 1) goto label_0x32f54c;
    r6 = [(id)arg0 incompatibleLabel];
    goto label_0x32f550;

label_0x32f54c: ;
    r7 = [(id)arg0 proof];
    r8 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond");
    r9 = [(id)arg0 visiblePrice];
    if (!0) goto label_0x32f584;
    r10 = [(id)arg0 rushLabel];
    if ((v1 & 1)) goto label_0x32f58c;
    goto label_0x32f5dc;

label_0x32f584: ;
    if (!(v1 & 1)) goto label_0x32f5dc;

label_0x32f58c: ;

label_0x32f5dc: ;
    return arg0;

label_0x32f508: ;
label_0x32f550: ;
label_0x32f554: ;
label_0x32f608: ;
    return (DYVal)DYVal();
}

// [0x32f644..0x32f67c]
DYVal hook_or_fn_0x32f644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal tmp1, tmp2;
    DYVal cond, w8;
    tmp1 = ((((((cond != 0) ? arg2 : (0 + 1)) != 0) ? w8 : 4) == 4) ? 0 : ((((cond != 0) ? arg2 : (0 + 1)) != 0) ? w8 : 4));
    tmp2 = ((arg2 != 0) ? ((arg2 != 0) ? tmp1 : 4) : ((((cond != 0) ? arg2 : (0 + 1)) != 0) ? w8 : 4));
    return arg0;
}

// [0x32f67c..0x32f7e8]
DYVal hook_or_fn_0x32f67c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal cond, v0, v1, v10, v11, v12, v20, v8;
    if (cond != 0) goto label_0x32f708;
    if (!(v10 & 1)) goto label_0x32f708;
    if (257 != 0x101) goto label_0x32f708;
    if (v20) goto label_0x32f708;
    if ((257 & 1)) goto label_0x32f708;
    if (!v11) goto label_0x32f708;
    if (!v12) goto label_0x32f6f4;
    if (((v12 == 4) & 1)) goto label_0x32f6f4;
    if (v12 != 6) goto label_0x32f708;
    if (!((arg1 >> 16) & 1)) goto label_0x32f708;

label_0x32f6f4: ;
    goto label_0x32f7ac;

label_0x32f708: ;
    if (!(v11 & 1)) goto label_0x32f738;
    if ((v8 & 1)) goto label_0x32f738;
    if (v20) goto label_0x32f738;
    goto label_0x32f7ac;

label_0x32f738: ;
    if (((v1 >> 16) & 1)) goto label_0x32f76c;
    if (!(v8 & 1)) goto label_0x32f76c;
    if (v12 != 6) goto label_0x32f76c;
    goto label_0x32f7ac;

label_0x32f76c: ;
    r1 = hook_or_fn_0x32bfdc();

label_0x32f7ac: ;
    return v0;
}

// [0x32f7e8..0x32f890]
DYVal hook_or_fn_0x32f7e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v8;
    r1 = [(id)arg0 complete];
    if (!r1) goto label_0x32f870;
    r2 = [(id)arg0 failed];
    if ((r2 & 1)) goto label_0x32f870;
    r3 = [(id)arg0 ticketSatisfied];
    if (!r3) goto label_0x32f870;
    r4 = [(id)arg0 explicitlyFree];
    if (!r4) goto label_0x32f870;
    r5 = [(id)arg0 targets];
    r6 = [(id)r5 count];
    if (r6 != 1) goto label_0x32f884;
    r7 = [(id)arg0 rushLabel];
    if ((r7 & 1)) goto label_0x32f884;
    r8 = [(id)arg0 visiblePrice];
    if ((r8 & 1)) goto label_0x32f884;
    r9 = [(id)arg0 proof];
    if (v8) goto label_0x32f884;
    r10 = [(id)arg0 proof];
    goto label_0x32f888;

label_0x32f870: ;
    return arg0;

label_0x32f884: ;
    goto label_0x32f874;

label_0x32f874: ;
label_0x32f888: ;
    return (DYVal)DYVal();
}

// [0x32f890..0x32f954] // Refs: UIViewController
DYVal hook_or_fn_0x32f890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x32f8c8;
    goto label_0x32f938;
    r3 = [@[@"viewControllerOfContainer", @"bdxBase"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x32f934;

label_0x32f8e8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x32f8f8;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"viewControllerOfContainer", @"bdxBase"]);
    r5 = hook_or_fn_0x336af8(arg0, (*v8)[0]);
    r6 = [UIViewController class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6);
    if ((r7 & 1)) goto label_0x32f938;
    if ((0 + 1) < r3) goto label_0x32f8ec;
    r8 = [@[@"viewControllerOfContainer", @"bdxBase"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x32f8e8;

label_0x32f934: ;
    if ((*stack_chk_guard) != v8) goto label_0x32f950;
    return 0;

label_0x32f950: ;

label_0x32f8c8: ;
label_0x32f8ec: ;
label_0x32f8f8: ;
label_0x32f938: ;
    return (DYVal)DYVal();
}

// [0x32f954..0x32fa00]
DYVal hook_or_fn_0x32f954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = [(id)*(arg0 + 0x30) visitGeneration];
    if (r1 != arg0[0x38]) goto label_0x32f9d0;
    r2 = hook_or_fn_0x190cc4(@"redEnvelope.notifyResult", v30, arg2, arg3);
    if (!r2) goto label_0x32f9d0;
    r3 = [(id)*(arg0 + 0x30) canDiscover];
    if (!r3) goto label_0x32f9d8;
    r4 = [(id)*(arg0 + 0x30) room];
    r5 = [(id)r4 isEqual:arg0[0x20]];
    if (!r5) goto label_0x32f9e0;
    r6 = [(id)*(arg0 + 0x30) account];
    r7 = [(id)r6 isEqual:arg0[0x28]];
    goto label_0x32f9e4;

label_0x32f9d0: ;
    goto label_0x32f9f0;

label_0x32f9d8: ;
    goto label_0x32f9ec;

label_0x32f9e0: ;
    return 0;

label_0x32f9e4: ;
label_0x32f9ec: ;
label_0x32f9f0: ;
    return (DYVal)DYVal();
}

// [0x32fa00..0x32fae0]
DYVal hook_or_fn_0x32fa00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v8, v9, w10;
    double d8 = 0.0;
    r1 = hook_or_fn_0x32f44c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x32fad8;
    if (v8 != -1) goto label_0x32fad8;
    if ((arg0 + 0x17000)[0x8f0] != 1) goto label_0x32fa64;
    if (d8 < (arg0 + 0x17000)[0x8e8]) goto label_0x32fad8;

label_0x32fa64: ;
    if (d8 > v8[0x8e0]) goto label_0x32fad8;
    if ((arg1[0x10][0x120] - 3) < 5) goto label_0x32fac4;
    *(arg1[0x10] + 0x124) = arg2;
    if (!arg3) goto label_0x32fab4;
    if (arg1[0x10][0x138] hi 1) goto label_0x32fabc;
    *(arg1[0x10] + 0x120) = 0;
    *(arg1[0x10] + 0x160) = (d8 + 4);
    goto label_0x32fac4;

label_0x32fab4: ;
    goto label_0x32fac0;

label_0x32fabc: ;

label_0x32fac0: ;
    *(v9 + 0x120) = w10;

label_0x32fac4: ;
    *(v8 + 0x8e8) = d8;
    *(v8 + 0x8f0) = 1;
    *(v8 + 0x8d8) = -1;

label_0x32fad8: ;
    return v0;
}

// [0x32fae0..0x32fc20] // Refs: NSHashTable, NSMutableArray
DYVal hook_or_fn_0x32fae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = [(id)arg0 rootViewController];
    if (!r1) goto label_0x32fc10;
    r2 = [(id)arg0 rootViewController];
    r3 = [NSMutableArray arrayWithObject:r2];
    r4 = [NSMutableArray new];
    r5 = [NSHashTable hashTableWithOptions:512];
    r6 = [(id)r3 count];
    if (!r6) goto label_0x32fbf4;
    r7 = [(id)r4 count];
    if (r7 hi 0x7f) goto label_0x32fbf4;
    r8 = [(id)r3 lastObject];
    r9 = [(id)r3 removeLastObject];
    r10 = [(id)r5 containsObject:r8];
    if ((r10 & 1)) goto label_0x32fbec;
    r11 = [(id)r5 addObject:r8];
    r12 = [(id)r4 addObject:r8];
    r13 = [(id)r8 childViewControllers];
    r14 = [(id)r3 addObjectsFromArray:r13];
    r15 = [(id)r8 presentedViewController];
    if (!r15) goto label_0x32fbec;
    r16 = [(id)r8 presentedViewController];
    r17 = [(id)r3 addObject:r16];
    goto label_0x32fb60;
    r18 = [(id)r3 count];
    return ((r18 == 0) ? r4 : NSArray0__struct);

label_0x32fb60: ;
label_0x32fbec: ;
label_0x32fbf4: ;
label_0x32fc10: ;
    return (DYVal)DYVal();
}

// [0x32fc20..0x32fcbc] // Refs: NSNumber
DYVal hook_or_fn_0x32fc20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x336af8(arg0, @"info", arg2, arg3);
    r2 = hook_or_fn_0x336af8(r1, @"remainTime", arg2, arg3);
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x32fc74;
    r5 = [(id)r2 doubleValue];
    goto label_0x32fc78;

label_0x32fc78: ;
    return r2;

label_0x32fc74: ;
    return (DYVal)DYVal();
}

// [0x32fcbc..0x32fd70]
DYVal hook_or_fn_0x32fcbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = hook_or_fn_0x190cc4(@"redEnvelope.notifyResult", v30, arg2, arg3);
    if (!r1) goto label_0x32fd38;
    r2 = [(id)*(arg0 + 0x30) visitGeneration];
    if (r2 != arg0[0x38]) goto label_0x32fd40;
    r3 = [(id)*(arg0 + 0x30) canDiscover];
    if (!r3) goto label_0x32fd48;
    r4 = [(id)*(arg0 + 0x30) room];
    r5 = [(id)r4 isEqual:arg0[0x20]];
    if (!r5) goto label_0x32fd50;
    r6 = [(id)*(arg0 + 0x30) account];
    r7 = [(id)r6 isEqual:arg0[0x28]];
    goto label_0x32fd54;

label_0x32fd38: ;
    goto label_0x32fd64;

label_0x32fd40: ;
    goto label_0x32fd60;

label_0x32fd48: ;
    goto label_0x32fd5c;

label_0x32fd50: ;

label_0x32fd64: ;
    return 0;

label_0x32fd54: ;
label_0x32fd5c: ;
label_0x32fd60: ;
    return (DYVal)DYVal();
}

// [0x32fd70..0x32fd74]
DYVal hook_or_fn_0x32fd70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] refresh];
}

// [0x32fd74..0x32fdb0] // Refs: NSThread
DYVal hook_or_fn_0x32fd74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x32fda0;
    return (arg0[0x10])(arg0, arg1, arg2, arg3);
    goto label_0x32fda4;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, arg0, arg2, arg3);

label_0x32fda4: ;
    return arg0;

label_0x32fda0: ;
    return (DYVal)DYVal();
}

// [0x32fdb0..0x32fe00]
DYVal hook_or_fn_0x32fdb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] setRetiringPanel:0];
    r2 = [arg0[0x20] ownedPanel];
    if (r2 == arg0[0x28]) goto label_0x32fdec;
    return r2;
    return [arg0[0x20] setOwnedPanel:0];

label_0x32fdec: ;
    return (DYVal)DYVal();
}

// [0x32fe00..0x32fee8]
DYVal hook_or_fn_0x32fe00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x336af8(arg0, @"room", arg2, arg3);
    r2 = hook_or_fn_0x2f7764(r1, @"room", arg2, arg3);
    if (!r2) goto label_0x32fe54;
    goto label_0x32fed0;
    r3 = hook_or_fn_0x336af8(r1, @"roomModel", arg2, arg3);
    r4 = hook_or_fn_0x2f7764(r3, @"roomModel", arg2, arg3);
    if (!r4) goto label_0x32fe8c;
    goto label_0x32fec8;
    r5 = hook_or_fn_0x336af8(arg0, @"store", arg2, arg3);
    r6 = hook_or_fn_0x336af8(r5, @"roomModel", arg2, arg3);
    r7 = hook_or_fn_0x2f7764(r6, @"roomModel", arg2, arg3);
    return r7;

label_0x32fe54: ;
label_0x32fe8c: ;
label_0x32fec8: ;
label_0x32fed0: ;
    return (DYVal)DYVal();
}

// [0x32fee8..0x330468]
DYVal hook_or_fn_0x32fee8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal v1, v2, v29;
    double d0 = 0.0;
    if (!*(arg0 + 0x48)) goto label_0x330154;
    r1 = [(id)*(arg0 + 0x48) actionGate];
    if (r1) goto label_0x330154;
    r2 = [(id)*(arg0 + 0x48) matches:arg0[0x20]];
    if (!r2) goto label_0x330154;
    r3 = [(id)*(arg0 + 0x48) panelFor:arg0[0x20]];
    if (r3 != arg0[0x28]) goto label_0x330150;
    r4 = [(id)*(arg0 + 0x48) leaseBoxAvailable:arg0[0x20]];
    if (!(r4 & 1)) goto label_0x330150;
    r5 = [arg0[0x20] box];
    r6 = [(id)*(arg0 + 0x48) authorizedBox:r5];
    if (!r6) goto label_0x330154;
    r7 = [arg0[0x20] box];
    r8 = [arg0[0x20] room];
    r9 = [(id)*(arg0 + 0x48) discoveredIDs];
    r10 = hook_or_fn_0x330728(arg0[0x30], r7, r8, r9);
    r11 = [(id)r10 identified];
    if (!r11) goto label_0x3301a0;
    r12 = [(id)r10 visible];
    if (!r12) goto label_0x3301a0;
    r13 = [(id)r10 scan];
    r14 = [(id)r13 complete];
    if (!(r14 & 1)) goto label_0x33019c;
    r15 = [(id)r10 scan];
    r16 = [(id)r15 failed];
    if ((r16 & 1)) goto label_0x330198;
    r17 = [(id)r10 state];
    r18 = [(id)r10 scan];
    r19 = [(id)r18 targets];
    r20 = [(id)r19 count];
    if (r20) goto label_0x33004c;
    if ((r17 - 2) < 3) goto label_0x330190;

label_0x33004c: ;
    r21 = [(id)r10 card];
    r22 = [arg0[0x38] card];
    if (r21 != r22) goto label_0x330188;
    r23 = [(id)r10 scan];
    r24 = [(id)r23 visiblePrice];
    r25 = [arg0[0x38] scan];
    r26 = [(id)r25 visiblePrice];
    if (r24 != r26) goto label_0x33017c;
    r27 = [(id)r10 scan];
    r28 = [(id)r27 targets];
    r29 = [(id)r28 count];
    if (r29 != 1) goto label_0x330174;
    r30 = [(id)r10 scan];
    r31 = [(id)r30 targets];
    r32 = [(id)r31 firstObject];
    r33 = [(id)r32 lynxUI];
    r34 = [arg0[0x40] lynxUI];
    if (r33 == r34) goto label_0x3301ac;
    goto label_0x330298;

label_0x330154: ;
    return 0;

label_0x330188: ;

label_0x3301a0: ;
    goto label_0x330158;

label_0x3301ac: ;
    r35 = [(id)r10 scan];
    r36 = [(id)r35 targets];
    r37 = [(id)r36 firstObject];
    r38 = [(id)r37 eventTarget];
    r39 = [0[0x40] eventTarget];
    if (r38 == r39) goto label_0x330214;
    goto label_0x330284;

label_0x330214: ;
    r40 = [(id)r10 scan];
    r41 = [(id)r40 targets];
    r42 = [(id)r41 firstObject];
    r43 = [(id)r42 view];
    r44 = [0[0x40] view];
    if (((r43 != r44) & 1)) goto label_0x3301a0;
    r45 = [(id)*(arg0 + 0x48) models];
    r46 = [0[0x20] box];
    r47 = [(id)r45 objectForKeyedSubscript:r46];
    r48 = hook_or_fn_0x336ba8(r47, @"rushCondition", r46);
    if (!r48) goto label_0x330380;
    r49 = [(id)r48 doubleValue];
    if (d0 == 0.0) goto label_0x330380;
    r50 = [(id)r10 scan];
    r51 = hook_or_fn_0x32f7e8(r50, @"rushCondition", r46);
    if (!r51) goto label_0x33035c;
    goto label_0x330380;

label_0x33035c: ;
    r52 = [(id)r10 scan];
    r53 = hook_or_fn_0x32f4b8(r52);
    if (!((v1 >> 8) & 1)) goto label_0x33045c;

label_0x330380: ;
    r54 = [(id)*(arg0 + 0x48) models];
    r55 = [0[0x20] box];
    r56 = [(id)r54 objectForKeyedSubscript:r55];
    r57 = hook_or_fn_0x33fcb4(r56, r55);
    r58 = [(id)r10 scan];
    r59 = hook_or_fn_0x32cad0(r57, v1, r58);
    if (!0[0x20]) goto label_0x33040c;
    r60 = [0[0x20] token];
    goto label_0x330414;

label_0x33040c: ;

label_0x330414: ;
    r61 = [(id)*(arg0 + 0x48) commitToken:(v29 - 0x70) proof:r59];
    if (!r61) goto label_0x33045c;
    if (!((v1 >> 8) & 1)) goto label_0x330448;
    r62 = [(id)r10 card];
    r63 = [0[0x20] setPaidCard:r62];

label_0x330448: ;
    r64 = DY_SDK_CALL(CACurrentMediaTime);
    r65 = [0[0x20] setSubmittedAt:v2];
    goto label_0x330460;

label_0x33045c: ;
    goto label_0x3301a4;

label_0x330150: ;
label_0x330158: ;
label_0x330174: ;
label_0x33017c: ;
label_0x330190: ;
label_0x330198: ;
label_0x33019c: ;
label_0x3301a4: ;
label_0x330284: ;
label_0x330298: ;
label_0x330460: ;
    return (DYVal)DYVal();
}

// [0x330468..0x330574]
DYVal hook_or_fn_0x330468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    if (!*(arg0 + 0x38)) goto label_0x330514;
    r1 = hook_or_fn_0x32c070(*(arg0 + 0x38), v30, arg2, arg3);
    if (!r1) goto label_0x330514;
    r2 = [(id)*(arg0 + 0x38) baseGate];
    if (r2) goto label_0x330514;
    r3 = [(id)*(arg0 + 0x38) visitGeneration];
    if (r3 != arg0[0x48]) goto label_0x330514;
    r4 = [(id)*(arg0 + 0x38) room];
    r5 = [(id)r4 isEqual:arg0[0x20]];
    if (!r5) goto label_0x330528;
    r6 = [(id)*(arg0 + 0x38) account];
    r7 = [(id)r6 isEqual:arg0[0x28]];
    if (!r7) goto label_0x330530;
    r8 = [(id)*(arg0 + 0x38) manager];
    if (r8 == *(arg0 + 0x40)) goto label_0x330538;
    goto label_0x330560;

label_0x330514: ;
    return 0;

label_0x330528: ;
    goto label_0x33056c;

label_0x330530: ;
    goto label_0x330568;

label_0x330538: ;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, *(0 + 0x40), 0x88be94);
    goto label_0x330518;

label_0x330518: ;
label_0x330560: ;
label_0x330568: ;
label_0x33056c: ;
    return (DYVal)DYVal();
}

// [0x330574..0x330728]
DYVal hook_or_fn_0x330574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    if (!*(arg0 + 0x38)) goto label_0x330698;
    r1 = [(id)*(arg0 + 0x38) hostActive];
    if (!r1) goto label_0x330698;
    r2 = [(id)*(arg0 + 0x38) appActive];
    if (!r2) goto label_0x330698;
    r3 = [(id)*(arg0 + 0x38) visitGeneration];
    if (r3 != arg0[0x48]) goto label_0x330698;
    r4 = [(id)*(arg0 + 0x38) host];
    r5 = hook_or_fn_0x32b7d8(r4, v30, arg2, arg3);
    if (!r5) goto label_0x3306ac;
    r6 = [(id)*(arg0 + 0x38) host];
    r7 = hook_or_fn_0x302d00(r6, arg0[0x20], arg2, arg3);
    if (!r7) goto label_0x3306b4;
    r8 = [(id)*(arg0 + 0x38) room];
    r9 = [(id)r8 isEqual:arg0[0x20]];
    if (!r9) goto label_0x3306bc;
    r10 = [(id)*(arg0 + 0x38) account];
    r11 = [(id)r10 isEqual:arg0[0x28]];
    if (!r11) goto label_0x3306c4;
    r12 = hook_or_fn_0x191df0(r11, arg0[0x20], arg0[0x28], arg3);
    r13 = hook_or_fn_0x32c638(r12, arg0[0x20], arg0[0x28], arg3);
    r14 = [arg0[0x28] isEqual:r13];
    if (!r14) goto label_0x3306cc;
    r15 = [(id)*(arg0 + 0x38) manager];
    if (r15 == *(arg0 + 0x40)) goto label_0x3306d4;
    goto label_0x330704;

label_0x330698: ;
    return 0;

label_0x3306ac: ;
    goto label_0x330720;

label_0x3306b4: ;
    goto label_0x33071c;

label_0x3306bc: ;
    goto label_0x330718;

label_0x3306c4: ;
    goto label_0x330714;

label_0x3306cc: ;
    goto label_0x33070c;

label_0x3306d4: ;
    r16 = DY_SDK_CALL(objc_getAssociatedObject, *(0 + 0x40), 0x88be94);
    goto label_0x33069c;

label_0x33069c: ;
label_0x330704: ;
label_0x33070c: ;
label_0x330714: ;
label_0x330718: ;
label_0x33071c: ;
label_0x330720: ;
    return (DYVal)DYVal();
}

// [0x330728..0x3312c0] // Refs: BDXLynxSwiperItem, BDXLynxSwiperView, DY778REModernPage, NSArray
DYVal hook_or_fn_0x330728(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x200, local_0x220, local_0x2a0, local_0x320, local_0xf0;
    DYVal stack_chk_guard, v10, v2, v29, v8, w1, w4;
    r1 = [DY778REModernPage new];
    r2 = [(id)r1 setCountdown:arg2];
    r3 = [(id)r1 setIssue:@"红包内容尚未加载，本次未自动参与"];
    r4 = hook_or_fn_0x3312c0(arg0, arg1, @"红包内容尚未加载，本次未自动参与", arg3);
    r5 = [(id)r4 count];
    if (!r5) goto label_0x331274;
    r6 = [(id)r4 countByEnumeratingWithState:&local_0x1b0 objects:(v29 - 0xe0) count:16];
    if (!r6) goto label_0x331234;

label_0x3307d8: ;

label_0x3307dc: ;
    if ((*v8) == (*r6)) goto label_0x3307ec;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x3307ec: ;
    r8 = hook_or_fn_0x3313dc(v8[0]);
    r9 = hook_or_fn_0x32eaa0(r8);
    if (!r9) goto label_0x331150;
    r10 = [(id)r9 count];
    r11 = [(id)r1 nodeCount];
    r12 = [(id)r1 setNodeCount:(r11 + r10)];
    r13 = [NSMutableArray new];
    r14 = [(id)r9 countByEnumeratingWithState:&local_0x170 objects:&local_0x320 count:16];
    if (!r14) goto label_0x3308c8;

label_0x330878: ;

label_0x33087c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x33088c;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x33088c: ;
    if (!DY_SDK_CALL(NSClassFromString, @"BDXLynxSwiperItem")) goto label_0x3308ac;
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"BDXLynxSwiperItem"));
    if (!(r16 & 1)) goto label_0x3308ac;
    r17 = [(id)r13 addObject:v8[0]];
    if ((0 + 1) < r14) goto label_0x33087c;
    r18 = [(id)r9 countByEnumeratingWithState:&local_0x170 objects:&local_0x320 count:16];
    if (r18) goto label_0x330878;
    r19 = [(id)r13 count];
    if (!r19) goto label_0x331170;
    r20 = [(id)r13 count];
    r21 = [(id)r1 cardCount];
    r22 = [(id)r1 setCardCount:(r21 + r20)];
    r23 = [(id)r13 countByEnumeratingWithState:&local_0x130 objects:&local_0x2a0 count:16];
    if (!r23) goto label_0x331140;

label_0x33091c: ;
    if ((*v8) == (*r23)) goto label_0x33093c;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x33093c: ;
    r25 = hook_or_fn_0x331a48(v8[v10], arg3);
    r26 = [(id)r25 count];
    if (r26 < 2) goto label_0x330978;
    r27 = [(id)r1 invalidCards];
    r28 = [(id)r1 setInvalidCards:(r27 + 1)];
    goto label_0x330c64;
    r29 = [(id)r25 count];
    if (r29 != 1) goto label_0x330990;
    r30 = [(id)r25 containsObject:arg1];
    if (!(r30 & 1)) goto label_0x330c54;

label_0x330990: ;
    r31 = hook_or_fn_0x32eaa0(v8[v10]);
    r32 = hook_or_fn_0x331bf0(r31, arg2);
    if (!r32) goto label_0x330c40;
    r33 = [(id)r32 mutableCopy];
    r34 = hook_or_fn_0x336af8(v8[v10], @"lynxProps");
    r35 = [NSDictionary class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r35);
    if ((r36 & 1)) goto label_0x330a00;
    r37 = hook_or_fn_0x336af8(v8[v10], @"idSelector");
    r38 = hook_or_fn_0x336af8(v8[v10], @"name");
    r39 = [NSDictionary0__struct objectForKeyedSubscript:@"item-key"];
    r40 = [NSDictionary0__struct objectForKeyedSubscript:@"itemKey"];
    r41 = [NSArray arrayWithObjects:&local_0x200 count:4];
    r42 = [(id)r41 countByEnumeratingWithState:&local_0xf0 objects:&local_0x220 count:16];
    if (!r42) goto label_0x330b2c;

label_0x330ad4: ;

label_0x330ad8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x330ae8;
    r43 = DY_SDK_CALL(objc_enumerationMutation, r41);

label_0x330ae8: ;
    r44 = hook_or_fn_0x33eec4(v8[0]);
    r45 = [(id)arg3 containsObject:((r44 == 0) ? @"" : r44)];
    if (!r45) goto label_0x330b10;
    r46 = [(id)r33 addObject:r44];
    if ((0 + 1) < r42) goto label_0x330ad8;
    r47 = [(id)r41 countByEnumeratingWithState:&local_0xf0 objects:&local_0x220 count:16];
    if (r47) goto label_0x330ad4;
    r48 = [(id)r33 count];
    if (r48) goto label_0x330b9c;
    if (!r19) goto label_0x330b5c;
    r49 = [(id)r13 count];
    if (r49 != 1) goto label_0x330b9c;

label_0x330b5c: ;
    r50 = hook_or_fn_0x331d2c(v8[0]);
    r51 = hook_or_fn_0x33f014(r50, arg2);
    if (!r51) goto label_0x330d6c;
    r52 = [(id)r33 mutableCopy];
    r53 = [(id)r52 unionSet:r51];
    r54 = [(id)r52 count];
    if (r54 != 1) goto label_0x330c00;
    r55 = [(id)r52 containsObject:arg1];
    if (!(r55 & 1)) goto label_0x330c00;
    r56 = [(id)r1 identified];
    if (!r56) goto label_0x330c80;
    r57 = [(id)r1 setIdentified:0];
    r58 = [(id)r1 setScan:0];
    r59 = [(id)r1 setIssue:@"红包卡片标识重复，本次未自动参与"];
    goto label_0x330c18;

label_0x330c00: ;
    r60 = [(id)r1 unmatchedCards];
    r61 = [(id)r1 setUnmatchedCards:(r60 + 1)];
    if (!7) goto label_0x330c68;
    if (7 != 7) goto label_0x331144;
    goto label_0x330c6c;
    r62 = [(id)r1 invalidCards];
    r63 = [(id)r1 setInvalidCards:(r62 + 1)];
    goto label_0x330c64;

label_0x330c54: ;
    r64 = [(id)r1 unmatchedCards];
    r65 = [(id)r1 setUnmatchedCards:(r64 + 1)];

label_0x330c68: ;

label_0x330c6c: ;
    if ((v10 + 1) < r23) goto label_0x330920;
    goto label_0x331128;
    r66 = [(id)r1 setIdentified:1];
    r67 = [(id)r1 setCard:v8[v10]];
    r68 = hook_or_fn_0x336af8(v8[v10], @"view", v8[v10]);
    r69 = hook_or_fn_0x32dfe8(r68, arg0, v8[v10]);
    r70 = [(id)r1 setVisible:r69];
    if (((r19 == 0) & 1)) goto label_0x330e18;
    r71 = hook_or_fn_0x336af8(v8[v10], @"parent", r69);

label_0x330cf0: ;
    if (!r71) goto label_0x330e10;
    if (!32) goto label_0x330e10;
    r72 = hook_or_fn_0x336af8(r71, @"view");
    r73 = DY_SDK_CALL(objc_opt_isKindOfClass, r72, DY_SDK_CALL(NSClassFromString, @"BDXLynxSwiperView"));
    if ((r73 & 1)) goto label_0x330d78;
    if (((r71 == r8) & 1)) goto label_0x330e10;
    r74 = hook_or_fn_0x336af8(r71, @"parent");
    goto label_0x330cf0;

label_0x330d6c: ;
    goto label_0x330c18;

label_0x330d78: ;
    r75 = hook_or_fn_0x336af8(r72, @"datas");
    r76 = [NSArray class];
    r77 = DY_SDK_CALL(objc_opt_isKindOfClass, r75, r76);
    if (!(r77 & 1)) goto label_0x330e08;
    r78 = [(id)r75 count];
    if (r78 hi 0x100) goto label_0x330e08;
    r79 = [(id)r75 indexOfObjectIdenticalTo:r71];
    if (r79 != 9223372036854775807) goto label_0x330df0;
    r80 = hook_or_fn_0x336af8(r71, @"view", r71);
    r81 = [(id)r75 indexOfObjectIdenticalTo:r80];
    if (r81 == 9223372036854775807) goto label_0x330e08;

label_0x330df0: ;
    r82 = [(id)r1 setSwiper:r72];
    r83 = [(id)r1 setIndex:r81];

label_0x330e18: ;
    r84 = [(id)r1 visible];
    if (!r84) goto label_0x330f4c;
    r85 = hook_or_fn_0x3314bc(r31, arg0, r1, w4);
    r86 = [(id)r1 setScan:r85];
    r87 = [(id)r1 scan];
    r88 = hook_or_fn_0x331d2c(v8[0], arg0, r85, w4);
    r89 = hook_or_fn_0x33eec4(arg1, arg0, r85, w4);
    if (!r89) goto label_0x330f90;
    r90 = hook_or_fn_0x33eec4(arg2, arg0, r85, w4);
    if (((r90 == 0) & 1)) goto label_0x330f90;
    r91 = hook_or_fn_0x33f014(r88, arg2, r85, w4);
    r92 = [(id)r91 containsObject:arg1];
    if (!(r92 & 1)) goto label_0x330f60;
    r93 = [NSMutableArray array];
    r94 = hook_or_fn_0x340be8(r88, arg2, arg1, r93);
    if (!0x800) goto label_0x330f68;
    r95 = [(id)r93 count];
    if (!r95) goto label_0x330f68;
    r96 = [(id)r93 componentsJoinedByString:@"；"];
    goto label_0x330f6c;

label_0x330f4c: ;
    r97 = [(id)r1 setIssue:@"未能切换到对应红包卡片，本次未自动参与"];
    goto label_0x33111c;

label_0x330f60: ;
    goto label_0x330f70;

label_0x330f68: ;
    goto label_0x330f94;
    goto label_0x330f80;
    goto label_0x330f80;

label_0x330f80: ;
    if (w1 != 1) goto label_0x3312bc;
    r98 = DY_SDK_CALL(objc_begin_catch);
    r99 = DY_SDK_CALL(objc_end_catch, r98);

label_0x330f90: ;
    r100 = hook_or_fn_0x32f080(r87, 0);
    r101 = [(id)r1 scan];
    r102 = [(id)r101 complete];
    if (!r102) goto label_0x33101c;
    r103 = [(id)r1 scan];
    r104 = [(id)r103 targets];
    r105 = [(id)r104 count];
    if (r105 ls 1) goto label_0x331030;
    goto label_0x3310e4;
    goto label_0x3310e4;

label_0x331030: ;
    r106 = [(id)r1 scan];
    r107 = [(id)r106 labelCount];
    if (!r107) goto label_0x331088;
    r108 = [(id)r1 scan];
    r109 = [(id)r108 targets];
    r110 = [(id)r109 count];
    if (!r110) goto label_0x3310d0;

label_0x331088: ;
    r111 = [(id)r1 scan];
    r112 = [(id)r111 targets];
    r113 = [(id)r112 count];
    goto label_0x3310e4;

label_0x3310d0: ;

label_0x3310e4: ;
    r114 = [(id)r1 setIssue:v2];
    if (!0) goto label_0x3310f8;

label_0x3310f8: ;
    if (!1) goto label_0x331104;

label_0x331104: ;
    if (!1) goto label_0x33110c;

label_0x33110c: ;
    if (!r102) goto label_0x331118;
    goto label_0x330c18;

label_0x331128: ;
    r115 = [(id)r13 countByEnumeratingWithState:&local_0x130 objects:&local_0x2a0 count:16];
    if (r115) goto label_0x33091c;

label_0x331140: ;
    goto label_0x3311dc;

label_0x331150: ;
    r116 = [(id)r1 setIssue:@"红包页面结构未就绪，本次未自动参与"];
    goto label_0x3311e0;

label_0x331170: ;
    r117 = [DY778REModernPage new];
    r118 = hook_or_fn_0x3314bc(r9, arg0, r117, 0);
    r119 = [(id)r117 setScan:r118];
    r120 = [(id)r117 state];
    if (r120 == 5) goto label_0x3311d0;
    r121 = [(id)r117 scan];
    r122 = [(id)r121 failed];
    if (!r122) goto label_0x33120c;
    r123 = [(id)r117 setState:5];

label_0x3311e0: ;
    if (!0) goto label_0x331280;
    if ((0 + 1) < r6) goto label_0x3307dc;
    goto label_0x331220;

label_0x33120c: ;
    r124 = [(id)r13 addObject:r8];
    goto label_0x3308dc;
    r125 = [(id)r4 countByEnumeratingWithState:&local_0x1b0 objects:(v29 - 0xe0) count:16];
    if (r125) goto label_0x3307d8;
    r126 = [(id)r1 identified];
    if ((r126 & 1)) goto label_0x331264;
    r127 = [(id)r1 invalidCards];
    r128 = [(id)r1 setIssue:((r127 == 0) ? @"未能将页面卡片与当前红包关联，本次未自动参与" : @"红包卡片标识不完整或冲突，本次未自动参与")];

label_0x331264: ;
    goto label_0x331284;
    goto label_0x331288;

label_0x331284: ;
    if ((*stack_chk_guard) != v8) goto label_0x3312b8;
    return 0;

label_0x3312b8: ;

label_0x3312bc: ;
    r129 = __Unwind_Resume();

label_0x3308ac: ;
label_0x3308c8: ;
label_0x3308dc: ;
label_0x330920: ;
label_0x330978: ;
label_0x330a00: ;
label_0x330b10: ;
label_0x330b2c: ;
label_0x330b9c: ;
label_0x330c18: ;
label_0x330c40: ;
label_0x330c64: ;
label_0x330c80: ;
label_0x330e08: ;
label_0x330e10: ;
label_0x330f6c: ;
label_0x330f70: ;
label_0x330f94: ;
label_0x33101c: ;
label_0x331118: ;
label_0x33111c: ;
label_0x331144: ;
label_0x3311d0: ;
label_0x3311dc: ;
label_0x331220: ;
label_0x331234: ;
label_0x331274: ;
label_0x331280: ;
label_0x331288: ;
    return (DYVal)DYVal();
}

// [0x3312c0..0x3313dc] // Refs: LynxView, NSMutableArray
DYVal hook_or_fn_0x3312c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d0 = 0.0;
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x3313c8;
    r2 = [NSMutableArray arrayWithObject:arg0];
    r3 = [NSMutableArray new];
    r4 = [(id)r2 count];
    if (!r4) goto label_0x3313ac;
    if (!650) goto label_0x3313ac;
    r5 = [(id)r2 lastObject];
    r6 = [(id)r2 removeLastObject];
    r7 = [(id)r5 isHidden];
    if ((r7 & 1)) goto label_0x3313a0;
    r8 = [(id)r5 alpha];
    if (d0 > 0.05) goto label_0x3313a0;
    if (!DY_SDK_CALL(NSClassFromString, @"LynxView")) goto label_0x331384;
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, DY_SDK_CALL(NSClassFromString, @"LynxView"), arg0, arg3);
    if (!(r9 & 1)) goto label_0x331384;
    r10 = hook_or_fn_0x32dfe8(r5, arg0, arg0, arg3);
    if (!r10) goto label_0x3313a0;
    r11 = [(id)r3 addObject:r5];
    goto label_0x3313a0;

label_0x331384: ;
    r12 = [(id)r5 subviews];
    r13 = [(id)r2 addObjectsFromArray:r12];
    goto label_0x33132c;
    r14 = [(id)r2 count];
    goto label_0x3313cc;

label_0x3313c8: ;
    return 0;

label_0x33132c: ;
label_0x3313a0: ;
label_0x3313ac: ;
label_0x3313cc: ;
    return (DYVal)DYVal();
}

// [0x3313dc..0x3314bc]
DYVal hook_or_fn_0x3313dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x336af8(arg0, @"templateRender", arg2, arg3);
    r2 = hook_or_fn_0x336af8(r1, @"uiOwner", arg2, arg3);
    r3 = hook_or_fn_0x336af8(r2, @"rootUI", arg2, arg3);
    if (!r3) goto label_0x331454;
    goto label_0x3314a4;

label_0x331454: ;
    r4 = hook_or_fn_0x336af8(arg0, @"rendererContext");
    r5 = hook_or_fn_0x336af8(r4, @"uiContext");
    r6 = hook_or_fn_0x336af8(r5, @"rootUI");
    return r6;

label_0x3314a4: ;
    return (DYVal)DYVal();
}

// [0x3314bc..0x331a48] // Refs: DY778REScan, DY778RETarget, NSHashTable, NSMutableArray
DYVal hook_or_fn_0x3314bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal local_0x100, local_0x148, local_0x1c8, local_0x7f, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [DY778REScan new];
    r2 = [NSMutableArray new];
    r3 = [(id)r1 setTargets:r2];
    r4 = [(id)r1 setComplete:(arg0 != 0)];
    r5 = [NSHashTable hashTableWithOptions:512];
    r6 = [NSHashTable hashTableWithOptions:512];
    r7 = [(id)arg0 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xe8) count:16];
    if (!r7) goto label_0x3315b4;

label_0x331578: ;

label_0x33157c: ;
    if ((*&local_0x100[0x10]) == (*&local_0x100[0x10])) goto label_0x33158c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x33158c: ;
    r9 = [(id)r6 addObject:&local_0x100[0x8][0]];
    if ((0 + 1) < r7) goto label_0x33157c;
    r10 = [(id)arg0 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xe8) count:16];
    if (r10) goto label_0x331578;
    r11 = [NSMutableArray new];
    r12 = [NSMutableArray new];
    r13 = [(id)arg0 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c8 count:16];
    if (!r13) goto label_0x33164c;

label_0x3315e4: ;
    if ((*v8) == (*&local_0x100[0x8])) goto label_0x3315f4;
    r14 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x3315f4: ;
    r15 = hook_or_fn_0x331dc8(v8[0], arg1);
    if (!r15) goto label_0x331634;
    r16 = hook_or_fn_0x33f8b0(v8[0], arg1);
    r17 = [(id)r16 length];
    if (!r17) goto label_0x331630;
    r18 = [(id)r12 addObject:r16];
    if ((0 + 1) < r13) goto label_0x3315e8;
    r19 = [(id)arg0 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c8 count:16];
    if (r19) goto label_0x3315e4;
    r20 = [(id)r12 componentsJoinedByString:@""];
    r21 = [(id)r20 containsString:@"送人气票可抢红包"];
    if (!(r21 & 1)) goto label_0x33168c;
    goto label_0x33169c;

label_0x33168c: ;
    r22 = [(id)r20 containsString:@"可抢红包送人气票"];
    r23 = [(id)arg0 countByEnumeratingWithState:&local_0x80 objects:&local_0x148 count:16];
    if (!r23) goto label_0x331964;

label_0x3316cc: ;

label_0x3316d0: ;
    if ((*v8) == (*v8)) goto label_0x3316e0;
    r24 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x3316e0: ;
    r25 = hook_or_fn_0x331dc8(v8[0], arg1);
    if (!r25) goto label_0x331940;
    r26 = hook_or_fn_0x33f8b0(v8[0], arg1);
    r27 = [(id)r26 length];
    if (!r27) goto label_0x33171c;
    r28 = [(id)r11 addObject:r26];

label_0x33171c: ;
    if (!r22) goto label_0x331768;
    r29 = [(id)r26 isEqual:@"送人气票"];
    if ((r29 & 1)) goto label_0x331754;
    r30 = [(id)r26 isEqual:@"可抢红包"];
    if (!r30) goto label_0x33176c;

label_0x331754: ;
    goto label_0x331770;

label_0x331768: ;

label_0x33176c: ;

label_0x331770: ;
    r31 = hook_or_fn_0x32e904(r1, @"送人气票可抢红包");
    r32 = hook_or_fn_0x336af8(v8[0], @"lynxProps");
    r33 = hook_or_fn_0x33705c(r32, @"lynxProps");
    r34 = hook_or_fn_0x32f080(r1, r33);
    r35 = hook_or_fn_0x336af8(v8[0], @"dataset");
    r36 = hook_or_fn_0x33705c(r35, @"dataset");
    r37 = hook_or_fn_0x32f080(r1, r36);
    r38 = [@"送人气票可抢红包" UTF8String];
    r39 = hook_or_fn_0x32e9f8(r38, r36);
    if (!r39) goto label_0x33193c;
    r40 = [(id)r1 labelCount];
    r41 = [(id)r1 setLabelCount:(r40 + 1)];
    if (!v8[0]) goto label_0x331934;

label_0x331830: ;
    if (0 hi 7) goto label_0x331934;
    r42 = [(id)r6 containsObject:v8[0]];
    if (!r42) goto label_0x331934;
    r43 = hook_or_fn_0x32e434(v8[0], v8[0]);
    r44 = [(id)r43 length];
    if (r44) goto label_0x331884;
    r45 = hook_or_fn_0x336af8(v8[0], @"parent", v8[0]);
    if (!r45) goto label_0x331934;
    goto label_0x331830;

label_0x331884: ;
    r46 = hook_or_fn_0x336af8(r45, @"view");
    r47 = hook_or_fn_0x32dfe8(r46, arg0);
    if (!r47) goto label_0x33192c;
    r48 = hook_or_fn_0x32e2a0(r45, arg0);
    if (!r48) goto label_0x33192c;
    r49 = [(id)r5 containsObject:r45];
    if ((r49 & 1)) goto label_0x33192c;
    r50 = [(id)r5 addObject:r45];
    r51 = [DY778RETarget new];
    r52 = [(id)r51 setView:r46];
    r53 = [(id)r51 setLynxUI:r45];
    r54 = [(id)r51 setEventName:r43];
    r55 = [(id)r1 targets];
    r56 = [(id)r55 addObject:r51];
    r57 = [(id)r1 proof];
    r58 = [(id)r1 setProof:r51];
    if ((0 + 1) < r23) goto label_0x3316d0;
    r59 = [(id)arg0 countByEnumeratingWithState:&local_0x80 objects:&local_0x148 count:16];
    if (r59) goto label_0x3316cc;
    if (!arg3) goto label_0x331984;
    r60 = hook_or_fn_0x32ebc4(r1, arg0, arg0, &local_0x148);
    goto label_0x3319a8;

label_0x331984: ;
    r61 = [(id)r1 targets];
    r62 = [(id)r61 count];
    r63 = [(id)r1 setRawTargets:r62];

label_0x3319a8: ;
    r64 = [(id)r11 componentsJoinedByString:@""];
    if (!arg2) goto label_0x331a00;
    r65 = hook_or_fn_0x3407c4(r64, @"");
    r66 = [(id)arg2 setState:r65];
    r67 = hook_or_fn_0x3409e8(r64, &local_0x7f, r65);
    r68 = [(id)arg2 setCountdown:r65];
    r69 = [(id)arg2 setWaitsForClaim:r65];

label_0x331a00: ;
    r70 = hook_or_fn_0x32ef90(r1);
    if ((*stack_chk_guard) != v8) goto label_0x331a44;
    return r1;

label_0x331a44: ;

label_0x3315b4: ;
label_0x3315e8: ;
label_0x331630: ;
label_0x331634: ;
label_0x33164c: ;
label_0x33169c: ;
label_0x33192c: ;
label_0x331934: ;
label_0x33193c: ;
label_0x331940: ;
label_0x331964: ;
    return (DYVal)DYVal();
}

// [0x331a48..0x331bf0] // Refs: NSArray, NSDictionary, NSMutableSet
DYVal hook_or_fn_0x331a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48, local_0x68;
    DYVal stack_chk_guard, v30, v8;
    r1 = [NSMutableSet new];
    r2 = hook_or_fn_0x336af8(arg0, @"lynxProps", v30, arg3);
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, v30, arg3);
    if ((r4 & 1)) goto label_0x331a9c;
    r5 = hook_or_fn_0x336af8(arg0, @"idSelector", v30, arg3);
    r6 = hook_or_fn_0x336af8(arg0, @"name", v30, arg3);
    r7 = [NSDictionary0__struct objectForKey:@"item-key"];
    r8 = [NSDictionary0__struct objectForKey:@"itemKey"];
    r9 = [NSArray arrayWithObjects:&local_0x48 count:4];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (!r10) goto label_0x331bc8;

label_0x331b74: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x331b84;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x33eec4((*v8)[0]);
    if (!r12) goto label_0x331bac;
    r13 = [(id)arg1 containsObject:r12];
    if (!r13) goto label_0x331bac;
    r14 = [(id)r1 addObject:r12];
    if ((0 + 1) < r10) goto label_0x331b78;
    r15 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (r15) goto label_0x331b74;
    if ((*stack_chk_guard) != (*v8)) goto label_0x331bec;
    return r1;

label_0x331bec: ;

label_0x331a9c: ;
label_0x331b78: ;
label_0x331b84: ;
label_0x331bac: ;
label_0x331bc8: ;
    return (DYVal)DYVal();
}

// [0x331bf0..0x331d2c] // Refs: NSArray, NSMutableSet
DYVal hook_or_fn_0x331bf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40, local_0x50;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x331d08;
    r1 = [NSMutableSet new];
    r2 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (!r2) goto label_0x331ce4;

label_0x331c30: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x331c40;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x331c40: ;
    r4 = hook_or_fn_0x336af8(v8[0], @"dataset");
    r5 = hook_or_fn_0x336af8(v8[0], @"lynxProps");
    r6 = [NSArray arrayWithObjects:&local_0x40 count:2];
    r7 = hook_or_fn_0x33f01c(r6, arg1, 0, 2);
    if (!r7) goto label_0x331cf4;
    r8 = [(id)r1 unionSet:r7];
    if ((0 + 1) < r2) goto label_0x331c34;
    r9 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (r9) goto label_0x331c30;
    goto label_0x331d00;
    goto label_0x331d0c;

label_0x331d08: ;
    if ((*stack_chk_guard) != v8) goto label_0x331d28;
    return 0;

label_0x331d28: ;

label_0x331c34: ;
label_0x331ce4: ;
label_0x331cf4: ;
label_0x331d00: ;
label_0x331d0c: ;
    return (DYVal)DYVal();
}

// [0x331d2c..0x331dc8] // Refs: NSDictionary
DYVal hook_or_fn_0x331d2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x336af8(arg0, @"getCurrentData", arg2, arg3);
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x331d80;
    r4 = [(id)r1 count];
    if (!r4) goto label_0x331d80;
    goto label_0x331db4;

label_0x331d80: ;
    r5 = hook_or_fn_0x336af8(arg0, @"getTemplateData");
    r6 = hook_or_fn_0x336af8(r5, @"dictionary");
    return r6;

label_0x331db4: ;
    return (DYVal)DYVal();
}

// [0x331dc8..0x331e80] // Refs: UIView
DYVal hook_or_fn_0x331dc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;

label_0x331dfc: ;
    if (!arg0) goto label_0x331e6c;
    if (0 hi 11) goto label_0x331e6c;
    r1 = hook_or_fn_0x336af8(arg0, @"view");
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x331e54;
    r4 = hook_or_fn_0x336af8(arg0, @"parent");
    goto label_0x331dfc;
    r5 = hook_or_fn_0x32dfe8(r4, arg1);
    return ((r5 != 0) ? r4 : 0);

label_0x331e54: ;
label_0x331e6c: ;
    return (DYVal)DYVal();
}

// [0x331e80..0x331ee0]
DYVal hook_or_fn_0x331e80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] matches:arg0[0x28]];
    if (!r1) goto label_0x331ed0;
    r2 = [arg0[0x20] actionGate];
    if (r2) goto label_0x331ed0;
    r3 = [arg0[0x28] confirmedTicket];
    if ((r3 & 1)) goto label_0x331ed0;
    r4 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", arg1, arg0[0x28], arg3);
    if (!r4) goto label_0x331ed0;
    r5 = [arg0[0x28] setConfirmedTicket:1];
    goto label_0x331ed4;

label_0x331ed0: ;

label_0x331ed4: ;
    return 0;
}

// [0x331ee0..0x331f14]
DYVal hook_or_fn_0x331ee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) setCheckingTicket:0];
    if (!arg1) goto label_0x331f08;
    r2 = [(id)*(arg0 + 0x20) setConfirmedTicket:1];

label_0x331f08: ;
    return *(arg0 + 0x20);
}

// [0x331f14..0x3320c4] // Refs: BDXLynxSwiperItem, NSMutableSet
DYVal hook_or_fn_0x331f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = [NSMutableSet new];
    r2 = hook_or_fn_0x3312c0(arg0, arg1, v30, arg3);
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x332068;

label_0x331f74: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x331f84;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x331f84: ;
    r5 = hook_or_fn_0x3313dc(v8[0]);
    r6 = hook_or_fn_0x32eaa0(r5);
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r7) goto label_0x33203c;

label_0x331fc8: ;
    if ((*v8) == (*v8)) goto label_0x331fd8;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"BDXLynxSwiperItem"));
    if (!(r9 & 1)) goto label_0x332024;
    r10 = hook_or_fn_0x331dc8((*v8)[0], arg0);
    if (!r10) goto label_0x332024;
    r11 = hook_or_fn_0x331a48((*v8)[0], arg1);
    r12 = [(id)r11 count];
    if (r12 != 1) goto label_0x332090;
    r13 = [(id)r1 unionSet:r11];
    if ((0 + 1) < r7) goto label_0x331fcc;
    r14 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r14) goto label_0x331fc8;
    if ((r6 + 1) < (*v8)) goto label_0x331f78;
    r15 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r15) goto label_0x331f74;
    r16 = [(id)r1 count];
    if (r16 != 1) goto label_0x33209c;
    r17 = [(id)r1 anyObject];
    goto label_0x3320a0;

label_0x33209c: ;
    if ((*stack_chk_guard) != v8) goto label_0x3320c0;
    return 0;

label_0x3320c0: ;

label_0x331f78: ;
label_0x331fcc: ;
label_0x331fd8: ;
label_0x332024: ;
label_0x33203c: ;
label_0x332068: ;
label_0x332090: ;
label_0x3320a0: ;
    return (DYVal)DYVal();
}

// [0x3320c4..0x332188]
DYVal hook_or_fn_0x3320c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [(id)arg0 swiper];
    r2 = hook_or_fn_0x336af8(r1, @"pagerView", arg2, arg3);
    r3 = hook_or_fn_0x336ba8(r2, @"tracking", arg2, arg3);
    r4 = [(id)r3 boolValue];
    if (!(r4 & 1)) goto label_0x332128;
    goto label_0x332174;

label_0x332128: ;
    r5 = hook_or_fn_0x336ba8(r2, @"dragging");
    r6 = [(id)r5 boolValue];
    if (!(r6 & 1)) goto label_0x332150;
    goto label_0x332170;

label_0x332150: ;
    r7 = hook_or_fn_0x336ba8(r2, @"decelerating");
    r8 = [(id)r7 boolValue];
    return r8;

label_0x332170: ;
label_0x332174: ;
    return (DYVal)DYVal();
}

// [0x332188..0x332568]
DYVal hook_or_fn_0x332188(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x50;
    DYVal v1;
    double d0 = 0.0;
    if (!*(arg0 + 0x48)) goto label_0x33234c;
    r1 = [(id)*(arg0 + 0x48) officialController];
    if (r1 != *(arg0 + 0x50)) goto label_0x332344;
    r2 = [(id)*(arg0 + 0x48) officialVisible];
    if (!r2) goto label_0x332344;
    r3 = [(id)*(arg0 + 0x48) actionGate];
    if (r3) goto label_0x33234c;
    r4 = [(id)*(arg0 + 0x48) room];
    r5 = hook_or_fn_0x330728(r1, *(arg0 + 0x50), r4, arg0[0x30]);
    r6 = [(id)r5 identified];
    if (!r6) goto label_0x332384;
    r7 = [(id)r5 visible];
    if (!r7) goto label_0x332384;
    r8 = [(id)r5 scan];
    r9 = [(id)r8 complete];
    if (!(r9 & 1)) goto label_0x332380;
    r10 = [(id)r5 scan];
    r11 = [(id)r10 failed];
    if ((r11 & 1)) goto label_0x33237c;
    r12 = hook_or_fn_0x3320c4(r5, *(arg0 + 0x50), r4, arg0[0x30]);
    if ((r12 & 1)) goto label_0x33237c;
    r13 = [(id)r5 scan];
    r14 = [(id)r13 visiblePrice];
    r15 = [arg0[0x38] scan];
    r16 = [(id)r15 visiblePrice];
    if (r14 != r16) goto label_0x332374;
    r17 = [(id)r5 scan];
    r18 = [(id)r17 targets];
    r19 = [(id)r18 count];
    if (r19 != 1) goto label_0x33236c;
    r20 = [(id)r5 scan];
    r21 = [(id)r20 targets];
    r22 = [(id)r21 firstObject];
    r23 = [(id)r22 lynxUI];
    r24 = [arg0[0x40] lynxUI];
    if (r23 == r24) goto label_0x332390;
    goto label_0x332410;

label_0x33234c: ;
    return 0;

label_0x332384: ;
    goto label_0x332350;
    r25 = [(id)r5 scan];
    r26 = [(id)r25 targets];
    r27 = [(id)r26 firstObject];
    r28 = [(id)r27 eventTarget];
    r29 = [0[0x40] eventTarget];

label_0x332410: ;
    if (((r28 != r29) & 1)) goto label_0x332384;
    r30 = [(id)*(arg0 + 0x48) models];
    r31 = [(id)r30 objectForKeyedSubscript:0[0x28]];
    r32 = hook_or_fn_0x336ba8(r31, @"rushCondition", 0[0x28]);
    if (!r32) goto label_0x3324dc;
    r33 = [(id)r32 doubleValue];
    if (d0 == 0.0) goto label_0x3324dc;
    r34 = [(id)r5 scan];
    r35 = hook_or_fn_0x32f7e8(r34, @"rushCondition", 0[0x28]);
    if (!r35) goto label_0x3324b0;
    goto label_0x3324dc;

label_0x3324b0: ;
    r36 = [(id)r5 scan];
    r37 = hook_or_fn_0x32f4b8(r36);
    if (((v1 >> 8) & 1)) goto label_0x3324dc;
    goto label_0x332560;

label_0x3324dc: ;
    r38 = [(id)*(arg0 + 0x48) models];
    r39 = [(id)r38 objectForKeyedSubscript:0[0x28]];
    r40 = hook_or_fn_0x33fcb4(r39, 0[0x28]);
    r41 = [(id)r5 scan];
    r42 = hook_or_fn_0x32cad0(r40, v1, r41);
    r43 = [(id)*(arg0 + 0x48) commitToken:&local_0x50 proof:r42];
    goto label_0x332388;

label_0x332344: ;
label_0x332350: ;
label_0x33236c: ;
label_0x332374: ;
label_0x33237c: ;
label_0x332380: ;
label_0x332388: ;
label_0x332390: ;
label_0x332560: ;
    return (DYVal)DYVal();
}

// [0x332568..0x332a20] // Refs: NSMutableArray, NSSet, NSString, NSURL
DYVal hook_or_fn_0x332568(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x130, local_0x170, local_0x1f0, local_0x270, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v2, v29, v30, v8, v9;
    r1 = hook_or_fn_0x32c978(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x3312c0(r1, arg1, arg2, v30);
    r3 = hook_or_fn_0x341838(r1, arg1, arg2, v30);
    r4 = [(id)r2 count];
    if (r4) goto label_0x3325e4;
    if (r3) goto label_0x3325e4;
    goto label_0x3329d8;
    r5 = [NSMutableArray new];
    r6 = [(id)r3 URL];
    r7 = [(id)r6 absoluteString];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x332648;
    r9 = [(id)r3 URL];
    r10 = [(id)r9 absoluteString];
    r11 = [(id)r5 addObject:r10];

label_0x332648: ;
    r12 = hook_or_fn_0x336af8(arg0, @"originURL");
    r13 = [NSURL class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13);
    if (!(r14 & 1)) goto label_0x332694;
    r15 = [(id)r12 absoluteString];

label_0x332694: ;
    r16 = [NSString class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x3326a8;
    r18 = [(id)r5 addObject:r15];

label_0x3326a8: ;
    r19 = [(id)r2 countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xe0) count:16];
    if (!r19) goto label_0x3328c4;

label_0x3326dc: ;

label_0x3326e0: ;
    if ((*v8) == v9) goto label_0x3326f0;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x3326f0: ;
    r21 = [@[@"url", @"bdx_URL"] countByEnumeratingWithState:&local_0xf0 objects:&local_0x270 count:16];
    if (!r21) goto label_0x332798;

label_0x332718: ;

label_0x33271c: ;
    if ((*v8) == (*v8)) goto label_0x33272c;
    r22 = DY_SDK_CALL(objc_enumerationMutation, @[@"url", @"bdx_URL"]);

label_0x33272c: ;
    r23 = hook_or_fn_0x336af8(v8[0], v8[0]);
    r24 = [NSURL class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24);
    if (!(r25 & 1)) goto label_0x33276c;
    r26 = [(id)r23 absoluteString];
    r27 = [NSString class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r26, r27);
    if (!(r28 & 1)) goto label_0x33277c;
    r29 = [(id)r5 addObject:r26];
    if ((0 + 1) < r21) goto label_0x33271c;
    r30 = [@[@"url", @"bdx_URL"] countByEnumeratingWithState:&local_0xf0 objects:&local_0x270 count:16];
    if (r30) goto label_0x332718;

label_0x332798: ;
    r31 = hook_or_fn_0x331d2c(v8[0]);
    r32 = hook_or_fn_0x33f014(r31, arg1);
    if (!r32) goto label_0x3328b8;
    if (r26) goto label_0x3327e8;
    r33 = [NSSet set];

label_0x3327e8: ;
    r34 = [(id)r32 intersectsSet:v2];
    if (r26) goto label_0x3327fc;

label_0x3327fc: ;
    r35 = hook_or_fn_0x3313dc(v8[0]);
    r36 = hook_or_fn_0x32eaa0(r35);
    r37 = hook_or_fn_0x331bf0(r36, arg1);
    if (r26) goto label_0x33285c;
    r38 = [NSSet set];

label_0x33285c: ;
    r39 = [(id)r37 intersectsSet:v2];
    if (r26) goto label_0x332870;

label_0x332870: ;
    if ((0 + 1) < r19) goto label_0x3326e0;
    r40 = [(id)r2 countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xe0) count:16];
    if (r40) goto label_0x3326dc;
    goto label_0x3328c8;

label_0x3328b8: ;
    goto label_0x3329bc;

label_0x3328c4: ;
    r41 = [(id)r5 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1f0 count:16];
    if (!r41) goto label_0x332a08;

label_0x3328f4: ;
    if ((*v8) == (*v8)) goto label_0x332904;
    r42 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x332904: ;
    r43 = [v8[0] stringByRemovingPercentEncoding];
    r44 = [((r43 == 0) ? v8[0] : r43) lowercaseString];
    r45 = [@[@"luckybox", @"lucky_box", @"redenvelope", @"red_envelope", @"luckymoney"] countByEnumeratingWithState:&local_0x70 objects:&local_0x170 count:16];
    if (!r45) goto label_0x332984;

label_0x33294c: ;
    if ((*v8) == (*v8)) goto label_0x33295c;
    r46 = DY_SDK_CALL(objc_enumerationMutation, @[@"luckybox", @"lucky_box", @"redenvelope", @"red_envelope", @"luckymoney"]);

label_0x33295c: ;
    r47 = [(id)r44 containsString:v8[0]];
    if ((r47 & 1)) goto label_0x3329b0;
    if ((0 + 1) < r45) goto label_0x332950;
    r48 = [@[@"luckybox", @"lucky_box", @"redenvelope", @"red_envelope", @"luckymoney"] countByEnumeratingWithState:&local_0x70 objects:&local_0x170 count:16];
    if (r48) goto label_0x33294c;
    if ((0 + 1) < r41) goto label_0x3328f8;
    r49 = [(id)r5 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1f0 count:16];
    if (r49) goto label_0x3328f4;
    goto label_0x332a10;

label_0x3329b0: ;

label_0x3329bc: ;
    if ((*stack_chk_guard) != v8) goto label_0x332a1c;
    return arg0;

label_0x332a08: ;

label_0x332a10: ;
    goto label_0x3329cc;

label_0x332a1c: ;

label_0x3325e4: ;
label_0x33276c: ;
label_0x33277c: ;
label_0x3328c8: ;
label_0x3328f8: ;
label_0x332950: ;
label_0x332984: ;
label_0x3329cc: ;
label_0x3329d8: ;
    return (DYVal)DYVal();
}

// [0x332a20..0x332b00]
DYVal hook_or_fn_0x332a20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    if (!*(arg0 + 0x20)) goto label_0x332af0;
    if (!*(arg0 + 0x28)) goto label_0x332af0;
    r1 = [(id)*(arg0 + 0x20) lease];
    if (r1 == *(arg0 + 0x28)) goto label_0x332a6c;
    goto label_0x332af0;
    r2 = [(id)*(arg0 + 0x20) matches:*(arg0 + 0x28)];
    if (!r2) goto label_0x332af0;
    if (!arg1) goto label_0x332ab8;
    r3 = [(id)*(arg0 + 0x28) token];
    *(&local_0x8 + 0x157) = 1;
    r4 = hook_or_fn_0x19213c(@"红包运行 / 网页参与事件已投递", 1, *(arg0 + 0x28), arg3);
    r5 = [(id)*(arg0 + 0x20) notifySubmitted:*(arg0 + 0x28)];
    goto label_0x332af0;

label_0x332ab8: ;
    r6 = [(id)*(arg0 + 0x28) box];
    r7 = [(id)*(arg0 + 0x20) rememberRecord:r6 status:@"submitted" result:@{@"statusText": @"本次抢红包未确认，可查看官方红包"}];
    r8 = [(id)*(arg0 + 0x20) finish:15 retry:0];
    return *(arg0 + 0x20);

label_0x332a6c: ;
label_0x332af0: ;
    return (DYVal)DYVal();
}

// [0x332b00..0x332bc8]
DYVal hook_or_fn_0x332b00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [(id)*(arg0 + 0x20) setWebReadPending:0];
    if (!*(arg0 + 0x20)) goto label_0x332bac;
    if (!*(arg0 + 0x28)) goto label_0x332bac;
    r2 = [(id)*(arg0 + 0x28) lease];
    if (r2 != *(arg0 + 0x20)) goto label_0x332ba8;
    r3 = [(id)*(arg0 + 0x28) matches:*(arg0 + 0x20)];
    if (!(r3 & 1)) goto label_0x332ba8;
    r4 = [(id)*(arg0 + 0x20) quiet];
    r5 = [(id)arg1 webView];
    r6 = [(id)r4 ownsView:r5];
    if (!(r6 & 1)) goto label_0x332bac;
    r7 = [(id)*(arg0 + 0x20) setWebPage:arg1];
    r8 = DY_SDK_CALL(CACurrentMediaTime, r7, arg1, arg1, arg3);
    r9 = [(id)*(arg0 + 0x20) setWebPageAt:arg1];
    goto label_0x332bb4;

label_0x332bac: ;
    r10 = hook_or_fn_0x342848(arg1);
    return arg1;

label_0x332ba8: ;
label_0x332bb4: ;
    return (DYVal)DYVal();
}

// [0x332bc8..0x332ccc]
DYVal hook_or_fn_0x332bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    if ((arg0[0x48] & 1)) goto label_0x332c10;
    r1 = [(id)*(arg0 + 0x38) notifiedSkips];
    r2 = [(id)r1 containsObject:arg0[0x20]];
    if (!(r2 & 1)) goto label_0x332c10;
    goto label_0x332c94;
    r3 = hook_or_fn_0x190cc4(@"redEnvelope.notifyResult", v30, arg0[0x20], arg3);
    if (!r3) goto label_0x332c8c;
    r4 = [(id)*(0 + 0x38) visitGeneration];
    if (r4 != 0[0x40]) goto label_0x332c88;
    r5 = [(id)*(0 + 0x38) canDiscover];
    if (!r5) goto label_0x332ca8;
    r6 = [(id)*(0 + 0x38) room];
    r7 = [(id)r6 isEqual:0[0x28]];
    if (!r7) goto label_0x332cb0;
    r8 = [(id)*(0 + 0x38) account];
    r9 = [(id)r8 isEqual:0[0x30]];
    goto label_0x332cb4;

label_0x332c8c: ;
    if ((arg0[0x48] & 1)) goto label_0x332c9c;

label_0x332c9c: ;
    return 0;

label_0x332ca8: ;
    goto label_0x332cbc;

label_0x332cb0: ;
    if (!(arg0[0x48] & 1)) goto label_0x332c94;
    goto label_0x332c9c;

label_0x332c10: ;
label_0x332c88: ;
label_0x332c94: ;
label_0x332cb4: ;
label_0x332cbc: ;
    return (DYVal)DYVal();
}

// [0x332ccc..0x332d78]
DYVal hook_or_fn_0x332ccc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = [(id)*(arg0 + 0x30) visitGeneration];
    if (r1 != arg0[0x38]) goto label_0x332d48;
    r2 = hook_or_fn_0x190cc4(@"redEnvelope.notifyResult", v30, arg2, arg3);
    if (!r2) goto label_0x332d48;
    r3 = [(id)*(arg0 + 0x30) canDiscover];
    if (!r3) goto label_0x332d50;
    r4 = [(id)*(arg0 + 0x30) room];
    r5 = [(id)r4 isEqual:arg0[0x20]];
    if (!r5) goto label_0x332d58;
    r6 = [(id)*(arg0 + 0x30) account];
    r7 = [(id)r6 isEqual:arg0[0x28]];
    goto label_0x332d5c;

label_0x332d48: ;
    goto label_0x332d68;

label_0x332d50: ;
    goto label_0x332d64;

label_0x332d58: ;
    return 0;

label_0x332d5c: ;
label_0x332d64: ;
label_0x332d68: ;
    return (DYVal)DYVal();
}

// [0x332d78..0x332db8]
DYVal hook_or_fn_0x332d78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0, d1 = 0.0;
    if (d0 != 86400) goto label_0x332da8;
    return 0;

label_0x332da8: ;
    return (d1 == d0);
}

// [0x332db8..0x332e10]
DYVal hook_or_fn_0x332db8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x30)) goto label_0x332e04;
    if (!arg0[0x20]) goto label_0x332e04;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x30), 0x88be94, arg2, arg3);
    if (arg0[0x20] != r1) goto label_0x332e04;
    r2 = [arg0[0x28] nativeBoxChanged:*(arg0 + 0x30)];

label_0x332e04: ;
    return *(arg0 + 0x30);
}

// [0x332e10..0x332e38]
DYVal hook_or_fn_0x332e10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] entranceRemoved:*(arg0 + 0x28)];
    return *(arg0 + 0x28);
}

// [0x332e38..0x332f3c]
DYVal hook_or_fn_0x332e38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x332ea0;
    r1 = [(id)*(arg0 + 0x20) callingOpen];
    if ((r1 & 1)) goto label_0x332ea0;
    r2 = [(id)*(arg0 + 0x20) entranceTouchObserver];
    r3 = [(id)r2 view];
    if (r3 == *(arg0 + 0x28)) goto label_0x332eac;

label_0x332ea0: ;
    return *(arg0 + 0x20);

label_0x332eac: ;
    r4 = [(id)*(arg0 + 0x20) nativeEntranceAttached];
    if (!r4) goto label_0x332ea0;
    r5 = [(id)*(arg0 + 0x20) modernSource];
    if (!(r5 & 1)) goto label_0x332ee0;
    r6 = [(id)*(arg0 + 0x20) manager];
    goto label_0x332ef0;

label_0x332ee0: ;
    r7 = [(id)*(arg0 + 0x20) fragment];

label_0x332ef0: ;
    r8 = hook_or_fn_0x336af8(@"smallRedEnvelopeView");
    if (r8 != *(arg0 + 0x28)) goto label_0x332e9c;
    r9 = [(id)*(arg0 + 0x20) modernSource];
    if (!r9) goto label_0x332f30;
    r10 = [(id)*(arg0 + 0x20) modernOpenedManually:v0];
    goto label_0x332e9c;
    r11 = [(id)*(arg0 + 0x20) manualOpen:v0];
    goto label_0x332e9c;

label_0x332e9c: ;
label_0x332f30: ;
    return (DYVal)DYVal();
}

// [0x332f3c..0x332f48]
DYVal hook_or_fn_0x332f3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 unregisterFragment:arg2];
}

// [0x332f48..0x332f80]
DYVal hook_or_fn_0x332f48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x28)) goto label_0x332f78;
    r1 = [arg0[0x20] registerFragment:*(arg0 + 0x28)];
    return *(arg0 + 0x28);

label_0x332f78: ;
    return v0;
}

// [0x332f80..0x333034]
DYVal hook_or_fn_0x332f80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v30;
    r1 = hook_or_fn_0x336d54(arg1, arg1, v30, arg3);
    r2 = hook_or_fn_0x32fd74(&local_0x0, (arg0 + 0x40), v30, arg3);
    return arg1;
    r3 = __Unwind_Resume(arg1, (arg0 + 0x40), v30, arg3);
    return (DYVal)DYVal();
}

// [0x333034..0x3330c4]
DYVal hook_or_fn_0x333034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = hook_or_fn_0x32fd74(&local_0x8, (arg0 + 0x40), arg2, arg3);
    return arg1;
    r2 = __Unwind_Resume(arg1, (arg0 + 0x40), arg2, arg3);
    return (DYVal)DYVal();
}

// [0x3330c4..0x333154]
DYVal hook_or_fn_0x3330c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = hook_or_fn_0x32fd74(&local_0x8, (arg0 + 0x40), arg2, arg3);
    return (&local_0x8 + 0x40);
    r2 = __Unwind_Resume((&local_0x8 + 0x40), (arg0 + 0x40), arg2, arg3);
    return (DYVal)DYVal();
}

// [0x333154..0x33318c]
DYVal hook_or_fn_0x333154(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"dispose", arg1, arg2, arg3);
    if (!arg0) goto label_0x333180;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x333180;
    r3 = objc_msgSend(arg0, r1, arg2);

label_0x333180: ;
    return arg0;
}

// [0x33318c..0x3331b8]
DYVal hook_or_fn_0x33318c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v4, v5;
    r1 = [(id)*(arg0 + 0x40) acceptsListToken:arg2 session:arg3 room:v4 account:v5];
    if (!r1) goto label_0x3331ac;
    r2 = [(id)*(arg0 + 0x40) finishList:arg0[0x20] failed:1];

label_0x3331ac: ;
    return *(arg0 + 0x40);
}

// [0x3331b8..0x3331e4]
DYVal hook_or_fn_0x3331b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v4, v5;
    r1 = [(id)*(arg0 + 0x40) acceptsListToken:arg2 session:arg3 room:v4 account:v5];
    if (!r1) goto label_0x3331d8;
    r2 = [(id)*(arg0 + 0x40) finishList:arg0[0x20] failed:1];

label_0x3331d8: ;
    return *(arg0 + 0x40);
}

// [0x3331e4..0x333234]
DYVal hook_or_fn_0x3331e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v4, v5;
    r1 = [(id)*(arg0 + 0x48) acceptsListToken:arg2 session:arg3 room:v4 account:v5];
    if (!r1) goto label_0x333228;
    if (!arg0[0x40]) goto label_0x333218;
    r2 = DY_SDK_CALL(CACurrentMediaTime, r1, arg1, arg2, arg3);
    r3 = [(id)*(arg0 + 0x48) acceptDiscovery:arg0[0x40] now:0 sampledAt:v4];

label_0x333218: ;
    r4 = [(id)*(arg0 + 0x48) finishList:arg0[0x20] failed:(arg0[0x40] == 0)];

label_0x333228: ;
    return *(arg0 + 0x48);
}

// [0x333234..0x3333e8] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x333234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x30, local_0x8;
    DYVal stack_chk_guard;
    double d0 = 0.0;
    if (!*(arg0 + 0x48)) goto label_0x3333d0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x48), 0x88be94, arg2, arg3);
    if (arg0[0x20] != r1) goto label_0x3333cc;
    r2 = hook_or_fn_0x336af8(*(arg0 + 0x48), @"roomModel", arg2, arg3);
    r3 = hook_or_fn_0x2f7764(r2, @"roomModel", arg2, arg3);
    r4 = [arg0[0x28] isEqual:r3];
    if (!r4) goto label_0x3333c4;
    r5 = hook_or_fn_0x191df0(r4, @"roomModel", r3, arg3);
    r6 = [arg0[0x30] isEqual:r5];
    if (!r6) goto label_0x3333c0;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x48), 0x88be90, r5, arg3);
    r8 = [arg0[0x30] isEqual:r7];
    if (!r8) goto label_0x3333d0;
    r9 = [NSNumber numberWithLongLong:arg0[0x50]];
    r10 = DY_SDK_CALL(CACurrentMediaTime, r9, 0x88be90, arg0[0x50], arg3);
    r11 = [NSNumber numberWithDouble:d0];
    r12 = [NSDictionary dictionaryWithObjects:&local_0x30 forKeys:&local_0x8 count:5];
    r13 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x48), 0x88be95, r12, 1);
    r14 = hook_or_fn_0x19213c(@"红包运行 / 新版预加载列表", 1, r12, 1);
    r15 = [arg0[0x40] queueRefresh];
    goto label_0x3333d0;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3333e4;
    return *(arg0 + 0x48);

label_0x3333e4: ;

label_0x3333c0: ;
label_0x3333c4: ;
label_0x3333cc: ;
label_0x3333d0: ;
    return (DYVal)DYVal();
}

// [0x3333e8..0x333418]
DYVal hook_or_fn_0x3333e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] registerManager:*(arg0 + 0x28) reset:arg0[0x30]];
    return *(arg0 + 0x28);
}

// [0x333418..0x333594] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x333418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x28, local_0x8;
    DYVal stack_chk_guard;
    double d0 = 0.0;
    if (!*(arg0 + 0x48)) goto label_0x33357c;
    if (!arg0[0x20]) goto label_0x33357c;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x48), 0x88be8e, arg2, arg3);
    if (arg0[0x20] != r1) goto label_0x333578;
    r2 = hook_or_fn_0x336af8(*(arg0 + 0x48), @"roomModel", arg2, arg3);
    r3 = hook_or_fn_0x2f7764(r2, @"roomModel", arg2, arg3);
    r4 = [arg0[0x28] isEqual:r3];
    if (!r4) goto label_0x333570;
    r5 = hook_or_fn_0x191df0(r4, @"roomModel", r3, arg3);
    r6 = [arg0[0x30] isEqual:r5];
    if (!r6) goto label_0x33356c;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x48), 0x88be90, r5, arg3);
    r8 = [arg0[0x30] isEqual:r7];
    if (!r8) goto label_0x33357c;
    r9 = DY_SDK_CALL(CACurrentMediaTime, r1, 0x88be90, r7, arg3);
    r10 = [NSNumber numberWithDouble:d0];
    r11 = [NSDictionary dictionaryWithObjects:&local_0x28 forKeys:&local_0x8 count:4];
    r12 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x48), 0x88be91, r11, 1);
    r13 = [arg0[0x40] queueRefresh];
    goto label_0x33357c;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x333590;
    return *(arg0 + 0x48);

label_0x333590: ;

label_0x33356c: ;
label_0x333570: ;
label_0x333578: ;
label_0x33357c: ;
    return (DYVal)DYVal();
}

// [0x333594..0x3335bc]
DYVal hook_or_fn_0x333594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] registerStore:*(arg0 + 0x28)];
    return *(arg0 + 0x28);
}

// [0x3335bc..0x3335e0]
DYVal hook_or_fn_0x3335bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) queueRefresh];
    return *(arg0 + 0x20);
}

// [0x3335e0..0x333610]
DYVal hook_or_fn_0x3335e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) setRefreshQueued:0];
    r2 = [(id)*(arg0 + 0x20) refresh];
    return *(arg0 + 0x20);
}

// [0x333610..0x333638]
DYVal hook_or_fn_0x333610(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] setAppActive:1];
    return [arg0[0x20] refresh];
}

// [0x333638..0x3336b4]
DYVal hook_or_fn_0x333638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [arg0[0x20] setAppActive:0];
    r2 = [arg0[0x20] clearDiscovery];
    r3 = hook_or_fn_0x32c178(r2, arg1, 0, arg3);
    r4 = [arg0[0x20] cancel:((r3 != 0) ? 9 : 11)];
    r5 = [arg0[0x20] timer];
    r6 = [(id)r5 invalidate];
    r7 = [arg0[0x20] setTimer:0];
    r8 = [arg0[0x20] card];
    r9 = [(id)r8 removeFromSuperview];
    return r8;
}

// [0x3336b4..0x3337c0]
DYVal hook_or_fn_0x3336b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    double d0 = 0.0;
    r1 = hook_or_fn_0x32c070(arg0, v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x3336dc;
    r2 = [arg0[0x20] closeRoomQuiet];

label_0x3336dc: ;
    r3 = [arg0[0x20] lease];
    if (!r3) goto label_0x333738;
    r4 = [arg0[0x20] lease];
    r5 = [(id)r4 submittedAt];
    if (d0 != 0.0) goto label_0x333730;
    r6 = [arg0[0x20] lease];
    r7 = [(id)r6 resultOnly];
    if (!(r7 & 1)) goto label_0x333744;

label_0x333738: ;
    return [arg0[0x20] refresh];

label_0x333744: ;
    r8 = [arg0[0x20] lease];
    r9 = [(id)r8 box];
    r10 = [arg0[0x20] authorizedBox:r9];
    if ((r10 & 1)) goto label_0x333738;
    r11 = [arg0[0x20] closeOwnedPanel];
    r12 = [arg0[0x20] lease];
    r13 = [(id)r12 setCancelled:1];
    r14 = DY_SDK_CALL(CACurrentMediaTime, r12, 1);
    r15 = hook_or_fn_0x32c8bc((arg0[0x20] + 8), 1);
    goto label_0x333738;

label_0x333730: ;
    return (DYVal)DYVal();
}

// [0x3337c0..0x3338b8]
DYVal hook_or_fn_0x3337c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v8;
    double d8 = 0.0;
    r1 = hook_or_fn_0x32f44c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x33385c;
    if (v8 != -1) goto label_0x333858;
    if ((arg0 + 0x17000)[0x8f0] != 1) goto label_0x333820;
    if (d8 < (arg0 + 0x17000)[0x8e8]) goto label_0x333858;

label_0x333820: ;
    if (d8 > (arg0 + 0x17000)[0x8e0]) goto label_0x333858;
    if (arg0[0x120] != 2) goto label_0x333858;
    if (!arg0[0x13c]) goto label_0x333864;

label_0x333858: ;

label_0x33385c: ;
    return v0;
    r2 = hook_or_fn_0x32df78(arg0);
    if (!r2) goto label_0x33385c;
    r3 = hook_or_fn_0x32f67c(r2, arg2, arg3);
    r4 = hook_or_fn_0x32c70c(r3, arg2, arg3);
    if (r4) goto label_0x333858;
    *((arg0 + 0x17000) + 0x8e8) = d8;
    *((arg0 + 0x17000) + 0x8f0) = 1;
    *(arg0 + 0x150) = (arg0[0x120] == 2);
    *(arg0 + 0x13c) = 1;
    *(arg0 + 0x120) = 1.4822e-323;
    goto label_0x33385c;

label_0x333864: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778RECoordinator

@implementation DY778RECoordinator

// [0x31b090..0x31b37c]
- (BOOL)commitToken:(void *)commitToken proof:(void *)proof {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x20, local_0x60, local_0x80;
    DYVal stack_chk_guard, v1, v4, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x31b1c4;
    r2 = hook_or_fn_0x32f44c((self + 8), commitToken, commitToken, proof);
    if (!r2) goto label_0x31b1c4;
    if (((v4 >> 8) & 1)) goto label_0x31b100;
    r3 = DY_SDK_CALL(CACurrentMediaTime, r2, commitToken, commitToken, proof);
    r4 = hook_or_fn_0x3337c0((self + 8), &local_0x60, proof, v4);
    goto label_0x31b1c8;

label_0x31b100: ;
    if (!(r4 & 1)) goto label_0x31b1c4;
    r5 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond");
    if (!r5) goto label_0x31b1c4;
    r6 = [(self + 0x17000)[0xa10] length];
    if (!r6) goto label_0x31b1c4;
    r7 = [(self + 0x17000)[0xa18] length];
    if (!r7) goto label_0x31b1c4;
    r8 = hook_or_fn_0x191df0(r7);
    r9 = [(self + 0x17000)[0xa18] isEqual:r8];
    if (!r9) goto label_0x31b1c4;
    r10 = NSUserDefaults.standardUserDefaults;
    r11 = [NSString stringWithFormat:@"%@/%@"];
    r12 = [(id)r10 dictionaryForKey:@"redEnvelope.oneDiamondReservations.v1"];
    r13 = [(id)r12 objectForKeyedSubscript:r11];
    if (!r13) goto label_0x31b1fc;
    r14 = [(self + 0x17000)[0xa70] setFailureDetail:@"本场已尝试 1 钻参与，不重复送票"];
    goto label_0x31b240;

label_0x31b1c4: ;
    if ((*stack_chk_guard) != v8) goto label_0x31b378;
    return 0;

label_0x31b1fc: ;
    r15 = DY_SDK_CALL(CACurrentMediaTime);
    r16 = hook_or_fn_0x3337c0((self + 8), &local_0x60, proof, 0);
    if (!r16) goto label_0x31b240;
    r17 = [(id)r12 mutableCopy];
    if (!r17) goto label_0x31b254;
    goto label_0x31b25c;

label_0x31b240: ;
    goto label_0x31b1c8;
    r18 = [NSMutableDictionary new];
    r19 = [NSDate date];
    r20 = [(id)r19 timeIntervalSince1970];
    r21 = [(id)r18 allKeys];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (!r22) goto label_0x31b330;

label_0x31b2a8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x31b2b8;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);
    r24 = [(id)r18 objectForKeyedSubscript:(*v8)[0]];
    r25 = [NSNumber class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25, (*v8)[0]);
    if (!(r26 & 1)) goto label_0x31b314;
    r27 = [(id)r18 objectForKeyedSubscript:(*v8)[0]];
    r28 = [(id)r27 doubleValue];
    if ((d8 - d0) <= d9) goto label_0x31b318;
    r29 = [(id)r18 removeObjectForKey:(*v8)[0]];
    goto label_0x31b318;
    if ((0 + 1) < r22) goto label_0x31b2ac;
    r30 = [(id)r21 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (r30) goto label_0x31b2a8;
    r31 = [NSNumber numberWithDouble:d0];
    r32 = [(id)r18 setObject:r31 forKeyedSubscript:(0 + 1)];
    r33 = [@selector(iconOnlyMode) setObject:r18 forKey:@"redEnvelope.oneDiamondReservations.v1"];
    goto label_0x31b244;

label_0x31b378: ;

label_0x31b1c8: ;
label_0x31b244: ;
label_0x31b254: ;
label_0x31b25c: ;
label_0x31b2ac: ;
label_0x31b2b8: ;
label_0x31b314: ;
label_0x31b318: ;
label_0x31b330: ;
    return (BOOL)DYVal();
}

// [0x31b37c..0x31b630] // Keys: DYInsSparkPreferencesChangedNotification
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    r1 = [super init];
    if (!r1) goto label_0x31b620;
    r2 = [NSMutableSet set];
    *((r1 + 0x17000) + 0xa48) = r2;
    r3 = [NSMutableSet new];
    *((r1 + 0x17000) + 0xa30) = r3;
    r4 = [NSMutableDictionary new];
    *((r1 + 0x17000) + 0x9c8) = r4;
    r5 = DY_SDK_CALL(bzero, (r1 + 8), 0x17900);
    *((r1 + 0x17000) + 0x8e0) = -1;
    *((r1 + 0x17000) + 0x8d0) = 1;
    r6 = [NSHashTable weakObjectsHashTable];
    *((r1 + 0x17000) + 0x928) = r6;
    *((r1 + 0x17000) + 0x9f8) = NSDictionary0__struct;
    *((r1 + 0x17000) + 0xa00) = NSArray0__struct;
    r7 = [NSHashTable weakObjectsHashTable];
    *((r1 + 0x17000) + 0x930) = r7;
    r8 = [NSHashTable weakObjectsHashTable];
    *((r1 + 0x17000) + 0x938) = r8;
    r9 = [NSMutableDictionary new];
    *((r1 + 0x17000) + 0x970) = r9;
    r10 = [NSMutableDictionary new];
    *((r1 + 0x17000) + 0x9a8) = r10;
    r11 = [NSMutableDictionary new];
    *((r1 + 0x17000) + 0x9b0) = r11;
    r12 = [NSMutableDictionary new];
    *((r1 + 0x17000) + 0x9b8) = r12;
    r13 = [NSMutableDictionary new];
    *((r1 + 0x17000) + 0x9c0) = r13;
    r14 = [NSMutableArray new];
    *((r1 + 0x17000) + 0x9d0) = r14;
    r15 = [NSMutableDictionary new];
    *((r1 + 0x17000) + 0x9d8) = r15;
    r16 = NSUserDefaults.standardUserDefaults;
    r17 = [(id)r16 objectForKey:@"redEnvelope.records"];
    r18 = [NSDate date];
    r19 = [(id)r18 timeIntervalSince1970];
    r20 = hook_or_fn_0x338f04(r17, 0x17900, @"redEnvelope.records");
    r21 = [(id)r20 mutableCopy];
    *((r1 + 0x17000) + 0x9d0) = r21;
    r22 = UIApplication.sharedApplication;
    r23 = [(id)r22 applicationState];
    *((r1 + 0x17000) + 0x90e) = (r23 == 0);
    *((r1 + 0x17000) + 0xa20) = @"等待进入直播间";
    r24 = NSNotificationCenter.defaultCenter;
    r25 = [(id)r24 addObserver:r1 selector:@selector(overlaysChanged:) name:@"DY778LiveOverlaysVisibilityDidChange" object:0];
    r26 = [(id)r24 addObserver:r1 selector:@selector(preferences:) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    r27 = [(id)r24 addObserver:r1 selector:@selector(background:) name:(*UIApplicationWillResignActiveNotification) object:0];
    r28 = [(id)r24 addObserver:r1 selector:@selector(background:) name:(*UIApplicationDidEnterBackgroundNotification) object:0];
    r29 = [(id)r24 addObserver:r1 selector:@selector(foreground:) name:(*UIApplicationDidBecomeActiveNotification) object:0];
    return r1;

label_0x31b620: ;
    return (id)DYVal();
}

// [0x31b630..0x31b690]
- (void)overlaysChanged:(id)overlaysChanged {
    DYVal r1, r2;
    r1 = [overlaysChanged object];
    r2 = [(id)*((self + 0x17000) + 0x918) viewIfLoaded];
    if (r1 == r2) goto label_0x31b684;
    return;

label_0x31b684: ;
    [self render];
    return;
}

// [0x31b690..0x31b6c0]
- (void)preferences:(id)preferences {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x32fd74(&local_0x8, preferences);
    return;
}

// [0x31b6c0..0x31b6f0]
- (void)background:(id)background {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x32fd74(&local_0x8, background);
    return;
}

// [0x31b6f0..0x31b720]
- (void)foreground:(id)foreground {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x32fd74(&local_0x8, foreground);
    return;
}

// [0x31b720..0x31b7d4]
- (void)queueRefresh {
    DYVal r1, r2, r3, r4;
    DYVal local_0x30, local_0x8;
    DYVal v0, v29;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x31b77c;
    if ((self[0x1790a] & 1)) goto label_0x31b7b8;
    self[0x1790a] = 1;
    *(v29 - 0x18) = /* weak */ self;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    goto label_0x31b7b0;
    *(v29 - 0x18) = /* weak */ &local_0x8;
    r3 = hook_or_fn_0x32fd74(&local_0x30, (v29 - 0x18));

label_0x31b7b8: ;
    return;
    r4 = __Unwind_Resume(v0);

label_0x31b77c: ;
label_0x31b7b0: ;
    return;
}

// [0x31b7d4..0x31b9c0]
- (void)registerStore:(id)registerStore {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x38, local_0x8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x31b970;
    if (!registerStore) goto label_0x31b9a8;
    r2 = [(self + 0x10000)[0x7930] addObject:registerStore];
    r3 = DY_SDK_CALL(objc_getAssociatedObject, registerStore, 0x88be8e, registerStore);
    if (r3) goto label_0x31b848;
    r4 = [NSObject new];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, registerStore, 0x88be8e, r4, 769);
    r6 = hook_or_fn_0x336af8(registerStore, @"roomModel", r4, 769);
    r7 = hook_or_fn_0x2f7764(r6, @"roomModel", r4, 769);
    r8 = DY_SDK_CALL(objc_getAssociatedObject, registerStore, 0x88be8f, r4, 769);
    r9 = DY_SDK_CALL(objc_getAssociatedObject, registerStore, 0x88be90, r4, 769);
    r10 = [(id)r8 isEqual:r7];
    if (!r10) goto label_0x31b8ac;
    r11 = [(id)r9 length];
    if (r11) goto label_0x31b900;

label_0x31b8ac: ;
    r12 = hook_or_fn_0x191df0();
    r13 = DY_SDK_CALL(objc_setAssociatedObject, registerStore, 0x88be90, ((r12 == 0) ? @"" : r12), 3);
    r14 = DY_SDK_CALL(objc_setAssociatedObject, registerStore, 0x88be8f, r7, 3);
    r15 = [NSObject new];
    r16 = DY_SDK_CALL(objc_setAssociatedObject, registerStore, 0x88be8e, r15, 769);
    r17 = DY_SDK_CALL(objc_setAssociatedObject, registerStore, 0x88be91, 0, 1);
    r18 = DY_SDK_CALL(objc_setAssociatedObject, registerStore, 0x88be92, 0, 1);

label_0x31b900: ;
    r19 = hook_or_fn_0x336af8(registerStore, @"reaction");
    if (!DY_SDK_CALL(NSClassFromString, @"IESLiveRedEnvelopeFragment")) goto label_0x31b958;
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, DY_SDK_CALL(NSClassFromString, @"IESLiveRedEnvelopeFragment"));
    if (!(r20 & 1)) goto label_0x31b958;
    r21 = DY_SDK_CALL(objc_getAssociatedObject, r19, 0x88be93);
    r22 = [(id)r21 boolValue];
    if ((r22 & 1)) goto label_0x31b958;
    r23 = [self registerFragment:r19];
    r24 = [self queueRefresh];
    goto label_0x31b9a8;
    *&local_0x38 = /* weak */ registerStore;
    r25 = hook_or_fn_0x32fd74(&local_0x8, &local_0x38, r19);
    return;
    r26 = __Unwind_Resume(registerStore, &local_0x38, r19);

label_0x31b848: ;
label_0x31b958: ;
label_0x31b970: ;
label_0x31b9a8: ;
    return;
}

// [0x31b9c0..0x31bac8]
- (void)receiveList:(id)receiveList store:(id)store room:(id)room account:(id)account session:(id)session {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v29;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, receiveList, r1, receiveList, store);
    if (!(r2 & 1)) goto label_0x31ba98;
    r3 = receiveList.count;
    if (!store) goto label_0x31ba98;
    if (r3 hi 0x100) goto label_0x31ba98;
    r4 = room.length;
    if (!r4) goto label_0x31ba98;
    r5 = account.length;
    if (!r5) goto label_0x31ba98;
    r6 = receiveList.copy;
    *(v29 - 0x48) = /* weak */ store;
    r7 = hook_or_fn_0x32fd74(&local_0x8, (v29 - 0x48), receiveList, store);
    return;
    r8 = __Unwind_Resume(receiveList, (v29 - 0x48), receiveList, store);

label_0x31ba98: ;
    return;
}

// [0x31bac8..0x31bb54]
- (void)clearDiscovery {
    DYVal r1, r2;
    *((self + 0x17000) + 0x950) = 0;
    *((self + 0x17000) + 0x948) = 0;
    r1 = hook_or_fn_0x333154((self + 0x17000)[0x958]);
    *((self + 0x17000) + 0x958) = 0;
    *((self + 0x17000) + 0x960) = 0;
    *((self + 0x17000) + 0x968) = 0;
    *((self + 0x17000) + 0x978) = 0;
    r2 = [(self + 0x17000)[0x970] removeAllObjects];
    *((self + 0x17000) + 0x908) = 0;
    *((self + 0x17000) + 0x998) = 0;
    *((self + 0x17000) + 0x990) = 0;
    *((self + 0x17000) + 0x980) = 0;
    *((self + 0x17000) + 0x909) = 0;
    return;
}

// [0x31bb54..0x31bd00]
- (void)registerManager:(id)registerManager reset:(BOOL)reset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x38;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x31bc10;
    if (!registerManager) goto label_0x31bce8;
    r2 = [(self + 0x10000)[0x7938] addObject:registerManager];
    r3 = hook_or_fn_0x336af8(registerManager, @"roomModel", registerManager, reset);
    r4 = hook_or_fn_0x2f7764(r3, @"roomModel", registerManager, reset);
    r5 = DY_SDK_CALL(objc_getAssociatedObject, registerManager, 0x88be8f, registerManager, reset);
    if ((reset & 1)) goto label_0x31bc58;
    r6 = [(id)r5 isEqual:r4];
    if (!r6) goto label_0x31bc58;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, registerManager, 0x88be90, r4, reset);
    r8 = [(id)r7 length];
    if (!r8) goto label_0x31bc54;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, registerManager, 0x88be94, r4, reset);
    if (!r9) goto label_0x31bc58;
    goto label_0x31bcd0;
    *&local_0x38 = /* weak */ registerManager;
    r10 = hook_or_fn_0x32fd74(&local_0x0, &local_0x38, r4, reset);
    goto label_0x31bce8;
    r11 = DY_SDK_CALL(objc_setAssociatedObject, registerManager, 0x88be8f, r4, 3);
    r12 = hook_or_fn_0x191df0(r11, 0x88be8f, r4, 3);
    r13 = DY_SDK_CALL(objc_setAssociatedObject, registerManager, 0x88be90, ((r12 == 0) ? @"" : r12), 3);
    r14 = [NSObject new];
    r15 = DY_SDK_CALL(objc_setAssociatedObject, registerManager, 0x88be94, r14, 769);
    r16 = DY_SDK_CALL(objc_setAssociatedObject, registerManager, 0x88be95, 0, 1);
    r17 = DY_SDK_CALL(CACurrentMediaTime, r16, 0x88be95, 0, 1);
    r18 = [NSNumber numberWithDouble:1.60807e-314];
    r19 = DY_SDK_CALL(objc_setAssociatedObject, registerManager, 0x88be96, r18, 1);

label_0x31bcd0: ;
    r20 = hook_or_fn_0x19213c(@"红包运行 / 新版房间服务", 1);
    r21 = [&local_0x0 queueRefresh];
    return;
    r22 = __Unwind_Resume(registerManager, 1);

label_0x31bc10: ;
label_0x31bc54: ;
label_0x31bc58: ;
label_0x31bce8: ;
    return;
}

// [0x31bd00..0x31be04]
- (void)receiveBackend:(id)receiveBackend manager:(id)manager room:(id)room account:(id)account session:(id)session now:(NSInteger)now {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x58;
    DYVal v30;
    r1 = hook_or_fn_0x336d54(receiveBackend, v30, receiveBackend, manager);
    if (!r1) goto label_0x31bdd4;
    r2 = room.length;
    if (!r2) goto label_0x31bdd4;
    r3 = account.length;
    if (!session) goto label_0x31bdd4;
    if (!r3) goto label_0x31bdd4;
    *&local_0x58 = /* weak */ manager;
    r4 = hook_or_fn_0x32fd74(&local_0x0, &local_0x58, receiveBackend, manager);
    return;
    r5 = __Unwind_Resume(receiveBackend, &local_0x58, receiveBackend, manager);

label_0x31bdd4: ;
    return;
}

// [0x31be04..0x31c320]
- (void)acceptDiscovery:(id)acceptDiscovery now:(id)now sampledAt:(double)sampledAt {
    DYVal r1, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, tmp2;
    DYVal local_0x20, local_0x68, local_0x70, local_0x78, local_0x80, local_0x98, local_0xb0;
    DYVal stack_chk_guard, v23, v28, v29, v30, v8, v9;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!acceptDiscovery) goto label_0x31c300;
    r1 = DY_SDK_CALL(CACurrentMediaTime, now, v30, acceptDiscovery, now);
    tmp2 = ((v9 != 0x7ff0000000000000) ? (((*stack_chk_guard) >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    if (((((*stack_chk_guard) >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x31c300;
    if (d9 > d8) goto label_0x31c300;
    r3 = [NSNumber numberWithDouble:(self + 0x17000)[0xa10]];
    r4 = [NSDictionary dictionaryWithObjects:(v29 - 0xb0) forKeys:(v29 - 0xd0) count:4];
    *((self + 0x17000) + 0x968) = r4;
    *((self + 0x17000) + 0x908) = 1;
    *((self + 0x17000) + 0x998) = 0;
    *((self + 0x17000) + 0x990) = 0;
    r5 = [acceptDiscovery countByEnumeratingWithState:&local_0x20 objects:&local_0xb0 count:16];
    if (!r5) goto label_0x31c2f0;

label_0x31bf44: ;

label_0x31bf48: ;
    if ((*v8) == v9) goto label_0x31bf58;
    r6 = DY_SDK_CALL(objc_enumerationMutation, acceptDiscovery);

label_0x31bf58: ;
    r7 = hook_or_fn_0x336be0(v8[0]);
    if (!now) goto label_0x31bf90;
    goto label_0x31bfac;

label_0x31bf90: ;
    r8 = hook_or_fn_0x336af8(v8[0], @"serverTimeStamp");

label_0x31bfac: ;
    r9 = hook_or_fn_0x336af8(v8[0], @"sendTime");
    r10 = hook_or_fn_0x336ec4(r9, &local_0x78);
    if (!r10) goto label_0x31c078;
    if (!v28) goto label_0x31c078;
    r11 = hook_or_fn_0x336af8(v8[0], @"delayTime");
    r12 = hook_or_fn_0x336ec4(r11, &local_0x70);
    if (!r12) goto label_0x31c088;
    if (!v23) goto label_0x31c088;
    r13 = hook_or_fn_0x336ec4(r8, &local_0x68);
    if (!r13) goto label_0x31c088;
    if (!0) goto label_0x31c098;
    if ((v28 - 0) > 0xea60) goto label_0x31c0a0;
    goto label_0x31c0a0;
    goto label_0x31c0a0;

label_0x31c098: ;
    if (!r7) goto label_0x31c2d0;
    r14 = [0[0x970] objectForKeyedSubscript:r7];
    if (!r14) goto label_0x31c0dc;
    goto label_0x31c0ec;

label_0x31c0dc: ;
    r15 = [0[0x970] count];
    if (r15 hi 0xff) goto label_0x31c2d0;

label_0x31c0ec: ;
    r16 = [0[0x970] objectForKeyedSubscript:r7];
    r17 = [(id)r16 objectForKeyedSubscript:@"drawClock"];
    r18 = [(id)r17 boolValue];
    if ((r18 & 1)) goto label_0x31c2d0;
    if (d9 == inf) goto label_0x31c2d0;
    if (d9 > inf) goto label_0x31c2d0;
    r19 = [0[0x970] objectForKeyedSubscript:r7];
    if (!r19) goto label_0x31c1d8;
    r20 = [(id)r19 objectForKeyedSubscript:@"seconds"];
    r21 = [(id)r20 doubleValue];
    r22 = [(id)r19 objectForKeyedSubscript:@"at"];
    r23 = [(id)r22 doubleValue];
    r24 = [(id)r19 objectForKeyedSubscript:@"deadline"];
    if (!r24) goto label_0x31c1e0;
    r25 = [(id)r19 objectForKeyedSubscript:@"deadline"];
    r26 = [(id)r25 doubleValue];
    goto label_0x31c214;

label_0x31c1d8: ;
    goto label_0x31c228;
    r27 = [(id)r19 objectForKeyedSubscript:@"at"];
    r28 = [(id)r27 doubleValue];
    r29 = [(id)r19 objectForKeyedSubscript:@"seconds"];
    r30 = [(id)r29 doubleValue];

label_0x31c214: ;

label_0x31c228: ;
    r31 = [NSNumber numberWithDouble:d0];
    r32 = [NSNumber numberWithDouble:d0];
    r33 = [NSNumber numberWithDouble:d0];
    r34 = [NSDictionary dictionaryWithObjects:&local_0x98 forKeys:&local_0x80 count:3];
    r35 = [0[0x970] setObject:r34 forKeyedSubscript:r7];
    if ((0 + 1) < r5) goto label_0x31bf48;
    r36 = [acceptDiscovery countByEnumeratingWithState:&local_0x20 objects:&local_0xb0 count:16];
    if (r36) goto label_0x31bf44;
    r37 = hook_or_fn_0x19213c(@"红包运行 / 本房列表已接收", 1, &local_0x20, &local_0xb0);
    if ((*stack_chk_guard) != r5) goto label_0x31c31c;
    return;

label_0x31c31c: ;

label_0x31c078: ;
label_0x31c088: ;
label_0x31c0a0: ;
label_0x31c1e0: ;
label_0x31c2d0: ;
label_0x31c2f0: ;
label_0x31c300: ;
    return;
}

// [0x31c320..0x31c414]
- (BOOL)canDiscover {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if ((self + 0x17000)[0x90d] != 1) goto label_0x31c3dc;
    if ((self + 0x17000)[0x90e] != 1) goto label_0x31c3dc;
    r1 = hook_or_fn_0x32b7d8(*(self + 0x17918));
    if (!r1) goto label_0x31c3e4;
    r2 = hook_or_fn_0x2f7764(*(self + 0x17918));
    r3 = [(self + 0x17000)[0xa10] isEqual:r2];
    if (!r3) goto label_0x31c3ec;
    r4 = [(self + 0x17000)[0xa18] length];
    if (!r4) goto label_0x31c3ec;
    r5 = hook_or_fn_0x191df0(r4, r2);
    r6 = [(self + 0x17000)[0xa18] isEqual:r5];
    if (!r6) goto label_0x31c3d0;
    r7 = hook_or_fn_0x32c178(r6, r5);
    if ((r7 & 1)) goto label_0x31c3d0;
    if (!(0x88be72 & 1)) goto label_0x31c408;

label_0x31c3d0: ;
    goto label_0x31c3f0;

label_0x31c3dc: ;
    goto label_0x31c3fc;

label_0x31c3e4: ;
    goto label_0x31c3f8;

label_0x31c3ec: ;

label_0x31c3fc: ;
    return 0;
    r8 = hook_or_fn_0x190cc4(@"redEnvelope.enabled");
    goto label_0x31c3d4;

label_0x31c3d4: ;
label_0x31c3f0: ;
label_0x31c3f8: ;
label_0x31c408: ;
    return (BOOL)DYVal();
}

// [0x31c414..0x31c4a4]
- (BOOL)acceptsListToken:(id)acceptsListToken session:(id)session room:(id)room account:(id)account {
    DYVal r1, r2, r3;
    if (!acceptsListToken) goto label_0x31c484;
    if (acceptsListToken != (self + 0x17000)[0x950]) goto label_0x31c484;
    if (session != (self + 0x17000)[0x948]) goto label_0x31c484;
    r1 = [(self + 0x17000)[0xa10] isEqual:room];
    if (!r1) goto label_0x31c484;
    r2 = [(self + 0x17000)[0xa18] isEqual:account];
    if (!r2) goto label_0x31c484;
    r3 = [self canDiscover];
    goto label_0x31c488;

label_0x31c484: ;
    return 0;

label_0x31c488: ;
    return (BOOL)DYVal();
}

// [0x31c4a4..0x31c590]
- (void)finishList:(id)finishList failed:(BOOL)failed {
    DYVal r1, r2;
    DYVal v3;
    double d0 = 0.0, d2 = 0.0;
    if ((self + 0x17000)[0x950] == finishList) goto label_0x31c4d0;
    return;

label_0x31c4d0: ;
    *((self + 0x17000) + 0x950) = 0;
    r1 = hook_or_fn_0x333154((self + 0x17000)[0x958]);
    *((self + 0x17000) + 0x958) = 0;
    *((self + 0x17000) + 0x960) = 0;
    if (!v3) goto label_0x31c52c;
    *((self + 0x17000) + 0x990) = ((((self + 0x17000)[0x990] + 1) >= 12) ? 12 : ((self + 0x17000)[0x990] + 1));
    *((self + 0x17000) + 0x998) = @"红包列表暂未更新，正在等待重试";

label_0x31c52c: ;
    r2 = DY_SDK_CALL(CACurrentMediaTime);
    if (((self + 0x17000)[0x909] & 1)) goto label_0x31c568;

label_0x31c568: ;
    *((self + 0x17000) + 0x980) = (d0 + d2);
    [self queueRefresh];
    return;
}

// [0x31c590..0x31ce64]
- (void)refreshDiscovery {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal local_0x118, local_0x120, local_0x40, local_0x88, local_0xd0;
    DYVal stack_chk_guard, v1, v29, v4, v8, w1;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self canDiscover];
    if (!(r1 & 1)) goto label_0x31c734;
    if ((self + 0x17000)[0x948]) goto label_0x31c5dc;
    r2 = [NSObject new];
    *((self + 0x17000) + 0x948) = r2;
    r3 = [(self + 0x17000)[0x938] allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0x100) count:16];
    if (!r4) goto label_0x31c764;

label_0x31c614: ;

label_0x31c618: ;
    if ((*v8) == (*(self + 0x17000)[0x948])) goto label_0x31c628;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x31c628: ;
    r6 = [(self + 0x17000)[0xa18] length];
    if (!r6) goto label_0x31c66c;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be90);
    r8 = [(id)r7 length];
    if (!(r8 == 0)) goto label_0x31c66c;
    r9 = [self registerManager:v8[0] reset:0];

label_0x31c66c: ;
    r10 = hook_or_fn_0x336af8(v8[0], @"roomModel");
    r11 = hook_or_fn_0x2f7764(r10, @"roomModel");
    r12 = [(self + 0x17000)[0xa10] isEqual:r11];
    if (!r12) goto label_0x31c708;
    r13 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be90, r11);
    r14 = [(self + 0x17000)[0xa18] isEqual:r13];
    if (!r14) goto label_0x31c718;
    r15 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be96, r13);
    r16 = [(id)r15 doubleValue];
    if (d8 <= d9) goto label_0x31c718;
    goto label_0x31c710;
    if ((0 + 1) < r4) goto label_0x31c618;
    r17 = [(id)r3 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0x100) count:16];
    if (r17) goto label_0x31c614;
    goto label_0x31c768;

label_0x31c734: ;
    if (v8) goto label_0x31c740;
    if (!(self + 0x17000)[0x950]) goto label_0x31cdbc;
    if ((*stack_chk_guard) != (self + 0x17000)[0x950]) goto label_0x31cdd0;
    [self clearDiscovery];
    return;

label_0x31c764: ;
    *((self + 0x17000) + 0x940) = /* weak */ 0;
    if (!0) goto label_0x31c7a4;
    r18 = DY_SDK_CALL(objc_getAssociatedObject, 0, 0x88be95);
    goto label_0x31c7a8;

label_0x31c7a4: ;

label_0x31c7a8: ;
    r19 = DY_SDK_CALL(CACurrentMediaTime);
    if (!0) goto label_0x31c910;
    r20 = [0 objectForKeyedSubscript:@"room"];
    r21 = [(self + 0x17000)[0xa10] isEqual:r20];
    if (!r21) goto label_0x31c90c;
    r22 = [0 objectForKeyedSubscript:@"account"];
    r23 = [(self + 0x17000)[0xa18] isEqual:r22];
    if (!r23) goto label_0x31c8fc;
    r24 = [0 objectForKeyedSubscript:@"at"];
    r25 = [(id)r24 doubleValue];
    if ((d8 - d0) <= 15) goto label_0x31c904;
    r26 = [0 objectForKeyedSubscript:@"at"];
    r27 = [(id)r26 doubleValue];
    r28 = [(self + 0x17000)[0x968] objectForKeyedSubscript:@"at"];
    r29 = [(id)r28 doubleValue];
    if (!(d9 > (d8 - d0))) goto label_0x31c910;
    r30 = [0 objectForKeyedSubscript:@"now"];
    r31 = [(id)r30 doubleValue];
    if ((d8 - d0) <= 0.0) goto label_0x31cc80;
    r32 = [0 objectForKeyedSubscript:@"now"];
    r33 = [(id)r32 doubleValue];
    r34 = [0 objectForKeyedSubscript:@"at"];
    r35 = [(id)r34 doubleValue];
    r36 = [NSNumber numberWithDouble:(d9 + ((d8 - d10) * 1000))];
    goto label_0x31cc84;
    goto label_0x31c90c;

label_0x31c910: ;
    if (!(self + 0x17000)[0x950]) goto label_0x31c934;
    if ((d8 - (self + 0x17000)[0x988]) < 10) goto label_0x31cdb4;
    r37 = [self finishList:(self + 0x17000)[0x950] failed:1];
    goto label_0x31cdb4;

label_0x31c934: ;
    if (!*((self + 0x17000) + 0x9a0)) goto label_0x31c954;
    r38 = [self modernSource];
    if (!r38) goto label_0x31c960;

label_0x31c954: ;
    if (d8 <= (self + 0x17000)[0x980]) goto label_0x31c968;
    goto label_0x31cdb4;

label_0x31c968: ;
    if ((((d8 - (self + 0x17000)[0x9f0]) > 1.5) & 1)) goto label_0x31cdb4;
    r39 = DY_SDK_CALL(NSProtocolFromString, @"IESLiveRevenuePlayRedEnvelopeAPI");
    if (((r39 == 0) ? 0 : (0 != 0)) != 1) goto label_0x31ca0c;
    r40 = hook_or_fn_0x32c4e4(DY_SDK_CALL(NSClassFromString, @"IESLiveDIManager"), @"objectforProtocol:protocolName:withContextAtttacher:", "@", "@@@");
    if (!r40) goto label_0x31ca0c;
    r41 = DY_SDK_CALL(NSSelectorFromString, @"objectforProtocol:protocolName:withContextAtttacher:", @"objectforProtocol:protocolName:withContextAtttacher:", "@", "@@@");
    r42 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"IESLiveDIManager"), r41, "@");
    if (r42) goto label_0x31ca18;
    r43 = [DY_SDK_CALL(NSClassFromString, @"IESLiveRevenuePlayRedEnvelopeAPIImpl") new];

label_0x31ca18: ;
    r44 = hook_or_fn_0x32c4e4(r43, @"fetchAllRedEnvelopesWithRoomId:", "@", "@");
    if (!(r44 & 1)) goto label_0x31cc44;
    r45 = [NSObject new];
    r46 = [(self + 0x17000)[0xa10] copy];
    r47 = [(self + 0x17000)[0xa18] copy];
    *((self + 0x17000) + 0x950) = r45;
    *((self + 0x17000) + 0x988) = d8;
    *((self + 0x17000) + 0x960) = r43;
    *((self + 0x17000) + 0x980) = (d8 + 15);
    *((self + 0x17000) + 0x909) = 0;
    *&local_0x118 = /* weak */ self;
    r48 = DY_SDK_CALL(NSSelectorFromString, @"fetchAllRedEnvelopesWithRoomId:", self, "@", "@");
    r49 = objc_msgSend(r43, r48, r46);
    r50 = hook_or_fn_0x32c4e4(r49, @"subscribeNext:error:completed:", "@", "@@@");
    if (!(r50 & 1)) goto label_0x31cce8;
    r51 = [&local_0xd0 copy];
    r52 = [&local_0x88 copy];
    r53 = [&local_0x40 copy];
    r54 = DY_SDK_CALL(NSSelectorFromString, @"subscribeNext:error:completed:", &local_0x118, "@", "@@@");
    r55 = objc_msgSend(r49, r54, r51);
    if ((self + 0x17000)[0x950] == r45) goto label_0x31ccf8;
    r56 = hook_or_fn_0x333154(r55, r54, r51, r52);
    goto label_0x31cd08;

label_0x31cc44: ;
    *((self + 0x17000) + 0x998) = @"当前版本暂时无法读取红包列表";
    *((self + 0x17000) + 0x990) = ((((self + 0x17000)[0x990] + 1) >= 12) ? 12 : ((self + 0x17000)[0x990] + 1));
    *((self + 0x17000) + 0x980) = (d8 + 60);
    goto label_0x31cdac;

label_0x31cc80: ;
    r57 = [0 objectForKeyedSubscript:@"models"];
    r58 = [0 objectForKeyedSubscript:@"at"];
    r59 = [(id)r58 doubleValue];
    r60 = [self acceptDiscovery:r57 now:0 sampledAt:v4];
    if (((self + 0x17000)[0x909] & 1)) goto label_0x31c90c;
    *((self + 0x17000) + 0x980) = (self + 0x17000)[0x980];
    goto label_0x31c90c;

label_0x31cce8: ;
    r61 = [self finishList:r45 failed:1];
    goto label_0x31cd94;
    *((self + 0x17000) + 0x958) = 0;
    if ((*stack_chk_guard) != &local_0xd0) goto label_0x31cdd0;
    return;

label_0x31cdd0: ;
    goto label_0x31ce04;
    goto label_0x31ce10;
    goto label_0x31ce28;
    if (w1 != 1) goto label_0x31ce60;
    r62 = DY_SDK_CALL(objc_begin_catch, (&local_0xd0 + 0x40));
    r63 = DY_SDK_CALL(objc_end_catch, r62);
    goto label_0x31ca0c;

label_0x31ce10: ;
    goto label_0x31ce28;

label_0x31ce28: ;
    if (v1 != 1) goto label_0x31ce54;
    r64 = DY_SDK_CALL(objc_begin_catch, (&local_0xd0 + 0x40));
    r65 = [self finishList:r45 failed:1];
    r66 = DY_SDK_CALL(objc_end_catch, r64, r45, 1);
    goto label_0x31cd98;
    r67 = DY_SDK_CALL(objc_end_catch, r66, r45, 1);
    goto label_0x31ce60;
    r68 = __Unwind_Resume(&local_0x118, r45, 1);

label_0x31c5dc: ;
label_0x31c708: ;
label_0x31c710: ;
label_0x31c718: ;
label_0x31c740: ;
label_0x31c768: ;
label_0x31c8fc: ;
label_0x31c904: ;
label_0x31c90c: ;
label_0x31c960: ;
label_0x31ca0c: ;
label_0x31cc84: ;
label_0x31ccf8: ;
label_0x31cd08: ;
label_0x31cd94: ;
label_0x31cd98: ;
label_0x31cdac: ;
label_0x31cdb4: ;
label_0x31cdbc: ;
label_0x31ce04: ;
label_0x31ce54: ;
label_0x31ce60: ;
    return;
}

// [0x31ce64..0x31cf38]
- (double)remainingForModel:(id)remainingForModel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = hook_or_fn_0x336be0(remainingForModel, v30, remainingForModel);
    r2 = [(self + 0x17000)[0x970] objectForKeyedSubscript:((r1 == 0) ? @"" : r1)];
    if (!r2) goto label_0x31cec4;
    r3 = [(self + 0x17000)[0x9e8] containsObject:r1];
    if (!(r3 & 1)) goto label_0x31ced4;

label_0x31cec4: ;
    r4 = hook_or_fn_0x32fc20(remainingForModel);
    goto label_0x31cf20;

label_0x31ced4: ;
    r5 = [(id)r2 objectForKeyedSubscript:@"seconds"];
    r6 = [(id)r5 doubleValue];
    r7 = DY_SDK_CALL(CACurrentMediaTime, r6, @"seconds");
    r8 = [(id)r2 objectForKeyedSubscript:@"at"];
    r9 = [(id)r8 doubleValue];
    return 0.0;

label_0x31cf20: ;
    return (double)DYVal();
}

// [0x31cf38..0x31d1d0]
- (id)quietSeedModelsForBox:(id)quietSeedModelsForBox remaining:(id *)remaining {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    if (!remaining) goto label_0x31cf64;
    *remaining = NSDictionary0__struct;

label_0x31cf64: ;
    r1 = [self freshDiscovery];
    if (!r1) goto label_0x31cfb8;
    r2 = [(self + 0x17000)[0x978] containsObject:quietSeedModelsForBox];
    if (!r2) goto label_0x31cfb8;
    r3 = [(self + 0x17000)[0x968] objectForKeyedSubscript:@"models"];
    r4 = [NSArray class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"models");
    if (!(r5 & 1)) goto label_0x31cfb0;
    r6 = [(id)r3 count];
    if (r6 ls 0x100) goto label_0x31cfc0;
    goto label_0x31d1ac;
    goto label_0x31d1b0;
    r7 = [NSMutableDictionary new];
    r8 = [(id)r3 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (!r8) goto label_0x31d054;

label_0x31cfe4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x31cff4;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x31cff4: ;
    r10 = hook_or_fn_0x336be0(v8[0]);
    r11 = hook_or_fn_0x33eec4(r10);
    if (!r11) goto label_0x31d038;
    r12 = [(self + 0x17000)[0x978] containsObject:r11];
    if (!r12) goto label_0x31d038;
    r13 = [(id)r7 setObject:v8[0] forKeyedSubscript:r11];
    if ((0 + 1) < r8) goto label_0x31cfe8;
    r14 = [(id)r3 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (r14) goto label_0x31cfe4;
    r15 = [(id)r7 objectForKeyedSubscript:quietSeedModelsForBox];
    if (!r15) goto label_0x31d1a4;
    r16 = [NSMutableArray arrayWithObject:quietSeedModelsForBox];
    r17 = [NSMutableArray new];
    r18 = [(self + 0x17000)[0xa00] countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (!r18) goto label_0x31d128;

label_0x31d0c0: ;

label_0x31d0c4: ;
    if ((*v8) == (*v8)) goto label_0x31d0d4;
    r19 = DY_SDK_CALL(objc_enumerationMutation, (self + 0x17000)[0xa00]);

label_0x31d0d4: ;
    r20 = [(id)r16 count];
    if (r20 hi 9) goto label_0x31d128;
    r21 = [(id)r7 objectForKeyedSubscript:v8[0]];
    if (!r21) goto label_0x31d110;
    r22 = [(id)r16 containsObject:v8[0]];
    if ((r22 & 1)) goto label_0x31d110;
    r23 = [(id)r16 addObject:v8[0]];
    if ((0 + 1) < r18) goto label_0x31d0c4;
    r24 = [(self + 0x17000)[0xa00] countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (r24) goto label_0x31d0c0;
    r25 = [(id)r16 countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (!r25) goto label_0x31d190;

label_0x31d144: ;
    if ((*v8) == (*v8)) goto label_0x31d154;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x31d154: ;
    r27 = [(id)r7 objectForKeyedSubscript:v8[0]];
    r28 = [(id)r17 addObject:r27];
    if ((0 + 1) < r25) goto label_0x31d148;
    r29 = [(id)r16 countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (r29) goto label_0x31d144;
    r30 = [(id)r17 copy];
    goto label_0x31d1a8;
    if ((*stack_chk_guard) != v8) goto label_0x31d1cc;
    return NSArray0__struct;

label_0x31d1cc: ;

label_0x31cfb0: ;
label_0x31cfb8: ;
label_0x31cfc0: ;
label_0x31cfe8: ;
label_0x31d038: ;
label_0x31d054: ;
label_0x31d110: ;
label_0x31d128: ;
label_0x31d148: ;
label_0x31d190: ;
label_0x31d1a4: ;
label_0x31d1a8: ;
label_0x31d1ac: ;
label_0x31d1b0: ;
    return (id)DYVal();
}

// [0x31d1d0..0x31d31c]
- (void)discoverHost {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    if (((self + 0x17000)[0x90d] & 1)) goto label_0x31d308;
    if (!DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceViewController")) goto label_0x31d308;
    r1 = hook_or_fn_0x1916ec(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceViewController"), v30);
    r2 = hook_or_fn_0x32fae0(r1, v30);
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r3) goto label_0x31d2e8;

label_0x31d250: ;
    if ((*v8) == (*(self + 0x17000)[0x90d])) goto label_0x31d260;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceViewController"));
    if (!(r5 & 1)) goto label_0x31d2c0;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88be97);
    r7 = [(id)r6 boolValue];
    if ((r7 & 1)) goto label_0x31d2bc;
    r8 = hook_or_fn_0x32b7d8((*v8)[0], 0x88be97);
    if (!(r8 & 1)) goto label_0x31d2bc;
    r9 = hook_or_fn_0x2f7764((*v8)[0], 0x88be97);
    if (!r9) goto label_0x31d2c0;
    if (0) goto label_0x31d2dc;
    goto label_0x31d2c0;
    if ((0 + 1) < r3) goto label_0x31d254;
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r10) goto label_0x31d250;
    goto label_0x31d2e0;

label_0x31d2dc: ;

label_0x31d2e0: ;
    goto label_0x31d2f0;

label_0x31d2e8: ;
    if ((0 & 1)) goto label_0x31d304;
    if (!0) goto label_0x31d304;
    r11 = [self enter:0];
    if ((*stack_chk_guard) != v8) goto label_0x31d318;
    return;

label_0x31d318: ;

label_0x31d254: ;
label_0x31d260: ;
label_0x31d2bc: ;
label_0x31d2c0: ;
label_0x31d2f0: ;
label_0x31d304: ;
label_0x31d308: ;
    return;
}

// [0x31d31c..0x31d4a0]
- (void)enter:(id)enter {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d0 = 0.0;
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, enter, r1, enter);
    if (!(r2 & 1)) goto label_0x31d494;
    r3 = hook_or_fn_0x32b7d8(enter, r1, enter);
    if (!r3) goto label_0x31d494;
    r4 = hook_or_fn_0x2f7764(enter, r1, enter);
    r5 = [(id)r4 length];
    if (!r5) goto label_0x31d490;
    r6 = hook_or_fn_0x302d00(enter, r4, enter);
    if (!r6) goto label_0x31d490;
    if (*(self + 0x17918) != enter) goto label_0x31d3ac;
    r7 = [(self + 0x17000)[0xa10] isEqual:r4];
    if (!r7) goto label_0x31d3ac;
    if (((self + 0x17000)[0x90b] & 1)) goto label_0x31d3b0;
    goto label_0x31d45c;

label_0x31d3b0: ;
    *((self + 0x17000) + 0xa80) = /* weak */ 0;
    *((self + 0x17000) + 0xab8) = 0;
    r8 = [self closeRoomQuiet];
    *((self + 0x17000) + 0xa38) = ((self + 0x17000)[0xa38] + 1);
    *((self + 0x17000) + 0x900) = 0;
    r9 = [(self + 0x17000)[0x9c8] removeAllObjects];
    r10 = [(self + 0x17000)[0xa30] removeAllObjects];
    *((self + 0x17000) + 0xa50) = 0;
    r11 = [self cancel:12];
    r12 = [self clearDiscovery];
    *((self + 0x17000) + 0x940) = /* weak */ 0;
    *((self + 0x17000) + 0x920) = /* weak */ 0;
    *((self + 0x17000) + 0x9a0) = /* weak */ 0;
    *((self + 0x17000) + 0x9f8) = NSDictionary0__struct;
    *((self + 0x17000) + 0xa00) = NSArray0__struct;
    *((self + 0x17000) + 0xa08) = 0;
    r13 = [(self + 0x17000)[0x9c0] removeAllObjects];
    r14 = DY_SDK_CALL(CACurrentMediaTime, r13, 0, 12);
    *((self + 0x17000) + 0x9f0) = d0;

label_0x31d45c: ;
    r15 = DY_SDK_CALL(objc_setAssociatedObject, enter, 0x88be97, 0, 1);
    *(self + 0x17918) = /* weak */ enter;
    *((self + 0x17000) + 0xa10) = r4;
    *((self + 0x17000) + 0x90d) = 1;
    *((self + 0x17000) + 0x90b) = 0;
    r16 = [self refresh];

label_0x31d494: ;
    return;

label_0x31d3ac: ;
label_0x31d490: ;
    return;
}

// [0x31d4a0..0x31d658]
- (void)leave:(id)leave {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    if (*((self + 0x17000) + 0x918) != leave) goto label_0x31d64c;
    *((self + 0x17000) + 0xa80) = /* weak */ 0;
    r1 = [self closeRoomQuiet];
    *((self + 0x17000) + 0x90b) = 1;
    if (!*(self + 0x17940)) goto label_0x31d53c;
    r2 = [NSObject new];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, *(self + 0x17940), 0x88be94, r2, 769);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, *(self + 0x17940), 0x88be95, 0, 1);

label_0x31d53c: ;
    if (!*(self + 0x179a0)) goto label_0x31d58c;
    r5 = [NSObject new];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, *(self + 0x179a0), 0x88be8e, r5, 769);
    r7 = DY_SDK_CALL(objc_setAssociatedObject, *(self + 0x179a0), 0x88be91, 0, 1);

label_0x31d58c: ;
    r8 = DY_SDK_CALL(objc_setAssociatedObject, leave, 0x88be97, kCFBooleanTrue, 1);
    *((self + 0x17000) + 0x90d) = 0;
    r9 = [self clearDiscovery];
    r10 = [self updateEntranceTouchObserver];
    r11 = [self panel];
    r12 = [(id)r11 dismissViewControllerAnimated:0 completion:0];
    r13 = [self setPanel:0];
    r14 = hook_or_fn_0x32c178(r13, 0x88be97, 0, 0);
    r15 = [self cancel:((r14 != 0) ? 9 : 12)];
    r16 = [self timer];
    r17 = [(id)r16 invalidate];
    *((self + 0x17000) + 0xa40) = 0;
    r18 = [(self + 0x17000)[0xa60] removeFromSuperview];
    *((self + 0x17000) + 0x920) = /* weak */ 0;
    *((self + 0x17000) + 0x9f8) = NSDictionary0__struct;
    *((self + 0x17000) + 0xa00) = NSArray0__struct;
    *((self + 0x17000) + 0xa08) = 0;
    r19 = [(self + 0x17000)[0x9c0] removeAllObjects];

label_0x31d64c: ;
    return;
}

// [0x31d658..0x31d6a4]
- (void)suspend:(id)suspend {
    DYVal r1;
    if (*((self + 0x17000) + 0x918) != suspend) goto label_0x31d698;
    r1 = [self leave:suspend];
    self[0x1790b] = self[0x1790b];

label_0x31d698: ;
    return;
}

// [0x31d6a4..0x31d940]
- (void)registerFragment:(id)registerFragment {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x38, local_0x8;
    double d0 = 0.0;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x31d748;
    if (!registerFragment) goto label_0x31d924;
    r2 = [(self + 0x17000)[0x928] addObject:registerFragment];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, registerFragment, 0x88be93, kCFBooleanFalse, 1);
    r4 = DY_SDK_CALL(objc_getAssociatedObject, registerFragment, 0x88be90, kCFBooleanFalse, 1);
    r5 = [(id)r4 length];
    if (!r5) goto label_0x31d784;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, registerFragment, 0x88be8f, kCFBooleanFalse, 1);
    r7 = hook_or_fn_0x32fe00(registerFragment, 0x88be8f, kCFBooleanFalse, 1);
    r8 = [(id)r6 isEqual:r7];
    if (!(r8 & 1)) goto label_0x31d788;
    goto label_0x31d7c0;
    *&local_0x38 = /* weak */ registerFragment;
    r9 = hook_or_fn_0x32fd74(&local_0x8, &local_0x38, r7, 1);
    goto label_0x31d924;

label_0x31d788: ;
    r10 = hook_or_fn_0x191df0();
    r11 = hook_or_fn_0x32c638(r10);
    r12 = DY_SDK_CALL(objc_setAssociatedObject, registerFragment, 0x88be90, ((r11 == 0) ? @"" : r11), 3);

label_0x31d7c0: ;
    r13 = hook_or_fn_0x32fe00(registerFragment);
    r14 = DY_SDK_CALL(objc_setAssociatedObject, registerFragment, &local_0x8, r13, 3);
    r15 = DY_SDK_CALL(objc_getAssociatedObject, registerFragment, (&local_0x8 + 7), r13, 3);
    if (r15) goto label_0x31d824;
    r16 = DY_SDK_CALL(CACurrentMediaTime, r15, (&local_0x8 + 7), r13, 3);
    r17 = [NSNumber numberWithDouble:d0];
    r18 = DY_SDK_CALL(objc_setAssociatedObject, registerFragment, 0x88be96, r17, 1);
    r19 = hook_or_fn_0x336af8(registerFragment, @"store", r17, 1);
    if (!r19) goto label_0x31d90c;
    r20 = [(self + 0x17000)[0x930] addObject:r19];
    r21 = hook_or_fn_0x32fe00(registerFragment, @"store", r19, 1);
    r22 = DY_SDK_CALL(objc_getAssociatedObject, r19, 0x88be90, r19, 1);
    r23 = [(id)r22 length];
    if (!r23) goto label_0x31d8a4;
    r24 = DY_SDK_CALL(objc_getAssociatedObject, r19, 0x88be8f, r19, 1);
    r25 = [(id)r24 isEqual:r21];
    if (!(r25 & 1)) goto label_0x31d8a8;
    goto label_0x31d908;

label_0x31d8a8: ;
    r26 = DY_SDK_CALL(objc_getAssociatedObject, registerFragment, 0x88be90);
    r27 = DY_SDK_CALL(objc_setAssociatedObject, r19, 0x88be90, r26, 3);
    r28 = DY_SDK_CALL(objc_setAssociatedObject, r19, 0x88be8f, r21, 3);
    r29 = [NSObject new];
    r30 = DY_SDK_CALL(objc_setAssociatedObject, r19, 0x88be8e, r29, 769);
    r31 = DY_SDK_CALL(objc_setAssociatedObject, r19, 0x88be91, 0, 1);
    r32 = DY_SDK_CALL(objc_setAssociatedObject, r19, 0x88be92, 0, 1);

label_0x31d90c: ;
    if (((self + 0x17000)[0x90d] & 1)) goto label_0x31d91c;
    r33 = [self discoverHost];
    r34 = [self queueRefresh];
    return;
    r35 = __Unwind_Resume(registerFragment);

label_0x31d748: ;
label_0x31d784: ;
label_0x31d824: ;
label_0x31d8a4: ;
label_0x31d908: ;
label_0x31d91c: ;
label_0x31d924: ;
    return;
}

// [0x31d940..0x31da54]
- (void)unregisterFragment:(id)unregisterFragment {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x31da1c;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, unregisterFragment, 0x88be93, kCFBooleanTrue, 1);
    r3 = [(self + 0x17000)[0x928] removeObject:unregisterFragment];
    r4 = hook_or_fn_0x336af8(unregisterFragment, @"store", unregisterFragment, 1);
    r5 = DY_SDK_CALL(objc_setAssociatedObject, r4, 0x88be8e, 0, 769);
    r6 = DY_SDK_CALL(objc_getAssociatedObject, unregisterFragment, 0x88be98, 0, 769);
    r7 = [(id)r6 setCancelled:1];
    if (*(self + 0x17920) != unregisterFragment) goto label_0x31da10;
    r8 = [self modernSource];
    if ((r8 & 1)) goto label_0x31da04;
    r9 = [self cancel:12];
    *((self + 0x17000) + 0x9f8) = NSDictionary0__struct;
    *((self + 0x17000) + 0xa00) = NSArray0__struct;
    r10 = [(self + 0x17000)[0x9c0] removeAllObjects];

label_0x31da04: ;
    *(self + 0x17920) = /* weak */ 0;
    r11 = [self render];
    goto label_0x31da44;
    r12 = hook_or_fn_0x32fd74(&local_0x0, 0);

label_0x31da44: ;
    return;

label_0x31da10: ;
label_0x31da1c: ;
    return;
}

// [0x31da54..0x31de68]
- (void)selectFragment {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = [(self + 0x17000)[0x928] allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (!r2) goto label_0x31dc60;

label_0x31dab0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x31dac4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x31dac4: ;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be90);
    r5 = [(id)r4 length];
    if (r5) goto label_0x31db30;
    r6 = [(self + 0x17000)[0xa18] length];
    if (!r6) goto label_0x31db30;
    r7 = hook_or_fn_0x32fe00(v8[0], 0x88be90);
    r8 = [(id)r7 isEqual:(self + 0x17000)[0xa10]];
    if (!r8) goto label_0x31db34;
    r9 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88be90, (self + 0x17000)[0xa18], 3);
    goto label_0x31db34;

label_0x31db34: ;
    r10 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be93);
    r11 = [(id)r10 boolValue];
    if ((r11 & 1)) goto label_0x31dbf4;
    r12 = hook_or_fn_0x32fe00(v8[0], 0x88be93);
    r13 = [(id)r12 isEqual:(self + 0x17000)[0xa10]];
    if (!r13) goto label_0x31dbf0;
    r14 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be90, (self + 0x17000)[0xa10]);
    r15 = [(id)r14 isEqual:(self + 0x17000)[0xa18]];
    if (!r15) goto label_0x31dc0c;
    r16 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be96, (self + 0x17000)[0xa18]);
    r17 = [(id)r16 doubleValue];
    if (d8 <= d9) goto label_0x31dc24;
    goto label_0x31dbf8;

label_0x31dbf4: ;
    if ((0 + 1) < (self + 0x17000)) goto label_0x31dab8;
    goto label_0x31dc4c;

label_0x31dc0c: ;
    goto label_0x31dc00;

label_0x31dc24: ;
    if ((0 + 1) != (self + 0x17000)) goto label_0x31dc1c;
    if (0 == *(self + 0x17920)) goto label_0x31dbdc;
    goto label_0x31dc1c;
    r18 = [0 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (r18) goto label_0x31dab0;
    goto label_0x31dc64;

label_0x31dc60: ;
    if (*(self + 0x17920) == 0) goto label_0x31dcd4;
    r19 = [self modernSource];
    if ((r19 & 1)) goto label_0x31dccc;
    r20 = [self cancel:12];
    *((self + 0x17000) + 0x9f8) = NSDictionary0__struct;
    *((self + 0x17000) + 0xa00) = NSArray0__struct;
    *((self + 0x17000) + 0xa08) = 0;
    r21 = [(self + 0x17000)[0x9c0] removeAllObjects];

label_0x31dccc: ;
    *(self + 0x17920) = /* weak */ 0;
    r22 = hook_or_fn_0x336af8(0, @"store");
    *(self + 0x179a0) = /* weak */ r22;
    if (*(self + 0x179a0)) goto label_0x31de4c;
    r23 = [(self + 0x17000)[0x930] allObjects];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r24) goto label_0x31de48;

label_0x31dd40: ;
    if ((*v8) == (*v8)) goto label_0x31dd50;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x31dd50: ;
    r26 = hook_or_fn_0x336af8(v8[0], @"reaction");
    r27 = DY_SDK_CALL(objc_getAssociatedObject, r26, 0x88be93);
    r28 = [(id)r27 boolValue];
    if ((r28 & 1)) goto label_0x31de10;
    r29 = hook_or_fn_0x336af8(v8[0], @"roomModel");
    r30 = hook_or_fn_0x2f7764(r29, @"roomModel");
    r31 = [(id)r30 isEqual:(self + 0x17000)[0xa10]];
    if (!r31) goto label_0x31de04;
    r32 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be90, (self + 0x17000)[0xa10]);
    r33 = [(id)r32 isEqual:(self + 0x17000)[0xa18]];
    if (r33) goto label_0x31de30;
    goto label_0x31de18;
    if ((0 + 1) < r24) goto label_0x31dd44;
    r34 = [(id)r23 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r34) goto label_0x31dd40;
    goto label_0x31de48;

label_0x31de30: ;
    *(self + 0x179a0) = /* weak */ v8[0];
    if ((*stack_chk_guard) != self) goto label_0x31de64;
    return;

label_0x31de64: ;

label_0x31dab8: ;
label_0x31db30: ;
label_0x31dbdc: ;
label_0x31dbf0: ;
label_0x31dbf8: ;
label_0x31dc00: ;
label_0x31dc1c: ;
label_0x31dc4c: ;
label_0x31dc64: ;
label_0x31dcd4: ;
label_0x31dd44: ;
label_0x31de04: ;
label_0x31de10: ;
label_0x31de18: ;
label_0x31de48: ;
label_0x31de4c: ;
    return;
}

// [0x31de68..0x31df28]
- (BOOL)freshDiscovery {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DY_SDK_CALL(CACurrentMediaTime, self);
    r2 = [(self + 0x17000)[0x968] objectForKeyedSubscript:@"at"];
    r3 = [(id)r2 doubleValue];
    if (!(self + 0x17000)[0x968]) goto label_0x31df0c;
    r4 = [(self + 0x17000)[0x968] objectForKeyedSubscript:@"room"];
    r5 = [(id)r4 isEqual:(self + 0x17000)[0xa10]];
    if (!r5) goto label_0x31df14;
    r6 = [(self + 0x17000)[0x968] objectForKeyedSubscript:@"account"];
    r7 = [(id)r6 isEqual:(self + 0x17000)[0xa18]];
    goto label_0x31df18;

label_0x31df0c: ;
    goto label_0x31df1c;

label_0x31df14: ;

label_0x31df1c: ;
    return 0;

label_0x31df18: ;
    return (BOOL)DYVal();
}

// [0x31df28..0x31e018]
- (BOOL)modernSource {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(self + 0x17940)) goto label_0x31dfe0;
    r1 = hook_or_fn_0x336af8(*(self + 0x17940), @"roomModel");
    r2 = hook_or_fn_0x2f7764(r1, @"roomModel");
    r3 = [(self + 0x17000)[0xa10] isEqual:r2];
    if (!r3) goto label_0x31dfe8;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, *(self + 0x17940), 0x88be90, r2);
    r5 = [(self + 0x17000)[0xa18] isEqual:r4];
    if (!r5) goto label_0x31dff0;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, *(self + 0x17940), 0x88be94, r4);
    goto label_0x31dff4;

label_0x31dfe0: ;
    goto label_0x31e008;

label_0x31dfe8: ;
    goto label_0x31dffc;

label_0x31dff0: ;
    return 0;

label_0x31dff4: ;
label_0x31dffc: ;
label_0x31e008: ;
    return (BOOL)DYVal();
}

// [0x31e018..0x31e264]
- (BOOL)nativeEntranceAttached {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v0;
    r1 = [self canDiscover];
    if (!r1) goto label_0x31e0d4;
    r2 = [self modernSource];
    r3 = hook_or_fn_0x336af8(*(self + ((r2 != 0) ? (0x17920 + 0x20) : 0x17920)), @"smallRedEnvelopeView");
    r4 = [UIView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x31e160;
    r6 = [(id)r3 window];
    r7 = [(id)*(self + 0x17918) viewIfLoaded];
    r8 = [(id)r7 window];
    if (r6 == r8) goto label_0x31e0dc;
    goto label_0x31e164;

label_0x31e0d4: ;
    goto label_0x31e16c;

label_0x31e0dc: ;
    r9 = [(id)*(0 + 0x17918) viewIfLoaded];
    r10 = [(id)r3 isDescendantOfView:r9];
    if (!r10) goto label_0x31e160;
    r11 = [0 modernSource];
    if (!r11) goto label_0x31e178;
    r12 = hook_or_fn_0x336af8(*(self + ((r2 != 0) ? (0x17920 + 0x20) : 0x17920)), @"shortTouchItem", r9);
    r13 = hook_or_fn_0x336af8(r12, @"view", r9);
    if (r13 == r3) goto label_0x31e180;
    goto label_0x31e0cc;

label_0x31e160: ;

label_0x31e16c: ;
    return v0;

label_0x31e178: ;
    goto label_0x31e164;
    r14 = [(id)r3 superview];
    if (!r14) goto label_0x31e1f4;
    r15 = [(id)*(1 + 0x17918) viewIfLoaded];
    if (r14 == r15) goto label_0x31e1f4;
    if (!DY_SDK_CALL(NSClassFromString, @"IESLiveShortTouchActionCell")) goto label_0x31e1d8;
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, DY_SDK_CALL(NSClassFromString, @"IESLiveShortTouchActionCell"));
    if ((r16 & 1)) goto label_0x31e1fc;

label_0x31e1d8: ;
    r17 = [(id)r14 superview];
    if (r17) goto label_0x31e1a4;

label_0x31e1f4: ;
    goto label_0x31e0c8;

label_0x31e1fc: ;
    r18 = [UITableViewCell class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x31e23c;
    r20 = hook_or_fn_0x336af8(r17, @"item");
    if (r20 == r12) goto label_0x31e244;
    goto label_0x31e0c4;

label_0x31e23c: ;
    goto label_0x31e0c8;

label_0x31e244: ;
    r21 = [(id)r17 contentView];
    r22 = [(id)r3 isDescendantOfView:r21];
    goto label_0x31e0c0;

label_0x31e0c0: ;
label_0x31e0c4: ;
label_0x31e0c8: ;
label_0x31e0cc: ;
label_0x31e164: ;
label_0x31e180: ;
label_0x31e1a4: ;
    return (BOOL)DYVal();
}

// [0x31e264..0x31e470]
- (BOOL)nativeEntranceAvailable {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = [self nativeEntranceAttached];
    if (!r1) goto label_0x31e3a4;
    r2 = [self modernSource];
    r3 = hook_or_fn_0x336af8(*(self + ((r2 != 0) ? (0x17920 + 0x20) : 0x17920)), @"smallRedEnvelopeView");
    r4 = [(id)*(self + 0x17918) viewIfLoaded];
    r5 = hook_or_fn_0x32dfe8(r3, r4);
    if (!r5) goto label_0x31e458;
    r6 = [(id)r3 superview];
    if (!r6) goto label_0x31e34c;
    r7 = [(id)*(self + 0x17918) viewIfLoaded];
    if (r6 == r7) goto label_0x31e34c;
    if (!DY_SDK_CALL(NSClassFromString, @"IESLiveShortTouchActionCell")) goto label_0x31e330;
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, DY_SDK_CALL(NSClassFromString, @"IESLiveShortTouchActionCell"));
    if ((r8 & 1)) goto label_0x31e3b4;

label_0x31e330: ;
    r9 = [(id)r6 superview];
    if (r9) goto label_0x31e2fc;

label_0x31e350: ;
    if (!DY_SDK_CALL(NSClassFromString, @"IESLiveRedEnvelopeLynxBaseView")) goto label_0x31e3ac;
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, DY_SDK_CALL(NSClassFromString, @"IESLiveRedEnvelopeLynxBaseView"));
    if (!(r10 & 1)) goto label_0x31e3ac;
    r11 = hook_or_fn_0x336af8(r3, @"hybridContainer");
    r12 = [UIView class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12);
    if (!(r13 & 1)) goto label_0x31e424;
    r14 = hook_or_fn_0x32dfe8(r11, r3);
    if (!(r14 & 1)) goto label_0x31e424;
    goto label_0x31e428;

label_0x31e3a4: ;
    goto label_0x31e464;

label_0x31e3ac: ;
    goto label_0x31e45c;

label_0x31e3b4: ;
    r15 = [(id)r11 superview];
    if (!r15) goto label_0x31e420;
    r16 = [(id)*(1 + 0x17918) viewIfLoaded];
    if (r15 == r16) goto label_0x31e420;
    r17 = [UITableView class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r17);
    if ((r18 & 1)) goto label_0x31e430;
    r19 = [(id)r15 superview];
    if (r19) goto label_0x31e3d0;

label_0x31e424: ;
    goto label_0x31e45c;

label_0x31e430: ;
    r20 = [(id)r19 visibleCells];
    r21 = [(id)r20 containsObject:r11];
    if ((r21 & 1)) goto label_0x31e350;

label_0x31e458: ;

label_0x31e464: ;
    return 0;

label_0x31e2fc: ;
label_0x31e34c: ;
label_0x31e3d0: ;
label_0x31e420: ;
label_0x31e428: ;
label_0x31e45c: ;
    return (BOOL)DYVal();
}

// [0x31e470..0x31e5c0]
- (void)updateEntranceTouchObserver {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30, local_0x38;
    r1 = [self modernSource];
    r2 = [self nativeEntranceAttached];
    if (!r2) goto label_0x31e4c0;
    r3 = hook_or_fn_0x336af8(*(self + ((r1 != 0) ? (0x17920 + 0x20) : 0x17920)), @"smallRedEnvelopeView");
    goto label_0x31e4c4;

label_0x31e4c0: ;

label_0x31e4c4: ;
    r4 = [self[0x17a58] view];
    if (r4 == 0) goto label_0x31e598;
    r5 = [self[0x17a58] view];
    r6 = [(id)r5 removeGestureRecognizer:self[0x17a58]];
    self[0x17a58] = 0;
    if (!0) goto label_0x31e598;
    r7 = [DY778REPanelTouchObserver new];
    r8 = [(id)r7 setCancelsTouchesInView:0];
    r9 = [(id)r7 setDelaysTouchesBegan:0];
    r10 = [(id)r7 setDelaysTouchesEnded:0];
    *&local_0x38 = /* weak */ self;
    *&local_0x30 = /* weak */ 0;
    r11 = [(id)r7 setTouched:&local_0x0];
    self[0x17a58] = r7;
    r12 = [0 addGestureRecognizer:r7];
    return;
    goto label_0x31e5ac;
    r13 = __Unwind_Resume(*(self + ((r1 != 0) ? (0x17920 + 0x20) : 0x17920)), &local_0x30, r7);

label_0x31e598: ;
label_0x31e5ac: ;
    return;
}

// [0x31e5c0..0x31e8e0]
- (BOOL)currentBox:(id)currentBox {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, tmp27, tmp28;
    DYVal v9;
    double d10 = 0.0, d8 = 0.0;
    r1 = currentBox.length;
    if (!r1) goto label_0x31e704;
    r2 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:currentBox];
    if (!r2) goto label_0x31e704;
    r3 = [self modernSource];
    r4 = [(self + 0x17000)[0x9b8] objectForKeyedSubscript:currentBox];
    r5 = [(id)r4 integerValue];
    r6 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:currentBox];
    r7 = hook_or_fn_0x336af8(r6, @"info", currentBox);
    r8 = DY_SDK_CALL(CACurrentMediaTime, r6, @"info", currentBox);
    r9 = [(self + 0x17000)[0x970] objectForKeyedSubscript:currentBox];
    r10 = [(id)r9 objectForKeyedSubscript:@"deadline"];
    r11 = [(id)r9 objectForKeyedSubscript:@"deadline"];
    r12 = [(id)r11 doubleValue];
    r13 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:currentBox];
    if (r13) goto label_0x31e730;
    if ((r5 - 5) hi -4) goto label_0x31e730;
    r14 = hook_or_fn_0x336ba8(r7, @"isTimeOut", currentBox);
    r15 = [(id)r14 boolValue];
    if (!(r15 & 1)) goto label_0x31e70c;
    goto label_0x31e72c;

label_0x31e704: ;
    goto label_0x31e884;

label_0x31e70c: ;
    r16 = hook_or_fn_0x336ba8(1, @"isConsumed");
    r17 = [(id)r16 boolValue];

label_0x31e73c: ;
    if (0 >= (self + 0x17000)[0x808]) goto label_0x31e7b8;
    r18 = hook_or_fn_0x32c49c((0 + 8), ((0 + 0) + 8));
    if (!r18) goto label_0x31e7ac;
    r19 = currentBox.UTF8String;
    r20 = DY_SDK_CALL(strcmp, ((0 + 0) + 0xc8), r19);
    if (r20) goto label_0x31e7ac;
    if ((0 + 0)[0x152] != 1) goto label_0x31e7ac;
    if (((0 + 0)[0x156] & 1)) goto label_0x31e7a8;

label_0x31e7a8: ;

label_0x31e7ac: ;
    goto label_0x31e73c;

label_0x31e7b8: ;
    r21 = [0 baseGate];
    if (!(r3 & 1)) goto label_0x31e80c;
    r22 = [(self + 0x17000)[0x978] containsObject:currentBox];
    r23 = [(self + 0x17000)[0x968] objectForKeyedSubscript:@"at"];
    r24 = [(id)r23 doubleValue];
    r25 = [0 freshDiscovery];
    if (r25) goto label_0x31e81c;
    goto label_0x31e878;

label_0x31e80c: ;
    r26 = [(self + 0x17000)[0x9e8] containsObject:currentBox];

label_0x31e81c: ;
    if ((v9 & 1)) goto label_0x31e878;
    if ((((r21 != 0) > 9218868437227405311) & 1)) goto label_0x31e87c;
    tmp27 = ((((r21 != 0) > 9218868437227405311) >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff));
    tmp28 = ((v9 != 0x7ff0000000000000) ? ((((r21 != 0) > 9218868437227405311) >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    if (!(tmp27 & 1)) goto label_0x31e8a0;

label_0x31e870: ;
    goto label_0x31e87c;

label_0x31e878: ;
    return 0;

label_0x31e8a0: ;
    if ((d8 <= d10) != 1) goto label_0x31e87c;
    if ((d8 <= d10) > 9218868437227405311) goto label_0x31e870;
    goto label_0x31e87c;

label_0x31e72c: ;
label_0x31e730: ;
label_0x31e87c: ;
label_0x31e884: ;
    return (BOOL)DYVal();
}

// [0x31e8e0..0x31e910]
- (BOOL)boxAvailable:(id)boxAvailable {
    DYVal r1;
    DYVal v0;
    r1 = [self currentBox:boxAvailable];
    if (!r1) goto label_0x31e908;
    return [self nativeEntranceAvailable];

label_0x31e908: ;
    return v0;
}

// [0x31e910..0x31e9f4]
- (BOOL)leaseBoxAvailable:(id)leaseBoxAvailable {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [self matches:leaseBoxAvailable];
    if (!r1) goto label_0x31e970;
    r2 = [leaseBoxAvailable box];
    r3 = [self currentBox:r2];
    if (!r3) goto label_0x31e9dc;
    r4 = [self nativeEntranceAttached];
    if (!r4) goto label_0x31e970;
    r5 = [self nativeEntranceAvailable];
    if (!(r5 & 1)) goto label_0x31e978;
    goto label_0x31e9e4;

label_0x31e970: ;
    goto label_0x31e9e4;

label_0x31e978: ;
    r6 = [leaseBoxAvailable quiet];
    r7 = [(id)r6 controller];
    r8 = [(id)r7 viewIfLoaded];
    r9 = [leaseBoxAvailable delivered];
    if (!r9) goto label_0x31e9dc;
    r10 = [leaseBoxAvailable quiet];
    r11 = [(id)r10 ownsView:r8];
    goto label_0x31e9e0;

label_0x31e9dc: ;
    return 0;

label_0x31e9e0: ;
label_0x31e9e4: ;
    return (BOOL)DYVal();
}

// [0x31e9f4..0x31eae0]
- (void)entranceRemoved:(id)entranceRemoved {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v29;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x31ea90;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, entranceRemoved, 0x88be95, 0, 1);
    if (entranceRemoved != *((self + 0x17000) + 0x940)) goto label_0x31ea88;
    r3 = [self clearDiscovery];
    r4 = [NSSet set];
    *((self + 0x17000) + 0x978) = r4;
    if (!(self + 0x17000)[0xa70]) goto label_0x31ea84;
    r5 = [(self + 0x17000)[0xa70] submittedAt];
    if (entranceRemoved != 0.0) goto label_0x31ea84;
    r6 = [self closeOwnedPanel];
    r7 = [(self + 0x17000)[0xa70] setCancelled:1];
    r8 = DY_SDK_CALL(CACurrentMediaTime, r7, 0x88be95, 1, 1);
    r9 = hook_or_fn_0x32c8bc((self + 8), 0x88be95, 1, 1);
    r10 = [self render];
    r11 = [self queueRefresh];
    goto label_0x31eac8;
    *(v29 - 0x28) = /* weak */ entranceRemoved;
    r12 = hook_or_fn_0x32fd74(&local_0x8, (v29 - 0x28), 1, 1);
    return;
    r13 = __Unwind_Resume(entranceRemoved, (v29 - 0x28), 1, 1);

label_0x31ea84: ;
label_0x31ea88: ;
label_0x31ea90: ;
label_0x31eac8: ;
    return;
}

// [0x31eae0..0x31ec44]
- (void)nativeBoxChanged:(id)nativeBoxChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x38;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x31ebac;
    if (!nativeBoxChanged) goto label_0x31ec24;
    if (nativeBoxChanged != *((self + 0x17000) + 0x940)) goto label_0x31ec20;
    r2 = hook_or_fn_0x336af8(nativeBoxChanged, @"roomModel", nativeBoxChanged);
    r3 = hook_or_fn_0x2f7764(r2, @"roomModel", nativeBoxChanged);
    r4 = [(self + 0x17000)[0xa10] isEqual:r3];
    if (!r4) goto label_0x31ec18;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, nativeBoxChanged, 0x88be90, r3);
    r6 = [(self + 0x17000)[0xa18] isEqual:r5];
    if (!r6) goto label_0x31ec14;
    r7 = [self canDiscover];
    if (!r7) goto label_0x31ec24;
    *((self + 0x17000) + 0x909) = 1;
    *((self + 0x17000) + 0x990) = 0;
    r8 = DY_SDK_CALL(CACurrentMediaTime, *((self + 0x17000) + 0x940), 0x88be90, r5);
    *((self + 0x17000) + 0x980) = (nativeBoxChanged + 0.25);
    r9 = [self queueRefresh];
    goto label_0x31ec24;
    *&local_0x38 = /* weak */ nativeBoxChanged;
    if (!nativeBoxChanged) goto label_0x31ebd0;
    r10 = DY_SDK_CALL(objc_getAssociatedObject, nativeBoxChanged, 0x88be94, r5);
    goto label_0x31ebd4;

label_0x31ebd0: ;
    r11 = hook_or_fn_0x32fd74(&local_0x0, &local_0x38);
    goto label_0x31ec24;
    return;
    goto label_0x31ec3c;
    r12 = __Unwind_Resume(nativeBoxChanged, &local_0x38);

label_0x31ebac: ;
label_0x31ebd4: ;
label_0x31ec14: ;
label_0x31ec18: ;
label_0x31ec20: ;
label_0x31ec24: ;
label_0x31ec3c: ;
    return;
}

// [0x31ec44..0x31eddc]
- (BOOL)authorizedBox:(id)authorizedBox {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, tmp12;
    DYVal v30, v8, v9;
    r1 = authorizedBox.length;
    if (!r1) goto label_0x31edc8;
    r2 = hook_or_fn_0x32c070(r1, v30, authorizedBox);
    if (!r2) goto label_0x31edc8;
    r3 = hook_or_fn_0x191bfc(@"redEnvelope.timing", v30, authorizedBox);
    r4 = hook_or_fn_0x191ba4(@"redEnvelope.remainingSeconds", v30, authorizedBox);
    r5 = hook_or_fn_0x191ba4(@"redEnvelope.entrySeconds", v30, authorizedBox);
    r6 = [(id)r3 isEqual:@"remaining"];
    if (!r6) goto label_0x31ecd0;
    r7 = hook_or_fn_0x332d78(r6, v30, @"remaining");
    goto label_0x31ed08;

label_0x31ecd0: ;
    r8 = [(id)r3 isEqual:@"entry"];
    if (!r8) goto label_0x31ecfc;
    r9 = hook_or_fn_0x332d78(r8, @"entry");
    goto label_0x31ed08;

label_0x31ecfc: ;
    if (!(1 & 1)) goto label_0x31ed1c;
    goto label_0x31edcc;
    r10 = [1 entryForBox:authorizedBox];
    if (!r10) goto label_0x31edc8;
    r11 = DY_SDK_CALL(CACurrentMediaTime, r10, authorizedBox);
    if (v8 > 9218868437227405311) goto label_0x31ed5c;
    if (!(r10[0x149] & 1)) goto label_0x31ed5c;

label_0x31ed5c: ;
    tmp12 = (((v9 + 0xfff0000000000000) <= 0x3ff) ? ((((1 + 0x10000) - 1) >= 4503599627370495) ? (0 == 0) : (0 + 1)) : (0 + 1));
    goto label_0x31edcc;

label_0x31edc8: ;
    return 0;

label_0x31ed08: ;
label_0x31ed1c: ;
label_0x31edcc: ;
    return (BOOL)DYVal();
}

// [0x31eddc..0x31ef30]
- (int)nextActionIndex:(double)nextActionIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d8 = 0.0;

label_0x31ee10: ;
    if (0 >= self[0x17808]) goto label_0x31ef24;
    r1 = [NSString stringWithUTF8String:((self + 0) + 0xc8)];
    r2 = hook_or_fn_0x32c49c((self + 8), ((self + 0) + 8), ((self + 0) + 0xc8));
    if (!r2) goto label_0x31eeb0;
    if ((self + 0)[0x150] != 1) goto label_0x31eeb0;
    if (((self + 0)[0x128] - 3) < 5) goto label_0x31eeb0;
    r3 = hook_or_fn_0x32df78(((self + 0) + 8), ((self + 0) + 8), ((self + 0) + 0xc8));
    if (!r3) goto label_0x31eeb0;
    if ((self + 0)[0x140] hi 1) goto label_0x31eeb0;
    if (d8 > (self + 0)[0x168]) goto label_0x31eeb0;
    if ((self + 0)[0x134] hi 7) goto label_0x31eec0;
    if ((self + 0)[0x134] == 7) goto label_0x31eec0;
    goto label_0x31ee10;
    r4 = [self authorizedBox:r1];
    if (!r4) goto label_0x31eeb0;
    r5 = [self boxAvailable:r1];
    if (!(r5 & 1)) goto label_0x31ef00;

label_0x31eed8: ;
    if (((-1 >> 31) & 1)) goto label_0x31eef8;
    if ((self + (0 + 0x178))[0x160] <= (self + 0x160)[376]) goto label_0x31eeb0;

label_0x31eef8: ;
    goto label_0x31eeb0;
    r6 = [self roomQuietReady];
    if (!r6) goto label_0x31eeb0;
    r7 = [self nativeEntranceAttached];
    if (!r7) goto label_0x31eeb0;
    r8 = [self currentBox:r1];
    if (!r8) goto label_0x31eeb0;
    goto label_0x31eed8;

label_0x31ef24: ;
    return (0 + 1);

label_0x31eeb0: ;
label_0x31eec0: ;
label_0x31ef00: ;
    return (int)DYVal();
}

// [0x31ef30..0x31f09c]
- (id)modernPanelFor:(id)modernPanelFor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [modernPanelFor modern];
    if (!r1) goto label_0x31f024;
    r2 = [self matches:modernPanelFor];
    if (!r2) goto label_0x31f024;
    r3 = [modernPanelFor delivered];
    if (!r3) goto label_0x31f024;
    r4 = [modernPanelFor quiet];
    if (!r4) goto label_0x31f024;
    r5 = [modernPanelFor quiet];
    r6 = [(id)r5 controller];
    r7 = [modernPanelFor quiet];
    r8 = [(id)r6 viewIfLoaded];
    r9 = [(id)r7 ownsView:r8];
    if (!r9) goto label_0x31f038;
    r10 = [modernPanelFor room];
    r11 = [modernPanelFor resultOnly];
    if (!r11) goto label_0x31f044;
    r12 = [(self + 0x17000)[0x9f8] allKeys];
    r13 = [NSSet setWithArray:r12];
    goto label_0x31f048;

label_0x31f024: ;
    return 0;
    goto label_0x31f090;

label_0x31f044: ;
    r14 = hook_or_fn_0x332568(r6, r10, (self + 0x17000)[0x978]);
    if (!r11) goto label_0x31f064;
    if (!r14) goto label_0x31f090;
    r15 = [modernPanelFor setContainer:r6];
    *((self + 0x17000) + 0xac0) = r6;
    goto label_0x31f094;

label_0x31f090: ;
    goto label_0x31f028;

label_0x31f028: ;
label_0x31f038: ;
label_0x31f048: ;
label_0x31f064: ;
label_0x31f094: ;
    return (id)DYVal();
}

// [0x31f09c..0x31f154]
- (void)modernOpenedManually:(id)modernOpenedManually {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!modernOpenedManually) goto label_0x31f148;
    if (((self + 0x17000)[0x910] & 1)) goto label_0x31f148;
    if (modernOpenedManually == *((self + 0x17000) + 0x940)) goto label_0x31f0d8;
    goto label_0x31f148;
    r1 = [self modernSource];
    if (!r1) goto label_0x31f148;
    r2 = [self closeRoomQuiet];
    *((self + 0x17000) + 0xa98) = 0;
    r3 = DY_SDK_CALL(CACurrentMediaTime, (self + 0x17000)[0xa98], modernOpenedManually);
    *((self + 0x17000) + 0xaa8) = modernOpenedManually;
    *((self + 0x17000) + 0xab8) = (modernOpenedManually + 8);
    r4 = [self closeOwnedPanel];
    r5 = DY_SDK_CALL(CACurrentMediaTime, r4, modernOpenedManually);
    r6 = hook_or_fn_0x32c828((self + 8), modernOpenedManually);
    r7 = hook_or_fn_0x33c088(r6, modernOpenedManually);
    r8 = [(self + 0x17000)[0xa70] setCancelled:1];
    if (!*(self + 0x17920)) goto label_0x31f148;
    r9 = DY_SDK_CALL(objc_setAssociatedObject, *(self + 0x17920), 0x88be98, 0, 1);
    goto label_0x31f0d0;

label_0x31f148: ;
    return;

label_0x31f0d0: ;
label_0x31f0d8: ;
    return;
}

// [0x31f154..0x31f364]
- (void)notifyResultForBox:(id)notifyResultForBox status:(id)status {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x28;
    DYVal v29;
    r1 = [status isEqual:@"won"];
    if (!(r1 & 1)) goto label_0x31f18c;
    goto label_0x31f1c0;

label_0x31f18c: ;
    r2 = [status isEqual:@"missed"];
    if (!(r2 & 1)) goto label_0x31f1a8;
    goto label_0x31f1c0;

label_0x31f1a8: ;
    r3 = [status isEqual:@"ended"];
    if (!r3) goto label_0x31f338;

label_0x31f1c0: ;
    r4 = [self canDiscover];
    if (!r4) goto label_0x31f338;
    r5 = hook_or_fn_0x190cc4(@"redEnvelope.notifyResult");
    if (!r5) goto label_0x31f338;
    r6 = [NSString stringWithFormat:@"result/%@/%@/%@"];
    r7 = [(self + 0x17000)[0xa48] containsObject:r6];
    if ((r7 & 1)) goto label_0x31f334;
    r8 = [(self + 0x17000)[0xa48] count];
    if (r8 hi 0x3ff) goto label_0x31f334;
    r9 = [(self + 0x17000)[0xa48] addObject:r6];
    r10 = [(self + 0x17000)[0xa10] copy];
    r11 = [(self + 0x17000)[0xa18] copy];
    *(v29 - 0x58) = /* weak */ self;
    r12 = [NSString stringWithFormat:@"%lu/%@"];
    r13 = [status isEqual:@"won"];
    r14 = [(id)*((self + 0x17000) + 0x918) viewIfLoaded];
    r15 = [(id)r14 window];
    r16 = hook_or_fn_0x1928c0(@"redEnvelopeResult", @"红包已抢光或已结束", r13, r15);
    return;
    goto label_0x31f35c;
    r17 = __Unwind_Resume((&local_0x28 + 0x30), @"红包已抢光或已结束", r13, r15);

label_0x31f334: ;
label_0x31f338: ;
label_0x31f35c: ;
    return;
}

// [0x31f364..0x31f648]
- (void)notifyPaidParticipationForBox:(id)notifyPaidParticipationForBox {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x30;
    DYVal v29, v30, w26;
    r1 = notifyPaidParticipationForBox.length;
    if (!r1) goto label_0x31f620;
    r2 = [self canDiscover];
    if (!r2) goto label_0x31f620;
    r3 = hook_or_fn_0x190cc4(@"redEnvelope.notifyResult", v30, notifyPaidParticipationForBox);
    if (!r3) goto label_0x31f620;
    r4 = [self entryForBox:notifyPaidParticipationForBox];
    r5 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:notifyPaidParticipationForBox];
    r6 = hook_or_fn_0x3412e4(r4, r5, (v29 - 0x51));
    if (!r6) goto label_0x31f618;
    r7 = [NSString stringWithFormat:@"paid/%@/%@/%@"];
    if (w26 != 1) goto label_0x31f424;
    goto label_0x31f440;

label_0x31f424: ;
    r8 = [@"price/" stringByAppendingString:r7];

label_0x31f440: ;
    r9 = [(self + 0x17000)[0xa48] containsObject:r7];
    if ((r9 & 1)) goto label_0x31f610;
    r10 = [(self + 0x17000)[0xa48] containsObject:r8];
    if ((r10 & 1)) goto label_0x31f610;
    r11 = [(self + 0x17000)[0xa48] count];
    if (r11 hi 0x4ff) goto label_0x31f610;
    r12 = [(self + 0x17000)[0xa48] addObject:r8];
    if (r4[0x151] != 1) goto label_0x31f4fc;
    r13 = [self progressCounts];
    r14 = [(id)r13 objectForKeyedSubscript:@"grabbed"];
    r15 = [(id)r13 objectForKeyedSubscript:@"conditional"];
    r16 = [(id)r15 stringWithFormat:@"%@/%@"];
    *((self + 0x17000) + 0xa50) = r16;

label_0x31f4fc: ;
    r17 = [(self + 0x17000)[0xa10] copy];
    r18 = [(self + 0x17000)[0xa18] copy];
    *(v29 - 0x60) = /* weak */ self;
    r19 = [NSString stringWithFormat:@"%lu/%@"];
    r20 = [(id)*((self + 0x17000) + 0x918) viewIfLoaded];
    r21 = [(id)r20 window];
    r22 = hook_or_fn_0x1928c0(@"redEnvelopePaid", r6, 1, r21);
    return;
    goto label_0x31f640;
    r23 = __Unwind_Resume((&local_0x30 + 0x38), r6, 1, r21);

label_0x31f610: ;
label_0x31f618: ;
label_0x31f620: ;
label_0x31f640: ;
    return;
}

// [0x31f648..0x31fc08]
- (void)rememberRecord:(id)rememberRecord status:(id)status result:(id)result {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal v0, v2, v9;
    r1 = rememberRecord.length;
    if (!r1) goto label_0x31fbd8;
    r2 = status.length;
    if (!r2) goto label_0x31fbd8;
    r3 = [(self + 0x17000)[0xa18] length];
    if (!r3) goto label_0x31fbd8;
    r4 = [(self + 0x17000)[0xa10] length];
    if (!r4) goto label_0x31fbd8;
    r5 = [NSDate date];
    r6 = [(id)r5 timeIntervalSince1970];
    r7 = [NSString stringWithFormat:@"%@/%@/%@"];

label_0x31f6f8: ;
    r8 = [(self + 0x17000)[0x9d0] count];
    if (0 >= r8) goto label_0x31f7ac;
    r9 = [(self + 0x17000)[0x9d0] objectAtIndexedSubscript:0];
    r10 = [(id)r9 objectForKeyedSubscript:@"account"];
    r11 = [(id)r10 isEqual:(self + 0x17000)[0xa18]];
    if (!r11) goto label_0x31f794;
    r12 = [(id)r9 objectForKeyedSubscript:@"room"];
    r13 = [(id)r12 isEqual:(self + 0x17000)[0xa10]];
    if (!r13) goto label_0x31f790;
    r14 = [(id)r9 objectForKeyedSubscript:@"box"];
    r15 = [(id)r14 isEqual:rememberRecord];
    if ((r15 & 1)) goto label_0x31f7a4;
    goto label_0x31f79c;

label_0x31f79c: ;
    goto label_0x31f6f8;
    if ((0 + 1) != 9223372036854775807) goto label_0x31fbec;

label_0x31f7ac: ;
    r16 = [(self + 0x17000)[0x9d8] objectForKeyedSubscript:r7];

label_0x31f7c8: ;
    r17 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:rememberRecord];
    r18 = hook_or_fn_0x336af8(r17, @"title", rememberRecord);
    r19 = hook_or_fn_0x32bb1c(r18, @"title", rememberRecord);
    r20 = [(id)r19 length];
    if (r20) goto label_0x31f868;
    r21 = hook_or_fn_0x336af8(r17, @"meta", rememberRecord);
    r22 = hook_or_fn_0x336af8(r21, @"titleDesc", rememberRecord);
    r23 = hook_or_fn_0x32bb1c(r22, @"titleDesc", rememberRecord);

label_0x31f868: ;
    r24 = hook_or_fn_0x2f751c(*0x7a3360, @"room");
    r25 = hook_or_fn_0x2f751c(r24, @"roomModel");
    r26 = hook_or_fn_0x2f7764(((r25 == 0) ? r24 : r25), @"roomModel");
    r27 = [(id)r26 isEqual:(self + 0x17000)[0xa10]];
    if ((r27 & 1)) goto label_0x31f924;
    if (*@"mixedPrice") goto label_0x31f8fc;
    r28 = hook_or_fn_0x2f751c(*@"参考单价", @"roomModel", (self + 0x17000)[0xa10]);
    if (*@"mixedPrice") goto label_0x31f91c;

label_0x31f924: ;
    r29 = hook_or_fn_0x336af8(r28, @"title");
    r30 = hook_or_fn_0x32bb1c(r29, @"title");
    r31 = [NSMutableDictionary dictionaryWithDictionary:((v9 == 0) ? NSDictionary0__struct : v9)];
    r32 = [(id)r31 setObject:(self + 0x17000)[0xa18] forKeyedSubscript:@"account"];
    r33 = [(id)r31 setObject:(self + 0x17000)[0xa10] forKeyedSubscript:@"room"];
    r34 = [(id)r31 setObject:rememberRecord forKeyedSubscript:@"box"];
    r35 = [(id)r31 setObject:status forKeyedSubscript:@"status"];
    r36 = [(id)r23 length];
    if (r36) goto label_0x31f9f4;
    r37 = [(id)v0 objectForKeyedSubscript:@"title"];

label_0x31f9f4: ;
    r38 = [(id)r31 setObject:v2 forKeyedSubscript:@"title"];
    if (r36) goto label_0x31fa08;
    r39 = [(id)r30 length];
    if (r39) goto label_0x31fa40;
    r40 = [(id)v0 objectForKeyedSubscript:@"roomTitle"];

label_0x31fa40: ;
    r41 = [(id)r31 setObject:v2 forKeyedSubscript:@"roomTitle"];
    if (r39) goto label_0x31fa54;

label_0x31fa54: ;
    r42 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:rememberRecord];
    if (!r42) goto label_0x31fa9c;
    r43 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:rememberRecord];
    r44 = [(id)r31 setObject:r43 forKeyedSubscript:@"condition"];

label_0x31fa9c: ;
    r45 = hook_or_fn_0x3389a0(v0, r31);
    if (!r45) goto label_0x31fbb4;
    r46 = [(id)r45 isEqualToDictionary:v0];
    if ((r46 & 1)) goto label_0x31fbb4;
    r47 = [(self + 0x17000)[0x9d8] count];
    if (r47 < 0x100) goto label_0x31fafc;
    r48 = [(self + 0x17000)[0x9d8] objectForKeyedSubscript:r7];
    if (r48) goto label_0x31fafc;
    r49 = [(self + 0x17000)[0x9d8] removeAllObjects];

label_0x31fafc: ;
    r50 = [(self + 0x17000)[0x9d8] setObject:r45 forKeyedSubscript:r7];
    if ((1 & 1)) goto label_0x31fb20;
    r51 = [(self + 0x17000)[0x9d0] removeObjectAtIndex:9223372036854775807];

label_0x31fb20: ;
    r52 = [(self + 0x17000)[0x9d0] insertObject:r45 atIndex:0];
    r53 = hook_or_fn_0x338f04((self + 0x17000)[0x9d0], r45, 0);
    r54 = [(id)r53 mutableCopy];
    *((self + 0x17000) + 0x9d0) = r54;
    r55 = NSUserDefaults.standardUserDefaults;
    r56 = [(self + 0x17000)[0x9d0] copy];
    r57 = [(id)r55 setObject:r56 forKey:@"redEnvelope.records"];
    r58 = [(id)r45 objectForKeyedSubscript:@"status"];
    r59 = [(id)r58 notifyResultForBox:rememberRecord status:r58];
    return;

label_0x31fbec: ;
    r60 = [(self + 0x17000)[0x9d0] objectAtIndexedSubscript:9223372036854775807];
    goto label_0x31f7c8;

label_0x31f790: ;
label_0x31f794: ;
label_0x31f7a4: ;
label_0x31f8fc: ;
label_0x31f91c: ;
label_0x31fa08: ;
label_0x31fbb4: ;
label_0x31fbd8: ;
    return;
}

// [0x31fc08..0x31fc8c]
- (void **)entryForBox:(id)entryForBox {
    DYVal r1, r2, r3, r4;
    r1 = entryForBox.length;
    if (!r1) goto label_0x31fc78;

label_0x31fc38: ;
    if (0 >= self[0x17808]) goto label_0x31fc78;
    r2 = hook_or_fn_0x32c49c((self + 8), ((self + 0xc8) - 0xc0));
    if (!r2) goto label_0x31fc6c;
    r3 = entryForBox.UTF8String;
    r4 = DY_SDK_CALL(strcmp, (self + 0xc8), r3);
    if (!r4) goto label_0x31fc7c;

label_0x31fc6c: ;
    goto label_0x31fc38;

label_0x31fc78: ;
    return 0;

label_0x31fc7c: ;
    return (void **)DYVal();
}

// [0x31fc8c..0x3201e8]
- (void)observePage:(id)observePage box:(id)box {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, tmp25;
    DYVal local_0x28, local_0x48, local_0x50, local_0x8;
    DYVal stack_chk_guard, v0, v9;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0;
    r1 = box.length;
    if (!r1) goto label_0x31fdcc;
    r2 = [observePage identified];
    if (!r2) goto label_0x31fdcc;
    r3 = [observePage visible];
    if (!r3) goto label_0x31fdcc;
    r4 = [observePage scan];
    r5 = [(id)r4 complete];
    if (!(r5 & 1)) goto label_0x31fdc4;
    r6 = [self baseGate];
    if (r6) goto label_0x31fdcc;
    r7 = [observePage scan];
    r8 = [(id)r7 conditionText];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x31fda4;
    r10 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:box];
    r11 = [observePage scan];
    r12 = [(id)r11 conditionText];
    r13 = [(id)r10 containsString:r12];
    if ((r13 & 1)) goto label_0x31fdac;
    r14 = [observePage scan];
    r15 = [(id)r14 conditionText];
    r16 = [(self + 0x17000)[0x9c0] setObject:r15 forKeyedSubscript:box];
    r17 = [self entryForBox:box];
    if (!r17) goto label_0x31fde8;
    goto label_0x31fdec;

label_0x31fdc4: ;

label_0x31fdc8: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3201e4;
    return;

label_0x31fde8: ;

label_0x31fdec: ;
    r18 = DY_SDK_CALL(CACurrentMediaTime);
    r19 = [observePage scan];
    r20 = [(id)r19 targets];
    r21 = [(id)r20 count];
    r22 = [observePage scan];
    r23 = [(id)r22 labelCount];
    r24 = [observePage state];
    if (!r17) goto label_0x31fe50;
    if (!(r17[0x151] & 1)) goto label_0x31fe58;

label_0x31fe50: ;
    goto label_0x31fe9c;

label_0x31fe58: ;
    if (r17[0x14f] != 1) goto label_0x31fe94;
    if (((r21 hi r23) ? r21 : r23)) goto label_0x31fe94;
    if (!r17[0x13c]) goto label_0x31fe94;
    tmp25 = ((v9 != 0x7ff0000000000000) ? ((r17[0x13c] >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    if (!(((r17[0x13c] >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x31ff34;

label_0x31fe94: ;
    *(r17 + 0x152) = 0;
    r26 = [observePage state];
    if (((r21 hi r23) ? r21 : r23)) goto label_0x31fdcc;
    if ((r26 - 2) < 3) goto label_0x31febc;
    if (!(r26 == 1)) goto label_0x31fdcc;
    r27 = [observePage state];
    if (r27 != 1) goto label_0x31fed8;
    if (!r17) goto label_0x31fdcc;
    if (r17[0x151] != 1) goto label_0x31fdcc;

label_0x31fed8: ;
    r28 = [observePage state];
    r29 = [NSNumber numberWithInteger:r28];
    r30 = [(self + 0x17000)[0x9b8] setObject:r29 forKeyedSubscript:box];
    r31 = [observePage state];
    if (r31 != 4) goto label_0x31ff1c;
    goto label_0x31ff74;
    r32 = [observePage state];
    if (r32 != 2) goto label_0x31ff58;
    goto label_0x31ff74;

label_0x31ff34: ;
    if (v0 == 1) goto label_0x320198;
    if (v0 != 2) goto label_0x31fe94;

label_0x31ff48: ;
    *(r17 + 0x151) = 1;
    goto label_0x31fe9c;
    r33 = [observePage state];
    r34 = [observePage state];
    if ((r34 - 1) hi 3) goto label_0x31ff98;
    goto label_0x31ff9c;

label_0x31ff98: ;
    r35 = [NSDictionary dictionaryWithObjects:&local_0x50 forKeys:&local_0x48 count:1];
    r36 = [self rememberRecord:box status:((r33 == 3) ? @"ended" : @"pageWaiting") result:r35];
    if (!r17) goto label_0x320154;
    r37 = [observePage state];
    if (r37 != 1) goto label_0x32013c;
    r38 = [observePage waitsForClaim];
    if ((r38 & 1)) goto label_0x320128;
    r39 = [observePage countdown];
    if (@"statusText" > 9218868437227405311) goto label_0x320128;
    r40 = [observePage countdown];
    if (d0 < 0.0) goto label_0x320128;
    r41 = [observePage countdown];
    if (d0 hi 86400) goto label_0x320128;
    r42 = [observePage countdown];
    if (r17[0x14e] != 1) goto label_0x320048;
    if ((d8 + d0) <= r17[0x158]) goto label_0x320050;

label_0x320048: ;
    *(r17 + 0x158) = d1;

label_0x320050: ;
    *(r17 + 0x149) = 257;
    *(r17 + 0x14e) = 1;
    r43 = [NSNumber numberWithDouble:(d0 - d8)];
    r44 = [NSNumber numberWithDouble:(d0 - d8)];
    r45 = [NSNumber numberWithDouble:r17[0x158]];
    r46 = [NSDictionary dictionaryWithObjects:&local_0x28 forKeys:&local_0x8 count:4];
    r47 = [(self + 0x17000)[0x970] setObject:r46 forKeyedSubscript:box];

label_0x320128: ;
    *(r17 + 0x14d) = 1;
    *(r17 + 0x120) = 3;
    goto label_0x320154;

label_0x32013c: ;
    *(r17 + 0x14d) = 0;
    if (r17[0x13c]) goto label_0x320154;
    *(r17 + 0x120) = 1.6976e-313;

label_0x320154: ;
    if (!1) goto label_0x320190;
    r48 = hook_or_fn_0x190cc4(@"redEnvelope.haptics");
    if (!r48) goto label_0x320180;
    r49 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r50 = [(id)r49 impactOccurred];
    r51 = [self notifyPaidParticipationForBox:box];
    r52 = [self notifyProgress];

label_0x320190: ;
    goto label_0x31fdc8;

label_0x320198: ;
    if (r49[0x152] != 1) goto label_0x3201bc;
    if (d8 <= r49[0x170]) goto label_0x3201d0;

label_0x3201bc: ;
    *(r49 + 0x152) = 1;
    *(r49 + 0x170) = d8;
    goto label_0x31fe9c;

label_0x3201d0: ;
    if (d0 > 0.4) goto label_0x31fe50;
    goto label_0x31ff48;

label_0x3201e4: ;

label_0x31fda4: ;
label_0x31fdac: ;
label_0x31fdcc: ;
label_0x31fe9c: ;
label_0x31febc: ;
label_0x31ff1c: ;
label_0x31ff58: ;
label_0x31ff74: ;
label_0x31ff9c: ;
label_0x320180: ;
    return;
}

// [0x3201e8..0x320238]
- (void)recordPage:(id)recordPage lease:(id)lease {
    DYVal r1, r2, r3;
    r1 = [self matches:lease];
    if (!r1) goto label_0x320228;
    r2 = [lease box];
    r3 = [self observePage:recordPage box:r2];
    return;

label_0x320228: ;
    return;
}

// [0x320238..0x3203a0]
- (void)navigateResultPage:(id)navigateResultPage lease:(id)lease {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = [navigateResultPage swiper];
    r2 = hook_or_fn_0x336af8(r1, @"pagerView", navigateResultPage, lease);
    r3 = [lease switchedPage];
    if ((r3 & 1)) goto label_0x320314;
    r4 = [navigateResultPage swiper];
    if (!r4) goto label_0x320314;
    r5 = hook_or_fn_0x336ba8(r2, @"tracking", navigateResultPage, lease);
    r6 = [(id)r5 boolValue];
    if ((r6 & 1)) goto label_0x32030c;
    r7 = hook_or_fn_0x336ba8(r2, @"dragging", navigateResultPage, lease);
    r8 = [(id)r7 boolValue];
    if ((r8 & 1)) goto label_0x320308;
    r9 = hook_or_fn_0x336ba8(r2, @"decelerating", navigateResultPage, lease);
    r10 = [(id)r9 boolValue];
    if (!(r10 & 1)) goto label_0x320328;
    return;

label_0x320328: ;
    r11 = [navigateResultPage swiper];
    r12 = hook_or_fn_0x32c4e4(r11, @"setCurrentIndexWithoutAnimation:", "v", "q");
    if (!r12) goto label_0x320314;
    r13 = [lease setSwitchedPage:1];
    r14 = [navigateResultPage swiper];
    r15 = DY_SDK_CALL(NSSelectorFromString, @"setCurrentIndexWithoutAnimation:", @"setCurrentIndexWithoutAnimation:", 1, "q");
    r16 = [navigateResultPage index];
    r17 = objc_msgSend(r14, r15, r16);
    goto label_0x320310;

label_0x320308: ;
label_0x32030c: ;
label_0x320310: ;
label_0x320314: ;
    return;
}

// [0x3203a0..0x320920]
- (id)readPageForLease:(id)readPageForLease view:(id)view knownIDs:(id)knownIDs {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74;
    DYVal local_0x20, local_0x60, local_0x90, local_0x98, local_0xa0;
    DYVal stack_chk_guard, v2, v30, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x341838(view, v30, readPageForLease, view);
    if (!r1) goto label_0x32084c;
    r2 = DY_SDK_CALL(CACurrentMediaTime, r1, v30, readPageForLease, view);
    r3 = [readPageForLease webPage];
    if (!r3) goto label_0x320448;
    r4 = [(id)r3 webView];
    if (r4 != r1) goto label_0x320444;
    r5 = [(id)r3 identified];
    if (!r5) goto label_0x320444;
    r6 = [(id)r3 complete];
    if (!r6) goto label_0x320444;
    r7 = [readPageForLease webPageAt];
    if ((d8 - readPageForLease) <= 1.5) goto label_0x320898;

label_0x320448: ;
    r8 = [readPageForLease webReadPending];
    if ((r8 & 1)) goto label_0x320534;
    r9 = [readPageForLease webReadAt];
    if ((d8 - d0) < 0.4) goto label_0x320534;
    r10 = [readPageForLease quiet];
    r11 = [(id)r10 ownsView:r1];
    if (!r11) goto label_0x320534;
    r12 = [readPageForLease setWebReadPending:1];
    r13 = [readPageForLease setWebReadAt:1];
    *&local_0x98 = /* weak */ self;
    *&local_0x90 = /* weak */ readPageForLease;
    r14 = [readPageForLease box];
    r15 = [readPageForLease room];
    r16 = hook_or_fn_0x341a2c(r1, r14, r15, &local_0x60);

label_0x320534: ;
    r17 = [DY778REModernPage new];
    r18 = [(id)r17 setCountdown:v2];
    r19 = [readPageForLease webPage];
    if (!r19) goto label_0x3208c8;
    r20 = [(id)r19 webView];
    if (r20 != r1) goto label_0x3208c4;
    r21 = [readPageForLease webPageAt];
    if ((d8 - nan) > 1.5) goto label_0x3208c4;
    r22 = [(id)r19 box];
    r23 = [readPageForLease box];
    r24 = [(id)r22 isEqual:r23];
    if (!r24) goto label_0x3208bc;
    r25 = [(id)r19 room];
    r26 = [readPageForLease room];
    r27 = [(id)r25 isEqual:r26];
    if (!r27) goto label_0x3208b4;
    r28 = [readPageForLease quiet];
    r29 = [(id)r28 ownsView:r1];
    if (!(r29 & 1)) goto label_0x3208c8;
    r30 = [(id)r17 setWebPage:r19];
    r31 = [(id)r17 setCard:r1];
    r32 = [(id)r19 identified];
    r33 = [(id)r17 setIdentified:r32];
    r34 = [(id)r17 setVisible:1];
    r35 = [(id)r19 text];
    r36 = hook_or_fn_0x3407c4(r35, 1);
    r37 = [(id)r17 setState:r36];
    r38 = [(id)r19 errorText];
    r39 = [(id)r38 length];
    if (!r39) goto label_0x3206b4;
    r40 = [(id)r17 setState:5];

label_0x3206b4: ;
    r41 = [(id)r19 text];
    r42 = hook_or_fn_0x3409e8(r41, &local_0x98);
    r43 = [(id)r17 setCountdown:v2];
    r44 = [(id)r17 setWaitsForClaim:v2];
    r45 = [DY778REScan new];
    r46 = [NSMutableArray new];
    r47 = [(id)r45 setTargets:r46];
    r48 = [(id)r19 complete];
    r49 = [(id)r45 setComplete:r48];
    r50 = [(id)r19 texts];
    r51 = [(id)r50 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r51) goto label_0x32078c;

label_0x320744: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x320754;
    r52 = DY_SDK_CALL(objc_enumerationMutation, r50);
    r53 = hook_or_fn_0x32e854((*v8)[0]);
    r54 = hook_or_fn_0x32e904(r45, r53);
    if ((0 + 1) < r51) goto label_0x320748;
    r55 = [(id)r50 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r55) goto label_0x320744;
    r56 = [(id)r19 conditionText];
    r57 = hook_or_fn_0x32f080(r45, r56, &local_0x20, &local_0xa0);
    r58 = [(id)r19 blocked];
    if (!r58) goto label_0x3207dc;
    r59 = [(id)r45 proof];
    if ((*v8)) goto label_0x3207dc;
    r60 = [(id)r45 proof];
    r61 = [(id)r45 setProof:0x600000000];

label_0x3207dc: ;
    r62 = [(id)r19 targets];
    if (r62 != 1) goto label_0x320830;
    r63 = [(id)r19 blocked];
    if ((r63 & 1)) goto label_0x320830;
    r64 = [DY778RETarget new];
    r65 = [(id)r64 setView:r1];
    r66 = [(id)r45 targets];
    r67 = [(id)r66 addObject:r64];

label_0x320830: ;
    r68 = hook_or_fn_0x32ef90(r45);
    r69 = [(id)r17 setScan:r45];
    goto label_0x3208c8;

label_0x32084c: ;
    r70 = [readPageForLease box];
    r71 = [readPageForLease room];
    r72 = hook_or_fn_0x330728(view, r70, r71, @selector(iconOnlyMode));
    goto label_0x3208d0;

label_0x320898: ;
    r73 = [readPageForLease submittedAt];
    if (d9 > 0.0) goto label_0x320448;
    goto label_0x320534;
    if ((*stack_chk_guard) != v8) goto label_0x3208f4;
    return r72;

label_0x3208f4: ;
    goto label_0x32090c;
    goto label_0x32091c;
    r74 = __Unwind_Resume(&local_0x98);

label_0x320444: ;
label_0x320748: ;
label_0x320754: ;
label_0x32078c: ;
label_0x3208b4: ;
label_0x3208bc: ;
label_0x3208c4: ;
label_0x3208c8: ;
label_0x3208d0: ;
label_0x32090c: ;
label_0x32091c: ;
    return (id)DYVal();
}

// [0x320920..0x3209b0]
- (void)notifySubmitted:(id)notifySubmitted {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self matches:notifySubmitted];
    if (!r1) goto label_0x3209a4;
    r2 = [self canDiscover];
    if (!r2) goto label_0x3209a4;
    r3 = [self[0x17a30] count];
    if (r3 hi 0xff) goto label_0x320978;
    r4 = [notifySubmitted box];
    r5 = [self[0x17a30] addObject:r4];

label_0x320978: ;
    r6 = [notifySubmitted box];
    r7 = [self rememberRecord:r6 status:@"submitted" result:@{@"statusText": @"正在确认红包参与状态"}];

label_0x3209a4: ;
    return;
}

// [0x3209b0..0x320dcc]
- (void)claimWebPage:(id)claimWebPage lease:(id)lease {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x20, local_0x50, local_0x58;
    DYVal v0, v1, v2, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self actionGate];
    if (r1) goto label_0x320ae4;
    r2 = [self matches:lease];
    if (!r2) goto label_0x320ae4;
    r3 = [self leaseBoxAvailable:lease];
    if (!r3) goto label_0x320ae4;
    r4 = [lease box];
    r5 = [self authorizedBox:r4];
    if (!(r5 & 1)) goto label_0x320ae0;
    r6 = [claimWebPage webPage];
    r7 = [lease webPage];
    if (r6 != r7) goto label_0x320ad8;
    r8 = [claimWebPage identified];
    if (!r8) goto label_0x320ad8;
    r9 = [claimWebPage visible];
    if (!r9) goto label_0x320ad8;
    r10 = [claimWebPage scan];
    r11 = [(id)r10 complete];
    if (!r11) goto label_0x320ad4;
    r12 = [claimWebPage scan];
    r13 = [(id)r12 failed];
    if ((r13 & 1)) goto label_0x320ad0;
    r14 = [claimWebPage webPage];
    r15 = [(id)r14 blocked];
    if ((r15 & 1)) goto label_0x320acc;
    r16 = [claimWebPage webPage];
    r17 = [(id)r16 targets];
    if (r17 != 1) goto label_0x320ac8;
    r18 = DY_SDK_CALL(CACurrentMediaTime, r17, v30, r4, lease);
    r19 = [lease webPageAt];
    if ((d8 - claimWebPage) <= 1.5) goto label_0x320af4;
    return;

label_0x320af4: ;
    r20 = [lease quiet];
    r21 = [claimWebPage webPage];
    r22 = [(id)r21 webView];
    r23 = [(id)r20 ownsView:r22];
    if (!r23) goto label_0x320ae4;
    r24 = [lease box];
    r25 = [self[0x179f8] objectForKeyedSubscript:r24];
    r26 = hook_or_fn_0x336ba8(r25, @"rushCondition", r24);
    if (!r26) goto label_0x320c00;
    r27 = [(id)r26 doubleValue];
    if (d0 == 0.0) goto label_0x320c00;
    r28 = [claimWebPage scan];
    r29 = hook_or_fn_0x32f7e8(r28, @"rushCondition", r24);
    if (!r29) goto label_0x320bdc;
    goto label_0x320c00;

label_0x320bdc: ;
    r30 = [claimWebPage scan];
    r31 = hook_or_fn_0x32f4b8(r30);
    if (!((v1 >> 8) & 1)) goto label_0x320ae0;

label_0x320c00: ;
    r32 = [lease modern];
    if ((r32 & 1)) goto label_0x320c44;
    r33 = [lease box];
    r34 = [self[0x179f8] objectForKeyedSubscript:r33];
    r35 = [self nativeReady:r34];
    if (!r35) goto label_0x320ae0;

label_0x320c44: ;
    r36 = [lease modern];
    r37 = [lease box];
    r38 = [self[0x179f8] objectForKeyedSubscript:r37];
    if (!(r36 & 1)) goto label_0x320c84;
    r39 = hook_or_fn_0x33fcb4(r38, r37);
    goto label_0x320c88;

label_0x320c84: ;
    r40 = hook_or_fn_0x337f60();

label_0x320c88: ;
    r41 = [claimWebPage scan];
    r42 = hook_or_fn_0x32cad0(v0, v1, r41);
    if (!lease) goto label_0x320cd0;
    r43 = [lease token];
    goto label_0x320cd8;

label_0x320cd0: ;

label_0x320cd8: ;
    r44 = [self commitToken:&local_0x58 proof:r42];
    if (!r44) goto label_0x320ae0;
    if (!((v1 >> 8) & 1)) goto label_0x320d28;
    r45 = [claimWebPage card];
    r46 = [lease setPaidCard:r45];
    r47 = [claimWebPage webPage];
    r48 = [lease setPaidWeb:r47];

label_0x320d28: ;
    r49 = DY_SDK_CALL(CACurrentMediaTime);
    r50 = [lease setSubmittedAt:v2];
    *&local_0x58 = /* weak */ self;
    *&local_0x50 = /* weak */ lease;
    r51 = [claimWebPage webPage];
    r52 = hook_or_fn_0x342538(r51, &local_0x20);
    goto label_0x320ae0;
    goto label_0x320dc0;
    r53 = __Unwind_Resume((&local_0x20 + 0x20), &local_0x20);

label_0x320ac8: ;
label_0x320acc: ;
label_0x320ad0: ;
label_0x320ad4: ;
label_0x320ad8: ;
label_0x320ae0: ;
label_0x320ae4: ;
label_0x320dc0: ;
    return;
}

// [0x320dcc..0x320e40]
- (BOOL)roomQuietReady {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!self[0x17a78]) goto label_0x320df8;
    r1 = [self[0x17a78] stopped];
    if (!(r1 & 1)) goto label_0x320e00;

label_0x320df8: ;
    goto label_0x320e38;

label_0x320e00: ;
    r2 = [self[0x17a78] controller];
    r3 = [(id)r2 viewIfLoaded];
    r4 = [self[0x17a78] ownsView:r3];

label_0x320e38: ;
    return v0;
}

// [0x320e40..0x320e74]
- (void)closeRoomQuiet {
    DYVal r1;
    self[0x17a78] = 0;
    r1 = [self[0x17a78] cancel];
    return;
}

// [0x320e74..0x320ffc]
- (BOOL)officialVisible {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [(id)*(self + 0x17a80) viewIfLoaded];
    if (!*(self + 0x17a80)) goto label_0x320f60;
    r2 = [(self + 0x17000)[0xa88] isEqual:(self + 0x17000)[0xa10]];
    if (!r2) goto label_0x320f60;
    r3 = [(self + 0x17000)[0xa90] isEqual:(self + 0x17000)[0xa18]];
    if (!r3) goto label_0x320f60;
    r4 = [(id)r1 window];
    if (!r4) goto label_0x320f78;
    r5 = [(id)r1 window];
    r6 = [(id)r5 windowScene];
    r7 = [(id)*((self + 0x17000) + 0x918) viewIfLoaded];
    r8 = [(id)r7 window];
    r9 = [(id)r8 windowScene];
    if (r6 == r9) goto label_0x320f80;
    goto label_0x320fdc;

label_0x320f60: ;
    return 0;

label_0x320f78: ;
    goto label_0x320ff4;
    r10 = [(id)*(0 + 0x17a80) isBeingDismissed];
    if (!(r10 & 1)) goto label_0x320f98;
    goto label_0x320fd8;
    r11 = [(id)*(0 + 0x17a80) isMovingFromParentViewController];
    if (!(r11 & 1)) goto label_0x320fb0;
    goto label_0x320fd4;

label_0x320fb0: ;
    r12 = [(id)r1 window];
    r13 = hook_or_fn_0x32dfe8(r1, r12);
    goto label_0x320f64;

label_0x320f64: ;
label_0x320f80: ;
label_0x320f98: ;
label_0x320fd4: ;
label_0x320fd8: ;
label_0x320fdc: ;
label_0x320ff4: ;
    return (BOOL)DYVal();
}

// [0x320ffc..0x321228]
- (void)officialContainer:(id)officialContainer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v30;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x32121c;
    r2 = [self canDiscover];
    if (!r2) goto label_0x32121c;
    r3 = hook_or_fn_0x32f890(officialContainer, v30, officialContainer);
    if (!r3) goto label_0x321218;
    r4 = [(self + 0x17000)[0xa78] controller];
    if (r3 == r4) goto label_0x321214;
    r5 = [(self + 0x17000)[0xa70] quiet];
    r6 = [(id)r5 controller];
    if (r3 == r6) goto label_0x32120c;
    r7 = [(id)r3 viewIfLoaded];
    r8 = [(id)r7 window];
    if (!r8) goto label_0x321208;
    r9 = [(id)r3 viewIfLoaded];
    r10 = [(id)r9 window];
    r11 = [(id)r10 windowScene];
    r12 = [(id)*((self + 0x17000) + 0x918) viewIfLoaded];
    r13 = [(id)r12 window];
    r14 = [(id)r13 windowScene];
    if (r11 != r14) goto label_0x321218;
    if (*(self + 0x17a80) == r3) goto label_0x321218;
    r15 = [self closeOwnedPanel];
    r16 = [self closeRoomQuiet];
    r17 = DY_SDK_CALL(CACurrentMediaTime, r16, v30, officialContainer);
    r18 = hook_or_fn_0x32c828((self + 8), v30, officialContainer);
    r19 = [(self + 0x17000)[0xa70] setCancelled:1];
    *(self + 0x17a80) = /* weak */ r3;
    r20 = [(self + 0x17000)[0xa10] copy];
    *((self + 0x17000) + 0xa88) = r20;
    r21 = [(self + 0x17000)[0xa18] copy];
    *((self + 0x17000) + 0xa90) = r21;
    *((self + 0x17000) + 0xab8) = 0;
    *((self + 0x17000) + 0xa98) = 0;
    r22 = DY_SDK_CALL(CACurrentMediaTime, (self + 0x17000)[0xa98], r3, 1);
    *((self + 0x17000) + 0xaa8) = officialContainer;
    if ((self + 0x17000)[0x900] != 14) goto label_0x3211fc;
    r23 = hook_or_fn_0x32c3c4((self + 8), r3, 1);

label_0x3211fc: ;
    r24 = [self queueRefresh];
    goto label_0x321218;

label_0x32121c: ;
    return;

label_0x321208: ;
label_0x32120c: ;
label_0x321214: ;
label_0x321218: ;
    return;
}

// [0x321228..0x321844]
- (void)officialTouch:(id)officialTouch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    double d0 = 0.0, d8 = 0.0;
    if (((self + 0x17000)[0x90c] & 1)) goto label_0x321714;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x321714;
    r2 = [self canDiscover];
    if (!r2) goto label_0x321714;
    r3 = hook_or_fn_0x336af8(officialTouch, @"eventName", officialTouch);
    r4 = hook_or_fn_0x32bb1c(r3, @"eventName", officialTouch);
    r5 = [@[@"tap", @"click"] containsObject:r4];
    if (!r5) goto label_0x321710;
    r6 = hook_or_fn_0x336af8(officialTouch, @"eventTarget", r4);
    r7 = hook_or_fn_0x336af8(r6, @"view", r4);
    r8 = [UIView class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, r4);
    if (!(r9 & 1)) goto label_0x321708;
    r10 = [(id)r7 window];
    if (!r10) goto label_0x321708;
    r11 = [self officialVisible];
    if ((r11 & 1)) goto label_0x321370;
    if (!r7) goto label_0x321368;

label_0x321314: ;
    if (0 hi 47) goto label_0x321368;
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController"));
    if (!(r12 & 1)) goto label_0x32133c;
    r13 = hook_or_fn_0x332568(r7, (self + 0x17000)[0xa10], (self + 0x17000)[0x978]);
    if (r13) goto label_0x321360;

label_0x32133c: ;
    r14 = [(id)r7 nextResponder];
    if (!r14) goto label_0x321368;
    goto label_0x321314;
    r15 = [self officialContainer:r14];
    r16 = [self officialVisible];
    if (!r16) goto label_0x321708;
    r17 = [(id)*((self + 0x17000) + 0xa80) viewIfLoaded];
    r18 = [(id)r7 isDescendantOfView:r17];
    if (!r18) goto label_0x321708;
    r19 = DY_SDK_CALL(CACurrentMediaTime, *((self + 0x17000) + 0xa80), r17);
    *((self + 0x17000) + 0xaa8) = d0;
    *((self + 0x17000) + 0xa98) = 0;
    r20 = [(self + 0x17000)[0x9f8] allKeys];
    r21 = [NSSet setWithArray:r20];
    r22 = [@[@"tap", @"click"] containsObject:((r4 == 0) ? @"" : r4)];
    if (!r22) goto label_0x321664;
    r23 = [(id)r21 count];
    if (!r23) goto label_0x321664;
    r24 = [NSHashTable hashTableWithOptions:512];
    if (!r6) goto label_0x32166c;

label_0x32144c: ;
    if (0 hi 31) goto label_0x32166c;
    r25 = [(id)r24 containsObject:r6];
    if ((r25 & 1)) goto label_0x321680;
    r26 = [(id)r24 addObject:r6];
    r27 = hook_or_fn_0x336af8(r6, @"eventSet", r6);
    if ((0 & 1)) goto label_0x321584;
    r28 = [NSDictionary class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28, r6);
    if (!(r29 & 1)) goto label_0x32158c;
    r30 = [(id)r27 objectForKey:r4];
    if (!r30) goto label_0x32158c;
    r31 = hook_or_fn_0x33f8b0(r6, r28, r4);
    r32 = [(id)r31 UTF8String];
    r33 = hook_or_fn_0x3406c8(r32, "抢", r4);
    if ((r33 & 1)) goto label_0x321580;
    r34 = hook_or_fn_0x3406e4(r32, "抢", r4);
    if (!r34) goto label_0x32150c;
    if ((*r32) != 0xe6) goto label_0x32150c;
    if (r32[0x1] != 0x8a) goto label_0x32150c;
    if (r32[0x2] == 0xa2) goto label_0x321580;

label_0x32150c: ;
    r35 = hook_or_fn_0x3406c8(r32, "抢红包");
    if ((r35 & 1)) goto label_0x321580;
    r36 = hook_or_fn_0x3406c8(r32, "立即抢");
    if ((r36 & 1)) goto label_0x321580;
    r37 = hook_or_fn_0x3406c8(r32, "领取");
    if ((r37 & 1)) goto label_0x321580;
    r38 = hook_or_fn_0x3406c8(r32, "立即领取");
    if ((r38 & 1)) goto label_0x321580;
    r39 = hook_or_fn_0x3406c8(r32, "领取红包");
    if ((r39 & 1)) goto label_0x321580;
    r40 = hook_or_fn_0x3406c8(r32, "免费领取");
    if (!r40) goto label_0x321640;

label_0x321584: ;
    goto label_0x321590;

label_0x32158c: ;

label_0x321590: ;
    r41 = hook_or_fn_0x336af8(r6, @"idSelector");
    r42 = hook_or_fn_0x33eec4(r41, @"idSelector");
    if (!r42) goto label_0x3215f4;
    r43 = [(id)r21 containsObject:r42];
    if (!r43) goto label_0x3215f4;
    if (!0) goto label_0x3215e0;
    r44 = [0 isEqual:r42];
    if (!r44) goto label_0x321638;
    goto label_0x3215f8;

label_0x3215f4: ;
    if (!1) goto label_0x321658;
    r45 = hook_or_fn_0x336af8(r6, @"parent");
    if (r45) goto label_0x32144c;
    goto label_0x32166c;

label_0x321638: ;
    goto label_0x3215f8;

label_0x321640: ;
    r46 = hook_or_fn_0x3406c8(r24, "免费无条件领取");
    if ((r46 & 1)) goto label_0x321584;

label_0x321658: ;
    goto label_0x321684;

label_0x321664: ;
    goto label_0x321698;

label_0x32166c: ;
    goto label_0x321688;

label_0x321680: ;

label_0x321684: ;
    if (!0) goto label_0x321700;
    r47 = [self entryForBox:0];
    if (!r47) goto label_0x321700;
    r48 = [self actionGate];
    if (r48) goto label_0x321700;
    r49 = [(self + 0x17000)[0xa18] UTF8String];
    r50 = DY_SDK_CALL(strcmp, ((self + 0x17000) + 0x810), r49, 0);
    if (r50) goto label_0x321700;
    r51 = [(self + 0x17000)[0xa10] UTF8String];
    r52 = DY_SDK_CALL(strcmp, ((self + 0x17000) + 0x870), r51, 0);
    if (!r52) goto label_0x321720;

label_0x321714: ;
    return;

label_0x321720: ;
    if (((self + 0x17000)[0x8e4] & 1)) goto label_0x321750;
    r53 = [(self + 0x17000)[0xa18] UTF8String];
    r54 = [(self + 0x17000)[0xa10] UTF8String];
    r55 = hook_or_fn_0x32c758((self + 8), r53, r54);
    if (!r55) goto label_0x321700;

label_0x321750: ;
    r56 = DY_SDK_CALL(CACurrentMediaTime);
    if ((self + 0x17000)[0x8e4] != 1) goto label_0x321700;
    if ((((r47 - (self + 8)) >> 31) & 1)) goto label_0x321700;
    if ((self + 0x17000)[0x900]) goto label_0x321700;
    if ((self + 0x17000)[0x808] ls (r47 - (self + 8))) goto label_0x321700;
    if ((self + 0x17000)[0x808] != -1) goto label_0x321700;
    if ((self + 0x17000)[0x8f8] != 1) goto label_0x3217d8;
    if (d8 < (self + 0x17000)[0x8f0]) goto label_0x321700;

label_0x3217d8: ;
    r57 = hook_or_fn_0x32c49c((self + 8), r53);
    if (!r57) goto label_0x321700;
    if ((r53[0x14f] & 1)) goto label_0x321700;
    r58 = hook_or_fn_0x32c828((self + 8), r53);
    *(r53 + 0x13c) = 1;
    *(r53 + 0x14f) = 1;
    *(r53 + 0x120) = 1.4822e-323;
    *(r53 + 0x152) = 0;
    *((self + 0x17000) + 0x8f0) = d8;
    *((self + 0x17000) + 0x8f8) = 1;
    r59 = [(self + 0x17000)[0xa30] addObject:0];
    *(r47 + 0x152) = 0;
    r60 = [self rememberRecord:0 status:@"submitted" result:@{@"statusText": @"正在确认红包参与状态"}];
    goto label_0x321700;

label_0x321360: ;
label_0x321368: ;
label_0x321370: ;
label_0x321580: ;
label_0x3215e0: ;
label_0x3215f8: ;
label_0x321688: ;
label_0x321698: ;
label_0x321700: ;
label_0x321708: ;
label_0x321710: ;
    return;
}

// [0x321844..0x321f1c]
- (BOOL)driveOfficial {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x68;
    DYVal stack_chk_guard, v0, v1, v29, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self officialVisible];
    if (!(r1 & 1)) goto label_0x321974;
    r2 = [self actionGate];
    if (r2) goto label_0x321984;
    r3 = [self modernSource];
    if (!r3) goto label_0x321984;
    r4 = [(self + 0x17000)[0x9f8] allKeys];
    r5 = [NSSet setWithArray:r4];
    r6 = [(id)*(self + 0x17a80) viewIfLoaded];
    r7 = hook_or_fn_0x331f14(r6, r5, r4);
    if (!r7) goto label_0x321964;
    r8 = hook_or_fn_0x330728(r6, r7, (self + 0x17000)[0xa10], r5);
    r9 = [(id)r8 identified];
    if (!r9) goto label_0x32195c;
    r10 = [(id)r8 visible];
    if (!r10) goto label_0x32195c;
    r11 = [(id)r8 scan];
    r12 = [(id)r11 complete];
    if (!r12) goto label_0x321958;
    r13 = [(id)r8 scan];
    r14 = [(id)r13 failed];
    if (!(r14 & 1)) goto label_0x3219a4;
    *((self + 0x17000) + 0xa98) = 0;
    goto label_0x321984;

label_0x321974: ;
    *((self + 0x17000) + 0xa80) = /* weak */ 0;
    *((self + 0x17000) + 0xa98) = 0;
    if ((*stack_chk_guard) != (self + 0x17000)) goto label_0x321ea0;
    return r1;

label_0x3219a4: ;
    r15 = hook_or_fn_0x3320c4(r8);
    if ((r15 & 1)) goto label_0x32195c;
    r16 = [self observePage:r8 box:r7];
    r17 = [self entryForBox:r7];
    if (!r17) goto label_0x321960;
    if (r17[0x13c]) goto label_0x321960;
    if ((r17[0x120] - 3) < 5) goto label_0x321960;
    r18 = [(self + 0x17000)[0x978] containsObject:r7];
    if (!r18) goto label_0x321960;
    r19 = [self freshDiscovery];
    if (!r19) goto label_0x321960;
    r20 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:r7];
    r21 = hook_or_fn_0x33fcb4(r20, r7, r7);
    r22 = [(id)r8 scan];
    r23 = hook_or_fn_0x32cad0(r21, v1, r22, r7);
    if (v1 hi 7) goto label_0x321b04;
    if (v1 == 7) goto label_0x321b04;
    *(r17 + 0x120) = 5;
    *(r17 + 0x124) = v1;
    r24 = hook_or_fn_0x32b9dc(v1, v1, r22, r7);
    r25 = [NSNumber numberWithUnsignedInt:v1];
    r26 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:(v29 - 0x90) count:2];
    r27 = [self rememberRecord:r7 status:@"condition" result:r26];
    r28 = [self notifyProgress];
    goto label_0x321960;

label_0x321b04: ;
    r29 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:r7];
    r30 = hook_or_fn_0x336ba8(r29, @"rushCondition", r7);
    if (!r30) goto label_0x321b58;
    r31 = [(id)r30 doubleValue];
    if (d0 == 0.0) goto label_0x321b58;
    if (!v1) goto label_0x321ec0;

label_0x321b58: ;
    r32 = hook_or_fn_0x32c70c(r25, v1);
    if (r32) goto label_0x321ec0;
    r33 = [(id)r8 scan];
    r34 = [(id)r33 targets];
    r35 = [(id)r34 count];
    if (r35 != 1) goto label_0x321e94;
    r36 = [(id)r8 waitsForClaim];
    if ((r36 & 1)) goto label_0x321ec0;
    r37 = [(id)r8 scan];
    r38 = [(id)r37 targets];
    r39 = [(id)r38 firstObject];
    r40 = DY_SDK_CALL(CACurrentMediaTime, r37, v1);
    r41 = [(id)r39 lynxUI];
    r42 = hook_or_fn_0x336ba8(r41, @"signature");
    r43 = [(id)r39 eventTarget];
    r44 = hook_or_fn_0x336ba8(r43, @"signature");
    r45 = [(id)r8 scan];
    r46 = [(id)r45 conditionText];
    r47 = [NSString stringWithFormat:@"%@/%@/%@/%@"];
    r48 = [(self + 0x17000)[0xa98] isEqual:r47];
    if (!(r48 & 1)) goto label_0x321ea4;
    if ((d8 - (self + 0x17000)[0xaa0]) > 0.4) goto label_0x321eb8;
    if ((d8 - (self + 0x17000)[0xaa8]) > 0.7) goto label_0x321eb8;
    r49 = hook_or_fn_0x32dcdc((self + 8), @"signature", (v29 - 0xa8));
    if (!r49) goto label_0x321eb8;
    r50 = hook_or_fn_0x32cb5c((self + 8), (v29 - 0xa8), (v29 - 0xa8));
    *(v29 - 0xb0) = /* weak */ self;
    *((self + 0x17000) + 0x90c) = 1;
    r51 = hook_or_fn_0x32d650(r39, r6, 0, &local_0x68);
    *((self + 0x17000) + 0x90c) = 0;
    if (!r51) goto label_0x321e5c;
    *(r17 + 0x14f) = 1;
    r52 = [(self + 0x17000)[0xa30] addObject:r7];
    *(r17 + 0x152) = 0;
    r53 = [self rememberRecord:r7 status:@"submitted" result:@{@"statusText": @"正在确认红包参与状态"}];

label_0x321e5c: ;
    r54 = DY_SDK_CALL(CACurrentMediaTime);
    r55 = hook_or_fn_0x32fa00((self + 8), (v29 - 0xa8), ((r51 != 0) ? 0 : 15), 0);
    *((self + 0x17000) + 0xa98) = 0;
    goto label_0x321eb8;
    goto label_0x321ec0;

label_0x321ea0: ;
    *((self + 0x17000) + 0xa98) = r47;
    *((self + 0x17000) + 0xaa0) = d8;
    goto label_0x321960;
    if (!w1) goto label_0x321f18;
    r56 = DY_SDK_CALL(objc_begin_catch, r30);
    *((self + 0x17000) + 0x90c) = 0;
    r57 = DY_SDK_CALL(objc_exception_rethrow, r56);
    r58 = DY_SDK_CALL(objc_end_catch, r57);
    goto label_0x321f08;
    if (!w1) goto label_0x321f14;
    r59 = DY_SDK_CALL(objc_terminate, r58);
    goto label_0x321f18;

label_0x321f14: ;
    r60 = __Unwind_Resume(v0);

label_0x321958: ;
label_0x32195c: ;
label_0x321960: ;
label_0x321964: ;
label_0x321984: ;
label_0x321e94: ;
label_0x321ea4: ;
label_0x321eb8: ;
label_0x321ec0: ;
label_0x321f08: ;
label_0x321f18: ;
    return (BOOL)DYVal();
}

// [0x321f1c..0x3220f0]
- (void)observeQuietResult {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    double d8 = 0.0;
    r1 = [self roomQuietReady];
    if (!r1) goto label_0x3220dc;
    r2 = [(self + 0x17000)[0x9f8] allKeys];
    r3 = [NSSet setWithArray:r2];
    r4 = [(self + 0x17000)[0xa78] controller];
    r5 = [(id)r4 viewIfLoaded];
    r6 = hook_or_fn_0x331f14(r5, r3, r2);
    if (!r6) goto label_0x321fd0;
    r7 = hook_or_fn_0x330728(r5, r6, (self + 0x17000)[0xa10], r3);
    r8 = [self observePage:r7 box:r6];

label_0x321fd0: ;
    r9 = DY_SDK_CALL(CACurrentMediaTime);

label_0x321fec: ;
    if (0 >= (self + 0x17000)[0x808]) goto label_0x3220b0;
    r10 = hook_or_fn_0x32c49c((self + 8), ((self + 0xc8) - 0xc0));
    if (!r10) goto label_0x322064;
    if (!(self + 0xc8)[0x7c]) goto label_0x322064;
    r11 = [NSString stringWithUTF8String:(self + 0xc8)];
    r12 = [(self + 0x17000)[0x9b8] objectForKeyedSubscript:r11];
    r13 = [(id)r12 integerValue];
    r14 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:r11];
    if (!r14) goto label_0x322070;

label_0x32205c: ;

label_0x322064: ;
    goto label_0x321fec;

label_0x322070: ;
    if (r13 == 4) goto label_0x32205c;
    if (r13 == 3) goto label_0x322060;
    if (r13 == 2) goto label_0x32205c;
    if (((self + 0xc8) + 0x178)[0x8a] != 1) goto label_0x322060;
    if (d8 hi (((self + 0xc8) + 0x178)[0x98] + 60)) goto label_0x322060;
    goto label_0x322060;

label_0x3220b0: ;
    if ((1 & 1)) goto label_0x3220c8;
    if ((d8 - (self + 0x17000)[0xab0]) <= 30) goto label_0x3220c8;
    r15 = [self closeRoomQuiet];
    return;

label_0x3220dc: ;
    return;

label_0x322060: ;
label_0x3220c8: ;
    return;
}

// [0x3220f0..0x322ecc]
- (BOOL)checkTicketForLease:(id)checkTicketForLease view:(id)view page:(id)page {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137;
    DYVal local_0x100, local_0x140, local_0x180, local_0x1c0, local_0x240, local_0x2c0, local_0x2e0, local_0x360, local_0x68, local_0x90, local_0xc0;
    DYVal stack_chk_guard, v0, v10, v29, v30, v8, v9, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = [checkTicketForLease paidCard];
    if (!r1) goto label_0x322264;
    r2 = [checkTicketForLease confirmedTicket];
    if (!view) goto label_0x322264;
    if ((r2 & 1)) goto label_0x322264;
    r3 = [self actionGate];
    if (r3) goto label_0x322264;
    r4 = [self matches:checkTicketForLease];
    if (!r4) goto label_0x322264;
    r5 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", v30, checkTicketForLease, view);
    if (!r5) goto label_0x322264;
    r6 = [checkTicketForLease quiet];
    r7 = [(id)r6 ownsView:view];
    if (!r7) goto label_0x322260;
    r8 = [checkTicketForLease box];
    r9 = [self authorizedBox:r8];
    if (!r9) goto label_0x32225c;
    r10 = DY_SDK_CALL(CACurrentMediaTime, r9, v30, r8, view);
    r11 = [checkTicketForLease submittedAt];
    if ((d8 - checkTicketForLease) > 5) goto label_0x32225c;
    r12 = [page identified];
    if (!r12) goto label_0x32225c;
    r13 = [page visible];
    if (!r13) goto label_0x32225c;
    r14 = [page card];
    r15 = [checkTicketForLease paidCard];
    if (r14 != r15) goto label_0x322268;
    r16 = [checkTicketForLease box];
    r17 = [self entryForBox:r16];
    if (!r17) goto label_0x32226c;
    if (r17[0x14f] != 1) goto label_0x322268;
    if ((r17[0x151] & 1)) goto label_0x322268;
    if (r17[0x13c] != 1) goto label_0x322268;
    r18 = [checkTicketForLease checkingTicket];
    if (!(r18 & 1)) goto label_0x322290;
    goto label_0x32226c;

label_0x322268: ;
    if ((*stack_chk_guard) != v8) goto label_0x32268c;
    return 0;
    r19 = [NSMutableArray arrayWithObject:view];
    r20 = [NSMutableArray new];
    r21 = [(id)r19 count];
    if (!r21) goto label_0x3223d0;
    if (!-700) goto label_0x3223d0;
    r22 = [(id)r19 lastObject];
    r23 = [(id)r19 removeLastObject];
    r24 = [(id)r22 isHidden];
    if ((r24 & 1)) goto label_0x3223c4;
    r25 = [(id)r22 alpha];
    if (d0 > 0.05) goto label_0x3223c4;
    r26 = hook_or_fn_0x32dfe8(r22, view, view);
    if (!r26) goto label_0x32238c;
    r27 = hook_or_fn_0x32e760(r22, view, view);
    r28 = hook_or_fn_0x32e854(r27, view, view);
    r29 = [(id)r28 length];
    if (!r29) goto label_0x322388;
    r30 = [NSNull null];
    r31 = [NSArray arrayWithObjects:(v29 - 0x90) count:3];
    r32 = [(id)r20 addObject:r31];

label_0x32238c: ;
    r33 = [UIButton class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r33);
    if ((r34 & 1)) goto label_0x3223c4;
    r35 = [(id)r22 subviews];
    r36 = [(id)r19 addObjectsFromArray:r35];
    goto label_0x3222d0;
    r37 = [(id)r19 count];
    if (!r37) goto label_0x3223e0;
    goto label_0x322ac8;

label_0x3223e0: ;
    r38 = hook_or_fn_0x3312c0(view);
    r39 = [(id)r38 countByEnumeratingWithState:&local_0x180 objects:&local_0x360 count:16];
    if (!r39) goto label_0x32255c;

label_0x322420: ;

label_0x322424: ;
    if ((*v8) == (*r39)) goto label_0x32243c;
    r40 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x32243c: ;
    r41 = hook_or_fn_0x3313dc(v8[v10]);
    r42 = hook_or_fn_0x32eaa0(r41);
    r43 = [(id)r42 countByEnumeratingWithState:&local_0x140 objects:&local_0x2e0 count:16];
    if (!r43) goto label_0x322534;

label_0x322490: ;

label_0x322494: ;
    if ((*v8) == (*&local_0xc0)) goto label_0x3224a4;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r42);

label_0x3224a4: ;
    r45 = hook_or_fn_0x33f8b0(v8[0]);
    r46 = hook_or_fn_0x331dc8(v8[0], view);
    r47 = [(id)r45 length];
    if (!r47) goto label_0x322510;
    if (!r46) goto label_0x322510;
    r48 = [NSArray arrayWithObjects:&local_0x2c0 count:4];
    r49 = [(id)r20 addObject:r48];
    if ((0 + 1) < r43) goto label_0x322494;
    r50 = [(id)r42 countByEnumeratingWithState:&local_0x140 objects:&local_0x2e0 count:16];
    if (r50) goto label_0x322490;
    if ((v10 + 1) < @selector(iconOnlyMode)) goto label_0x322424;
    r51 = [(id)r38 countByEnumeratingWithState:&local_0x180 objects:&local_0x360 count:16];
    if (r51) goto label_0x322420;
    r52 = [(id)r20 countByEnumeratingWithState:&local_0x100 objects:&local_0x240 count:16];
    if (!r52) goto label_0x322690;

label_0x322590: ;

label_0x322594: ;
    if ((*v8) == (*&local_0xc0)) goto label_0x3225a4;
    r53 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x3225a4: ;
    r54 = [v8[0] objectAtIndexedSubscript:1];
    r55 = [(id)r54 UTF8String];
    r56 = hook_or_fn_0x32c07c(r55, "送出1个人气票礼物需要支付1钻，确定支付吗？", 1);
    if ((r56 & 1)) goto label_0x3225f0;
    r57 = hook_or_fn_0x32c07c(r55, "送出1个人气票礼物需要支付1钻,确定支付吗?", 1);
    if (!r57) goto label_0x322648;

label_0x3225f4: ;
    if (!0) goto label_0x322620;
    r58 = [v8[0] objectAtIndexedSubscript:0];
    if (!(0 == r58)) goto label_0x32267c;
    r59 = [v8[0] objectAtIndexedSubscript:0];
    if ((0 + 1) < r52) goto label_0x322594;
    goto label_0x322668;

label_0x322648: ;
    r60 = hook_or_fn_0x32c07c(r59, "送出1个人气票礼物需要支付1钻，确定支付吗?");
    if (r60) goto label_0x3225f4;
    goto label_0x32263c;
    r61 = [(id)r20 countByEnumeratingWithState:&local_0x100 objects:&local_0x240 count:16];
    if (r61) goto label_0x322590;
    goto label_0x322694;

label_0x32267c: ;
    goto label_0x322abc;

label_0x32268c: ;

label_0x322690: ;
    r62 = [0 superview];

label_0x3226b0: ;
    if (!r62) goto label_0x322ab8;
    if (r62 == view) goto label_0x322ab8;
    r63 = [(id)r20 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c0 count:16];
    if (!r63) goto label_0x322828;

label_0x322704: ;

label_0x322708: ;
    if ((*v8) == v9) goto label_0x322718;
    r64 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x322718: ;
    r65 = [v8[0] objectAtIndexedSubscript:0];
    r66 = [(id)r65 isDescendantOfView:r62];
    if (!r66) goto label_0x3227d8;
    r67 = [v8[0] objectAtIndexedSubscript:1];
    r68 = [(id)r67 isEqual:@"送出礼物"];
    r69 = [(id)r67 isEqual:@"取消"];
    r70 = [(id)r67 isEqual:@"确认"];
    if (!r70) goto label_0x3227b4;
    if (!0) goto label_0x32279c;
    if (0 != r65) goto label_0x32280c;
    goto label_0x3227b8;

label_0x3227b4: ;
    if ((0 + 1) < r63) goto label_0x322708;
    r71 = [(id)r20 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c0 count:16];
    if (r71) goto label_0x322704;
    goto label_0x322834;

label_0x32280c: ;
    goto label_0x322940;

label_0x322828: ;
    if ((0 != 0) != 1) goto label_0x32293c;
    r72 = [DY778RETarget new];
    if (!0) goto label_0x3228a8;

label_0x322868: ;
    if (0 == r62) goto label_0x3228a8;
    r73 = [UIControl class];
    r74 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r73);
    if ((r74 & 1)) goto label_0x32296c;
    r75 = [0 superview];
    if (r75) goto label_0x322868;
    r76 = [0 count];
    if (r76 != 4) goto label_0x3229b0;
    r77 = [0 objectAtIndexedSubscript:3];
    r78 = [0 objectAtIndexedSubscript:2];
    if (!r78) goto label_0x322934;

label_0x3228ec: ;
    r79 = [(id)r77 containsObject:r78];
    if (!r79) goto label_0x322934;
    r80 = hook_or_fn_0x32e434(r78, r78);
    r81 = [(id)r80 length];
    if (r81) goto label_0x3229b8;
    r82 = hook_or_fn_0x336af8(r78, @"parent", r78);
    if (r82) goto label_0x3228ec;

label_0x322934: ;
    goto label_0x322814;

label_0x32293c: ;
    if (!1) goto label_0x322abc;
    r83 = [(id)r62 superview];
    goto label_0x3226b0;
    r84 = [1 setControl:r82];
    r85 = [1 setView:r82];
    r86 = [(id)r82 allControlEvents];
    r87 = [1 setEvent:((r76 == 4) ? 0x2000 : 64)];
    goto label_0x322814;

label_0x3229b0: ;
    goto label_0x32281c;

label_0x3229b8: ;
    r88 = hook_or_fn_0x336af8(r82, @"view");
    r89 = hook_or_fn_0x32dfe8(r88, view);
    if (!r89) goto label_0x322a98;
    r90 = [(id)r88 isDescendantOfView:r83];
    if (!r90) goto label_0x322a98;
    r91 = hook_or_fn_0x32e2a0(r82, view, r83);
    if (!r91) goto label_0x322a98;
    r92 = [1 setView:r88];
    r93 = [1 setLynxUI:r82];
    r94 = [1 setEventName:r80];
    r95 = [DY778REScan new];
    r96 = [NSMutableArray arrayWithObject:1];
    r97 = [(id)r95 setTargets:r96];
    r98 = hook_or_fn_0x32ebc4(r95, view, r82);
    r99 = [(id)r95 targets];
    r100 = [(id)r99 count];
    if (r100 != 1) goto label_0x322aa8;
    r101 = [(id)r95 targets];
    r102 = [(id)r101 firstObject];
    goto label_0x322aac;

label_0x322a98: ;
    goto label_0x322814;

label_0x322aa8: ;
    goto label_0x322a9c;

label_0x322ab8: ;
    if (!0) goto label_0x322b6c;
    self[0x1790c] = 1;
    r103 = [checkTicketForLease quiet];
    r104 = hook_or_fn_0x32d650(0, view, r103, &local_0x90);
    self[0x1790c] = 0;
    goto label_0x32226c;

label_0x322b6c: ;
    r105 = [checkTicketForLease paidWeb];
    if (!r105) goto label_0x322b64;
    r106 = [checkTicketForLease quiet];
    r107 = [checkTicketForLease paidWeb];
    r108 = [(id)r107 webView];
    r109 = [(id)r106 ownsView:r108];
    if (!r109) goto label_0x322e0c;
    r110 = [page webPage];
    r111 = [(id)r110 documentToken];
    r112 = [checkTicketForLease paidWeb];
    r113 = [(id)r112 documentToken];
    r114 = [(id)r111 isEqual:r113];
    if (!r114) goto label_0x322b64;
    r115 = [checkTicketForLease setCheckingTicket:1];
    *&local_0x2e0 = /* weak */ checkTicketForLease;
    r116 = [checkTicketForLease paidWeb];
    r117 = [(id)r116 webView];
    r118 = [(id)r116 claimAttempted];
    if (!r118) goto label_0x322e30;
    r119 = [(id)r116 cancelled];
    if ((r119 & 1)) goto label_0x322e30;
    r120 = hook_or_fn_0x341da4(r117, &local_0x2e0, 1);
    if (!r120) goto label_0x322e30;
    r121 = [(id)r116 binding];
    if (!r121) goto label_0x322e30;
    r122 = [(id)r116 documentURL];
    r123 = [(id)r117 URL];
    r124 = [(id)r123 absoluteString];
    r125 = [(id)r122 isEqual:((r124 == 0) ? @"" : r124)];
    if (!r125) goto label_0x322e20;
    r126 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", &local_0x2e0, ((r124 == 0) ? @"" : r124));
    if (!(r126 & 1)) goto label_0x322e30;
    r127 = [(id)r116 binding];
    r128 = [(id)r127 mutableCopy];
    r129 = [(id)r128 setObject:@"confirmTicket" forKeyedSubscript:@"mode"];
    r130 = hook_or_fn_0x341e24(r128, &local_0x2e0, @"confirmTicket", @"mode");
    if (!r130) goto label_0x322e60;
    r131 = [WKContentWorld worldWithName:@"DY778RedEnvelopeWeb"];
    r132 = [(id)r117 evaluateJavaScript:r130 inFrame:0 inContentWorld:r131 completionHandler:&local_0x360];
    goto label_0x322e6c;
    goto label_0x322b64;

label_0x322e30: ;
    return (v8)(&local_0x68, 0);
    goto label_0x322b64;

label_0x322e60: ;
    return (v8)(&local_0x68, 0);
    goto label_0x322e3c;
    goto label_0x322e88;

label_0x322e88: ;
    goto label_0x322ec8;
    if (!w1) goto label_0x322ec8;
    r133 = DY_SDK_CALL(objc_begin_catch, &local_0x2e0);
    self[r116] = 0;
    r134 = DY_SDK_CALL(objc_exception_rethrow, r133);
    r135 = DY_SDK_CALL(objc_end_catch, r134);
    goto label_0x322ec8;
    if (!w1) goto label_0x322ec4;
    r136 = DY_SDK_CALL(objc_terminate, r135);

label_0x322ec4: ;
    r137 = __Unwind_Resume(v0);

label_0x32225c: ;
label_0x322260: ;
label_0x322264: ;
label_0x32226c: ;
label_0x322290: ;
label_0x3222d0: ;
label_0x322388: ;
label_0x3223c4: ;
label_0x3223d0: ;
label_0x322510: ;
label_0x322534: ;
label_0x32255c: ;
label_0x3225f0: ;
label_0x322620: ;
label_0x32263c: ;
label_0x322668: ;
label_0x322694: ;
label_0x32279c: ;
label_0x3227b8: ;
label_0x3227d8: ;
label_0x322814: ;
label_0x32281c: ;
label_0x322834: ;
label_0x3228a8: ;
label_0x322940: ;
label_0x32296c: ;
label_0x322a9c: ;
label_0x322aac: ;
label_0x322abc: ;
label_0x322ac8: ;
label_0x322b64: ;
label_0x322e0c: ;
label_0x322e20: ;
label_0x322e3c: ;
label_0x322e6c: ;
label_0x322ec8: ;
    return (BOOL)DYVal();
}

// [0x322ecc..0x32473c]
- (void)driveModern {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240, r241;
    DYVal r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256, r257;
    DYVal r258, r259, r260, tmp230;
    DYVal local_0x140, local_0x158, local_0x160, local_0x98, local_0xe8;
    DYVal stack_chk_guard, v0, v1, v2, v29, v3, v30, v8, v9, w1;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DY_SDK_CALL(CACurrentMediaTime, self, v30);
    r2 = [self driveOfficial];
    if ((r2 & 1)) goto label_0x323128;
    if (!(((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x322f14;
    r3 = [self observeQuietResult];

label_0x322f14: ;
    if (!(self + 0x17000)[0xa70]) goto label_0x322f60;
    r4 = [self matches:(self + 0x17000)[0xa70]];
    if (!r4) goto label_0x322f4c;
    r5 = [(self + 0x17000)[0xa70] submittedAt];
    if (d0 != 0.0) goto label_0x322f60;
    r6 = [(self + 0x17000)[0xa70] resultOnly];
    if ((r6 & 1)) goto label_0x322f60;
    r7 = [self leaseBoxAvailable:(self + 0x17000)[0xa70]];
    if ((r7 & 1)) goto label_0x322f60;
    r8 = [self closeOwnedPanel];
    r9 = [(self + 0x17000)[0xa70] setCancelled:1];
    r10 = hook_or_fn_0x32c8bc((self + 8), 1);

label_0x322f60: ;
    r11 = [self freshDiscovery];
    if ((r11 & 1)) goto label_0x322f98;
    r12 = [self roomQuietReady];
    if ((r12 & 1)) goto label_0x322f98;
    r13 = [(self + 0x17000)[0xa70] submittedAt];
    if (d0 > 0.0) goto label_0x322f8c;
    r14 = [(self + 0x17000)[0xa70] resultOnly];
    if (!r14) goto label_0x32301c;

label_0x322f8c: ;
    r15 = [self matches:(self + 0x17000)[0xa70]];
    if (!(r15 & 1)) goto label_0x32301c;

label_0x322f98: ;
    if ((((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x322fd4;
    r16 = [self matches:(self + 0x17000)[0xa70]];
    if (!r16) goto label_0x322fd4;
    if (!(self + 0x17000)[0xa70]) goto label_0x323054;
    r17 = [(self + 0x17000)[0xa70] token];
    goto label_0x323058;
    r18 = [self modernSource];
    if (!r18) goto label_0x323128;
    r19 = [self noOtherPanel];
    if (!r19) goto label_0x323128;
    r20 = hook_or_fn_0x33c0ec(*(self + 0x17940), (self + 0x17000)[0xa70]);
    if ((r20 & 1)) goto label_0x323128;
    r21 = [self nextActionIndex:(self + 0x17000)[0xa70]];
    if (((r21 >> 31) & 1)) goto label_0x323224;
    goto label_0x323350;

label_0x32301c: ;
    if ((((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x323128;
    r22 = [self closeOwnedPanel];
    r23 = [(self + 0x17000)[0xa70] setCancelled:1];
    if ((*stack_chk_guard) != (self + 0x17000)[0x8e0]) goto label_0x324018;
    hook_or_fn_0x32c8bc((self + 8), v30, 1);
    return;

label_0x323054: ;

label_0x323058: ;
    r24 = [(id)r20 quiet];
    r25 = [(id)r24 stopped];
    if (!r25) goto label_0x3230a8;
    r26 = [(self + 0x17000)[0xa70] submittedAt];
    if (d0 != 0.0) goto label_0x32308c;
    r27 = [(self + 0x17000)[0xa70] setFailureDetail:@"静默容器已停止，未投递参与事件"];
    r28 = [(self + 0x17000)[0xa70] submittedAt];
    r29 = [self finish:((d0 > 0.0) ? 0 : 14) retry:0];
    goto label_0x323124;
    r30 = [self panelFor:(self + 0x17000)[0xa70]];
    r31 = hook_or_fn_0x32c978(r30, (self + 0x17000)[0xa70], 0);
    r32 = [(self + 0x17000)[0xa70] quiet];
    r33 = [(id)r32 controller];
    r34 = hook_or_fn_0x336ba8(r33, @"isContainerLoadFailed", (self + 0x17000)[0xa70], 0);
    r35 = [(id)r34 boolValue];
    if (!r35) goto label_0x32313c;
    r36 = [self finish:18 retry:0];
    if ((*stack_chk_guard) != 14) goto label_0x324018;
    return;

label_0x32313c: ;
    r37 = [(self + 0x17000)[0xa70] resultOnly];
    if (!r37) goto label_0x323164;
    if ((d8 - (self + 0x17000)[0x8e8]) <= 8) goto label_0x3233e4;
    r38 = [self finish:0 retry:0];
    goto label_0x32311c;
    r39 = [(self + 0x17000)[0xa70] submittedAt];
    if ((d8 - (self + 0x17000)[0x8e8]) <= 0.0) goto label_0x323444;
    r40 = [self readPageForLease:(self + 0x17000)[0xa70] view:r31 knownIDs:(self + 0x17000)[0x978]];
    r41 = [self checkTicketForLease:(self + 0x17000)[0xa70] view:r31 page:r40];
    if ((r41 & 1)) goto label_0x3231ac;
    r42 = [self recordPage:r40 lease:(self + 0x17000)[0xa70]];
    r43 = [(id)r40 state];
    r44 = [(id)r40 scan];
    r45 = [(id)r44 targets];
    r46 = [(id)r45 count];
    if (r46) goto label_0x3231ec;
    if ((r43 - 1) hi 3) goto label_0x3231ec;
    if ((r34[0x151] & 1)) goto label_0x323464;

label_0x3231ec: ;
    r47 = [(id)r31 window];
    if (!r47) goto label_0x323464;
    r48 = [(self + 0x17000)[0xa70] submittedAt];
    if (!(((d8 - d0) < 5) & 1)) goto label_0x32346c;
    goto label_0x323474;
    r49 = [self roomQuietReady];
    if ((r49 & 1)) goto label_0x323234;
    r50 = [self nativeEntranceAvailable];
    if (!r50) goto label_0x323128;

label_0x323234: ;

label_0x323244: ;
    if (0 >= (self + 0x17000)[0x808]) goto label_0x323340;
    r51 = [NSString stringWithUTF8String:((self + 0) + 0xc8)];
    r52 = [(self + 0x17000)[0x9b8] objectForKeyedSubscript:r51];
    r53 = [(id)r52 integerValue];
    r54 = [self roomQuietReady];
    if ((r54 & 1)) goto label_0x3232a0;
    r55 = [self boxAvailable:r51];
    if (!r55) goto label_0x323310;

label_0x3232a0: ;
    r56 = hook_or_fn_0x32c49c(r44, ((self + 0) + 8));
    if (!r56) goto label_0x323310;
    if (!(self + 0)[0x144]) goto label_0x323310;
    if ((self + 0)[0x152] != 1) goto label_0x323310;
    if ((self + 0)[0x148] hi 1) goto label_0x323310;
    if (d8 > ((self + 0)[0x160] + d9)) goto label_0x323310;
    if (d8 > (self + 0)[0x170]) goto label_0x323310;
    r57 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:r51];
    if (!r57) goto label_0x323320;

label_0x32330c: ;
    goto label_0x323244;

label_0x323320: ;
    if (r53 == 4) goto label_0x32330c;
    if (r53 == 3) goto label_0x323310;
    if (r53 == 2) goto label_0x32330c;

label_0x323340: ;
    if ((((0 + 1) >> 31) & 1)) goto label_0x323128;

label_0x323350: ;
    if ((0 + 1)[0x14c] != 1) goto label_0x323128;
    r58 = [self roomQuietReady];
    if ((r58 & 1)) goto label_0x323374;
    r59 = [self nativeEntranceAvailable];
    if (!r59) goto label_0x323128;

label_0x323374: ;
    r60 = hook_or_fn_0x32c4e4(*(self + 0x17940), @"openGrabLuckyBoxView", "v", "");
    if (!r60) goto label_0x323128;
    r61 = [NSString stringWithUTF8String:((0 + 1) + 0xc0)];
    r62 = [self roomQuietReady];
    if (!r62) goto label_0x32354c;
    r63 = [(self + 0x17000)[0xa78] seedBoxIDs];
    r64 = [(id)r63 containsObject:r61];
    if (!(r64 & 1)) goto label_0x32354c;
    goto label_0x323578;

label_0x3233e4: ;
    r65 = [(self + 0x17000)[0x9f8] allKeys];
    r66 = [NSSet setWithArray:r65];
    r67 = [self readPageForLease:0 view:0 knownIDs:r66];
    r68 = [(id)r67 state];
    if (r68 != 5) goto label_0x3234dc;
    r69 = [self finish:18 retry:0];
    goto label_0x323b78;

label_0x323444: ;
    if (((0 + 0x178)[0x120] - 3) hi 4) goto label_0x32347c;
    r70 = [self finish:(0 + 0x178)[0x124] retry:0];
    goto label_0x32311c;
    r71 = [self finish:0 retry:0];
    goto label_0x32311c;

label_0x32347c: ;
    if (d8 <= (self + 0x17000)[0x8e8]) goto label_0x3236a8;
    r72 = hook_or_fn_0x19213c(((r63 == 0) ? @"红包运行 / 静默页面未就绪" : @"红包运行 / 页面或按钮未能匹配"), 0);
    if (((r63 == 0) & 1)) goto label_0x3234d0;
    r73 = [0 submittedAt];
    if (8 == 0.0) goto label_0x323830;

label_0x3234d0: ;
    goto label_0x323b40;

label_0x3234dc: ;
    r74 = [(((r63 == 0) != 0) ? 14 : (14 + 1)) identified];
    if (!r74) goto label_0x323b78;
    r75 = [(((r63 == 0) != 0) ? 14 : (14 + 1)) visible];
    if (!(r75 & 1)) goto label_0x3237f8;
    r76 = [(((r63 == 0) != 0) ? 14 : (14 + 1)) scan];
    r77 = [(id)r76 complete];
    if (!r77) goto label_0x323b78;
    r78 = [self recordPage:(((r63 == 0) != 0) ? 14 : (14 + 1)) lease:0];
    r79 = [(((r63 == 0) != 0) ? 14 : (14 + 1)) scan];
    r80 = [(id)r79 targets];
    r81 = [(id)r80 count];
    if (!r81) goto label_0x323b58;
    goto label_0x323b70;

label_0x32354c: ;
    r82 = [self quietSeedModelsForBox:0 remaining:&local_0x158];
    r83 = [(id)r82 count];
    if (!r83) goto label_0x323b28;
    r84 = [self roomQuietReady];
    if (!r84) goto label_0x3235b8;
    r85 = [(self + 0x17000)[0xa78] seedBoxIDs];
    r86 = [(id)r85 containsObject:0];
    if ((r86 & 1)) goto label_0x3235b8;
    r87 = [self closeRoomQuiet];
    r88 = hook_or_fn_0x33c0ec(*(self + 0x17940), 0, &local_0x158);
    if ((r88 & 1)) goto label_0x323b28;

label_0x3235b8: ;
    if (!r80) goto label_0x3236f0;
    if ((self + 0x17000)[0x8e4] != 1) goto label_0x323b28;
    if (!(((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x323b28;
    if ((self + 0x17000)[0x808] ls (((r63 == 0) != 0) ? 14 : (14 + 1))) goto label_0x323b28;
    if ((((r63 == 0) != 0) ? 14 : (14 + 1)) != -1) goto label_0x323b28;
    if ((self + 0x17000)[0x8f8] != 1) goto label_0x323618;
    if (d8 < (self + 0x17000)[0x8f0]) goto label_0x323b28;
    r89 = hook_or_fn_0x32c49c(r79, (0 + 1));
    if (!r89) goto label_0x323b28;
    if (!(0 + 1)[0x13c]) goto label_0x323b28;
    if ((0 + 1)[0x14a] != 1) goto label_0x323b28;
    if ((0 + 1)[0x140] hi 1) goto label_0x323b28;
    if (d8 > ((0 + 1)[0x158] + 2)) goto label_0x323b28;
    if (d8 > (0 + 1)[0x168]) goto label_0x323b28;
    *((0 + 1) + 0x140) = ((0 + 1)[0x140] + 1);
    *((0 + 1) + 0x168) = (d8 + 20);
    *((0 + 1) + 0x148) = 1;
    *((self + 0x17000) + 0x8e0) = (((r63 == 0) != 0) ? 14 : (14 + 1));
    *((self + 0x17000) + 0x8f0) = d8;
    *((self + 0x17000) + 0x8e8) = d8;
    *((self + 0x17000) + 0x8f8) = 1;
    *((self + 0x17000) + 0x8d8) = ((self + 0x17000)[0x8d8] + 1);
    goto label_0x323708;

label_0x3236a8: ;
    if (!r88) goto label_0x32311c;
    r90 = [self readPageForLease:0 view:r82 knownIDs:(self + 0x17000)[0x978]];
    r91 = [(id)r90 issue];
    r92 = [0 setFailureDetail:r91];
    r93 = [(id)r90 state];
    if (r93 != 5) goto label_0x323808;
    r94 = [self finish:18 retry:0];
    goto label_0x323db0;

label_0x3236f0: ;
    r95 = hook_or_fn_0x32dcdc(r79, r90, (v29 - 0xc0));
    if (!r95) goto label_0x323b28;

label_0x323708: ;
    r96 = [DY778RELease new];
    r97 = [(id)r96 setModern:1];
    r98 = [(id)r96 setToken:&local_0x140];
    r99 = [(id)r96 setResultOnly:r91];
    r100 = [(id)r96 setAccount:(self + 0x17000)[0xa18]];
    r101 = [(id)r96 setRoom:(self + 0x17000)[0xa10]];
    r102 = [NSString stringWithUTF8String:((0 + 1) + 0xc0)];
    r103 = [(id)r96 setBox:r102];
    r104 = [(id)r96 setManager:*(self + 0x17940)];
    r105 = DY_SDK_CALL(objc_getAssociatedObject, *(self + 0x17940), 0x88be94, *(self + 0x17940));
    r106 = [(id)r96 setManagerSession:r105];
    *((self + 0x17000) + 0xa70) = r96;
    r107 = [(id)r96 setDelivered:1];
    *&local_0x140 = /* weak */ self;
    r108 = [self roomQuietReady];
    if (!r108) goto label_0x32385c;
    r109 = [(id)r96 setQuiet:(self + 0x17000)[0xa78]];
    goto label_0x323a1c;
    r110 = [self navigateResultPage:r96 lease:0];
    goto label_0x323b78;

label_0x323808: ;
    r111 = [(id)r96 identified];
    if (!r111) goto label_0x323db0;
    r112 = [(id)r96 visible];
    if (!(r112 & 1)) goto label_0x323b80;
    r113 = [(id)r96 state];
    if (r113 != 5) goto label_0x323bf8;
    r114 = [self finish:18 retry:0];
    goto label_0x323db0;

label_0x323830: ;
    r115 = [0 box];
    r116 = [self currentBox:r115];
    if (!r116) goto label_0x323b38;
    goto label_0x323b3c;
    r117 = [self closeRoomQuiet];
    r118 = [(self + 0x17000)[0xa10] copy];
    r119 = [(self + 0x17000)[0xa18] copy];
    r120 = [(id)r96 managerSession];
    r121 = [DY778REQuietSession beginWithHost:*((self + 0x17000) + 0x918) room:(self + 0x17000)[0xa10] valid:&local_0xe8];
    *((self + 0x17000) + 0xa78) = r121;
    r122 = [(*((self + 0x17000) + 0xa78)) setManualValidation:&local_0x98];
    r123 = [(id)r96 setQuiet:(self + 0x17000)[0xa78]];

label_0x323a1c: ;
    r124 = [(id)r96 quiet];
    if (!r124) goto label_0x323b00;
    r125 = hook_or_fn_0x33be98(r124);
    if (!(r125 & 1)) goto label_0x323b00;
    r126 = [(id)r96 quiet];
    r127 = [(id)r126 controller];
    if (r127) goto label_0x323b1c;
    *((self + 0x17000) + 0x910) = 1;
    r128 = [self actionGate];
    if (r128) goto label_0x323af8;
    r129 = [self matches:r96];
    if (!r129) goto label_0x323af8;
    r130 = [(id)r82 count];
    if (!r130) goto label_0x323acc;
    r131 = [(id)r96 quiet];
    r132 = [(id)r96 manager];
    r133 = [(id)r131 openModernWithManager:r132 models:r82 remaining:0];
    if ((r133 & 1)) goto label_0x323af8;
    r134 = [(id)r82 count];
    r135 = [(id)r96 setFailureDetail:((r134 == 0) ? @"当前红包不在本房新鲜列表中" : @"当前红包静默页面暂不可用，可手动查看官方红包")];
    r136 = [self finish:14 retry:0];

label_0x323af8: ;
    *((self + 0x17000) + 0x910) = 0;
    goto label_0x323b1c;

label_0x323b00: ;
    r137 = [(id)r96 setFailureDetail:@"当前版本静默路由未就绪"];
    r138 = [self finish:14 retry:0];

label_0x323b1c: ;
    goto label_0x323128;

label_0x323b38: ;

label_0x323b3c: ;

label_0x323b40: ;
    r139 = [self finish:r96 retry:v3];
    if (!1) goto label_0x32311c;
    goto label_0x32311c;
    r140 = [(id)r96 state];
    if ((r140 - 1) >= 4) goto label_0x323b78;
    r141 = [self finish:0 retry:0];
    goto label_0x32311c;

label_0x323b80: ;
    r142 = [(id)r96 swiper];
    r143 = hook_or_fn_0x336af8(r142, @"pagerView");
    r144 = [0 switchedPage];
    if ((r144 & 1)) goto label_0x323dac;
    r145 = [(id)r96 swiper];
    if (!r145) goto label_0x323dac;
    r146 = hook_or_fn_0x336ba8(r143, @"tracking");
    r147 = [(id)r146 boolValue];
    if (!(r147 & 1)) goto label_0x323cd4;
    goto label_0x323da8;
    r148 = [(id)r143 recordPage:r96 lease:0];
    r149 = [(id)r96 state];
    r150 = [(id)r96 scan];
    r151 = [(id)r150 targets];
    r152 = [(id)r151 count];
    if (!r152) goto label_0x323c38;
    goto label_0x323c5c;

label_0x323c38: ;
    if (!((r149 - 2) < 3)) goto label_0x323c5c;
    r153 = [(id)r143 finish:0 retry:0];
    goto label_0x323db0;

label_0x323c5c: ;
    r154 = [(id)r96 scan];
    r155 = [(id)r154 complete];
    if (!r155) goto label_0x323db0;
    r156 = [(id)r96 scan];
    r157 = hook_or_fn_0x32cad0(r156, r156);
    if (r155 hi 7) goto label_0x323db8;
    if (r155 == 7) goto label_0x323db8;
    r158 = [(id)r143 finish:r155 retry:0];
    goto label_0x323db0;

label_0x323cd4: ;
    r159 = hook_or_fn_0x336ba8(r143, @"dragging");
    r160 = [(id)r159 boolValue];
    if (!(r160 & 1)) goto label_0x323d00;
    goto label_0x323da8;

label_0x323d00: ;
    r161 = hook_or_fn_0x336ba8(r143, @"decelerating");
    r162 = [(id)r161 boolValue];
    if (!(r162 & 1)) goto label_0x323d30;
    goto label_0x323da8;

label_0x323d30: ;
    r163 = [(id)r96 swiper];
    r164 = hook_or_fn_0x32c4e4(r163, @"setCurrentIndexWithoutAnimation:", "v", "q");
    if (!r164) goto label_0x323dac;
    r165 = [0 setSwitchedPage:1];
    r166 = [(id)r96 swiper];
    r167 = DY_SDK_CALL(NSSelectorFromString, @"setCurrentIndexWithoutAnimation:", @"setCurrentIndexWithoutAnimation:", 1, "q");
    r168 = [(id)r96 index];
    r169 = objc_msgSend(r166, r167, r168);
    goto label_0x32311c;

label_0x323db8: ;
    r170 = [(id)r96 waitsForClaim];
    if (!r170) goto label_0x323e14;
    r171 = [(id)r96 scan];
    r172 = [(id)r171 targets];
    r173 = [(id)r172 count];
    if (!r173) goto label_0x323dfc;
    goto label_0x323e14;
    r174 = [(id)r96 countdown];
    if (!((v8 > 9218868437227405311) & 1)) goto label_0x3240cc;

label_0x323e14: ;
    r175 = [0 box];
    r176 = [r163[0x9f8] objectForKeyedSubscript:r175];
    r177 = hook_or_fn_0x336ba8(r176, @"rushCondition", r175);
    if (!r177) goto label_0x323ed8;
    r178 = [(id)r177 doubleValue];
    if (d0 == 0.0) goto label_0x323ed8;
    r179 = [(id)r96 scan];
    r180 = hook_or_fn_0x32f7e8(r179, @"rushCondition", r175);
    if (!r180) goto label_0x323e98;
    goto label_0x323ed8;

label_0x323e98: ;
    r181 = [(id)r96 scan];
    r182 = [(id)r181 conditionText];
    r183 = [(id)r182 length];
    if ((r183 == 0)) goto label_0x3240dc;

label_0x323ed8: ;
    if (!r157) goto label_0x323f24;
    r184 = [0 failureDetail];
    r185 = [(id)r184 length];
    if (!(r185 == 0)) goto label_0x323f24;
    r186 = hook_or_fn_0x32b9dc(r159);
    r187 = [0 setFailureDetail:r186];
    r188 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", r186);
    if (!r188) goto label_0x324044;
    if (!(r161[0x130] & 1)) goto label_0x323f40;
    goto label_0x323f64;

label_0x323f40: ;
    r189 = [(id)r96 scan];
    r190 = [(id)r189 proof];
    if (!(v1 & 1)) goto label_0x32401c;

label_0x323f64: ;
    r191 = [(id)r96 scan];
    r192 = hook_or_fn_0x32f7e8(r191);
    if (!(r192 & 1)) goto label_0x323f94;
    if (0) goto label_0x323fc4;
    goto label_0x323fc8;

label_0x323f94: ;
    r193 = [(id)r96 scan];
    r194 = hook_or_fn_0x32f4b8(r193);
    if (!(0 & 1)) goto label_0x323fc8;

label_0x323fc8: ;
    if (!(r161[0x130] & 1)) goto label_0x323fd8;
    if (!(r185 == 0)) goto label_0x324044;
    goto label_0x323fe0;
    if (!((r185 == 0) & 1)) goto label_0x324044;

label_0x323fe0: ;
    r195 = [(id)r96 scan];
    r196 = [(id)r195 visiblePrice];
    r197 = [0 setFailureDetail:((r196 != 0) ? @"已识别 1 钻，未匹配唯一可用的抢按钮" : @"当前红包尚未显示可核实的 1 钻标价")];
    goto label_0x32465c;

label_0x324018: ;

label_0x32401c: ;
    r198 = [(id)r96 scan];
    r199 = [(id)r198 proof];
    if (((v1 >> 24) & 1)) goto label_0x3242c4;

label_0x324044: ;
    if (r157) goto label_0x32465c;
    r200 = [(id)r96 scan];
    r201 = [(id)r200 targets];
    r202 = [(id)r201 count];
    if (!(r202 == 1)) goto label_0x32465c;
    r203 = [(id)r96 webPage];
    if (!r203) goto label_0x3240ec;
    r204 = [(id)r96 webPage];
    r205 = [(id)r204 fingerprint];
    goto label_0x324254;

label_0x3240cc: ;
    if (!0) goto label_0x3242d0;
    r206 = [0 token];
    goto label_0x3242d8;

label_0x3240dc: ;
    r207 = [0 setFailureDetail:@"红包参与条件尚未完整显示"];
    goto label_0x32465c;

label_0x3240ec: ;
    r208 = [(id)r96 card];
    r209 = [(id)r96 scan];
    r210 = [(id)r209 targets];
    r211 = [(id)r210 firstObject];
    r212 = [(id)r211 lynxUI];
    r213 = [(id)r96 scan];
    r214 = [(id)r213 targets];
    r215 = [(id)r214 firstObject];
    r216 = [(id)r215 eventTarget];
    r217 = [(id)r96 scan];
    r218 = [(id)r217 conditionText];
    r219 = [(id)r96 scan];
    r220 = [(id)r219 proof];
    r221 = [NSString stringWithFormat:@"%p/%p/%p/%@/%u"];
    r222 = [0 candidateFingerprint];
    r223 = [(id)r222 isEqual:r221];
    if (!(r223 & 1)) goto label_0x3242ac;
    r224 = [0 candidateAt];
    if ((d8 - d0) > 0.4) goto label_0x324658;
    if (!0) goto label_0x3244dc;
    r225 = [0 token];
    goto label_0x3244e4;

label_0x3242ac: ;
    r226 = [(id)v0 setCandidateFingerprint:v2];
    r227 = [0 setCandidateAt:v2];
    goto label_0x324658;

label_0x3242c4: ;
    goto label_0x323f64;

label_0x3242d0: ;
    r228 = [(id)r96 countdown];
    r229 = hook_or_fn_0x32f44c(r166, (v29 - 0xc0));
    if (!r229) goto label_0x323db0;
    if (v8 != -1) goto label_0x323db0;
    if (r163[0x8f8] != 1) goto label_0x324328;
    if (d8 < r163[0x8f0]) goto label_0x323db0;

label_0x324328: ;
    tmp230 = ((v9 != 0x7ff0000000000000) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    if ((((v8 >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x323db0;
    if (d9 > 86400) goto label_0x323db0;
    if (g_data_0x5c013c) goto label_0x323db0;
    if ((g_data_0x5c0120 - 3) < 5) goto label_0x323db0;
    if (g_data_0x5c0144 hi 3) goto label_0x323db0;
    g_data_0x5c0144 = (g_data_0x5c0144 + 1);
    if (!g_data_0x5c0138) goto label_0x3243a4;
    g_data_0x5c0138 = (g_data_0x5c0138 - 1);

label_0x3243a4: ;
    *(v8 + 0x120) = 0;
    *(v8 + 0x149) = 257;
    *(r163 + 0x8f0) = d8;
    *(r163 + 0x8f8) = 1;
    *(r163 + 0x8e0) = -1;
    *(r163 + 0x8d8) = (r163[0x8d8] + 1);
    r231 = [(id)r96 countdown];
    r232 = [NSNumber numberWithDouble:(d8 + 1)];
    r233 = [NSNumber numberWithDouble:(d8 + 1)];
    r234 = [(id)r96 countdown];
    r235 = [NSNumber numberWithDouble:(d8 + (d8 + 1))];
    r236 = [NSDictionary dictionaryWithObjects:(v29 - 0x90) forKeys:(v29 - 0xa8) count:3];
    r237 = [0 box];
    r238 = [r163[0x970] setObject:r236 forKeyedSubscript:r237];
    r239 = [(id)r195 closeOwnedPanel];
    r240 = [0 setCancelled:1];
    goto label_0x323db0;

label_0x3244dc: ;

label_0x3244e4: ;
    r241 = hook_or_fn_0x32cb5c(r163[0x970], (v29 - 0xc0));
    r242 = [(id)r96 webPage];
    if (!r242) goto label_0x324518;
    r243 = [(id)r195 claimWebPage:r96 lease:0];
    goto label_0x324658;

label_0x324518: ;
    r244 = [(id)r96 scan];
    r245 = [(id)r244 targets];
    r246 = [(id)r245 firstObject];
    *(v29 - 0xc0) = /* weak */ r195;
    *(r237 + 0x90c) = 1;
    r247 = [0 quiet];
    r248 = hook_or_fn_0x32d650(r246, r82, r247, &local_0x160);
    *(r237 + 0x90c) = 0;
    if (!(r248 & 1)) goto label_0x324638;
    *(r236 + 0x14f) = 1;
    r249 = hook_or_fn_0x19213c(@"红包运行 / 官方参与事件已投递", 1, r247, &local_0x160);
    r250 = [(id)r195 notifySubmitted:0];
    goto label_0x324650;
    r251 = [0 submittedAt];
    if (1.60807e-314 != 0.0) goto label_0x324650;
    r252 = [0 setFailureDetail:@"抢按钮的点击事件未通过校验，本次未自动参与"];
    goto label_0x323db0;
    if (!1) goto label_0x324738;
    goto label_0x32467c;
    if (!1) goto label_0x324738;
    r253 = DY_SDK_CALL(objc_begin_catch, (&local_0x160 + 0x48), 1, @"抢按钮的点击事件未通过校验，本次未自动参与", &local_0x160);
    *(r237 + 0x90c) = 0;
    r254 = DY_SDK_CALL(objc_exception_rethrow, r253, 1, @"抢按钮的点击事件未通过校验，本次未自动参与", &local_0x160);
    goto label_0x3246b8;
    r255 = DY_SDK_CALL(objc_end_catch, r254, 1, @"抢按钮的点击事件未通过校验，本次未自动参与", &local_0x160);
    goto label_0x32469c;
    goto label_0x324738;
    if (!1) goto label_0x324738;
    r256 = DY_SDK_CALL(objc_begin_catch, (v29 - 0xc0), 1, @"抢按钮的点击事件未通过校验，本次未自动参与", &local_0x160);
    *(r237 + 0x910) = 0;
    r257 = DY_SDK_CALL(objc_exception_rethrow, r256, 1, @"抢按钮的点击事件未通过校验，本次未自动参与", &local_0x160);

label_0x3246b8: ;
    r258 = DY_SDK_CALL(objc_end_catch);
    goto label_0x324728;
    if (!w1) goto label_0x324734;
    r259 = DY_SDK_CALL(objc_terminate, r258);
    goto label_0x3246d4;

label_0x3246d4: ;
    goto label_0x324710;
    goto label_0x324710;

label_0x324710: ;
    goto label_0x324728;
    goto label_0x324724;
    goto label_0x324724;

label_0x324724: ;

label_0x324728: ;
    goto label_0x324738;

label_0x324734: ;
    r260 = __Unwind_Resume(v0);

label_0x322f4c: ;
label_0x322fd4: ;
label_0x32308c: ;
label_0x3230a8: ;
label_0x32311c: ;
label_0x323124: ;
label_0x323128: ;
label_0x323164: ;
label_0x3231ac: ;
label_0x323224: ;
label_0x323310: ;
label_0x323464: ;
label_0x32346c: ;
label_0x323474: ;
label_0x323578: ;
label_0x323618: ;
label_0x3237f8: ;
label_0x32385c: ;
label_0x323acc: ;
label_0x323b28: ;
label_0x323b58: ;
label_0x323b70: ;
label_0x323b78: ;
label_0x323bf8: ;
label_0x323da8: ;
label_0x323dac: ;
label_0x323db0: ;
label_0x323dfc: ;
label_0x323f24: ;
label_0x323fc4: ;
label_0x323fd8: ;
label_0x324254: ;
label_0x3242d8: ;
label_0x324638: ;
label_0x324650: ;
label_0x324658: ;
label_0x32465c: ;
label_0x32467c: ;
label_0x32469c: ;
label_0x324738: ;
    return;
}

// [0x32473c..0x324930]
- (int)baseGate {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0, v30;
    r1 = hook_or_fn_0x32c178(self, v30);
    if (!(r1 & 1)) goto label_0x324764;
    goto label_0x3247b8;
    if (!(0x88be72 & 1)) goto label_0x324774;
    goto label_0x3247b8;
    r2 = hook_or_fn_0x190cc4(@"redEnvelope.enabled", v30);
    if (!r2) goto label_0x3247b4;
    if ((self + 0x17000)[0x90e] != 1) goto label_0x3247ac;
    r3 = UIApplication.sharedApplication;
    r4 = [(id)r3 applicationState];
    if (!r4) goto label_0x3247c0;

label_0x3247ac: ;
    goto label_0x3247b8;

label_0x3247b4: ;

label_0x3247b8: ;
    return v0;

label_0x3247c0: ;
    if (!*(self + 0x17920)) goto label_0x32484c;
    r5 = hook_or_fn_0x32fe00(*(self + 0x17920));
    r6 = [(self + 0x17000)[0xa10] isEqual:r5];
    if (!r6) goto label_0x324854;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, *(self + 0x17920), 0x88be90, r5);
    r8 = [(self + 0x17000)[0xa18] isEqual:r7];
    if (!r8) goto label_0x32485c;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, *(self + 0x17920), 0x88be93, r7);
    r10 = [(id)r9 boolValue];
    goto label_0x324860;

label_0x32484c: ;
    goto label_0x324870;

label_0x324854: ;
    goto label_0x324868;

label_0x32485c: ;
    if ((self + 0x17000)[0x90d] != 1) goto label_0x324928;
    r11 = hook_or_fn_0x32b7d8(*(self + 0x17918));
    if (!r11) goto label_0x324924;
    r12 = hook_or_fn_0x2f7764(*(self + 0x17918));
    r13 = [(self + 0x17000)[0xa10] isEqual:r12];
    if (!r13) goto label_0x32491c;
    r14 = hook_or_fn_0x191df0(r13, r12);
    r15 = hook_or_fn_0x32c638(r14, r12);
    r16 = [(self + 0x17000)[0xa18] isEqual:r15];
    if (((self + 0x17000)[0x90d] & 1)) goto label_0x3248fc;
    r17 = [self modernSource];
    if (((self + 0x17000)[0xa18] & 1)) goto label_0x324928;
    goto label_0x3247b8;

label_0x324928: ;
    goto label_0x3247b8;

label_0x324764: ;
label_0x324774: ;
label_0x324860: ;
label_0x324868: ;
label_0x324870: ;
label_0x3248fc: ;
label_0x32491c: ;
label_0x324924: ;
    return (int)DYVal();
}

// [0x324930..0x32496c]
- (int)actionGate {
    DYVal r1, r2;
    DYVal v0;
    r1 = [self baseGate];
    if (r1) goto label_0x324964;
    if ((self + 0x14000)[0x3900]) goto label_0x324964;
    r2 = hook_or_fn_0x32c070((self + 0x14000)[0x3900]);

label_0x324964: ;
    return v0;
}

// [0x32496c..0x324ae0]
- (BOOL)matches:(id)matches {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal w8;
    r1 = [matches modern];
    if (!r1) goto label_0x3249fc;
    r2 = [matches manager];
    if (r2 != *(self + 0x17940)) goto label_0x324a20;
    r3 = [self modernSource];
    if (!r3) goto label_0x324a20;
    r4 = [matches managerSession];
    r5 = DY_SDK_CALL(objc_getAssociatedObject, *(self + 0x17940), 0x88be94, matches);
    goto label_0x324a24;

label_0x3249fc: ;
    r6 = [matches fragment];
    goto label_0x324a24;

label_0x324a20: ;
    if (!matches) goto label_0x324aa4;
    r7 = [matches cancelled];
    if (w8 != 1) goto label_0x324aa4;
    r8 = [matches account];
    r9 = [(id)r8 isEqual:(self + 0x17000)[0xa18]];
    if (!r9) goto label_0x324aac;
    r10 = [matches room];
    r11 = [(id)r10 isEqual:(self + 0x17000)[0xa10]];
    if (!r11) goto label_0x324ab4;
    r12 = [matches token];
    r13 = hook_or_fn_0x32f44c((self + 8), &local_0x8, (self + 0x17000)[0xa10]);
    goto label_0x324ab8;

label_0x324aa4: ;
    goto label_0x324ac0;

label_0x324aac: ;
    goto label_0x324abc;

label_0x324ab4: ;
    return 0;

label_0x324a24: ;
label_0x324ab8: ;
label_0x324abc: ;
label_0x324ac0: ;
    return (BOOL)DYVal();
}

// [0x324ae0..0x325000]
- (id)panelFor:(id)panelFor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = [panelFor modern];
    if (!r1) goto label_0x324b18;
    r2 = [self modernPanelFor:panelFor];
    goto label_0x324d54;

label_0x324b18: ;
    r3 = [panelFor quiet];
    if (!r3) goto label_0x324b50;
    r4 = [panelFor quiet];
    r5 = [(id)r4 stopped];
    if (!(r5 & 1)) goto label_0x324b58;

label_0x324b50: ;
    goto label_0x324d54;

label_0x324b58: ;
    r6 = [panelFor fragment];
    r7 = [panelFor delivered];
    if (!r7) goto label_0x324d50;
    if (!r6) goto label_0x324d50;
    r8 = [panelFor room];
    r9 = hook_or_fn_0x32fe00(r6);
    r10 = [(id)r8 isEqual:r9];
    if (!r10) goto label_0x324d44;
    r11 = [panelFor account];
    r12 = DY_SDK_CALL(objc_getAssociatedObject, r6, 0x88be90, r9);
    r13 = [(id)r11 isEqual:r12];
    if (!r13) goto label_0x324d3c;
    r14 = [panelFor box];
    r15 = hook_or_fn_0x336af8(r6, @"currentLynxShowingBoxData", r12);
    r16 = hook_or_fn_0x336be0(r15, @"currentLynxShowingBoxData", r12);
    r17 = [(id)r14 isEqual:r16];
    if (!r17) goto label_0x324d30;
    r18 = [panelFor box];
    r19 = hook_or_fn_0x336af8(r6, @"store", r16);
    r20 = hook_or_fn_0x336af8(r19, @"currentShowingRedEnvelope", r16);
    r21 = hook_or_fn_0x336be0(r20, @"currentShowingRedEnvelope", r16);
    r22 = [(id)r18 isEqual:r21];
    if (!r22) goto label_0x324d6c;
    r23 = [(id)*(self + 0x17918) isViewLoaded];
    if (!(r23 & 1)) goto label_0x324d48;
    r24 = [(id)*(self + 0x17918) view];
    r25 = [(id)r24 window];
    if (!r25) goto label_0x324d4c;
    r26 = [panelFor container];
    if (!r26) goto label_0x324d78;
    goto label_0x324d9c;

label_0x324d4c: ;
    if ((*stack_chk_guard) != v8) goto label_0x324ffc;
    return 0;

label_0x324d6c: ;
    goto label_0x324d50;

label_0x324d78: ;
    r27 = [panelFor quiet];
    r28 = [(id)r27 controller];
    r29 = hook_or_fn_0x32c978(r28);
    r30 = [panelFor quiet];
    r31 = [(id)r30 ownsView:r29];
    if (!r31) goto label_0x324f8c;
    r32 = hook_or_fn_0x336af8(r28, @"delegate", r29);
    if (r32 != r6) goto label_0x324e14;
    r33 = [(id)r29 window];
    if (r33 == r25) goto label_0x324fdc;
    r34 = hook_or_fn_0x32fae0(r25, @"delegate", r29);
    r35 = [(id)r34 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r35) goto label_0x324f94;

label_0x324e48: ;
    if ((*v8) == (*v8)) goto label_0x324e58;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r34);

label_0x324e58: ;
    r37 = [panelFor quiet];
    r38 = [v8[0] viewIfLoaded];
    r39 = [(id)r37 ownsView:r38];
    if (!r39) goto label_0x324f00;
    r40 = hook_or_fn_0x336af8(v8[0], @"delegate", r38);
    if (r40 != r6) goto label_0x324efc;
    r41 = [v8[0] isViewLoaded];
    if (!r41) goto label_0x324efc;
    r42 = [v8[0] view];
    r43 = [(id)r42 window];
    if (r43 == r25) goto label_0x324f14;
    goto label_0x324f6c;
    if ((0 + 1) < r35) goto label_0x324e4c;
    goto label_0x324f78;

label_0x324f14: ;
    r44 = [v8[0] view];
    r45 = hook_or_fn_0x32dfe8(r44, r25);
    if (!r45) goto label_0x324f6c;
    if (0) goto label_0x324fb0;
    goto label_0x324f08;

label_0x324f6c: ;
    goto label_0x324f08;

label_0x324f78: ;
    r46 = [(id)r42 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r46) goto label_0x324e48;
    goto label_0x324f98;

label_0x324f8c: ;
    goto label_0x324fcc;

label_0x324f94: ;
    goto label_0x324fbc;

label_0x324fbc: ;

label_0x324fc8: ;
    goto label_0x324d50;
    r47 = hook_or_fn_0x32dfe8(r45, r25);
    if (!r47) goto label_0x324e18;
    goto label_0x324fc8;

label_0x324ffc: ;

label_0x324d30: ;
label_0x324d3c: ;
label_0x324d44: ;
label_0x324d48: ;
label_0x324d50: ;
label_0x324d54: ;
label_0x324d9c: ;
label_0x324e14: ;
label_0x324e18: ;
label_0x324e4c: ;
label_0x324efc: ;
label_0x324f00: ;
label_0x324f08: ;
label_0x324f98: ;
label_0x324fb0: ;
label_0x324fcc: ;
label_0x324fdc: ;
    return (id)DYVal();
}

// [0x325000..0x3253ec]
- (void)closeOwnedPanel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x0;
    DYVal v0, v2, v30;
    r1 = [(self + 0x17000)[0xa70] paidWeb];
    if (!r1) goto label_0x325088;
    r2 = [(self + 0x17000)[0xa70] paidWeb];
    r3 = [(self + 0x17000)[0xa70] webPage];
    if (r2 == r3) goto label_0x325088;
    r4 = [(self + 0x17000)[0xa70] paidWeb];
    r5 = hook_or_fn_0x342848(r4, v30);

label_0x325088: ;
    r6 = [(self + 0x17000)[0xa70] webPage];
    r7 = hook_or_fn_0x342848(r6);
    r8 = [(self + 0x17000)[0xa70] setWebPage:0];
    r9 = [(self + 0x17000)[0xa70] quiet];
    if (!r9) goto label_0x325124;
    r10 = [(self + 0x17000)[0xa70] quiet];
    if (r10 != (self + 0x17000)[0xa78]) goto label_0x3250f8;
    *((self + 0x17000) + 0xa78) = 0;

label_0x3250f8: ;
    r11 = [(self + 0x17000)[0xa70] quiet];
    r12 = [(id)r11 cancel];
    r13 = [(self + 0x17000)[0xa70] setContainer:0];
    *((self + 0x17000) + 0xac0) = 0;
    return;

label_0x325124: ;
    r14 = [(id)v0 touchObserver];
    r15 = [(id)r14 view];
    r16 = [(self + 0x17000)[0xa70] touchObserver];
    r17 = [(id)r15 removeGestureRecognizer:r16];
    r18 = [(self + 0x17000)[0xa70] setTouchObserver:0];
    if (!(self + 0x17000)[0xac0]) goto label_0x325184;
    goto label_0x3251a0;

label_0x325184: ;
    r19 = [(id)r11 panelFor:(self + 0x17000)[0xa70]];
    if (!r19) goto label_0x3253cc;

label_0x3251a0: ;
    r20 = hook_or_fn_0x32c978(r19);
    r21 = [(id)r20 window];
    if (!r21) goto label_0x32524c;
    *((self + 0x17000) + 0xac0) = r19;
    r22 = hook_or_fn_0x32f890(r19);
    r23 = [(id)r22 presentedViewController];
    if (!r23) goto label_0x325220;
    r24 = [(self + 0x17000)[0xa70] modern];
    if (!r24) goto label_0x325220;
    *((self + 0x17000) + 0xac0) = 0;
    r25 = [(self + 0x17000)[0xa70] setContainer:0];
    goto label_0x3253bc;
    r26 = [(self + 0x17000)[0xa70] modern];
    if (!r26) goto label_0x325258;
    r27 = [(self + 0x17000)[0xa70] container];
    if (r27 == r19) goto label_0x325270;
    goto label_0x32527c;

label_0x32524c: ;
    *((self + 0x17000) + 0xac0) = 0;
    goto label_0x3253c0;

label_0x325258: ;
    r28 = [(id)r11 panelFor:v2];
    goto label_0x325278;

label_0x325270: ;

label_0x325278: ;

label_0x32527c: ;
    r29 = [(self + 0x17000)[0xa70] modern];
    if (!r22) goto label_0x3252e0;
    if (!r29) goto label_0x3252e0;
    if (!((self + 0x17000)[0xac0] == r19)) goto label_0x3252e0;
    if (((self + 0x17000)[0x911] & 1)) goto label_0x3252e0;
    r30 = hook_or_fn_0x32c4e4(r22, @"dismissWithAnimated:completion:", "v", "B@");
    if (!r30) goto label_0x3252e0;
    *((self + 0x17000) + 0x911) = 1;
    r31 = DY_SDK_CALL(NSSelectorFromString, @"dismissWithAnimated:completion:", @"dismissWithAnimated:completion:", "v", "B@");
    r32 = objc_msgSend(r22, r31, 0);
    goto label_0x3253a0;

label_0x3252e0: ;
    if (!r22) goto label_0x3253bc;
    if (!((self + 0x17000)[0x911] & 1)) goto label_0x3253bc;
    r33 = [(id)r22 presentedViewController];
    if (!r33) goto label_0x325310;

label_0x325308: ;
    goto label_0x3253bc;

label_0x325310: ;
    r34 = [(id)r22 presentingViewController];
    if (!r34) goto label_0x3253bc;
    r35 = [(id)r22 presentingViewController];
    r36 = [(id)r35 presentedViewController];
    if (r36 != r22) goto label_0x3253bc;
    *((self + 0x17000) + 0x911) = 1;
    r37 = [(id)r22 dismissViewControllerAnimated:0 completion:&local_0x0];
    goto label_0x325308;
    r38 = DY_SDK_CALL(objc_begin_catch, r19, 0, &local_0x0);

label_0x3253a0: ;
    *((self + 0x17000) + 0x911) = 0;
    if ((self + 0x17000)[0xac0] != r19) goto label_0x3253b8;
    *((self + 0x17000) + 0xac0) = 0;

label_0x3253b8: ;
    if (1) goto label_0x3253d4;

label_0x3253bc: ;

label_0x3253c0: ;

label_0x3253cc: ;
    return;

label_0x3253d4: ;
    r39 = DY_SDK_CALL(objc_exception_rethrow);
    r40 = DY_SDK_CALL(objc_end_catch, r39);
    r41 = __Unwind_Resume(r39);
    r42 = DY_SDK_CALL(objc_terminate, r41);

label_0x325220: ;
    return;
}

// [0x3253ec..0x32546c]
- (void)cancel:(int)cancel {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self closeRoomQuiet];
    r2 = [(self + 0x17000)[0xa70] setExitReason:cancel];
    if (((self + 0x17000)[0x8e4] & 1)) goto label_0x325430;
    if (!(((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x325430;
    if ((self + 0x17000)[0x8fc] == cancel) goto label_0x32543c;

label_0x325430: ;
    r3 = hook_or_fn_0x32c44c((self + 8), cancel);
    r4 = [self closeOwnedPanel];
    r5 = [(self + 0x17000)[0xa70] setCancelled:1];
    r6 = hook_or_fn_0x32b9dc(cancel, cancel, 1);
    *((self + 0x17000) + 0xa20) = r6;
    return;

label_0x32543c: ;
    return;
}

// [0x32546c..0x325598]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal v6;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x325510;
    if ((self + 0x17000)[0x90e] != 1) goto label_0x3254bc;
    if (((self + 0x17000)[0x90d] & 1)) goto label_0x3254bc;
    r2 = hook_or_fn_0x190cc4(@"redEnvelope.enabled");
    if (!r2) goto label_0x3254bc;
    r3 = hook_or_fn_0x32c178(r2);
    if ((r3 & 1)) goto label_0x3254bc;
    r4 = [self discoverHost];

label_0x3254bc: ;
    if ((self + 0x17000)[0x90e] != 1) goto label_0x3254e4;
    if ((self + 0x17000)[0x90d] != 1) goto label_0x3254e4;
    r5 = hook_or_fn_0x190cc4(@"redEnvelope.enabled");
    if (!r5) goto label_0x3254e4;
    r6 = hook_or_fn_0x32c178(r5);
    if (!(r6 & 1)) goto label_0x325534;

label_0x3254e4: ;
    r7 = [(self + 0x17000)[0xa40] invalidate];
    *((self + 0x17000) + 0xa40) = 0;

label_0x3254f8: ;
    [self tick];
    return;
    r8 = hook_or_fn_0x32fd74(&local_0x8);
    return;

label_0x325534: ;
    if ((self + 0x17000)[0xa40]) goto label_0x3254f8;
    r9 = [NSTimer timerWithTimeInterval:self target:@selector(timerFired:) selector:0 userInfo:1 repeats:v6];
    *((self + 0x17000) + 0xa40) = r9;
    r10 = [NSRunLoop mainRunLoop];
    r11 = [(id)r10 addTimer:(self + 0x17000)[0xa40] forMode:(*NSRunLoopCommonModes)];
    goto label_0x3254f4;

label_0x3254f4: ;
label_0x325510: ;
    return;
}

// [0x325598..0x32559c]
- (void)timerFired:(id)timerFired {
    [self tick];
    return;
}

// [0x32559c..0x32583c]
- (id)progressCounts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x30, local_0x70, local_0x88, local_0xa0;
    DYVal stack_chk_guard, v0, v1, v27, v8, v9, w8;
    r1 = [(self + 0x17000)[0xa30] countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (!r1) goto label_0x325774;

label_0x3255ec: ;

label_0x3255f0: ;
    if ((*v8) == v9) goto label_0x325600;
    r2 = DY_SDK_CALL(objc_enumerationMutation, (self + 0x17000)[0xa30]);

label_0x325600: ;

label_0x325610: ;
    if (0 >= (self + 0x17000)[0x808]) goto label_0x325650;
    r3 = hook_or_fn_0x32c49c((self + 8), (v27 - 0xc0));
    if (!r3) goto label_0x325644;
    r4 = [v8[0] UTF8String];
    r5 = DY_SDK_CALL(strcmp, v27, r4);
    if (!r5) goto label_0x325738;

label_0x325644: ;
    goto label_0x325610;

label_0x325650: ;

label_0x325654: ;
    r6 = [self modernSource];
    r7 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:v8[0]];
    if (!(r6 & 1)) goto label_0x325684;
    r8 = hook_or_fn_0x33fcb4(r7, v8[0]);
    goto label_0x325688;

label_0x325684: ;
    r9 = hook_or_fn_0x337f60();

label_0x325688: ;
    r10 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:v8[0]];
    r11 = [(id)r10 UTF8String];
    r12 = hook_or_fn_0x32bb88(r11, 1, v8[0]);
    r13 = hook_or_fn_0x32bfdc(v0, v1, r12, 1);
    r14 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", v1, r12, 1);
    r15 = hook_or_fn_0x32f644(r13, v1, r14, 1);
    if ((0 + 1) >= (self + 0x17000)[0x808]) goto label_0x32570c;
    if ((0[0x124] - 2) hi 5) goto label_0x32570c;
    if (!(47 & 1)) goto label_0x32570c;
    goto label_0x325710;

label_0x32570c: ;

label_0x325710: ;
    if (w8 hi 7) goto label_0x32572c;
    if (w8 == 7) goto label_0x32572c;
    if ((0 + 1) < r1) goto label_0x3255f0;
    goto label_0x325760;

label_0x325738: ;
    if (0[0x14f] != 1) goto label_0x325654;
    if (0[0x151] != 1) goto label_0x325654;
    goto label_0x32572c;
    r16 = [(self + 0x17000)[0xa30] countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (r16) goto label_0x3255ec;
    goto label_0x32577c;

label_0x325774: ;
    r17 = [NSNumber numberWithUnsignedInteger:0];
    r18 = [(self + 0x17000)[0xa30] count];
    r19 = [NSNumber numberWithUnsignedInteger:r18];
    r20 = [NSNumber numberWithUnsignedInteger:0];
    r21 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x70 count:3];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x325838;
    return r21;

label_0x325838: ;

label_0x32572c: ;
label_0x325760: ;
label_0x32577c: ;
    return (id)DYVal();
}

// [0x32583c..0x325950]
- (id)progressText {
    DYVal r1, r2, r3, r4, r5, r6, r7, r9, r10, tmp8;
    r1 = [self progressCounts];
    r2 = [(id)r1 objectForKeyedSubscript:@"grabbed"];
    r3 = [(id)r2 unsignedIntegerValue];
    r4 = [(id)r1 objectForKeyedSubscript:@"total"];
    r5 = [(id)r4 unsignedIntegerValue];
    r6 = [(id)r1 objectForKeyedSubscript:@"conditional"];
    r7 = [(id)r6 unsignedIntegerValue];
    tmp8 = (((r5 < 0x100) ? r5 : 256) - ((r3 < ((r5 < 0x100) ? r5 : 256)) ? r3 : ((r5 < 0x100) ? r5 : 256)));
    if (!r5) goto label_0x32591c;
    r9 = [NSString stringWithFormat:@"已抢 %lu/%lu 个红包"];
    if (!((r7 < tmp8) ? r7 : tmp8)) goto label_0x325928;
    r10 = [(id)r9 stringByAppendingFormat:@" · %lu 个需条件已跳过"];
    goto label_0x325930;

label_0x32591c: ;
    goto label_0x325934;
    return r9;

label_0x325928: ;
label_0x325930: ;
label_0x325934: ;
    return (id)DYVal();
}

// [0x325950..0x325bb4]
- (void)notifyProgress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x38;
    DYVal v29, v30;
    r1 = [self canDiscover];
    if (!r1) goto label_0x325b90;
    r2 = hook_or_fn_0x190cc4(@"redEnvelope.notifyResult", v30);
    if (!r2) goto label_0x325b90;
    r3 = [self progressCounts];
    r4 = [(id)r3 objectForKeyedSubscript:@"grabbed"];
    r5 = [(id)r4 unsignedIntegerValue];
    if (!r5) goto label_0x3259ac;
    goto label_0x3259cc;
    r6 = [(id)r3 objectForKeyedSubscript:@"conditional"];
    r7 = [(id)r6 unsignedIntegerValue];
    if (!r7) goto label_0x325b8c;

label_0x3259cc: ;
    r8 = [(id)r3 objectForKeyedSubscript:@"grabbed"];
    r9 = [(id)r3 objectForKeyedSubscript:@"conditional"];
    r10 = [NSString stringWithFormat:@"%@/%@"];
    r11 = [(id)r10 isEqual:(self + 0x17000)[0xa50]];
    if ((r11 & 1)) goto label_0x325b88;
    r12 = [(self + 0x17000)[0xa10] copy];
    r13 = [(self + 0x17000)[0xa18] copy];
    r14 = [self progressText];
    *((self + 0x17000) + 0xa50) = r10;
    *(v29 - 0x58) = /* weak */ self;
    r15 = [NSString stringWithFormat:@"%lu/%@/%@/%@"];
    r16 = [(id)r3 objectForKeyedSubscript:@"grabbed"];
    r17 = [(id)r16 unsignedIntegerValue];
    r18 = [(id)*((self + 0x17000) + 0x918) viewIfLoaded];
    r19 = [(id)r18 window];
    r20 = hook_or_fn_0x1928c0(@"redEnvelopeProgress", r14, (r17 != 0), r19);

label_0x325b90: ;
    return;
    goto label_0x325bac;
    r21 = __Unwind_Resume((&local_0x38 + 0x30));

label_0x3259ac: ;
label_0x325b88: ;
label_0x325b8c: ;
label_0x325bac: ;
    return;
}

// [0x325bb4..0x3276b8]
- (void)readSnapshot:(BOOL)readSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177;
    DYVal r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192, r193;
    DYVal r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208, r209;
    DYVal r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224, r225;
    DYVal r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, tmp145;
    DYVal local_0x10e, local_0x10f, local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x210, local_0x250, local_0x290, local_0x2d0, local_0x310, local_0x350;
    DYVal local_0x390, local_0x3d0, local_0x410, local_0x418, local_0x420, local_0x430, local_0x440, local_0x448, local_0x450, local_0x460, local_0x470, local_0x478;
    DYVal local_0x480, local_0x488, local_0x490, local_0x498, local_0x4a0, local_0x520, local_0x5a0, local_0x620, local_0x6a0, local_0x720, local_0x7a0, local_0x820;
    DYVal local_0x8a0, local_0x920, local_0x9a0, local_0xa20, local_0xaa0, local_0xc0;
    DYVal stack_chk_guard, v0, v1, v10, v11, v16, v2, v3, v8, v9, w10, w15, w16, w8, w9;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d13 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self modernSource];
    *((self + 0x17000) + 0xa28) = 0;
    if ((r1 & 1)) goto label_0x325c0c;

label_0x325c0c: ;
    r2 = hook_or_fn_0x336af8(*((self + 0x17000) + 0x9a0), @"redEnvelopeQueue");
    r3 = hook_or_fn_0x336af8(r2, @"allValues");
    r4 = [NSMutableArray array];
    r5 = [NSMutableSet new];
    r6 = [self freshDiscovery];
    if (!r6) goto label_0x325d18;
    r7 = [(self + 0x17000)[0x968] objectForKeyedSubscript:@"models"];
    r8 = [(id)r4 addObjectsFromArray:r7];
    r9 = [(id)r7 countByEnumeratingWithState:&local_0x390 objects:&local_0xa20 count:16];
    if (!r9) goto label_0x325d0c;

label_0x325cb4: ;

label_0x325cb8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x325cc8;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x325cc8: ;
    r11 = hook_or_fn_0x336be0(v8[0]);
    if (!r11) goto label_0x325cec;
    r12 = [(id)r5 addObject:r11];
    if ((0 + 1) < r9) goto label_0x325cb8;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x390 objects:&local_0xa20 count:16];
    if (r13) goto label_0x325cb4;
    *((self + 0x17000) + 0x978) = r5;
    if (!*((self + 0x17000) + 0x9a0)) goto label_0x325d50;
    r14 = DY_SDK_CALL(objc_getAssociatedObject, *((self + 0x17000) + 0x9a0), 0x88be91, &local_0x390, &local_0xa20);
    goto label_0x325d54;

label_0x325d50: ;
    r15 = [0 objectForKeyedSubscript:@"room"];
    r16 = [(id)r15 isEqual:(self + 0x17000)[0xa10]];
    if (!r16) goto label_0x325e10;
    r17 = [0 objectForKeyedSubscript:@"account"];
    r18 = [(id)r17 isEqual:(self + 0x17000)[0xa18]];
    if (!r18) goto label_0x325e08;
    r19 = DY_SDK_CALL(CACurrentMediaTime, r18, (self + 0x17000)[0xa18]);
    r20 = [0 objectForKeyedSubscript:@"time"];
    r21 = [(id)r20 doubleValue];
    if ((d8 - d0) <= 15) goto label_0x325e14;
    r22 = [(id)r4 removeAllObjects];
    r23 = [0 objectForKeyedSubscript:@"models"];
    r24 = [(id)r4 addObjectsFromArray:r23];
    goto label_0x325e10;

label_0x325e14: ;
    r25 = [NSMutableSet new];
    r26 = [NSArray class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r26);
    if (!(r27 & 1)) goto label_0x325ec4;
    r28 = [(id)r3 count];
    if (r28 hi 0x100) goto label_0x325ec4;
    r29 = [(id)r3 countByEnumeratingWithState:&local_0x350 objects:&local_0x9a0 count:16];
    if (!r29) goto label_0x325ebc;

label_0x325e64: ;

label_0x325e68: ;
    if ((*v8) == (*v8)) goto label_0x325e78;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x325e78: ;
    r31 = hook_or_fn_0x336be0(v8[0]);
    if (!r31) goto label_0x325e9c;
    r32 = [(id)r25 addObject:r31];
    if ((0 + 1) < r29) goto label_0x325e68;
    r33 = [(id)r3 countByEnumeratingWithState:&local_0x350 objects:&local_0x9a0 count:16];
    if (r33) goto label_0x325e64;

label_0x325ec4: ;
    r34 = [NSArray class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r34);
    if (!(r35 & 1)) goto label_0x325eec;
    r36 = [(id)r3 count];
    if (r36 hi 0x100) goto label_0x325eec;
    r37 = [(id)r4 addObjectsFromArray:r3];
    goto label_0x325f08;

label_0x325eec: ;
    if ((r1 & 1)) goto label_0x325f08;
    *((self + 0x17000) + 0xa28) = @"正在读取红包列表";
    r38 = [@[@"currentShowingSmallRedEnvelope", @"currentShowingRedEnvelope"] countByEnumeratingWithState:&local_0x310 objects:&local_0x920 count:16];
    if (!r38) goto label_0x325fbc;

label_0x325f3c: ;

label_0x325f40: ;
    if ((*v8) == g_data_0x7afa48) goto label_0x325f50;
    r39 = DY_SDK_CALL(objc_enumerationMutation, @[@"currentShowingSmallRedEnvelope", @"currentShowingRedEnvelope"]);

label_0x325f50: ;
    r40 = hook_or_fn_0x336af8(*((self + 0x17000) + 0x9a0), v8[0]);
    if (!r40) goto label_0x325f9c;
    r41 = [(id)r4 addObject:r40];
    r42 = hook_or_fn_0x336be0(r40, v8[0], r40);
    if (!r42) goto label_0x325f98;
    r43 = [(id)r25 addObject:r42];
    if ((0 + 1) < r38) goto label_0x325f40;
    r44 = [@[@"currentShowingSmallRedEnvelope", @"currentShowingRedEnvelope"] countByEnumeratingWithState:&local_0x310 objects:&local_0x920 count:16];
    if (r44) goto label_0x325f3c;

label_0x325fbc: ;
    if (!(r1 & 1)) goto label_0x325fd4;
    goto label_0x32603c;

label_0x325fd4: ;
    r45 = hook_or_fn_0x336af8(*((self + 0x17000) + 0x920), @"currentLynxShowingBoxData");
    if (!r45) goto label_0x326038;
    r46 = [(id)r4 addObject:r45];
    r47 = hook_or_fn_0x336be0(r45, @"currentLynxShowingBoxData", r45);
    if (!r47) goto label_0x326030;
    r48 = [(id)r25 addObject:r47];
    goto label_0x32603c;

label_0x326038: ;
    *((self + 0x17000) + 0x9e8) = r25;
    r49 = [NSMutableDictionary dictionary];
    r50 = [NSArray class];
    r51 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r50);
    if (!(r51 & 1)) goto label_0x326158;
    r52 = [(id)r4 count];
    if (r52 hi 0x204) goto label_0x326158;
    r53 = [NSMutableArray array];
    r54 = [(id)r4 countByEnumeratingWithState:&local_0x3d0 objects:&local_0xaa0 count:16];
    if (!r54) goto label_0x32614c;

label_0x3260bc: ;

label_0x3260c0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3260d0;
    r55 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x3260d0: ;
    r56 = hook_or_fn_0x336be0(v8[0]);
    if (!r56) goto label_0x32612c;
    r57 = [(id)r53 removeObject:r56];
    r58 = [(id)r53 addObject:r56];
    r59 = [(id)r49 setObject:v8[0] forKey:r56];
    r60 = [(id)r53 count];
    if (r60 < 0x101) goto label_0x32612c;
    r61 = [(id)r53 firstObject];
    r62 = [(id)r49 removeObjectForKey:r61];
    r63 = [(id)r53 removeObjectAtIndex:0];
    if ((0 + 1) < r54) goto label_0x3260c0;
    r64 = [(id)r4 countByEnumeratingWithState:&local_0x3d0 objects:&local_0xaa0 count:16];
    if (r64) goto label_0x3260bc;

label_0x32614c: ;

label_0x326158: ;
    r65 = [(id)r49 countByEnumeratingWithState:&local_0x2d0 objects:&local_0x8a0 count:16];
    if (!r65) goto label_0x326294;

label_0x326194: ;

label_0x326198: ;
    if ((*v8) == (*v8)) goto label_0x3261a8;
    r66 = DY_SDK_CALL(objc_enumerationMutation, r49);

label_0x3261a8: ;
    r67 = [(id)r49 objectForKeyedSubscript:v8[0]];
    r68 = hook_or_fn_0x33705c(r67, v8[0]);
    r69 = [(id)r68 length];
    if (!r69) goto label_0x326274;
    r70 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:v8[0]];
    r71 = [(id)r70 containsString:r68];
    if ((r71 & 1)) goto label_0x326274;
    r72 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:v8[0]];
    r73 = [(id)r72 length];
    if (!r73) goto label_0x32625c;
    r74 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:v8[0]];
    r75 = [(id)r74 stringByAppendingFormat:@"；%@"];

label_0x32625c: ;
    r76 = [(self + 0x17000)[0x9c0] setObject:v2 forKeyedSubscript:v8[0]];
    if (!r73) goto label_0x326270;
    if ((0 + 1) < r65) goto label_0x326198;
    r77 = [(id)r49 countByEnumeratingWithState:&local_0x2d0 objects:&local_0x8a0 count:16];
    if (r77) goto label_0x326194;
    r78 = [(id)r49 countByEnumeratingWithState:&local_0x290 objects:&local_0x820 count:16];
    if (!r78) goto label_0x326348;

label_0x3262c0: ;

label_0x3262c4: ;
    if ((*v8) == (*v8)) goto label_0x3262d4;
    r79 = DY_SDK_CALL(objc_enumerationMutation, r49);

label_0x3262d4: ;
    r80 = [(self + 0x17000)[0x9a8] objectForKeyedSubscript:v8[0]];
    if (!r80) goto label_0x3262fc;
    goto label_0x32630c;

label_0x3262fc: ;
    r81 = [(self + 0x17000)[0x9a8] count];
    if (r81 >= 0x100) goto label_0x32632c;
    r82 = [(id)r49 objectForKeyedSubscript:v8[0]];
    r83 = [(self + 0x17000)[0x9a8] setObject:r82 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r78) goto label_0x3262c4;
    r84 = [(id)r49 countByEnumeratingWithState:&local_0x290 objects:&local_0x820 count:16];
    if (r84) goto label_0x3262c0;
    r85 = hook_or_fn_0x336af8(*((self + 0x17000) + 0x9a0), @"resultArray", &local_0x290, &local_0x820);
    r86 = [NSArray class];
    r87 = DY_SDK_CALL(objc_opt_isKindOfClass, r85, r86, &local_0x290, &local_0x820);
    if (!(r87 & 1)) goto label_0x32651c;
    r88 = [(id)r85 count];
    if (r88 hi 0x100) goto label_0x32651c;
    r89 = [(id)r85 countByEnumeratingWithState:&local_0x250 objects:&local_0x7a0 count:16];
    if (!r89) goto label_0x326518;

label_0x3263b0: ;

label_0x3263b4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3263c4;
    r90 = DY_SDK_CALL(objc_enumerationMutation, r85);

label_0x3263c4: ;
    r91 = hook_or_fn_0x33851c(v8[0]);
    if (!r91) goto label_0x3263f0;
    goto label_0x32643c;

label_0x3263f0: ;
    r92 = hook_or_fn_0x336af8(r91, @"info");
    r93 = hook_or_fn_0x336af8(r92, @"resultData");
    r94 = hook_or_fn_0x33851c(r93, @"resultData");
    r95 = [(id)r94 objectForKeyedSubscript:@"box"];
    if (!r95) goto label_0x3264f4;
    r96 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:r95];
    if (r96) goto label_0x326484;
    r97 = [(self + 0x17000)[0x9b0] count];
    if (r97 hi 0xff) goto label_0x3264f4;

label_0x326484: ;
    r98 = [(id)r94 objectForKeyedSubscript:@"consumedDiamondCount"];
    if (!r98) goto label_0x3264bc;

label_0x3264ac: ;
    r99 = [(self + 0x17000)[0x9b0] setObject:r94 forKeyedSubscript:r95];
    goto label_0x3264f4;

label_0x3264bc: ;
    r100 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:r95];
    r101 = [(id)r100 objectForKeyedSubscript:@"consumedDiamondCount"];
    if (!r101) goto label_0x3264ac;
    if ((0 + 1) < r89) goto label_0x3263b4;
    r102 = [(id)r85 countByEnumeratingWithState:&local_0x250 objects:&local_0x7a0 count:16];
    if (r102) goto label_0x3263b0;
    r103 = [(id)r49 countByEnumeratingWithState:&local_0x210 objects:&local_0x720 count:16];
    if (!r103) goto label_0x326674;

label_0x326548: ;

label_0x32654c: ;
    if ((*v8) == (*v8)) goto label_0x32655c;
    r104 = DY_SDK_CALL(objc_enumerationMutation, r49);

label_0x32655c: ;
    r105 = [(id)r49 objectForKeyedSubscript:v8[0]];
    r106 = hook_or_fn_0x336af8(r105, @"info", v8[0]);
    r107 = hook_or_fn_0x336af8(r106, @"resultData", v8[0]);
    r108 = hook_or_fn_0x33851c(r107, @"resultData", v8[0]);
    r109 = [(id)r108 objectForKeyedSubscript:@"box"];
    r110 = [(id)r109 isEqual:v8[0]];
    if (!(r110 & 1)) goto label_0x326610;
    r111 = [(id)r108 objectForKeyedSubscript:@"consumedDiamondCount"];
    if (!r111) goto label_0x326624;

label_0x326600: ;
    r112 = [(self + 0x17000)[0x9b0] setObject:r108 forKeyedSubscript:v8[0]];
    goto label_0x326614;
    if ((0 + 1) < r103) goto label_0x32654c;
    goto label_0x326660;

label_0x326624: ;
    r113 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:v8[0]];
    r114 = [(id)r113 objectForKeyedSubscript:@"consumedDiamondCount"];
    if (!r114) goto label_0x326600;
    goto label_0x326614;

label_0x326660: ;
    r115 = [(id)r49 countByEnumeratingWithState:&local_0x210 objects:&local_0x720 count:16];
    if (r115) goto label_0x326548;
    r116 = [(self + 0x17000)[0x9a8] copy];
    r117 = [(id)r116 count];
    if (!r117) goto label_0x32669c;
    *((self + 0x17000) + 0xa28) = 0;

label_0x32669c: ;
    if (!r1) goto label_0x3266d8;
    r118 = [self freshDiscovery];
    if ((r118 & 1)) goto label_0x3266d8;
    *((self + 0x17000) + 0xa28) = (((self + 0x17000)[0x998] == 0) ? @"正在更新当前直播间的红包列表" : (self + 0x17000)[0x998]);
    r119 = [NSMutableArray new];
    r120 = [(self + 0x17000)[0xa00] countByEnumeratingWithState:&local_0x1d0 objects:&local_0x6a0 count:16];
    if (!r120) goto label_0x326760;

label_0x32670c: ;

label_0x326710: ;
    if ((*v8) == (*(self + 0x17000))) goto label_0x326720;
    r121 = DY_SDK_CALL(objc_enumerationMutation, (self + 0x17000)[0xa00]);

label_0x326720: ;
    r122 = [(id)r116 objectForKeyedSubscript:v8[0]];
    if (!r122) goto label_0x326744;
    r123 = [(id)r119 addObject:v8[0]];
    if ((0 + 1) < r120) goto label_0x326710;
    r124 = [(self + 0x17000)[0xa00] countByEnumeratingWithState:&local_0x1d0 objects:&local_0x6a0 count:16];
    if (r124) goto label_0x32670c;
    r125 = [(id)r116 allKeys];
    r126 = [(id)r125 sortedArrayUsingSelector:@selector(compare:)];
    r127 = [(id)r126 countByEnumeratingWithState:&local_0x190 objects:&local_0x620 count:16];
    if (!r127) goto label_0x3267f4;

label_0x3267b0: ;

label_0x3267b4: ;
    if ((*v8) == @selector(cardActionDisabled)) goto label_0x3267c4;
    r128 = DY_SDK_CALL(objc_enumerationMutation, r126);

label_0x3267c4: ;
    r129 = [(id)r119 containsObject:v8[0]];
    if ((r129 & 1)) goto label_0x3267d8;
    r130 = [(id)r119 addObject:v8[0]];
    if ((0 + 1) < r127) goto label_0x3267b4;
    r131 = [(id)r126 countByEnumeratingWithState:&local_0x190 objects:&local_0x620 count:16];
    if (r131) goto label_0x3267b0;
    *((self + 0x17000) + 0x9f8) = r116;
    *((self + 0x17000) + 0xa00) = r119;
    if (!(self + 0x17000)[0xa08]) goto label_0x32683c;
    r132 = [(id)r116 objectForKeyedSubscript:(self + 0x17000)[0xa08]];
    if (r132) goto label_0x32685c;

label_0x32683c: ;
    r133 = [(id)r119 firstObject];
    *((self + 0x17000) + 0xa08) = r133;

label_0x32685c: ;
    r134 = [self nativeEntranceAvailable];
    if (!r134) goto label_0x3268f4;
    r135 = [(id)r119 countByEnumeratingWithState:&local_0x150 objects:&local_0x5a0 count:16];
    if (!r135) goto label_0x3268f0;

label_0x32688c: ;

label_0x326890: ;
    if ((*v8) == (*v8)) goto label_0x3268a0;
    r136 = DY_SDK_CALL(objc_enumerationMutation, r119);

label_0x3268a0: ;
    r137 = [(self + 0x17000)[0xa30] count];
    if (r137 hi 0xff) goto label_0x3268d4;
    r138 = [self currentBox:v8[0]];
    if (!r138) goto label_0x3268d4;
    r139 = [(self + 0x17000)[0xa30] addObject:v8[0]];
    if ((0 + 1) < r135) goto label_0x326890;
    r140 = [(id)r119 countByEnumeratingWithState:&local_0x150 objects:&local_0x5a0 count:16];
    if (r140) goto label_0x32688c;

label_0x3268f4: ;
    if (!readSnapshot) goto label_0x327678;
    if (!r1) goto label_0x326914;
    r141 = [self freshDiscovery];
    if (!r141) goto label_0x327678;

label_0x326914: ;
    r142 = DY_SDK_CALL(CACurrentMediaTime);
    if (!(self + 0x17000)[0x808]) goto label_0x326954;

label_0x326934: ;
    r143 = hook_or_fn_0x32c49c((self + 8), ((self + 0x150) - 0x148));
    if (!r143) goto label_0x326948;
    *(self + 0x150) = 0;

label_0x326948: ;
    if (((self + 0x17000)[0x808] - 1)) goto label_0x326934;

label_0x326954: ;
    r144 = [(id)r119 countByEnumeratingWithState:&local_0x110 objects:&local_0x520 count:16];
    if (!r144) goto label_0x326ff0;
    tmp145 = (((v9 + 0xfff0000000000000) <= 0x3ff) ? (((v8 - 1) >= 4503599627370495) ? ((0 + 1) == r135) : (0 + 1)) : (0 + 1));

label_0x3269f4: ;

label_0x3269fc: ;
    if ((*v8) == (*v10)) goto label_0x326a0c;
    r146 = DY_SDK_CALL(objc_enumerationMutation, r119);

label_0x326a0c: ;
    if (!r1) goto label_0x326a30;
    r147 = [(id)r5 containsObject:v8[0]];
    if (!(r147 & 1)) goto label_0x326d40;
    goto label_0x326a40;

label_0x326a30: ;
    r148 = [(id)r25 containsObject:v8[0]];
    if (!r148) goto label_0x326d40;
    r149 = [self currentBox:v8[0]];
    if (!r149) goto label_0x326d40;
    r150 = [(id)r116 objectForKeyedSubscript:v8[0]];
    r151 = hook_or_fn_0x336af8(r150, @"info", v8[0]);
    if ((r1 & 1)) goto label_0x326aac;
    r152 = hook_or_fn_0x32c4e4(*((self + 0x17000) + 0x9a0), @"calculateRemainTime:", "v", "@");
    if (!r152) goto label_0x326aac;
    r153 = DY_SDK_CALL(NSSelectorFromString, @"calculateRemainTime:", @"calculateRemainTime:", "v", "@");
    r154 = objc_msgSend(*((self + 0x17000) + 0x9a0), r153, r150);

label_0x326aac: ;
    r155 = hook_or_fn_0x32c5fc(r151, @"isGrabed", &local_0xaa0);
    r156 = hook_or_fn_0x32c5fc(r151, @"isTimeOut", &local_0x3d0);
    r157 = hook_or_fn_0x32c5fc(r151, @"isConsumed", &local_0x10f);
    if (!r1) goto label_0x326b08;
    r158 = hook_or_fn_0x33fcb4(r150, @"isConsumed", &local_0x10f);
    goto label_0x326b10;

label_0x326b08: ;
    r159 = hook_or_fn_0x337f60(r150);

label_0x326b10: ;
    r160 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:v8[0]];
    r161 = [(id)r160 length];
    if (!r161) goto label_0x326b70;
    r162 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:v8[0]];
    r163 = [(id)r162 UTF8String];
    r164 = hook_or_fn_0x32bb88(r163, 1, v8[0]);
    r165 = hook_or_fn_0x32bfdc(v0, v1, r164, 1);

label_0x326b70: ;
    r166 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond");
    r167 = hook_or_fn_0x32f644(r165, v1, r166);
    if ((r1 & 1)) goto label_0x326bc8;
    if (r1 != 1) goto label_0x326bb4;
    if (!(r1 & 1)) goto label_0x326bb4;
    if ((r1 & 1)) goto label_0x326bc8;

label_0x326bb4: ;
    if (w8 hi 7) goto label_0x326db4;
    if (w8 == 7) goto label_0x326db4;
    r168 = [v8[0] UTF8String];
    if (!r1) goto label_0x326bec;
    r169 = [self remainingForModel:r150];
    goto label_0x326c0c;

label_0x326bec: ;
    r170 = hook_or_fn_0x32fc20(r150);
    if (!(r155 & 1)) goto label_0x326c0c;
    goto label_0x326c30;

label_0x326c0c: ;
    r171 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:1];

label_0x326c30: ;
    if ((self + 0x17000)[0x8e4] != 1) goto label_0x326c74;
    r172 = hook_or_fn_0x32c678(r168);
    if (!r172) goto label_0x326c74;
    if (!tmp145) goto label_0x326c68;
    if ((self + 0x17000)[0x8f8] != 1) goto label_0x326d4c;
    if (d8 >= (self + 0x17000)[0x8f0]) goto label_0x326d4c;

label_0x326c68: ;
    r173 = hook_or_fn_0x32c44c((self + 8), 6);

label_0x326c74: ;

label_0x326c7c: ;
    if ((0 & 1)) goto label_0x326c84;

label_0x326c84: ;
    if (((-1 >> 31) & 1)) goto label_0x326cec;
    if ((r171 != 0)[0x138]) goto label_0x326cd4;
    if ((r171 != 0)[0x160] != 0.0) goto label_0x326cd4;
    r174 = hook_or_fn_0x191ba4(@"redEnvelope.delay");
    *((r171 != 0) + 0x160) = (d8 + (r171 != 0)[0x160]);

label_0x326cd4: ;
    *((r171 != 0) + 0x14c) = 0;
    if (!(r1 & 1)) goto label_0x326d0c;
    goto label_0x326d28;

label_0x326cec: ;
    *((self + 0x17000) + 0xa28) = @"记录容量已满，停止新尝试";
    goto label_0x326d30;

label_0x326d0c: ;
    r175 = hook_or_fn_0x32c5fc(r151, @"isLucky", &local_0x10e);

label_0x326d28: ;
    *((r171 != 0) + 0x14b) = w8;
    if ((0 + 1) < r144) goto label_0x3269fc;
    goto label_0x326fdc;

label_0x326d4c: ;
    *(self + 0x8f0) = d8;
    *(self + 0x8f8) = 1;

label_0x326d84: ;
    if (self[0x808] == 0) goto label_0x326dc8;
    r176 = hook_or_fn_0x32c49c((self + 8), ((self + 0xc8) - 0xc0));
    if (!r176) goto label_0x326da8;
    r177 = DY_SDK_CALL(strcmp, (self + 0xc8), r168);
    if (!r177) goto label_0x326dc4;

label_0x326da8: ;
    goto label_0x326d84;

label_0x326db4: ;
    goto label_0x326bc8;

label_0x326dc4: ;
    if (!(((0 + 1) >> 31) & 1)) goto label_0x326e30;

label_0x326dc8: ;
    if (self[0x808] == 0x100) goto label_0x326c74;
    *((self + 0x17000) + 0x808) = (self[0x808] + 1);
    r178 = DY_SDK_CALL(bzero, ((self + 0xc8) + 0x178), 376);
    r179 = ___strcpy_chk(((self + 0xc8) + 0x178), (self + 0x17810), 96);
    r180 = ___strcpy_chk((((self + 0xc8) + 0x178) + 0x60), (self + 0x17870), 96);
    r181 = ___strcpy_chk((((self + 0xc8) + 0x178) + 0xc0), r168, 96);

label_0x326e30: ;
    *((self + 8) + 0x148) = 1;
    if (((self + 8)[0x14e] & 1)) goto label_0x326ee4;
    if (v10 != -1) goto label_0x326ee0;
    if (d9 hi d13) goto label_0x326ee0;
    if (0 <= 9218868437227405311) goto label_0x326ebc;
    goto label_0x326ee0;

label_0x326ebc: ;
    if (v8[0x14a] != 1) goto label_0x326ed4;
    if (d0 <= v8[0x158]) goto label_0x326ed8;

label_0x326ed4: ;
    *(v8 + 0x158) = d0;

label_0x326ed8: ;
    *(v8 + 0x14a) = 1;

label_0x326ee0: ;
    *(v8 + 0x149) = w9;

label_0x326ee4: ;
    if (v8[0x124] != 4) goto label_0x326f0c;
    if (v16) goto label_0x326f14;
    if (!0x1000001) goto label_0x326f14;
    goto label_0x326f28;

label_0x326f0c: ;
    goto label_0x326f28;

label_0x326f14: ;

label_0x326f28: ;
    if (v8[0x120] != 5) goto label_0x326f48;
    if (v8[0x138]) goto label_0x326f44;
    if (!v8[0x13c]) goto label_0x326f8c;

label_0x326f44: ;

label_0x326f48: ;
    if (!w15) goto label_0x326f54;
    *(v8 + 0x120) = d10;
    goto label_0x326c7c;

label_0x326f54: ;
    if ((w9 - 3) < 5) goto label_0x326c7c;
    if (!(w9 & 1)) goto label_0x326f70;
    *(v8 + 0x120) = d11;
    goto label_0x326c7c;

label_0x326f70: ;
    if (!v16) goto label_0x326f9c;
    if (v16 == 6) goto label_0x326f9c;
    *(v8 + 0x120) = 5;
    *(v8 + 0x124) = w16;
    goto label_0x326c7c;

label_0x326f8c: ;
    if (!(v11 & 1)) goto label_0x326fb8;

label_0x326f90: ;
    *(v8 + 0x120) = 0;
    goto label_0x326f48;

label_0x326f9c: ;
    if (v16 < 6) goto label_0x326c7c;
    *(v8 + 0x120) = d0;
    goto label_0x326c7c;

label_0x326fb8: ;
    if (w10 != 6) goto label_0x326fc8;
    if (v16) goto label_0x326f44;
    goto label_0x326f90;

label_0x326fc8: ;
    if (w10 != 1) goto label_0x326f48;
    if (v16) goto label_0x326f48;
    goto label_0x326f90;

label_0x326fdc: ;
    r182 = [(id)r119 countByEnumeratingWithState:&local_0x110 objects:&local_0x520 count:16];
    if (r182) goto label_0x3269f4;
    r183 = [(self + 0x17000)[0xa70] modern];
    if (!r183) goto label_0x327040;
    if ((((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x327040;
    r184 = [(self + 0x17000)[0xa70] submittedAt];
    if (d0 > 0.0) goto label_0x327028;
    r185 = [(self + 0x17000)[0xa70] resultOnly];
    if (!r185) goto label_0x327040;

label_0x327028: ;
    *((self + 0x17000)[0x8e0] + 0x148) = 1;

label_0x327040: ;
    if ((((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x3270a4;
    if ((self + 0x17000)[0x148] != 1) goto label_0x327074;
    r186 = hook_or_fn_0x32c49c((self + 8), (self + 0x17000));
    if ((r186 & 1)) goto label_0x3270a4;

label_0x327074: ;
    if (((self + 0x17000)[0x120] - 3) < 5) goto label_0x32708c;
    *((self + 0x17000) + 0x120) = 2.54639e-313;

label_0x32708c: ;
    *((self + 0x17000) + 0x8e0) = -1;
    *((self + 0x17000) + 0x8d8) = ((self + 0x17000)[0x8d8] + 1);

label_0x3270a4: ;
    r187 = hook_or_fn_0x32c070();
    if ((r187 & 1)) goto label_0x3270bc;
    r188 = [(self + 0x17000)[0x9b0] count];
    if (!r188) goto label_0x327678;
    r189 = [(id)r119 countByEnumeratingWithState:&local_0xc0 objects:&local_0x4a0 count:16];
    if (!r189) goto label_0x32766c;

label_0x3270f4: ;
    if ((*v8) == (*(self + 0x17000))) goto label_0x327108;
    r190 = DY_SDK_CALL(objc_enumerationMutation, r119);

label_0x327108: ;
    r191 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:v8[0]];
    if (!r191) goto label_0x3271f4;
    r192 = [(id)r191 objectForKeyedSubscript:@"succeed"];
    r193 = [(id)r192 boolValue];
    r194 = [(id)r191 objectForKeyedSubscript:@"text"];
    r195 = [(id)r191 mutableCopy];
    r196 = [(id)r191 objectForKeyedSubscript:@"succeed"];
    r197 = [(id)r196 boolValue];
    if ((r197 & 1)) goto label_0x3271c4;
    r198 = [(id)r194 length];

label_0x3271c4: ;
    r199 = [(id)r195 setObject:v2 forKeyedSubscript:@"statusText"];
    r200 = [self[0x808] rememberRecord:v8[0] status:((r193 != 0) ? @"won" : @"result") result:r195];

label_0x3271e4: ;

label_0x3271ec: ;
    goto label_0x327300;

label_0x3271f4: ;
    r201 = [((r193 != 0) ? @"won" : @"result")[0x9b8] objectForKeyedSubscript:v8[0]];
    r202 = [(id)r201 integerValue];
    if (r202 == 2) goto label_0x3272b0;
    if (r202 == 3) goto label_0x32726c;
    if (r202 != 4) goto label_0x32731c;
    r203 = [NSDictionary dictionaryWithObjects:&local_0x498 forKeys:&local_0x490 count:1];
    goto label_0x3272f0;

label_0x32726c: ;
    r204 = [NSDictionary dictionaryWithObjects:&local_0x478 forKeys:&local_0x470 count:1];
    goto label_0x3272f0;

label_0x3272b0: ;
    r205 = [NSDictionary dictionaryWithObjects:&local_0x488 forKeys:&local_0x480 count:1];

label_0x3272f0: ;
    r206 = [(id)v0 rememberRecord:v2 status:v3 result:r205];
    if ((0 + 1) < r189) goto label_0x3270f8;
    goto label_0x327658;

label_0x32731c: ;

label_0x327328: ;
    if (0 >= (self + 0x17000)[0x808]) goto label_0x327384;
    r207 = [v8[0] UTF8String];
    r208 = DY_SDK_CALL(strcmp, (self[0x808] + 0xc8), r207);
    if (r208) goto label_0x327378;
    r209 = [(self + 0x17000)[0xa18] UTF8String];
    r210 = DY_SDK_CALL(strcmp, ((self[0x808] + 0xc8) - 0xc0), r209);
    if (r210) goto label_0x327378;
    r211 = [(self + 0x17000)[0xa10] UTF8String];
    r212 = DY_SDK_CALL(strcmp, ((self[0x808] + 0xc8) - 0x60), r211);
    if (!r212) goto label_0x327388;

label_0x327378: ;
    goto label_0x327328;

label_0x327384: ;
    r213 = [(id)r116 objectForKeyedSubscript:v8[0]];
    if (!(r1 & 1)) goto label_0x3273b0;
    r214 = hook_or_fn_0x33fcb4(r213, v8[0]);
    goto label_0x3273b8;

label_0x3273b0: ;
    r215 = hook_or_fn_0x337f60(r213);

label_0x3273b8: ;
    r216 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:v8[0]];
    r217 = [(id)r216 length];
    if (!r217) goto label_0x32741c;
    r218 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:v8[0]];
    r219 = [(id)r218 UTF8String];
    r220 = hook_or_fn_0x32bb88(r219, 1, v8[0]);
    r221 = hook_or_fn_0x32bfdc(v0, v1, r220, 1);

label_0x32741c: ;
    r222 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond");
    r223 = hook_or_fn_0x32f644(r221, v1, r222);
    if (v8 != 0x400000000) goto label_0x3274d0;
    r224 = hook_or_fn_0x32b9dc(0, v1, r222);
    r225 = [NSNumber numberWithUnsignedInt:0];
    r226 = [NSDictionary dictionaryWithObjects:&local_0x460 forKeys:&local_0x450 count:2];
    r227 = [self rememberRecord:v8[0] status:@"condition" result:r226];
    goto label_0x3271e4;

label_0x3274d0: ;
    if (!r225) goto label_0x327304;
    if (r225[0x13c]) goto label_0x3274ec;
    if ((r225[0x120] - 3) hi 1) goto label_0x327544;

label_0x3274ec: ;
    r228 = [NSDictionary dictionaryWithObjects:&local_0x448 forKeys:&local_0x440 count:1];

label_0x327538: ;
    r229 = [(id)v0 rememberRecord:v2 status:v3 result:r228];
    goto label_0x327300;

label_0x327544: ;
    if (w8 hi 4) goto label_0x327604;
    if (!r225[0x124]) goto label_0x327604;
    r230 = [(self + 0x17000)[0x9c8] objectForKeyedSubscript:v8[0]];
    if (r230) goto label_0x327594;
    r231 = hook_or_fn_0x32b9dc(r225[0x124], v8[0]);

label_0x327594: ;
    r232 = [NSNumber numberWithUnsignedInt:r225[0x124]];
    r233 = [NSDictionary dictionaryWithObjects:&local_0x430 forKeys:&local_0x420 count:2];
    r234 = [self rememberRecord:v8[0] status:@"skipped" result:r233];
    if (r230) goto label_0x327300;
    goto label_0x3271ec;

label_0x327604: ;
    r235 = [NSDictionary dictionaryWithObjects:&local_0x418 forKeys:&local_0x410 count:1];
    goto label_0x327538;

label_0x327658: ;
    r236 = [(id)r119 countByEnumeratingWithState:&local_0xc0 objects:&local_0x4a0 count:16];
    if (r236) goto label_0x3270f4;
    if ((*stack_chk_guard) != v8) goto label_0x3276b4;
    return;

label_0x3276b4: ;

label_0x325cec: ;
label_0x325d0c: ;
label_0x325d18: ;
label_0x325d54: ;
label_0x325e08: ;
label_0x325e10: ;
label_0x325e9c: ;
label_0x325ebc: ;
label_0x325f08: ;
label_0x325f98: ;
label_0x325f9c: ;
label_0x326030: ;
label_0x32603c: ;
label_0x32612c: ;
label_0x326270: ;
label_0x326274: ;
label_0x326294: ;
label_0x32630c: ;
label_0x32632c: ;
label_0x326348: ;
label_0x32643c: ;
label_0x3264f4: ;
label_0x326518: ;
label_0x32651c: ;
label_0x326610: ;
label_0x326614: ;
label_0x326674: ;
label_0x3266d8: ;
label_0x326744: ;
label_0x326760: ;
label_0x3267d8: ;
label_0x3267f4: ;
label_0x3268d4: ;
label_0x3268f0: ;
label_0x326a40: ;
label_0x326bc8: ;
label_0x326d30: ;
label_0x326d40: ;
label_0x326ff0: ;
label_0x3270bc: ;
label_0x3270f8: ;
label_0x327300: ;
label_0x327304: ;
label_0x327388: ;
label_0x32766c: ;
label_0x327678: ;
    return;
}

// [0x3276b8..0x3278fc]
- (BOOL)nativeReady:(id)nativeReady {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0xc, local_0xd, local_0xe, local_0xf;
    DYVal v1, v9, w9;
    r1 = [self[0x17a70] box];
    r2 = [self boxAvailable:r1];
    if (!(r2 & 1)) goto label_0x3276fc;
    goto label_0x32770c;

label_0x3276fc: ;
    r3 = [self leaseBoxAvailable:self[0x17a70]];
    r4 = [self actionGate];
    if (!r4) goto label_0x327720;
    goto label_0x3277b8;

label_0x327720: ;
    r5 = [self[0x17a70] box];
    r6 = [self authorizedBox:r5];
    if (((nativeReady == 0) ? 0 : r6) != 1) goto label_0x3277b0;
    r7 = hook_or_fn_0x336be0(nativeReady, r5);
    r8 = [self[0x17a70] box];
    r9 = [(id)r7 isEqual:r8];
    if (!r9) goto label_0x3277a8;
    r10 = hook_or_fn_0x337f60(nativeReady, r8);
    r11 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", r8);
    r12 = hook_or_fn_0x32f644(r10, v1, r11);
    if (((nativeReady == 0) ? 0 : r6) hi 7) goto label_0x3277d4;
    if (((nativeReady == 0) ? 0 : r6) == 7) goto label_0x3277d4;

label_0x3277b0: ;
    return 0;
    r13 = hook_or_fn_0x336af8(*((self + 0x17000) + 0x920), @"store");
    r14 = hook_or_fn_0x32c4e4(r13, @"calculateRemainTime:", "v", "@");
    if (!r14) goto label_0x3277b0;
    r15 = DY_SDK_CALL(NSSelectorFromString, @"calculateRemainTime:", @"calculateRemainTime:", "v", "@");
    r16 = objc_msgSend(r13, r15, nativeReady);
    r17 = hook_or_fn_0x32fc20(nativeReady, r15, nativeReady, "@");
    r18 = hook_or_fn_0x336af8(nativeReady, @"info", nativeReady, "@");
    r19 = hook_or_fn_0x32c5fc(r18, @"isGrabed", &local_0xf, "@");
    r20 = hook_or_fn_0x32c5fc(r18, @"isTimeOut", &local_0xe, "@");
    r21 = hook_or_fn_0x32c5fc(r18, @"isConsumed", &local_0xd, "@");
    r22 = hook_or_fn_0x32c5fc(r18, @"isLucky", &local_0xc, "@");
    if (w9 != 1) goto label_0x3278f4;
    if (!(v9 & 1)) goto label_0x3278f4;
    if (!(v9 & 1)) goto label_0x3278f4;
    if (!(v9 & 1)) goto label_0x3278f4;
    if ((r19 & 1)) goto label_0x3278f4;
    if ((r20 & 1)) goto label_0x3278f4;
    if ((r21 & 1)) goto label_0x3278f4;
    if ((((self + 0x17000) > 9218868437227405311) & 1)) goto label_0x3278f4;
    goto label_0x3277b4;

label_0x32770c: ;
label_0x3277a8: ;
label_0x3277b4: ;
label_0x3277b8: ;
label_0x3277d4: ;
label_0x3278f4: ;
    return (BOOL)DYVal();
}

// [0x3278fc..0x327cf8]
- (BOOL)noOtherPanel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x118, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    if (((self + 0x17000)[0x912] & 1)) goto label_0x327970;
    r1 = DY_SDK_CALL(CACurrentMediaTime, self, v30);
    if (d0 > (self + 0x17000)[0xab8]) goto label_0x327970;
    if (((self + 0x17000)[0x911] & 1)) goto label_0x327970;
    r2 = [self officialVisible];
    if ((r2 & 1)) goto label_0x327970;
    r3 = hook_or_fn_0x32c978((self + 0x17000)[0xac0], v30);
    r4 = [(id)r3 window];
    if (!r4) goto label_0x32798c;

label_0x327970: ;
    if ((*stack_chk_guard) != v8) goto label_0x327cf4;
    return 0;
    r5 = [self modernSource];
    if (!r5) goto label_0x3279b8;
    r6 = hook_or_fn_0x2e3568(*(self + 0x17918));
    if (!(r6 & 1)) goto label_0x327a04;
    goto label_0x327ce8;
    r7 = hook_or_fn_0x32c5fc(*((self + 0x17000) + 0x920), @"envelopeShowing", (v29 - 0xf8));
    if ((r7 & 1)) goto label_0x327974;
    if (!(*(self + 0x17918) & 1)) goto label_0x327974;
    r8 = hook_or_fn_0x2e3568(*((self + 0x17000) + 0x918), @"envelopeShowing", (v29 - 0xf8));
    goto label_0x327cec;

label_0x327a04: ;
    r9 = [0[0xa78] controller];
    if (!DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController")) goto label_0x327aa0;
    r10 = [(id)*(self + *((self + 0x17000) + 0x918)) viewIfLoaded];
    r11 = [(id)r10 window];
    if (!r11) goto label_0x327aa8;
    r12 = [(id)r11 windowScene];
    r13 = [(id)r12 windows];
    if (!r13) goto label_0x327ab0;
    goto label_0x327acc;

label_0x327aa0: ;
    goto label_0x327cd8;
    goto label_0x327c68;

label_0x327ab0: ;
    r14 = [NSArray arrayWithObjects:(v29 - 0x78) count:1];
    r15 = [(id)r14 count];
    if (r15 ls 24) goto label_0x327ae8;
    goto label_0x327c64;

label_0x327ae8: ;
    r16 = [NSMutableArray new];
    r17 = [(id)r14 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf8) count:16];
    if (!r17) goto label_0x327c50;

label_0x327b24: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x327b38;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x327b38: ;
    r19 = [v8[0] isHidden];
    if ((r19 & 1)) goto label_0x327c38;
    r20 = [v8[0] alpha];
    if (d0 > d8) goto label_0x327c38;
    r21 = hook_or_fn_0x32fae0(v8[0]);
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x90 objects:&local_0x118 count:16];
    if (!r22) goto label_0x327c2c;

label_0x327b88: ;

label_0x327b8c: ;
    if ((*v8) == (*v8)) goto label_0x327b9c;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x327b9c: ;
    r24 = [v8[0] viewIfLoaded];
    r25 = [(id)r24 window];
    if (r25 != v8[0]) goto label_0x327c0c;
    r26 = [v8[0] view];
    r27 = hook_or_fn_0x32dfe8(r26, v8[0]);
    if (!r27) goto label_0x327c08;
    r28 = [(id)r16 containsObject:v8[0]];
    if ((r28 & 1)) goto label_0x327c14;
    r29 = [(id)r16 addObject:v8[0]];
    goto label_0x327c14;
    if ((0 + 1) < r22) goto label_0x327b8c;
    r30 = [(id)r21 countByEnumeratingWithState:&local_0x90 objects:&local_0x118 count:16];
    if (r30) goto label_0x327b88;
    if ((r26 + 1) < r24) goto label_0x327b2c;
    r31 = [(id)r21 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf8) count:16];
    if (r31) goto label_0x327b24;
    r32 = [(id)r16 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf8) count:16];
    if (!r32) goto label_0x327cc8;

label_0x327c84: ;
    if ((*v8) == (*v8)) goto label_0x327c94;
    r33 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x327c94: ;
    if (v8[0] == r28) goto label_0x327cac;
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r25);
    if ((r34 & 1)) goto label_0x327cd0;
    if ((0 + 1) < r32) goto label_0x327c88;
    r35 = [(id)r16 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf8) count:16];
    if (r35) goto label_0x327c84;

label_0x327cc8: ;
    goto label_0x327cd4;

label_0x327cd0: ;

label_0x327ce8: ;

label_0x327cec: ;
    goto label_0x327974;

label_0x327cf4: ;

label_0x327974: ;
label_0x32798c: ;
label_0x3279b8: ;
label_0x327aa8: ;
label_0x327acc: ;
label_0x327b2c: ;
label_0x327c08: ;
label_0x327c0c: ;
label_0x327c14: ;
label_0x327c2c: ;
label_0x327c38: ;
label_0x327c50: ;
label_0x327c64: ;
label_0x327c68: ;
label_0x327c88: ;
label_0x327cac: ;
label_0x327cd4: ;
label_0x327cd8: ;
    return (BOOL)DYVal();
}

// [0x327cf8..0x328284]
- (void)finish:(int)finish retry:(BOOL)retry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, tmp23;
    DYVal local_0x38, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    if (finish != 14) goto label_0x327d60;
    if (!(self + 0x17000)[0xa70]) goto label_0x327d60;
    if ((((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x327d60;
    if ((self + 0x17000)[0x808] ls (self + 0x17000)[0x8e0]) goto label_0x327d60;
    if ((self + 0x17000)[0x8e0][0x13c]) goto label_0x327d5c;
    if ((self + 0x17000)[0x8e0][0x138] hi 1) goto label_0x327d5c;
    r1 = [self baseGate];
    if (!r1) goto label_0x32822c;

label_0x327d5c: ;

label_0x327d60: ;
    r2 = [(self + 0x17000)[0xa70] setExitReason:finish];
    r3 = [(self + 0x17000)[0xa70] box];
    if (!(self + 0x17000)[0xa70]) goto label_0x327dcc;
    if ((((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x327dcc;
    if ((self + 0x17000)[0x808] ls (self + 0x17000)[0x8e0]) goto label_0x327de0;
    goto label_0x327de8;

label_0x327dcc: ;
    goto label_0x327de8;

label_0x327de0: ;
    r4 = [(id)r3 length];
    if (!finish) goto label_0x327f40;
    if (!r4) goto label_0x327f40;
    if ((0 & 1)) goto label_0x327f40;
    if ((finish - 2) hi 6) goto label_0x327e2c;
    if (!(79 & 1)) goto label_0x327e2c;
    goto label_0x327e48;

label_0x327e2c: ;

label_0x327e48: ;
    r5 = [(self + 0x17000)[0xa70] failureDetail];
    if (r5) goto label_0x327e80;
    r6 = hook_or_fn_0x32b9dc(finish);

label_0x327e80: ;
    r7 = [NSNumber numberWithUnsignedInt:finish];
    r8 = [NSDictionary dictionaryWithObjects:(v29 - 0x70) forKeys:(v29 - 0x80) count:2];
    r9 = [self rememberRecord:r3 status:((0 != 0) ? @"waiting" : @"skipped") result:r8];
    if (!(r5 == 0)) goto label_0x327ee4;
    r10 = [(self + 0x17000)[0xa70] failureDetail];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x327f40;
    r12 = [(self + 0x17000)[0xa70] failureDetail];
    r13 = [(self + 0x17000)[0x9c8] setObject:r12 forKeyedSubscript:r3];

label_0x327f40: ;
    if (finish != 18) goto label_0x328124;
    if (!0) goto label_0x327f94;
    r14 = [NSDictionary dictionaryWithObjects:(v29 - 0x88) forKeys:&local_0x90 count:1];
    r15 = [self rememberRecord:r3 status:@"submitted" result:r14];

label_0x327f94: ;
    r16 = [NSString stringWithFormat:@"pageError/%@/%@"];
    r17 = hook_or_fn_0x190cc4(@"redEnvelope.notifyResult", @"pageError/%@/%@");
    if (!r17) goto label_0x328120;
    r18 = [(self + 0x17000)[0xa48] containsObject:r16];
    if ((r18 & 1)) goto label_0x328120;
    r19 = [(self + 0x17000)[0xa48] count];
    if (r19 hi 0x3ff) goto label_0x328120;
    r20 = [(self + 0x17000)[0xa48] addObject:r16];
    r21 = [(self + 0x17000)[0xa10] copy];
    r22 = [(self + 0x17000)[0xa18] copy];
    *&local_0x38 = /* weak */ self;
    tmp23 = (((finish == 14) != 0) ? ((0 != 0) ? @"红包暂未就绪，稍后自动重试" : @"当前红包未能自动参与，后续红包仍会继续检查") : @"红包页面暂时不可用，本次处理已停止");
    r24 = [NSString stringWithFormat:@"%lu/%@"];
    r25 = [(id)*((self + 0x17000) + 0x918) viewIfLoaded];
    r26 = [(id)r25 window];
    r27 = hook_or_fn_0x1928c0(@"redEnvelope", tmp23, 0, r26);

label_0x328124: ;
    if (!(self + 0x17000)[0xa70]) goto label_0x328138;
    r28 = [(self + 0x17000)[0xa70] token];
    goto label_0x328140;

label_0x328138: ;

label_0x328140: ;
    r29 = DY_SDK_CALL(CACurrentMediaTime);
    r30 = hook_or_fn_0x32fa00((self + 8), &local_0x38, finish, 0);
    r31 = [(self + 0x17000)[0xa70] modern];
    if (!r31) goto label_0x32819c;
    r32 = [(self + 0x17000)[0xa70] quiet];
    if (r32 != (self + 0x17000)[0xa78]) goto label_0x328198;
    r33 = [self roomQuietReady];
    if (!r33) goto label_0x328198;
    if (finish != 18) goto label_0x3281c4;
    r34 = [self closeOwnedPanel];

label_0x3281a0: ;
    r35 = [(self + 0x17000)[0xa70] setCancelled:1];
    r36 = [self notifyProgress];
    if ((*stack_chk_guard) != v8) goto label_0x328260;
    return;
    if ((0 & 1)) goto label_0x32819c;
    r37 = [(self + 0x17000)[0xa70] webPage];
    r38 = hook_or_fn_0x342848(r37, 1);
    r39 = [(*((self + 0x17000) + 0xa70)) setWebPage:0];
    r40 = [(*((self + 0x17000) + 0xa70)) setQuiet:0];
    r41 = [(*((self + 0x17000) + 0xa70)) setContainer:0];
    *((self + 0x17000) + 0xac0) = 0;
    r42 = DY_SDK_CALL(CACurrentMediaTime, (self + 0x17000)[0xac0], 0);
    *((self + 0x17000) + 0xab0) = d0;
    goto label_0x3281a0;

label_0x32822c: ;
    r43 = [(self + 0x17000)[0xa70] box];
    r44 = [self currentBox:r43];
    if (!r44) goto label_0x328254;
    r45 = [self nativeEntranceAvailable];
    goto label_0x328258;

label_0x328254: ;
    goto label_0x327d60;

label_0x328260: ;
    goto label_0x328274;
    goto label_0x328280;
    r46 = __Unwind_Resume(&local_0x38);

label_0x327de8: ;
label_0x327ee4: ;
label_0x328120: ;
label_0x328198: ;
label_0x32819c: ;
label_0x3281c4: ;
label_0x328258: ;
label_0x328274: ;
label_0x328280: ;
    return;
}

// [0x328284..0x328c90]
- (void)drive {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115;
    DYVal local_0x10, local_0x48, local_0x78, local_0x80, local_0x98;
    DYVal v0, v27, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self actionGate];
    if (!r1) goto label_0x3282bc;
    [self cancel:r1];
    return;
    r2 = [self modernSource];
    if (!(r2 & 1)) goto label_0x3282dc;

label_0x3282c4: ;
    [self driveModern];
    return;

label_0x3282dc: ;
    r3 = [(self + 0x17000)[0xa70] modern];
    if (!r3) goto label_0x328300;
    r4 = [(self + 0x17000)[0xa70] cancelled];
    if ((r4 & 1)) goto label_0x328300;
    if (!(((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x3282c4;

label_0x328300: ;
    if (!(self + 0x17000)[0xa28]) goto label_0x328320;
    r5 = [self cancel:6];
    *((self + 0x17000) + 0xa20) = (self + 0x17000)[0xa28];
    goto label_0x3285e8;

label_0x328320: ;
    if (!(self + 0x17000)[0xa70]) goto label_0x328348;
    r6 = [(self + 0x17000)[0xa28] matches:(self + 0x17000)[0xa70]];
    if ((r6 & 1)) goto label_0x328348;
    r7 = [(self + 0x17000)[0xa28] closeOwnedPanel];
    r8 = [(self + 0x17000)[0xa70] setCancelled:1];
    r9 = DY_SDK_CALL(CACurrentMediaTime, r8, 1);
    r10 = hook_or_fn_0x32c8bc(((self + 0x17000)[0xa28] + 8), 1);

label_0x328348: ;
    if ((((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x328378;
    r11 = [(self + 0x17000)[0xa28] matches:(self + 0x17000)[0xa70]];
    if (!r11) goto label_0x328378;
    if (!(self + 0x17000)[0xa70]) goto label_0x3285fc;
    r12 = [(self + 0x17000)[0xa70] token];
    goto label_0x328600;
    r13 = [(self + 0x17000)[0xa28] noOtherPanel];
    if (!(r13 & 1)) goto label_0x3285c8;
    r14 = DY_SDK_CALL(CACurrentMediaTime, r13, (self + 0x17000)[0xa70]);
    r15 = [(self + 0x17000)[0xa28] nextActionIndex:(self + 0x17000)[0xa70]];
    if (((r15 >> 31) & 1)) goto label_0x328a08;
    if (!g_data_0x88ebc0) goto label_0x3285d8;
    if (!g_data_0x88ebc8) goto label_0x3285d8;
    r16 = hook_or_fn_0x32c4e4(*((self + 0x17000)[0xa28] + 0x17920), @"showRedEnvelopeViewWith:", "v", "@");
    if (!(r16 & 1)) goto label_0x3285d8;
    r17 = [NSString stringWithUTF8String:(v27 + 0xc0)];
    r18 = [DY778RELease new];
    r19 = [(id)r18 setAccount:(self + 0x17000)[0xa18]];
    r20 = [(id)r18 setRoom:(self + 0x17000)[0xa10]];
    r21 = [(id)r18 setBox:r17];
    r22 = [(id)r18 setFragment:*((self + 0x17000)[0xa28] + 0x17920)];
    *((self + 0x17000) + 0xa70) = r18;
    r23 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:r17];
    r24 = [(self + 0x17000)[0xa28] nativeReady:r23];
    if (!(r24 & 1)) goto label_0x328750;
    r25 = [(self + 0x17000)[0xa28] actionGate];
    if (r25) goto label_0x328a00;
    r26 = [(self + 0x17000)[0xa28] noOtherPanel];
    if (!r26) goto label_0x328a00;
    r27 = DY_SDK_CALL(CACurrentMediaTime, r26, @"showRedEnvelopeViewWith:", r23, "@");
    r28 = hook_or_fn_0x32dcdc(((self + 0x17000)[0xa28] + 8), r15, (v29 - 0x80), "@");
    if (!r28) goto label_0x328a00;
    r29 = [(id)r18 setToken:&local_0x80];
    r30 = DY_SDK_CALL(objc_setAssociatedObject, *((self + 0x17000)[0xa28] + 0x17920), 0x88be98, r18, 1);
    *&local_0x80 = /* weak */ (self + 0x17000)[0xa28];
    *&local_0x78 = /* weak */ r18;
    r31 = [DY778REQuietSession beginWithHost:*(((self + 0x17000)[0xa28] + 0x17000) + 0x918) room:(self + 0x17000)[0xa10] valid:&local_0x48];
    r32 = [(id)r18 setQuiet:r31];
    r33 = [(id)r18 quiet];
    if (!r33) goto label_0x328ac4;
    *((self + 0x17000) + 0x910) = 1;
    r34 = [(self + 0x17000)[0xa28] actionGate];
    if (r34) goto label_0x328aa4;
    r35 = [(self + 0x17000)[0xa28] matches:r18];
    if (!r35) goto label_0x328aa4;
    r36 = [(id)r18 quiet];
    r37 = [(id)r36 perform:&local_0x10];
    goto label_0x328abc;

label_0x3285c8: ;
    goto label_0x3285e4;

label_0x3285d8: ;

label_0x3285e4: ;
    *((self + 0x17000) + 0xa20) = v8;

label_0x3285e8: ;
    return;

label_0x3285fc: ;

label_0x328600: ;
    if ((v27[0x120] - 3) hi 4) goto label_0x328624;
    r38 = [(self + 0x17000)[0xa70] submittedAt];
    if (d0 == 0.0) goto label_0x3286ec;

label_0x328624: ;
    r39 = DY_SDK_CALL(CACurrentMediaTime);
    r40 = [(self + 0x17000)[0xa28] panelFor:(self + 0x17000)[0xa70]];
    if (!r40) goto label_0x328658;
    *((self + 0x17000) + 0xac0) = r40;

label_0x328658: ;
    r41 = hook_or_fn_0x32c978();
    if (d8 > 8) goto label_0x3286d4;
    if (d8 > 0.0) goto label_0x3286d4;
    if (!r40) goto label_0x328a00;
    r42 = [(self + 0x17000)[0xa70] quiet];
    r43 = [(id)r42 controller];
    r44 = hook_or_fn_0x336ba8(r43, @"isContainerLoadFailed");
    r45 = [(id)r44 boolValue];
    if (!r45) goto label_0x3286fc;
    goto label_0x3286e4;

label_0x3286d4: ;
    r46 = [(self + 0x17000)[0xa28] finish:((r40 == 0) ? 14 : (14 + 1)) retry:0];
    goto label_0x328a00;

label_0x3286ec: ;
    r47 = [(self + 0x17000)[0xa28] finish:v27[0x124] retry:0];
    goto label_0x328a08;

label_0x3286fc: ;
    r48 = hook_or_fn_0x341838(r41);
    if (!r48) goto label_0x32877c;
    r49 = [(self + 0x17000)[0xa28] readPageForLease:(self + 0x17000)[0xa70] view:r41 knownIDs:(self + 0x17000)[0x9e8]];
    r50 = [(id)r49 state];
    if (r50 != 5) goto label_0x328790;
    goto label_0x328808;

label_0x328750: ;
    r51 = DY_SDK_CALL(CACurrentMediaTime);
    *(v27 + 0x160) = (d0 + 1);
    *((self + 0x17000) + 0xa20) = @"等待领取时间和状态更新";
    goto label_0x3289fc;

label_0x32877c: ;
    if (!(self + 0x17000)[0xa70]) goto label_0x328818;
    r52 = [(self + 0x17000)[0xa70] token];
    goto label_0x328820;

label_0x328790: ;
    r53 = [(self + 0x17000)[0xa70] submittedAt];
    if (d0 == 0.0) goto label_0x328a10;
    r54 = [(self + 0x17000)[0xa28] recordPage:r49 lease:(self + 0x17000)[0xa70]];
    r55 = DY_SDK_CALL(CACurrentMediaTime, r54, r49, (self + 0x17000)[0xa70]);
    r56 = [(self + 0x17000)[0xa70] submittedAt];
    if ((d8 - d0) >= 2.5) goto label_0x328804;
    r57 = [(id)r49 state];
    r58 = [(id)r49 scan];
    r59 = [(id)r58 targets];
    r60 = [(id)r59 count];
    if (r60) goto label_0x32880c;
    if ((r57 - 1) hi 3) goto label_0x32880c;
    r61 = [(self + 0x17000)[0xa28] finish:0 retry:0];
    goto label_0x3289fc;

label_0x328818: ;
    r62 = hook_or_fn_0x32cb5c(r57, (v29 - 0x80));
    r63 = hook_or_fn_0x32cba0(r41, (v29 - 0x80));
    r64 = [(id)r63 conditionText];
    r65 = [(id)r64 length];
    if (!r65) goto label_0x32888c;
    r66 = [(id)r63 conditionText];
    r67 = [(self + 0x17000)[0xa70] box];
    r68 = [(self + 0x17000)[0x9c0] setObject:r66 forKeyedSubscript:r67];

label_0x32888c: ;
    r69 = [(id)r63 failed];
    if (!r69) goto label_0x3288a8;
    r70 = [(self + 0x17000)[0xa28] finish:18 retry:0];
    goto label_0x3289f8;

label_0x3288a8: ;
    r71 = [(id)r63 complete];
    if (!r71) goto label_0x3289f8;
    r72 = hook_or_fn_0x32cad0(r71, r63);
    if (r63) goto label_0x328a9c;
    r73 = [(id)r63 targets];
    r74 = [(id)r73 count];
    if (r74 != 1) goto label_0x3289f8;
    *(v29 - 0x80) = /* weak */ (self + 0x17000)[0xa28];
    *((self + 0x17000) + 0x90c) = 1;
    r75 = [(id)r63 targets];
    r76 = [(id)r75 firstObject];
    r77 = [(self + 0x17000)[0xa70] quiet];
    r78 = hook_or_fn_0x32d650(r76, r41, r77, &local_0x98);
    *((self + 0x17000) + 0x90c) = 0;
    if (!r78) goto label_0x3289ec;
    *(r60 + 0x14f) = 1;
    *((self + 0x17000) + 0xa20) = @"已抢 · 等待开奖";
    r79 = [(self + 0x17000)[0xa28] notifySubmitted:(self + 0x17000)[0xa70]];

label_0x3289f8: ;

label_0x3289fc: ;

label_0x328a08: ;
    return;

label_0x328a10: ;
    r80 = [(id)r78 identified];
    if (!r80) goto label_0x32880c;
    r81 = [(id)r78 visible];
    if (!r81) goto label_0x32880c;
    r82 = [(id)r78 scan];
    r83 = [(id)r82 complete];
    if (!r83) goto label_0x32880c;
    r84 = [(self + 0x17000)[0xa28] recordPage:r78 lease:(self + 0x17000)[0xa70]];
    r85 = [(id)r78 scan];
    r86 = hook_or_fn_0x32cad0(r85, r85, (self + 0x17000)[0xa70]);
    if (r82 hi 7) goto label_0x328ae4;
    if (r82 == 7) goto label_0x328ae4;
    goto label_0x328808;

label_0x328a9c: ;
    goto label_0x3288a0;
    r87 = [(self + 0x17000)[0xa28] actionGate];
    r88 = [(self + 0x17000)[0xa28] cancel:((r87 == 0) ? 12 : r87)];

label_0x328abc: ;
    *((self + 0x17000) + 0x910) = 0;
    goto label_0x328ad0;

label_0x328ac4: ;
    r89 = [(self + 0x17000)[0xa28] finish:14 retry:0];
    goto label_0x328a00;

label_0x328ae4: ;
    if (r82) goto label_0x32880c;
    r90 = [(id)r78 scan];
    r91 = [(id)r90 targets];
    r92 = [(id)r91 count];
    if (r92 != 1) goto label_0x328bb0;
    r93 = [(id)r78 webPage];
    if (!r93) goto label_0x32880c;
    r94 = [(self + 0x17000)[0xa70] candidateFingerprint];
    r95 = [(id)r78 webPage];
    r96 = [(id)r95 fingerprint];
    r97 = [(id)r94 isEqual:r96];
    if (!(r97 & 1)) goto label_0x328bbc;
    r98 = DY_SDK_CALL(CACurrentMediaTime, r94, r96);
    r99 = [(self + 0x17000)[0xa70] candidateAt];
    if ((d8 - d0) > 0.4) goto label_0x32880c;
    if (!(self + 0x17000)[0xa70]) goto label_0x328bfc;
    r100 = [(self + 0x17000)[0xa70] token];
    goto label_0x328c04;
    goto label_0x32880c;

label_0x328bbc: ;
    r101 = [(id)r78 webPage];
    r102 = [(id)r101 fingerprint];
    r103 = [(self + 0x17000)[0xa70] setCandidateFingerprint:r102];
    r104 = DY_SDK_CALL(CACurrentMediaTime, r101, r102);
    r105 = [(self + 0x17000)[0xa70] setCandidateAt:r102];
    goto label_0x32880c;

label_0x328bfc: ;
    r106 = hook_or_fn_0x32cb5c(r102, (v29 - 0x80));
    r107 = [(id)r101 claimWebPage:r78 lease:(self + 0x17000)[0xa70]];
    goto label_0x32880c;
    goto label_0x328c4c;
    goto label_0x328c30;
    r108 = DY_SDK_CALL(objc_begin_catch, (&local_0x98 + 0x40), (v29 - 0x80), r78, (self + 0x17000)[0xa70]);
    *(r97 + 0x90c) = 0;
    r109 = DY_SDK_CALL(objc_exception_rethrow, r108, (v29 - 0x80), r78, (self + 0x17000)[0xa70]);
    goto label_0x328c68;
    goto label_0x328c54;
    r110 = DY_SDK_CALL(objc_end_catch, r109, (v29 - 0x80), r78, (self + 0x17000)[0xa70]);

label_0x328c4c: ;
    goto label_0x328c84;

label_0x328c54: ;
    goto label_0x328c74;
    r111 = DY_SDK_CALL(objc_begin_catch);
    *(r97 + 0x910) = 0;
    r112 = DY_SDK_CALL(objc_exception_rethrow, r111);

label_0x328c68: ;
    r113 = DY_SDK_CALL(objc_end_catch);

label_0x328c84: ;
    r114 = __Unwind_Resume(v0);
    r115 = DY_SDK_CALL(objc_terminate, r114);

label_0x3282bc: ;
label_0x328378: ;
label_0x3286e4: ;
label_0x328804: ;
label_0x328808: ;
label_0x32880c: ;
label_0x328820: ;
label_0x3288a0: ;
label_0x3289ec: ;
label_0x328a00: ;
label_0x328aa4: ;
label_0x328ad0: ;
label_0x328bb0: ;
label_0x328c04: ;
label_0x328c30: ;
label_0x328c74: ;
    return;
}

// [0x328c90..0x328d98]
- (void)manualOpen:(id)manualOpen {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (((self + 0x17000)[0x910] & 1)) goto label_0x328d8c;
    if (manualOpen != *((self + 0x17000) + 0x920)) goto label_0x328d8c;
    r1 = [self closeRoomQuiet];
    *((self + 0x17000) + 0xa98) = 0;
    r2 = DY_SDK_CALL(CACurrentMediaTime, (self + 0x17000)[0xa98], manualOpen);
    *((self + 0x17000) + 0xaa8) = manualOpen;
    *((self + 0x17000) + 0xab8) = (manualOpen + 8);
    r3 = [self closeOwnedPanel];
    r4 = DY_SDK_CALL(CACurrentMediaTime, r3, manualOpen);
    r5 = hook_or_fn_0x32c828((self + 8), manualOpen);
    r6 = hook_or_fn_0x33c088(r5, manualOpen);
    r7 = [(self + 0x17000)[0xa70] modern];
    if (!r7) goto label_0x328d28;
    r8 = [(self + 0x17000)[0xa70] cancelled];
    if ((r8 & 1)) goto label_0x328d28;
    r9 = [(self + 0x17000)[0xa70] manager];
    r10 = [self modernOpenedManually:r9];

label_0x328d28: ;
    r11 = DY_SDK_CALL(objc_getAssociatedObject, manualOpen, 0x88be98);
    r12 = DY_SDK_CALL(objc_setAssociatedObject, manualOpen, 0x88be98, 0, 1);
    if (!r11) goto label_0x328d88;
    if (r11 != (self + 0x17000)[0xa70]) goto label_0x328d88;
    *((self + 0x17000) + 0xac0) = 0;
    r13 = hook_or_fn_0x32c44c((self + 8), 14, 0, 1);
    r14 = [(id)r11 setCancelled:1];
    *((self + 0x17000) + 0xa70) = 0;

label_0x328d8c: ;
    return;

label_0x328d88: ;
    return;
}

// [0x328d98..0x328ecc]
- (BOOL)allowLynx:(id)allowLynx {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, allowLynx, 0x88be98, allowLynx);
    if (!r1) goto label_0x328ea4;
    r2 = [(id)r1 box];
    r3 = hook_or_fn_0x336af8(allowLynx, @"store", allowLynx);
    r4 = hook_or_fn_0x336af8(r3, @"currentShowingRedEnvelope", allowLynx);
    r5 = hook_or_fn_0x336be0(r4, @"currentShowingRedEnvelope", allowLynx);
    r6 = [(id)r2 isEqual:r5];
    if (!r6) goto label_0x328ea4;
    r7 = [NSThread isMainThread];
    if (!r7) goto label_0x328e94;
    r8 = [self actionGate];
    if (r8) goto label_0x328e94;
    r9 = [self matches:r1];
    if (!r9) goto label_0x328e94;
    r10 = [(id)r1 delivered];
    if ((r10 & 1)) goto label_0x328e94;
    r11 = DY_SDK_CALL(CACurrentMediaTime, r10, @"currentShowingRedEnvelope", r1);
    if ((allowLynx - (self + 0x17000)[0x8e8]) > 8) goto label_0x328e94;
    if (((self + 0x17000)[0x911] & 1)) goto label_0x328e94;
    r12 = hook_or_fn_0x2e3568(*((self + 0x17000) + 0x918), @"currentShowingRedEnvelope", r1);
    if (!r12) goto label_0x328ebc;
    r13 = [(id)r1 setCancelled:1];
    goto label_0x328ea8;

label_0x328ea4: ;
    return 1;

label_0x328ebc: ;
    r14 = [(id)r1 setDelivered:1];
    goto label_0x328ea8;

label_0x328e94: ;
label_0x328ea8: ;
    return (BOOL)DYVal();
}

// [0x328ecc..0x329350]
- (void)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v1, v30, v8, w1;
    double d0 = 0.0;
    if (((self + 0x17000)[0x90f] & 1)) goto label_0x32924c;
    *((self + 0x17000) + 0x90f) = 1;
    r1 = hook_or_fn_0x191df0(self, v30);
    r2 = hook_or_fn_0x32c638(r1, v30);
    r3 = [(self + 0x17000)[0xa18] isEqual:r2];
    if ((r3 & 1)) goto label_0x328f3c;
    r4 = [(self + 0x17000)[0x9e0] length];
    if (!r4) goto label_0x328f3c;
    r5 = DY_SDK_CALL(CACurrentMediaTime, r4, v30, r2);
    *((self + 0x17000) + 0x9f0) = d0;
    *((self + 0x17000) + 0xa18) = r2;
    r6 = [NSString stringWithFormat:@"%@/%@"];
    r7 = [(self + 0x17000)[0x9e0] isEqual:r6];
    if ((r7 & 1)) goto label_0x328ffc;
    *((self + 0x17000) + 0xa80) = /* weak */ 0;
    *((self + 0x17000) + 0xab8) = 0;
    r8 = [self closeRoomQuiet];
    *((self + 0x17000) + 0x900) = 0;
    r9 = [(self + 0x17000)[0x9c8] removeAllObjects];
    r10 = [(self + 0x17000)[0xa30] removeAllObjects];
    *((self + 0x17000) + 0xa50) = 0;
    r11 = [self clearDiscovery];
    r12 = [(self + 0x17000)[0x9a8] removeAllObjects];
    r13 = [(self + 0x17000)[0x9b0] removeAllObjects];
    r14 = [(self + 0x17000)[0x9b8] removeAllObjects];
    r15 = [(self + 0x17000)[0x9c0] removeAllObjects];
    *((self + 0x17000) + 0x9e0) = r6;

label_0x328ffc: ;
    r16 = [self selectFragment];
    r17 = [self refreshDiscovery];
    if (!*(self + 0x179a0)) goto label_0x3290ac;
    r18 = [self modernSource];
    if ((r18 & 1)) goto label_0x3290ac;
    if ((self + 0x17000)[0x90d] != 1) goto label_0x3290ac;
    r19 = hook_or_fn_0x32b7d8(*((self + 0x17000) + 0x918));
    if (!r19) goto label_0x3290a8;
    if ((self + 0x17000)[0x90e] != 1) goto label_0x3290a8;
    r20 = hook_or_fn_0x32c178(r19);
    if ((r20 & 1)) goto label_0x3290a8;
    if ((0x88be72 & 1)) goto label_0x3290a8;
    r21 = hook_or_fn_0x190cc4(@"redEnvelope.enabled");
    if (!r21) goto label_0x3290a8;
    r22 = DY_SDK_CALL(CACurrentMediaTime, r21);
    if ((d0 - (self + 0x17000)[0x9f0]) <= 1.5) goto label_0x3290a8;
    r23 = DY_SDK_CALL(objc_getAssociatedObject, *(self + 0x179a0), 0x88be92);
    if (!r23) goto label_0x32925c;
    if (*(self + 0x179a0)) goto label_0x3290c4;
    if (!(self + 0x17000)[0x968]) goto label_0x3290d8;

label_0x3290c4: ;
    if ((self + 0x17000)[0x90e] != 1) goto label_0x3290d8;
    r24 = hook_or_fn_0x32c178();
    if (!(r24 & 1)) goto label_0x3291d8;
    r25 = [self baseGate];
    if (!r25) goto label_0x3290f4;
    r26 = [self cancel:r25];
    goto label_0x329234;

label_0x3290f4: ;
    r27 = [(self + 0x17000)[0xa18] UTF8String];
    r28 = [(self + 0x17000)[0xa10] UTF8String];
    r29 = hook_or_fn_0x32c758((self + 8), r27, r28);
    if (!r29) goto label_0x3291f0;
    r30 = [self readSnapshot:1];
    r31 = [(self + 0x17000)[0xa00] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r31) goto label_0x329174;

label_0x329140: ;
    if ((*v8) == (*v8)) goto label_0x329150;
    r32 = DY_SDK_CALL(objc_enumerationMutation, (self + 0x17000)[0xa00]);

label_0x329150: ;
    r33 = [self notifyPaidParticipationForBox:v8[0]];
    if ((0 + 1) < r31) goto label_0x329144;
    r34 = [(self + 0x17000)[0xa00] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r34) goto label_0x329140;
    r35 = [(self + 0x17000)[0xa00] count];
    *((self + 0x17000) + 0xa20) = ((r35 == 0) ? @"当前暂无红包" : @"仅展示；自动参与已关闭");
    r36 = hook_or_fn_0x32c070((self + 0x17000)[0xa20], &local_0x10, &local_0x50);
    if (!r36) goto label_0x329218;
    r37 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", &local_0x10, &local_0x50);
    *((self + 0x17000) + 0xa20) = ((r37 != 0) ? @"参与免费和明确需 1 钻的红包" : @"仅自动参与明确免费且无条件的红包");
    r38 = [self drive];
    goto label_0x329234;
    r39 = hook_or_fn_0x190cc4(@"redEnvelope.enabled", &local_0x10, &local_0x50);
    if (!r39) goto label_0x3290dc;
    r40 = [self readSnapshot:0];
    goto label_0x3290dc;

label_0x3291f0: ;
    if ((self + 0x17000)[0x900]) goto label_0x3291fc;

label_0x3291fc: ;
    r41 = hook_or_fn_0x32b9dc();
    *((self + 0x17000) + 0xa20) = r41;
    goto label_0x329234;

label_0x329218: ;
    if (!(((self + 0x17000)[0x8e0] >> 31) & 1)) goto label_0x329228;
    if (!(self + 0x17000)[0xa78]) goto label_0x329234;

label_0x329228: ;
    r42 = [self cancel:10];

label_0x329234: ;
    r43 = [self notifyProgress];
    r44 = [self render];

label_0x329248: ;
    *((self + 0x17000) + 0x90f) = 0;
    if ((*stack_chk_guard) != v8) goto label_0x3292c4;
    return;
    r45 = hook_or_fn_0x32c4e4(*(self + 0x179a0), @"fetchAllRedEnvelopesInRoom", "v", "");
    if (!r45) goto label_0x3290b0;
    r46 = DY_SDK_CALL(objc_setAssociatedObject, *(self + 0x179a0), 0x88be92, kCFBooleanTrue, 1);
    r47 = DY_SDK_CALL(NSSelectorFromString, @"fetchAllRedEnvelopesInRoom", 0x88be92, kCFBooleanTrue, 1);
    r48 = objc_msgSend(*(self + 0x179a0), r47, kCFBooleanTrue);
    goto label_0x3290ac;

label_0x3292c4: ;
    goto label_0x3292e8;
    goto label_0x3292e8;
    goto label_0x3292e8;
    goto label_0x3292e8;
    goto label_0x3292e8;
    if (w1) goto label_0x3292f4;
    goto label_0x32934c;

label_0x3292e8: ;
    if (!v1) goto label_0x32934c;

label_0x3292f4: ;
    if (w1 != 2) goto label_0x329324;
    r49 = DY_SDK_CALL(objc_begin_catch, v0);
    r50 = [self cancel:6];
    r51 = [self render];
    r52 = DY_SDK_CALL(objc_end_catch, r49, 6);
    goto label_0x329248;
    if (!w1) goto label_0x32934c;
    r53 = DY_SDK_CALL(objc_end_catch, r52, 6);
    r54 = DY_SDK_CALL(objc_begin_catch, r52, 6);
    *((self + 0x17000) + 0x90f) = 0;
    r55 = DY_SDK_CALL(objc_exception_rethrow, r54, 6);
    r56 = DY_SDK_CALL(objc_end_catch, r55, 6);
    goto label_0x32934c;
    if (!w1) goto label_0x329348;
    r57 = DY_SDK_CALL(objc_terminate, r56, 6);

label_0x329348: ;
    r58 = __Unwind_Resume(v0);

label_0x328f3c: ;
label_0x3290a8: ;
label_0x3290ac: ;
label_0x3290b0: ;
label_0x3290d8: ;
label_0x3290dc: ;
label_0x329144: ;
label_0x329174: ;
label_0x3291d8: ;
label_0x32924c: ;
label_0x32925c: ;
label_0x329324: ;
label_0x32934c: ;
    return;
}

// [0x329350..0x3293f4]
- (void **)selectedEntry {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!(self + 0x17000)[0xa08]) goto label_0x3293e4;
    if (!(self + 0x17000)[0xa18]) goto label_0x3293e4;
    if (!(self + 0x17000)[0xa10]) goto label_0x3293e4;

label_0x329388: ;
    if (0 >= (self + 0x17000)[0x808]) goto label_0x3293e4;
    r1 = [(self + 0x17000)[0xa08] UTF8String];
    r2 = DY_SDK_CALL(strcmp, (self + 0xc8), r1);
    if (r2) goto label_0x3293d8;
    r3 = [(self + 0x17000)[0xa18] UTF8String];
    r4 = DY_SDK_CALL(strcmp, ((self + 0xc8) - 0xc0), r3);
    if (r4) goto label_0x3293d8;
    r5 = [(self + 0x17000)[0xa10] UTF8String];
    r6 = DY_SDK_CALL(strcmp, ((self + 0xc8) - 0x60), r5);
    if (!r6) goto label_0x3293e8;

label_0x3293d8: ;
    goto label_0x329388;

label_0x3293e4: ;

label_0x3293e8: ;
    return 0;
}

// [0x3293f4..0x329994]
- (id)entryStatus:(void **)entryStatus {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x1f;
    DYVal v0, v1, v8, w8;
    r1 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if (!r1) goto label_0x3294a8;
    r2 = hook_or_fn_0x3412e4(entryStatus, r1, &local_0x1f);
    r3 = [(id)r1 objectForKeyedSubscript:@"succeed"];
    r4 = [(id)r3 boolValue];
    if (!r4) goto label_0x329500;
    r5 = [@"已中奖，请在官方页面查看所得" stringByAppendingString:(((self + 0x17000)[0xa08] != 0) ? @" · 已花费 1 钻石" : @"")];

label_0x3294a0: ;
    goto label_0x329580;

label_0x3294a8: ;
    r6 = [(self + 0x17000)[0x9b8] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    r7 = [(id)r6 integerValue];
    if ((r7 - 1) hi 3) goto label_0x3295ac;
    return ((0x3294f0 + (0x5c2337[(r7 - 1)] << 2)))(r6, (((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08]));
    if (r3) goto label_0x3295b8;
    goto label_0x3295d4;
    r8 = [(id)r1 objectForKeyedSubscript:@"text"];
    r9 = [(id)r8 containsString:@"已抢光"];
    if (!(r9 & 1)) goto label_0x329534;
    goto label_0x329568;

label_0x329534: ;
    r10 = [(id)r8 containsString:@"擦肩而过"];
    if ((r10 & 1)) goto label_0x329568;
    r11 = [(id)r8 containsString:@"未中奖"];
    r12 = [((r11 != 0) ? @"本次未中奖" : @"未领取到红包，请查看官方结果") stringByAppendingString:r6];

label_0x32957c: ;
    return r12;
    goto label_0x329584;
    goto label_0x329584;

label_0x3295ac: ;
    if (!r8) goto label_0x3295dc;
    if (!(r8[0x14d] & 1)) goto label_0x32962c;

label_0x3295b8: ;
    goto label_0x329584;

label_0x3295dc: ;
    if ((self + 0x17000)[0x900]) goto label_0x32963c;

label_0x3295e4: ;
    r13 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x329664;
    r15 = [((r8[0x151] != 0) ? @"已抢 · 等待开奖" : @"等待开奖 · 可查看官方红包确认参与状态") modernSource];
    r16 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if (!(r15 & 1)) goto label_0x3296bc;
    r17 = hook_or_fn_0x33fcb4(r16, (((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08]));
    goto label_0x3296c0;

label_0x32962c: ;
    if (!(self + 0x17000)[0x900]) goto label_0x329650;
    if (r8[0x13c]) goto label_0x329654;

label_0x32963c: ;
    r18 = hook_or_fn_0x32b9dc();
    goto label_0x329584;

label_0x329650: ;
    if (!w8) goto label_0x32972c;
    goto label_0x3295d4;

label_0x329664: ;
    r19 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    r20 = hook_or_fn_0x336af8(r19, @"info", (((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08]));
    r21 = hook_or_fn_0x336ba8(r20, @"isTimeOut", (((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08]));
    r22 = [(id)r21 boolValue];
    if (!(r22 & 1)) goto label_0x329764;
    goto label_0x3297b8;

label_0x3296bc: ;
    r23 = hook_or_fn_0x337f60();
    r24 = [(id)r13 UTF8String];
    r25 = hook_or_fn_0x32bb88(r24, 1);
    r26 = hook_or_fn_0x32bfdc(r23, v1, r25, 1);
    if (!(v1 & 1)) goto label_0x3296fc;
    r27 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", v1, r25, 1);
    if (!r27) goto label_0x3296fc;
    if (!r8) goto label_0x3297c0;
    if (!r8[0x13c]) goto label_0x3297c0;

label_0x3296fc: ;
    if (v8 != 0x400000000) goto label_0x329790;
    r28 = hook_or_fn_0x32b9dc();
    goto label_0x329798;

label_0x32972c: ;
    if ((r8[0x120] - 3) hi 4) goto label_0x3295e4;
    r29 = [(self + 0x17000)[0x9c8] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if (!r29) goto label_0x329880;
    goto label_0x329580;
    r30 = [(id)r29 modernSource];
    r31 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if (!(r30 & 1)) goto label_0x3297cc;
    r32 = hook_or_fn_0x33fcb4(r31, (((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08]));
    goto label_0x3297d0;

label_0x329790: ;
    r33 = [NSString stringWithFormat:@"参与条件：%@ · %@"];

label_0x3297b4: ;

label_0x3297b8: ;
    goto label_0x32957c;

label_0x3297c0: ;
    goto label_0x329580;

label_0x3297cc: ;
    r34 = hook_or_fn_0x337f60();

label_0x3297d0: ;
    if (!(v1 & 1)) goto label_0x3297f4;
    r35 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond");
    if (!(r35 & 1)) goto label_0x3297f4;
    goto label_0x3297b8;

label_0x3297f4: ;
    if ((v0 - 2) hi 3) goto label_0x329814;

label_0x329804: ;
    r36 = hook_or_fn_0x32b9dc();
    goto label_0x3297b4;

label_0x329814: ;
    if (!r8) goto label_0x329828;
    if ((r8[0x148] & 1)) goto label_0x32983c;
    if (r8[0x13c]) goto label_0x32983c;

label_0x329828: ;
    r37 = [(self + 0x17000)[0x9e8] containsObject:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if (!(r37 & 1)) goto label_0x329894;
    if (!r8) goto label_0x3298f0;

label_0x32983c: ;
    if ((r8[0x120] - 3) hi 4) goto label_0x3298bc;
    r38 = [(self + 0x17000)[0x9c8] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if (!r38) goto label_0x3298b8;
    r39 = [(self + 0x17000)[0x9c8] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    goto label_0x3297b4;

label_0x329880: ;
    r40 = hook_or_fn_0x32b9dc(r8[0x124]);
    goto label_0x3294a0;

label_0x329894: ;
    r41 = [(self + 0x17000)[0x978] containsObject:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    goto label_0x32998c;

label_0x3298b8: ;

label_0x3298bc: ;
    if (w8 hi 7) goto label_0x329964;
    return ((0x3297b8 + (0x5c233b[w8] << 2)))();
    goto label_0x329804;

label_0x3298f0: ;
    r42 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    r43 = hook_or_fn_0x337f60(r42, (((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08]));
    r44 = hook_or_fn_0x32c70c(r43, (((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08]));
    r45 = hook_or_fn_0x32b9dc(r44, (((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08]));
    goto label_0x3297b8;
    goto label_0x3297b8;
    goto label_0x3297b8;
    goto label_0x3297b8;
    goto label_0x329984;
    if (!(r42[0x14b] & 1)) goto label_0x329970;
    goto label_0x32998c;

label_0x329964: ;
    goto label_0x3297b8;

label_0x329970: ;

label_0x329984: ;
    goto label_0x3297b8;

label_0x329500: ;
label_0x329568: ;
label_0x329580: ;
label_0x329584: ;
label_0x3295d4: ;
label_0x329654: ;
label_0x3296c0: ;
label_0x329764: ;
label_0x329798: ;
label_0x32998c: ;
    return (id)DYVal();
}

// [0x329994..0x329a40]
- (void)step:(int)step {
    DYVal r1, r2, r3, r4, r6, r7, tmp5;
    DYVal v2;
    r1 = [self visibleEnvelopeIDs];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x329a34;
    r3 = [(id)r1 indexOfObject:((self[0x17a08] == 0) ? @"" : self[0x17a08])];
    r4 = [(id)r1 count];
    if (!r4) goto label_0x329a08;
    if (((step >> 31) & 1)) goto label_0x329a10;
    tmp5 = (((((r3 == 9223372036854775807) ? 0 : r3) + 1) == r4) ? 0 : (((r3 == 9223372036854775807) ? 0 : r3) + 1));
    goto label_0x329a1c;

label_0x329a08: ;
    goto label_0x329a1c;

label_0x329a10: ;

label_0x329a1c: ;
    r6 = [(id)r1 objectAtIndexedSubscript:v2];
    self[0x17a08] = r6;
    r7 = [self render];

label_0x329a34: ;
    return;
}

// [0x329a40..0x329d0c]
- (void)presentDetails {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x38, local_0x68, local_0x8;
    DYVal v0, v29, v3, v30;
    if ((self + 0x17000)[0x90d] != 1) goto label_0x329ccc;
    r1 = [(id)*(self + 0x17918) viewIfLoaded];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x329b18;
    r3 = hook_or_fn_0x32c178(r2, v30);
    if ((r3 & 1)) goto label_0x329b18;
    r4 = hook_or_fn_0x190cc4(@"redEnvelope.enabled", v30);
    if (!r4) goto label_0x329b18;
    r5 = [self panel];
    r6 = [(id)r5 presentingViewController];
    if (r6) goto label_0x329ccc;
    r7 = hook_or_fn_0x32b968(*(self + 0x17918), v30);
    if (!r7) goto label_0x329b38;
    hook_or_fn_0x192488(@"请先关闭当前弹窗", v30);
    return;
    return;

label_0x329b38: ;
    r8 = [self visibleEnvelopeIDs];
    r9 = [(id)r8 count];
    if (!r9) goto label_0x329cbc;
    r10 = [(id)r8 containsObject:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if ((r10 & 1)) goto label_0x329b84;
    r11 = [(id)r8 firstObject];
    *((self + 0x17000) + 0xa08) = r11;

label_0x329b84: ;
    r12 = [DY778REPanel new];
    r13 = [self setPanel:r12];
    *(v29 - 0x68) = /* weak */ self;
    *(v29 - 0x70) = /* weak */ r12;
    r14 = [(id)r12 setStep:&local_0x68];
    r15 = [(id)r12 setChanged:&local_0x38];
    r16 = [(id)r12 setClosed:&local_0x8];
    r17 = [(id)r12 setModalPresentationStyle:5];
    r18 = [(id)r12 setModalTransitionStyle:2];
    r19 = hook_or_fn_0x2e3308(r12, *(self + 0x17918), 2);
    r20 = [(id)r12 loadViewIfNeeded];
    r21 = [self render];
    r22 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, *(self + 0x17918), *(self + 0x17918), 2);
    r23 = [(id)*(self + 0x17918) presentViewController:r12 animated:v3 completion:0];
    goto label_0x329cc8;

label_0x329cbc: ;
    r24 = hook_or_fn_0x192488(@"当前暂无有效红包，等待新的红包发放");

label_0x329ccc: ;
    return;
    goto label_0x329ce8;
    goto label_0x329cf4;
    goto label_0x329cfc;

label_0x329ce8: ;
    r25 = __Unwind_Resume(v0);

label_0x329b18: ;
label_0x329cc8: ;
label_0x329cf4: ;
label_0x329cfc: ;
    return;
}

// [0x329d0c..0x329d98]
- (id)visibleEnvelopeIDs {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray new];
    r2 = [(self + 0x10000)[0x7a00] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x329d7c;

label_0x329d44: ;
    if ((*v8) == (*(self + 0x10000))) goto label_0x329d54;
    r3 = DY_SDK_CALL(objc_enumerationMutation, (self + 0x10000)[0x7a00]);
    r4 = [self boxAvailable:(*v8)[0]];
    if (!r4) goto label_0x329d68;
    r5 = [(id)r1 addObject:(*v8)[0]];
    if ((0 + 1) < r2) goto label_0x329d48;
    r6 = [(self + 0x10000)[0x7a00] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x329d44;
    if ((*stack_chk_guard) != (*v8)) goto label_0x329d94;
    return r1;

label_0x329d94: ;

label_0x329d48: ;
label_0x329d54: ;
label_0x329d68: ;
label_0x329d7c: ;
    return (id)DYVal();
}

// [0x329d98..0x32ad80]
- (void)render {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r68, r69, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82, r83;
    DYVal r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98, r99;
    DYVal r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113, r114, r115;
    DYVal r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129, r130, r131;
    DYVal r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145, r146, r147;
    DYVal r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161, r162, r163;
    DYVal r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, tmp52, tmp67, tmp70;
    DYVal v1, v2, v30, v8, v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self updateEntranceTouchObserver];
    r2 = [(id)*(self + 0x17918) viewIfLoaded];
    if ((self + 0x17000)[0x90d] != 1) goto label_0x32a064;
    if ((self + 0x17000)[0x90e] != 1) goto label_0x32a064;
    r3 = hook_or_fn_0x32b7d8(*(self + 0x17918), v30);
    if (!r3) goto label_0x32a060;
    r4 = hook_or_fn_0x2dad14((self + 0x17000)[0xa10], v30);
    if ((r4 & 1)) goto label_0x32a060;
    r5 = hook_or_fn_0x190cc4(@"redEnvelope.enabled", v30);
    if (!(r5 & 1)) goto label_0x32a060;
    r6 = [self visibleEnvelopeIDs];
    r7 = [(id)r6 count];
    if (!r7) goto label_0x329e60;
    r8 = [(id)r6 containsObject:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if ((r8 & 1)) goto label_0x329e60;
    r9 = [(id)r6 firstObject];
    *((self + 0x17000) + 0xa08) = r9;
    r10 = [(id)r6 count];
    if (r10) goto label_0x329e70;
    r11 = [(self + 0x17000)[0xa60] removeFromSuperview];

label_0x329e70: ;
    if ((self + 0x17000)[0xa60]) goto label_0x329f78;
    r12 = [(id)r6 count];
    if (!r12) goto label_0x329f78;
    r13 = [[DY778RECard alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    *((self + 0x17000) + 0xa60) = r13;
    r14 = [(self + 0x17000)[0xa60] setPositionKey:@"redEnvelope.entryPosition"];
    r15 = [(self + 0x17000)[0xa60] setOverlayRole:2];
    r16 = hook_or_fn_0x19226c(@"dy778.redEnvelope", 2);
    r17 = [(self + 0x17000)[0xa60] symbol];
    r18 = [(id)r17 setImage:r16];
    r19 = [DAITheme monoAccentBg];
    r20 = [UITraitCollection traitCollectionWithUserInterfaceStyle:2];
    r21 = [(id)r19 resolvedColorWithTraitCollection:r20];
    r22 = [(self + 0x17000)[0xa60] symbol];
    r23 = [(id)r22 setTintColor:r21];
    r24 = [(self + 0x17000)[0xa60] setAccessibilityHint:@"点按打开红包助手，可拖动位置"];
    r25 = [(self + 0x17000)[0xa60] addTarget:self action:@selector(presentDetails) forControlEvents:64];

label_0x329f78: ;
    r26 = [DAITheme monoAccentBg];
    r27 = [UITraitCollection traitCollectionWithUserInterfaceStyle:2];
    r28 = [(id)r26 resolvedColorWithTraitCollection:r27];
    r29 = [(self + 0x17000)[0xa60] symbol];
    r30 = [(id)r29 setTintColor:r28];
    r31 = [(id)r6 count];
    if (!r31) goto label_0x32a00c;
    r32 = [(self + 0x17000)[0xa60] superview];
    if (r32 == r2) goto label_0x32a00c;
    r33 = [(id)r2 addSubview:(self + 0x17000)[0xa60]];
    r34 = [(id)r6 count];
    if (!r34) goto label_0x32a0b8;
    r35 = hook_or_fn_0x2e3630(*(self + 0x17918), (self + 0x17000)[0xa60]);
    if ((r35 & 1)) goto label_0x32a0a8;
    r36 = hook_or_fn_0x190cc4(@"redEnvelope.showEntry", (self + 0x17000)[0xa60]);
    if (!r36) goto label_0x32a0a8;
    r37 = [self panel];
    if (!r37) goto label_0x32a95c;
    goto label_0x32a0c4;

label_0x32a064: ;
    r38 = [(self + 0x17000)[0xa60] removeFromSuperview];
    r39 = [self panel];
    r40 = [(id)r39 dismissViewControllerAnimated:0 completion:0];
    r41 = [self setPanel:0];

label_0x32a090: ;
    return;

label_0x32a0a8: ;
    goto label_0x32a0c4;

label_0x32a0b8: ;

label_0x32a0c4: ;
    r42 = [(self + 0x17000)[0xa60] setHidden:v2];
    if (!0) goto label_0x32a0d4;

label_0x32a0d4: ;
    if (!0) goto label_0x32a0dc;

label_0x32a0dc: ;
    if (!r34) goto label_0x32a0e8;

label_0x32a0e8: ;
    r43 = [(self + 0x17000)[0xa60] superview];
    if (r43 != r2) goto label_0x32a11c;
    r44 = [(self + 0x17000)[0xa60] fitInParent];
    r45 = [(id)r2 bringSubviewToFront:(self + 0x17000)[0xa60]];
    r46 = [(id)r6 indexOfObject:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    r47 = [self selectedEntry];
    r48 = [(self + 0x17000)[0x9f8] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if (!r47) goto label_0x32a17c;
    r49 = DY_SDK_CALL(CACurrentMediaTime, r48, (((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08]));
    if ((self + 0x17000)[0xa08] > 9218868437227405311) goto label_0x32a188;
    if (!(r47[0x149] & 1)) goto label_0x32a188;
    goto label_0x32a188;
    r50 = [self remainingForModel:r48];
    r51 = [(self + 0x17000)[0xa00] count];
    if (!r51) goto label_0x32a1c0;
    tmp52 = ((9218868437227405311 != 0x7ff0000000000000) ? ((r47[0x149] >= 0) ? 0 : ((9218868437227405311 - 1) < 4503599627370495)) : (0 + 1));
    if (!(((r47[0x149] >= 0) ? 0 : ((9218868437227405311 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x32a1cc;
    goto label_0x32a208;

label_0x32a1c0: ;
    goto label_0x32a208;

label_0x32a1cc: ;
    if (d8 <= 0.0) goto label_0x32a200;
    r53 = [NSString stringWithFormat:@"%02ld:%02ld"];
    goto label_0x32a208;

label_0x32a200: ;

label_0x32a208: ;
    r54 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if (!r54) goto label_0x32a318;
    r55 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:(self + 0x17000)[0xa08]];
    r56 = [(id)r55 objectForKeyedSubscript:@"succeed"];
    r57 = [(id)r56 boolValue];
    r58 = [(self + 0x17000)[0xa00] count];
    if (r58) goto label_0x32a2d4;
    if (((self + 0x17000)[0x908] & 1)) goto label_0x32a2d4;
    if (!*((self + 0x17000) + 0x9a0)) goto label_0x32a2b0;
    r59 = [self modernSource];
    if (!r59) goto label_0x32a2d4;

label_0x32a2b0: ;
    r60 = [(self + 0x17000)[0x998] length];

label_0x32a2d4: ;
    r61 = [(self + 0x17000)[0x9b8] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    r62 = [(id)r61 integerValue];
    r63 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if (!r63) goto label_0x32a34c;

label_0x32a310: ;
    goto label_0x32a3d0;
    r64 = [(self + 0x17000)[0xa00] count];
    if (!r64) goto label_0x32a284;
    r65 = [(self + 0x17000)[0x9e8] containsObject:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if ((r65 & 1)) goto label_0x32a284;
    r66 = [(self + 0x17000)[0x978] containsObject:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if ((r66 & 1)) goto label_0x32a284;
    goto label_0x32a27c;

label_0x32a34c: ;
    if (0x7b01e7 hi 3) goto label_0x32a310;
    ((0x32a378 + (0x5c2343[0x7b01e7] << 2)))();
    return;
    tmp67 = ((0x7b01e7 != 0x7ff0000000000000) ? ((0x7b01e7 != 0) ? ((0x7b01e7 >= 0) ? 0 : (0x5c2342 < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if (((0x7b01e7 <= 0x7ff0000000000000) ? tmp67 : (0 + 1)) != 1) goto label_0x32a310;
    goto label_0x32a3c8;
    goto label_0x32a3c8;

label_0x32a3d0: ;
    r68 = hook_or_fn_0x190cc4(@"redEnvelope.compact");
    if (!(r68 & 1)) goto label_0x32a3f4;
    goto label_0x32a46c;
    r69 = [(self + 0x17000)[0xa00] count];
    if (!r69) goto label_0x32a454;
    tmp70 = ((v9 != 0x7ff0000000000000) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    if (((v8 >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) != 1) goto label_0x32a464;
    r71 = [(id)r6 count];
    r72 = [NSString stringWithFormat:@"%lu个"];
    goto label_0x32a46c;

label_0x32a454: ;
    goto label_0x32a46c;

label_0x32a464: ;

label_0x32a46c: ;
    r73 = [(self + 0x17000)[0xa60] detail];
    r74 = [(id)r73 setText:@"已抢光"];
    if (!0) goto label_0x32a48c;
    r75 = [(id)r6 count];
    r76 = [NSString stringWithFormat:@"红包助手，共%lu个，%@"];
    r77 = [(self + 0x17000)[0xa60] setAccessibilityLabel:r76];
    r78 = [(self + 0x17000)[0xa60] setNeedsLayout];
    r79 = [self baseGate];
    if (!r79) goto label_0x32a4f4;
    r80 = hook_or_fn_0x32b9dc(r79, r76);
    goto label_0x32a500;

label_0x32a4f4: ;
    if (!(self + 0x17000)[0xa28]) goto label_0x32a538;
    if (!*((self + 0x17000) + 0x920)) goto label_0x32a514;
    goto label_0x32a588;
    r81 = [(self + 0x17000)[0xa00] count];
    if (!r81) goto label_0x32a554;
    r82 = [self entryStatus:r47];
    goto label_0x32a578;
    r83 = [(self + 0x17000)[0xa00] count];
    if (!r83) goto label_0x32a978;
    r84 = [self entryStatus:r47];
    goto label_0x32a4e8;

label_0x32a554: ;
    if ((self + 0x17000)[0x998]) goto label_0x32a578;
    if (!r81) goto label_0x32a588;
    r85 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if (!r85) goto label_0x32a5bc;
    r86 = [self entryStatus:r47];

label_0x32a5bc: ;
    *((self + 0x17000) + 0xa20) = r86;
    r87 = [self panel];
    if (!r87) goto label_0x32ace4;
    r88 = hook_or_fn_0x336af8(r48, @"title");
    r89 = hook_or_fn_0x32bb1c(r88, @"title");
    r90 = [(id)r89 length];
    if (r90) goto label_0x32a66c;
    r91 = hook_or_fn_0x336af8(r48, @"meta");
    r92 = hook_or_fn_0x336af8(r91, @"titleDesc");
    r93 = hook_or_fn_0x32bb1c(r92, @"titleDesc");
    r94 = [(id)r93 length];
    r95 = [self panel];
    r96 = [(id)r95 titleLabel];
    r97 = [(id)r96 setText:((r94 == 0) ? @"红包助手" : r93)];
    r98 = hook_or_fn_0x336ba8(r48, @"diamondCount", ((r94 == 0) ? @"红包助手" : r93));
    r99 = [(id)r98 longLongValue];
    if (r99 < 1) goto label_0x32a700;
    r100 = [NSString stringWithFormat:@"红包总价值 %@ 抖钻"];

label_0x32a700: ;
    r101 = [self panel];
    r102 = [(id)r101 amountLabel];
    r103 = [(id)r102 setText:r100];
    if (r99 < 1) goto label_0x32a73c;
    r104 = [self modernSource];
    if (!r104) goto label_0x32a750;
    r105 = hook_or_fn_0x33fcb4(r48, r100);
    goto label_0x32a758;

label_0x32a750: ;
    r106 = hook_or_fn_0x337f60(r48);

label_0x32a758: ;
    r107 = [(self + 0x17000)[0x9c0] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    r108 = [(id)r107 UTF8String];
    r109 = hook_or_fn_0x32bb88(r108, 1, (((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08]));
    r110 = [(id)r86 containsString:@"需 1 钻"];
    if (!r110) goto label_0x32a7d8;
    r111 = [UIColor systemRedColor];
    goto label_0x32a81c;
    r112 = hook_or_fn_0x32bfdc(r111, v1, 0, 1);
    if (@selector(iconOnlyMode) hi 7) goto label_0x32a984;
    if (@selector(iconOnlyMode) == 7) goto label_0x32a984;
    r113 = [UIColor systemOrangeColor];

label_0x32a81c: ;
    r114 = [self panel];
    r115 = [(id)r114 stateLabel];
    r116 = [(id)r115 setTextColor:r113];
    if (!0) goto label_0x32a854;

label_0x32a854: ;
    if (!0) goto label_0x32a860;

label_0x32a860: ;
    if (!0) goto label_0x32a874;

label_0x32a874: ;
    if (!0) goto label_0x32a884;

label_0x32a884: ;
    if (!1) goto label_0x32a88c;

label_0x32a88c: ;
    if (!r110) goto label_0x32a898;
    r117 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    r118 = [(id)r117 objectForKeyedSubscript:@"succeed"];
    r119 = [(id)r118 boolValue];
    if (!r119) goto label_0x32aa3c;
    r120 = [(id)r117 objectForKeyedSubscript:@"giftName"];
    r121 = [(id)r120 length];
    if (!r121) goto label_0x32a928;
    r122 = [(id)r117 objectForKeyedSubscript:@"giftName"];
    r123 = [@"本次获得：" stringByAppendingString:r122];
    goto label_0x32aa3c;

label_0x32a928: ;
    r124 = [(id)r117 objectForKeyedSubscript:@"giftId"];
    r125 = [(id)r124 longLongValue];
    if (r125 <= 0) goto label_0x32aa0c;
    goto label_0x32aa3c;
    r126 = hook_or_fn_0x32b968(*(self + @"已获得礼物，请查看背包"), @"giftId");
    goto label_0x32a0c4;

label_0x32a978: ;
    goto label_0x32a4fc;
    r127 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:(((self + 0x17000)[0xa08] == 0) ? @"" : (self + 0x17000)[0xa08])];
    if (!r127) goto label_0x32acf8;
    r128 = [(self + 0x17000)[0x9b0] objectForKeyedSubscript:(self + 0x17000)[0xa08]];
    r129 = [(id)r128 objectForKeyedSubscript:@"succeed"];
    r130 = [(id)r129 boolValue];
    if (!r130) goto label_0x32acf8;
    r131 = [UIColor systemGreenColor];
    goto label_0x32a81c;

label_0x32aa0c: ;
    r132 = [0 objectForKeyedSubscript:@"cashCount"];
    r133 = [(id)r132 longLongValue];
    if (r133 <= 0) goto label_0x32ad20;

label_0x32aa3c: ;
    r134 = [self panel];
    r135 = [(id)r134 rewardLabel];
    r136 = [(id)r135 setText:@"已获得现金奖励，金额请查看官方页面"];
    r137 = [@"已获得现金奖励，金额请查看官方页面" length];
    r138 = [self panel];
    r139 = [(id)r138 rewardLabel];
    r140 = [(id)r139 setHidden:(r137 == 0)];
    r141 = [self panel];
    r142 = [(id)r141 clockLabel];
    r143 = [(id)r142 setText:1];
    r144 = [self progressText];
    r145 = [self panel];
    r146 = [(id)r145 progressLabel];
    r147 = [(id)r146 setText:r144];
    r148 = [self panel];
    r149 = [(id)r148 stateLabel];
    r150 = [(id)r149 setText:r86];
    r151 = [1 count];
    if (!r151) goto label_0x32ab98;
    r152 = [1 count];
    r153 = [NSString stringWithFormat:@"%lu / %lu · 左右切换"];
    goto label_0x32aba0;

label_0x32ab98: ;

label_0x32aba0: ;
    r154 = [self panel];
    r155 = [(id)r154 pageLabel];
    r156 = [(id)r155 setText:@"当前红包已结束"];
    if (!r151) goto label_0x32abd8;
    r157 = [1 count];
    r158 = [self panel];
    r159 = [(id)r158 next];
    r160 = [(id)r159 setEnabled:(r157 hi 1)];
    r161 = [self panel];
    r162 = [(id)r161 previous];
    r163 = [(id)r162 setEnabled:(r157 hi 1)];
    r164 = hook_or_fn_0x32c070(r158, (r157 hi 1));
    if (!r164) goto label_0x32ac64;
    goto label_0x32ac68;

label_0x32ac64: ;

label_0x32ac68: ;
    r165 = [self panel];
    r166 = [(id)r165 automatic];
    r167 = [(id)r166 setOn:0];
    r168 = [self panel];
    r169 = [(id)r168 automatic];
    r170 = [(id)r169 setEnabled:1];
    goto label_0x32a090;

label_0x32acf8: ;
    r171 = [UIColor secondaryLabelColor];
    goto label_0x32a81c;
    r172 = [0 objectForKeyedSubscript:@"diamondCount"];
    r173 = [(id)r172 longLongValue];
    if (r173 < 1) goto label_0x32aa3c;
    r174 = [0 objectForKeyedSubscript:@"diamondCount"];
    r175 = [NSString stringWithFormat:@"本次获得 %@ 抖钻"];
    goto label_0x32a920;

label_0x329e60: ;
label_0x32a00c: ;
label_0x32a060: ;
label_0x32a11c: ;
label_0x32a17c: ;
label_0x32a188: ;
label_0x32a27c: ;
label_0x32a284: ;
label_0x32a318: ;
label_0x32a3c8: ;
label_0x32a3f4: ;
label_0x32a48c: ;
label_0x32a4e8: ;
label_0x32a4fc: ;
label_0x32a500: ;
label_0x32a514: ;
label_0x32a538: ;
label_0x32a578: ;
label_0x32a588: ;
label_0x32a66c: ;
label_0x32a73c: ;
label_0x32a7d8: ;
label_0x32a898: ;
label_0x32a920: ;
label_0x32a95c: ;
label_0x32a984: ;
label_0x32abd8: ;
label_0x32ace4: ;
label_0x32ad20: ;
    return;
}

// [0x32ad80..0x32ad98]
- (id)host {
    return self->_host;
}

// [0x32ad98..0x32ada8]
- (void)setHost:(id)host {
    self->_host = host;
    return;
}

// [0x32ada8..0x32adc0]
- (id)fragment {
    return self->_fragment;
}

// [0x32adc0..0x32add0]
- (void)setFragment:(id)fragment {
    self->_fragment = fragment;
    return;
}

// [0x32add0..0x32addc]
- (id)fragments {
    return self->_fragments;
}

// [0x32addc..0x32adfc]
- (void)setFragments:(id)fragments {
    self[0x17928] = fragments;
    return;
}

// [0x32adfc..0x32ae08]
- (id)stores {
    return self->_stores;
}

// [0x32ae08..0x32ae28]
- (void)setStores:(id)stores {
    self[0x17930] = stores;
    return;
}

// [0x32ae28..0x32ae34]
- (id)managers {
    return self->_managers;
}

// [0x32ae34..0x32ae54]
- (void)setManagers:(id)managers {
    self[0x17938] = managers;
    return;
}

// [0x32ae54..0x32ae70]
- (id)manager {
    return self->_manager;
}

// [0x32ae70..0x32ae80]
- (void)setManager:(id)manager {
    self->_manager = manager;
    return;
}

// [0x32ae80..0x32ae8c]
- (id)discoverySession {
    return self->_discoverySession;
}

// [0x32ae8c..0x32aeac]
- (void)setDiscoverySession:(id)discoverySession {
    self[0x17948] = discoverySession;
    return;
}

// [0x32aeac..0x32aeb8]
- (id)listToken {
    return self->_listToken;
}

// [0x32aeb8..0x32aed8]
- (void)setListToken:(id)listToken {
    self[0x17950] = listToken;
    return;
}

// [0x32aed8..0x32aee4]
- (id)listDisposable {
    return self->_listDisposable;
}

// [0x32aee4..0x32af04]
- (void)setListDisposable:(id)listDisposable {
    self[0x17958] = listDisposable;
    return;
}

// [0x32af04..0x32af10]
- (id)listAPI {
    return self->_listAPI;
}

// [0x32af10..0x32af30]
- (void)setListAPI:(id)listAPI {
    self[0x17960] = listAPI;
    return;
}

// [0x32af30..0x32af3c]
- (id)discoverySnapshot {
    return self->_discoverySnapshot;
}

// [0x32af3c..0x32af5c]
- (void)setDiscoverySnapshot:(id)discoverySnapshot {
    self[0x17968] = discoverySnapshot;
    return;
}

// [0x32af5c..0x32af68]
- (id)clockSamples {
    return self->_clockSamples;
}

// [0x32af68..0x32af88]
- (void)setClockSamples:(id)clockSamples {
    self[0x17970] = clockSamples;
    return;
}

// [0x32af88..0x32af94]
- (id)discoveredIDs {
    return self->_discoveredIDs;
}

// [0x32af94..0x32afb4]
- (void)setDiscoveredIDs:(id)discoveredIDs {
    self[0x17978] = discoveredIDs;
    return;
}

// [0x32afb4..0x32afc0]
- (double)nextListFetch {
    return self->_nextListFetch;
}

// [0x32afc0..0x32afc8]
- (void)setNextListFetch:(double)nextListFetch {
    self->_nextListFetch = nextListFetch;
    return;
}

// [0x32afc8..0x32afd4]
- (double)listRequestedAt {
    return self->_listRequestedAt;
}

// [0x32afd4..0x32afdc]
- (void)setListRequestedAt:(double)listRequestedAt {
    self->_listRequestedAt = listRequestedAt;
    return;
}

// [0x32afdc..0x32afe8]
- (NSUInteger)listFailures {
    return self->_listFailures;
}

// [0x32afe8..0x32aff4]
- (void)setListFailures:(NSUInteger)listFailures {
    self->_listFailures = listFailures;
    return;
}

// [0x32aff4..0x32b000]
- (BOOL)listLoaded {
    return self->_listLoaded;
}

// [0x32b000..0x32b008]
- (void)setListLoaded:(BOOL)listLoaded {
    self->_listLoaded = listLoaded;
    return;
}

// [0x32b008..0x32b014]
- (BOOL)discoveryDirty {
    return self->_discoveryDirty;
}

// [0x32b014..0x32b01c]
- (void)setDiscoveryDirty:(BOOL)discoveryDirty {
    self->_discoveryDirty = discoveryDirty;
    return;
}

// [0x32b01c..0x32b028]
- (id)listIssue {
    return self->_listIssue;
}

// [0x32b028..0x32b030]
- (void)setListIssue:(id)listIssue {
    self->_listIssue = listIssue;
    return;
}

// [0x32b030..0x32b048]
- (id)store {
    return self->_store;
}

// [0x32b048..0x32b058]
- (void)setStore:(id)store {
    self->_store = store;
    return;
}

// [0x32b058..0x32b064]
- (id)history {
    return self->_history;
}

// [0x32b064..0x32b084]
- (void)setHistory:(id)history {
    self[0x179a8] = history;
    return;
}

// [0x32b084..0x32b090]
- (id)results {
    return self->_results;
}

// [0x32b090..0x32b0b0]
- (void)setResults:(id)results {
    self[0x179b0] = results;
    return;
}

// [0x32b0b0..0x32b0bc]
- (id)pageStates {
    return self->_pageStates;
}

// [0x32b0bc..0x32b0dc]
- (void)setPageStates:(id)pageStates {
    self[0x179b8] = pageStates;
    return;
}

// [0x32b0dc..0x32b0e8]
- (id)conditionTexts {
    return self->_conditionTexts;
}

// [0x32b0e8..0x32b108]
- (void)setConditionTexts:(id)conditionTexts {
    self[0x179c0] = conditionTexts;
    return;
}

// [0x32b108..0x32b114]
- (id)failureDetails {
    return self->_failureDetails;
}

// [0x32b114..0x32b134]
- (void)setFailureDetails:(id)failureDetails {
    self[0x179c8] = failureDetails;
    return;
}

// [0x32b134..0x32b140]
- (id)records {
    return self->_records;
}

// [0x32b140..0x32b160]
- (void)setRecords:(id)records {
    self[0x179d0] = records;
    return;
}

// [0x32b160..0x32b16c]
- (id)recordObservations {
    return self->_recordObservations;
}

// [0x32b16c..0x32b18c]
- (void)setRecordObservations:(id)recordObservations {
    self[0x179d8] = recordObservations;
    return;
}

// [0x32b18c..0x32b198]
- (id)historyContext {
    return self->_historyContext;
}

// [0x32b198..0x32b1a0]
- (void)setHistoryContext:(id)historyContext {
    self->_historyContext = historyContext;
    return;
}

// [0x32b1a0..0x32b1ac]
- (id)liveIDs {
    return self->_liveIDs;
}

// [0x32b1ac..0x32b1cc]
- (void)setLiveIDs:(id)liveIDs {
    self[0x179e8] = liveIDs;
    return;
}

// [0x32b1cc..0x32b1d8]
- (BOOL)refreshQueued {
    return self->_refreshQueued;
}

// [0x32b1d8..0x32b1e0]
- (void)setRefreshQueued:(BOOL)refreshQueued {
    self->_refreshQueued = refreshQueued;
    return;
}

// [0x32b1e0..0x32b1ec]
- (double)boundAt {
    return self->_boundAt;
}

// [0x32b1ec..0x32b1f4]
- (void)setBoundAt:(double)boundAt {
    self->_boundAt = boundAt;
    return;
}

// [0x32b1f4..0x32b200]
- (id)models {
    return self->_models;
}

// [0x32b200..0x32b220]
- (void)setModels:(id)models {
    self[0x179f8] = models;
    return;
}

// [0x32b220..0x32b22c]
- (id)order {
    return self->_order;
}

// [0x32b22c..0x32b234]
- (void)setOrder:(id)order {
    self->_order = order;
    return;
}

// [0x32b234..0x32b240]
- (id)selectedID {
    return self->_selectedID;
}

// [0x32b240..0x32b248]
- (void)setSelectedID:(id)selectedID {
    self->_selectedID = selectedID;
    return;
}

// [0x32b248..0x32b254]
- (id)room {
    return self->_room;
}

// [0x32b254..0x32b25c]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x32b25c..0x32b268]
- (id)account {
    return self->_account;
}

// [0x32b268..0x32b270]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x32b270..0x32b27c]
- (id)status {
    return self->_status;
}

// [0x32b27c..0x32b284]
- (void)setStatus:(id)status {
    self->_status = status;
    return;
}

// [0x32b284..0x32b290]
- (id)snapshotIssue {
    return self->_snapshotIssue;
}

// [0x32b290..0x32b298]
- (void)setSnapshotIssue:(id)snapshotIssue {
    self->_snapshotIssue = snapshotIssue;
    return;
}

// [0x32b298..0x32b2a4]
- (id)visitIDs {
    return self->_visitIDs;
}

// [0x32b2a4..0x32b2c4]
- (void)setVisitIDs:(id)visitIDs {
    self[0x17a30] = visitIDs;
    return;
}

// [0x32b2c4..0x32b2d0]
- (BOOL)visitEnded {
    return self->_visitEnded;
}

// [0x32b2d0..0x32b2d8]
- (void)setVisitEnded:(BOOL)visitEnded {
    self->_visitEnded = visitEnded;
    return;
}

// [0x32b2d8..0x32b2e4]
- (NSUInteger)visitGeneration {
    return self->_visitGeneration;
}

// [0x32b2e4..0x32b2f0]
- (void)setVisitGeneration:(NSUInteger)visitGeneration {
    self->_visitGeneration = visitGeneration;
    return;
}

// [0x32b2f0..0x32b2fc]
- (id)timer {
    return self->_timer;
}

// [0x32b2fc..0x32b31c]
- (void)setTimer:(id)timer {
    self[0x17a40] = timer;
    return;
}

// [0x32b31c..0x32b328]
- (id)notifiedSkips {
    return self->_notifiedSkips;
}

// [0x32b328..0x32b348]
- (void)setNotifiedSkips:(id)notifiedSkips {
    self[0x17a48] = notifiedSkips;
    return;
}

// [0x32b348..0x32b354]
- (id)lastProgressNotice {
    return self->_lastProgressNotice;
}

// [0x32b354..0x32b35c]
- (void)setLastProgressNotice:(id)lastProgressNotice {
    self->_lastProgressNotice = lastProgressNotice;
    return;
}

// [0x32b35c..0x32b368]
- (id)entranceTouchObserver {
    return self->_entranceTouchObserver;
}

// [0x32b368..0x32b388]
- (void)setEntranceTouchObserver:(id)entranceTouchObserver {
    self[0x17a58] = entranceTouchObserver;
    return;
}

// [0x32b388..0x32b394]
- (id)card {
    return self->_card;
}

// [0x32b394..0x32b3b4]
- (void)setCard:(id)card {
    self[0x17a60] = card;
    return;
}

// [0x32b3b4..0x32b3c0]
- (id)panel {
    return self->_panel;
}

// [0x32b3c0..0x32b3e0]
- (void)setPanel:(id)panel {
    self[0x17a68] = panel;
    return;
}

// [0x32b3e0..0x32b3ec]
- (id)lease {
    return self->_lease;
}

// [0x32b3ec..0x32b40c]
- (void)setLease:(id)lease {
    self[0x17a70] = lease;
    return;
}

// [0x32b40c..0x32b418]
- (id)roomQuiet {
    return self->_roomQuiet;
}

// [0x32b418..0x32b438]
- (void)setRoomQuiet:(id)roomQuiet {
    self[0x17a78] = roomQuiet;
    return;
}

// [0x32b438..0x32b454]
- (id)officialController {
    return self->_officialController;
}

// [0x32b454..0x32b464]
- (void)setOfficialController:(id)officialController {
    self->_officialController = officialController;
    return;
}

// [0x32b464..0x32b470]
- (id)officialRoom {
    return self->_officialRoom;
}

// [0x32b470..0x32b478]
- (void)setOfficialRoom:(id)officialRoom {
    self->_officialRoom = officialRoom;
    return;
}

// [0x32b478..0x32b484]
- (id)officialAccount {
    return self->_officialAccount;
}

// [0x32b484..0x32b48c]
- (void)setOfficialAccount:(id)officialAccount {
    self->_officialAccount = officialAccount;
    return;
}

// [0x32b48c..0x32b498]
- (id)officialCandidate {
    return self->_officialCandidate;
}

// [0x32b498..0x32b4a0]
- (void)setOfficialCandidate:(id)officialCandidate {
    self->_officialCandidate = officialCandidate;
    return;
}

// [0x32b4a0..0x32b4ac]
- (double)officialCandidateAt {
    return self->_officialCandidateAt;
}

// [0x32b4ac..0x32b4b4]
- (void)setOfficialCandidateAt:(double)officialCandidateAt {
    self->_officialCandidateAt = officialCandidateAt;
    return;
}

// [0x32b4b4..0x32b4c0]
- (double)officialTouchAt {
    return self->_officialTouchAt;
}

// [0x32b4c0..0x32b4c8]
- (void)setOfficialTouchAt:(double)officialTouchAt {
    self->_officialTouchAt = officialTouchAt;
    return;
}

// [0x32b4c8..0x32b4d4]
- (double)quietIdleAt {
    return self->_quietIdleAt;
}

// [0x32b4d4..0x32b4dc]
- (void)setQuietIdleAt:(double)quietIdleAt {
    self->_quietIdleAt = quietIdleAt;
    return;
}

// [0x32b4dc..0x32b4e8]
- (double)manualOpenUntil {
    return self->_manualOpenUntil;
}

// [0x32b4e8..0x32b4f0]
- (void)setManualOpenUntil:(double)manualOpenUntil {
    self->_manualOpenUntil = manualOpenUntil;
    return;
}

// [0x32b4f0..0x32b4fc]
- (BOOL)dispatchingClaim {
    return self->_dispatchingClaim;
}

// [0x32b4fc..0x32b504]
- (void)setDispatchingClaim:(BOOL)dispatchingClaim {
    self->_dispatchingClaim = dispatchingClaim;
    return;
}

// [0x32b504..0x32b510]
- (id)ownedPanel {
    return self->_ownedPanel;
}

// [0x32b510..0x32b530]
- (void)setOwnedPanel:(id)ownedPanel {
    self[0x17ac0] = ownedPanel;
    return;
}

// [0x32b530..0x32b53c]
- (BOOL)hostActive {
    return self->_hostActive;
}

// [0x32b53c..0x32b544]
- (void)setHostActive:(BOOL)hostActive {
    self->_hostActive = hostActive;
    return;
}

// [0x32b544..0x32b550]
- (BOOL)appActive {
    return self->_appActive;
}

// [0x32b550..0x32b558]
- (void)setAppActive:(BOOL)appActive {
    self->_appActive = appActive;
    return;
}

// [0x32b558..0x32b564]
- (BOOL)ticking {
    return self->_ticking;
}

// [0x32b564..0x32b56c]
- (void)setTicking:(BOOL)ticking {
    self->_ticking = ticking;
    return;
}

// [0x32b56c..0x32b578]
- (BOOL)callingOpen {
    return self->_callingOpen;
}

// [0x32b578..0x32b580]
- (void)setCallingOpen:(BOOL)callingOpen {
    self->_callingOpen = callingOpen;
    return;
}

// [0x32b580..0x32b58c]
- (BOOL)retiringPanel {
    return self->_retiringPanel;
}

// [0x32b58c..0x32b594]
- (void)setRetiringPanel:(BOOL)retiringPanel {
    self->_retiringPanel = retiringPanel;
    return;
}

// [0x32b594..0x32b5a0]
- (BOOL)manualOpening {
    return self->_manualOpening;
}

// [0x32b5a0..0x32b5a8]
- (void)setManualOpening:(BOOL)manualOpening {
    self->_manualOpening = manualOpening;
    return;
}

// [0x32b5a8..0x32b7d8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x3338b8..0x33391c]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88ebb8 != -1) goto label_0x33390c;

label_0x3338f4: ;
    return g_data_0x88ebb0;

label_0x33390c: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88ebb8, &local_0x8);
    goto label_0x3338f4;
    return (id)DYVal();
}

@end
