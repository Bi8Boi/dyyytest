// ============================================================================
//  TKKSProfileLayoutCatalog.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileLayoutCatalog : NSObject
//  Layout    : Binary Class @ 0x882e88 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 2 methods, 2 helper/hook funcs
//  Class Refs: NSArray, TKKSProfileLayoutSpec, UIColor
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x170be4..0x171348] // GlobalBlock struct @ 0x73ed00 | Refs: NSArray, UIColor
DYVal __global_block_invoke_0x170be4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0xd0;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(systemPinkColor));
    r2 = hook_or_fn_0x171348(0, @"P1", @"P1 · 悬浮杂志画报", @"居中头像 · 悬浮玻璃导航 · 流光数据条");
    r3 = DYMsg(objc_getClass("UIColor"), @selector(systemBlueColor));
    r4 = hook_or_fn_0x171348(1, @"P2", @"P2 · Bento 玻璃名片", @"左侧个人资料 · 右侧竖排数据与编辑");
    r5 = DYMsg(objc_getClass("UIColor"), @selector(systemOrangeColor));
    r6 = hook_or_fn_0x171348(2, @"P3", @"P3 · 拍立得档案手账", @"微倾拍立得白框头像 · 右侧手账资料卡");
    r7 = DYMsg(objc_getClass("UIColor"), @selector(systemPurpleColor));
    r8 = hook_or_fn_0x171348(3, @"P4", @"P4 · 影院宽幕沉浸舱", @"剧照大圆角方头像 · 金属细线 · 流光数据");
    r9 = DYMsg(objc_getClass("UIColor"), @selector(systemPinkColor));
    r10 = hook_or_fn_0x171348(4, @"P5", @"P5 · 复古黑胶唱片柜", @"方形唱片封套 · 右侧伸出旋转黑胶盘");
    r11 = DYMsg(objc_getClass("UIColor"), @selector(systemTealColor));
    r12 = hook_or_fn_0x171348(5, @"P6", @"P6 · 航空登机牌档案", @"航班印章 · 虚线撕裂线 · 底部条码数据");
    r13 = DYMsg(objc_getClass("UIColor"), @selector(systemIndigoColor));
    r14 = hook_or_fn_0x171348(6, @"P7", @"P7 · 极简日系竖排杂志", @"右上竖排书脊印章 · 留白左对齐 · 细标尺");
    r15 = DYMsg(objc_getClass("UIColor"), @selector(systemBlueColor));
    r16 = hook_or_fn_0x171348(7, @"P8", @"P8 · 3D 悬浮叠层卡组", @"三层错位立体玻璃卡叠放 · 居中流光数据");
    r17 = DYMsg(objc_getClass("UIColor"), @selector(systemPurpleColor));
    r18 = hook_or_fn_0x171348(8, @"N1", @"N1 · 封面画报浮岛", @"大画幅羽化封面 · 左下杂志大字 · 悬浮玻璃岛");
    r19 = DYMsg(objc_getClass("UIColor"), @selector(systemOrangeColor));
    r20 = hook_or_fn_0x171348(9, @"N2", @"N2 · 徕卡取景器 HUD", @"四角金色对焦框 · 光圈曝光参数条 · 极客摄影感");
    r21 = DYMsg(objc_getClass("UIColor"), @selector(systemPinkColor));
    r22 = hook_or_fn_0x171348(10, @"N3", @"N3 · 不对称双栏画廊", @"左 42% 竖幅渐变人像柱 · 右侧高密 Bento 积木");
    r23 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r24 = hook_or_fn_0x171348(11, @"N4", @"N4 · 宋韵书签风雅录", @"宋体衬线排印 · 右侧竖排书卷 + 朱砂方印");
    r25 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r26 = hook_or_fn_0x171348(12, @"N5", @"N5 · 灵动岛双层浮舱", @"顶部黑曜灵动胶囊头衔 · 下层独立悬空玻璃舱");
    r27 = DYMsg(objc_getClass("UIColor"), @selector(systemIndigoColor));
    r28 = hook_or_fn_0x171348(13, @"N6", @"N6 · 黑胶唱片舞台", @"居中超大旋转黑胶唱盘 · 音乐人氛围胶囊条");
    r29 = DYMsg(objc_getClass("UIColor"), @selector(systemTealColor));
    r30 = hook_or_fn_0x171348(14, @"N7", @"N7 · 瑞士先锋网格报", @"大字距报头 · 极简水平分割线 · 建筑感数据栏");
    r31 = DYMsg(objc_getClass("UIColor"), @selector(systemPinkColor));
    r32 = hook_or_fn_0x171348(15, @"N8", @"N8 · 拍立得双叠相册", @"错位双层实体白边拍立得 · 粉色手账徽章");
    r33 = DYMsg(objc_getClass("UIColor"), @selector(systemCyanColor));
    r34 = hook_or_fn_0x171348(16, @"N9", @"N9 · 破框悬浮立雕卡", @"右上破框偏转渐变立体头像 · 空间景深主卡");
    r35 = DYMsg(objc_getClass("UIColor"), @selector(systemPurpleColor));
    r36 = hook_or_fn_0x171348(17, @"N10", @"N10 · 极光呼吸悬浮环", @"无重框通透呼吸感 · 双层极光星环 + 幻彩数据带");
    r37 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xd0, 18);
    g_data_0x88d348 = r37;
    if (stack_chk_guard != g_data_0x88d348) goto label_0x171344;
    return r1;

label_0x171344: ;
    return (DYVal)DYVal();
}

// [0x171348..0x1714a4] // Refs: TKKSProfileLayoutSpec, UIColor
DYVal hook_or_fn_0x171348(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v4, v5, v6, v7;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSProfileLayoutSpec"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setMode:), arg0);
    r3 = DYMsg(r1, @selector(setCode:), arg1);
    r4 = DYMsg(r1, @selector(setTitle:), arg2);
    r5 = DYMsg(r1, @selector(setSubtitle:), arg3);
    r6 = DYMsg(r1, @selector(setSymbolName:), v4);
    r7 = DYMsg(r1, @selector(setArchetype:), v5);
    r8 = DYMsg(r1, @selector(setAccentColor:), v6);
    r9 = DYMsg(r1, @selector(setCardCornerRadius:), v6);
    r10 = DYMsg(r1, @selector(setAvatarSize:), v6);
    r11 = DYMsg(r1, @selector(setAvatarCornerRatio:), v6);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v6, arg3, v4, v5);
    r13 = DYMsg(r1, @selector(setTintLight:), r12);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r12, arg3, v4, v5);
    r15 = DYMsg(r1, @selector(setTintDark:), r14);
    if (!v7) goto label_0x171494;
    return (v7[0x10])(v7, r1, r14, arg3);
    return r1;

label_0x171494: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSProfileLayoutCatalog

@implementation TKKSProfileLayoutCatalog

// [0x170b34..0x170b80]
+ (id)allSpecs {
    DYVal r1;
    if (g_data_0x88d350 != -1) goto label_0x170b68;

label_0x170b50: ;
    return g_data_0x88d348;

label_0x170b68: ;
    r1 = DYCallSDK(dispatch_once, 0x88d350, __global_block_0x170be4);
    goto label_0x170b50;
    return (id)DYVal();
}

// [0x170b80..0x170be4]
+ (id)specForMode:(NSInteger)specForMode {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(allSpecs));
    if (((specForMode >> 63) & 1)) goto label_0x170bc4;
    r2 = DYMsg(r1, @selector(count));
    if (specForMode >= r2) goto label_0x170bc4;
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), specForMode);
    goto label_0x170bd4;

label_0x170bc4: ;
    r4 = DYMsg(r1, @selector(firstObject));
    return r4;

label_0x170bd4: ;
    return (id)DYVal();
}

@end
