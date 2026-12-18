// ============================================================================
//  TKKSCardStudioViewController.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardStudioViewController : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x881948 | Instance Size: 120 bytes
//  Members   : 14 ivars, 18 properties, 48 methods, 23 helper/hook funcs
//  Pref Keys : DYInsDYskinMsgHeaderMode, DYInsDYskinPrevHeaderModeBeforeFullBoard
//  Class Refs: DAIInsDialogAction, DAITheme, NSArray, NSDictionary, NSIndexSet, NSMutableArray, NSNotificationCenter, NSNumber (+22 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1230a8..0x1230d4]
DYVal hook_or_fn_0x1230a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(showImportResultAlert:), arg1);
    return *(arg0 + 0x20);
}

// [0x1230d4..0x123100]
DYVal hook_or_fn_0x1230d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(showImportResultAlert:), arg1);
    return *(arg0 + 0x20);
}

// [0x123100..0x12312c]
DYVal hook_or_fn_0x123100(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(showImportResultAlert:), arg1);
    return *(arg0 + 0x20);
}

// [0x12312c..0x1231c8] // Refs: TKKSExternalCardPreviewVC
DYVal hook_or_fn_0x12312c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSExternalCardPreviewVC"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setCardTemplate:), arg0[0x20]);
    r3 = DYMsg(arg0[0x20], @selector(glassMode));
    r4 = DYMsg(r1, @selector(setGlassMode:), r3);
    r5 = DYMsg(r1, @selector(setShowAddButton:), 1);
    r6 = DYMsg(r1, @selector(setOnAddToFeed:), &local_0x0);
    r7 = DYMsg(r1, @selector(setModalPresentationStyle:), 0);
    r8 = DYMsg(*(arg0 + 0x30), @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;
}

// [0x1231c8..0x12324c] // Refs: TKKSConfig
DYVal hook_or_fn_0x1231c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(cardId));
    r2 = DYMsg(v19, @selector(addInstanceOfCardId:), r1);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(headerMode));
    if (r4 != 2) goto label_0x123228;
    return r3;

label_0x123228: ;
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setHeaderMode:), 2);
    return r5;
}

// [0x12324c..0x123298] // Refs: TKKSCardRepository
DYVal hook_or_fn_0x12324c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSCardRepository"), @selector(shared));
    r2 = DYMsg(arg0[0x20], @selector(cardId));
    r3 = DYMsg(r1, @selector(deleteExternalCardId:), r2);
    return r1;
}

// [0x123298..0x1232bc]
DYVal hook_or_fn_0x123298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v8;
    r1 = DYMsg(v8, @selector(duplicateInstanceAtIndex:), arg2);
    return r1;
}

// [0x1232bc..0x123314] // Refs: TKKSExternalCardPreviewVC
DYVal hook_or_fn_0x1232bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSExternalCardPreviewVC"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setCardTemplate:), arg0[0x20]);
    r3 = DYMsg(arg0[0x28], @selector(glassMode));
    r4 = DYMsg(r1, @selector(setGlassMode:), r3);
    r5 = DYMsg(r1, @selector(setShowAddButton:), 0);
    r6 = DYMsg(r1, @selector(setModalPresentationStyle:), 0);
    r7 = DYMsg(*(arg0 + 0x30), @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;
}

// [0x123314..0x123360]
DYVal hook_or_fn_0x123314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v20;
    r1 = DYMsg(arg0, @selector(glassMode));
    r2 = DYMsg(arg0[0x28], @selector(instanceId));
    r3 = DYMsg(v20, @selector(setGlassMode:forInstanceId:), arg2, r2);
    return r2;
}

// [0x123360..0x123424] // Refs: TKKSCardSizeInputModalVC
DYVal hook_or_fn_0x123360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSCardSizeInputModalVC"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setModalTitle:), @"调整外置卡尺寸");
    r3 = DYMsg(arg0[0x20], @selector(customHeight));
    r4 = DYMsg(r1, @selector(setInitialHeight:), @"调整外置卡尺寸");
    r5 = DYMsg(arg0[0x20], @selector(widthPercent));
    r6 = DYMsg(r1, @selector(setInitialWidthPercent:), @"调整外置卡尺寸");
    r7 = DYMsg(r1, @selector(setModalPresentationStyle:), 5);
    r8 = DYMsg(r1, @selector(setModalTransitionStyle:), 2);
    r9 = DYMsg(r1, @selector(setOnSave:), &local_0x0);
    r10 = DYMsg(*(arg0 + 0x30), @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;
}

// [0x123424..0x12355c] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray
DYVal hook_or_fn_0x123424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(@[@"0 · 羁绊纪念日", @"1 · 时光胶囊进度", @"2 · 今日幸运签", @"3 · 心情电台", @"4 · 每日习惯打卡", @"5 · 极简液态时钟"], @selector(count));
    if (0 >= r2) goto label_0x1234fc;
    r3 = DYMsg(@[@"0 · 羁绊纪念日", @"1 · 时光胶囊进度", @"2 · 今日幸运签", @"3 · 心情电台", @"4 · 每日习惯打卡", @"5 · 极简液态时钟"], @selector(objectAtIndexedSubscript:), 0);
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r3, 1, &local_0x8);
    r5 = DYMsg(r1, @selector(addObject:), r4);
    goto label_0x123478;
    r6 = DYMsg(r4, @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r7 = DYMsg(r1, @selector(addObject:), r6);
    r8 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), *(arg0 + 0x30), @"sparkles", @"选择此卡专属样式", @"修改后上方整页预览即时刷新", r1);
    return r1;

label_0x123478: ;
label_0x1234fc: ;
    return (DYVal)DYVal();
}

// [0x12355c..0x12356c]
DYVal hook_or_fn_0x12355c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(moveInstanceAtIndex:toIndex:), arg2, (arg2 - 1));
}

// [0x12356c..0x12357c]
DYVal hook_or_fn_0x12356c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(moveInstanceAtIndex:toIndex:), arg2, (arg2 + 1));
}

// [0x12357c..0x123588]
DYVal hook_or_fn_0x12357c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(removeInstanceAtIndex:), arg2);
}

// [0x123588..0x123620] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x123588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg0[0x30]);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r3 = DYMsg(arg0[0x28], @selector(instanceId));
    r4 = DYMsg(arg0[0x20], @selector(updateNativeConfig:forInstanceId:), r2, r3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x12361c;
    return r1;

label_0x12361c: ;
    return (DYVal)DYVal();
}

// [0x123620..0x123660]
DYVal hook_or_fn_0x123620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19, v4;
    r1 = DYMsg(arg0, @selector(instanceId));
    r2 = DYMsg(v19, @selector(setCustomHeight:widthPercent:forInstanceId:), r1, arg3, v4);
    return r1;
}

// [0x123660..0x1236e4] // Refs: TKKSConfig
DYVal hook_or_fn_0x123660(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(cardId));
    r2 = DYMsg(v19, @selector(addInstanceOfCardId:), r1);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(headerMode));
    if (r4 != 2) goto label_0x1236c0;
    return r3;

label_0x1236c0: ;
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setHeaderMode:), 2);
    return r5;
}

// [0x1236e4..0x123794]
DYVal hook_or_fn_0x1236e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x30;
    r1 = DYMsg(arg1, @selector(performAsCurrentTraitCollection:), &local_0x0);
    r2 = __Block_object_dispose(&local_0x30, 8, &local_0x0, arg3);
    return &local_0x30[0x28];
    r3 = __Block_object_dispose(&local_0x30, 8, &local_0x0, arg3);
    r4 = __Unwind_Resume(&local_0x30[0x28], 8, &local_0x0, arg3);
    return (DYVal)DYVal();
}

// [0x123794..0x123798]
DYVal hook_or_fn_0x123794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x123798..0x12379c]
DYVal hook_or_fn_0x123798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x12379c..0x123820] // Refs: UIGraphicsImageRenderer
DYVal hook_or_fn_0x12379c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), arg2);
    r2 = DYMsg(r1, @selector(imageWithActions:), &local_0x8);
    *(arg0[0x28][0x8] + 0x28) = r2;
    return r1;
}

// [0x123820..0x123918] // Refs: DAITheme, UIBezierPath
DYVal hook_or_fn_0x123820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r3 = DYMsg(r2, @selector(setFill));
    r4 = DYMsg(r1, @selector(fill));
    r5 = hook_or_fn_0x123918(arg0[0x20], arg1, arg2, arg3);
    if (!r5) goto label_0x123908;
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r7 = DYMsg(r5, @selector(imageWithTintColor:renderingMode:), r6, 1);
    r8 = DYMsg(r7, @selector(size));
    if (14 <= 0.0) goto label_0x1238ec;
    if (0.0 <= 0.0) goto label_0x1238ec;

label_0x1238ec: ;
    r9 = DYMsg(r7, @selector(drawInRect:), v2);
    return r1;

label_0x123908: ;
    return (DYVal)DYVal();
}

// [0x123918..0x123994] // Refs: UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x123918(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, arg3);
    r2 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), arg0, r1);
    r3 = DYMsg(r2, @selector(imageWithRenderingMode:), 2);
    return r3;
}

#pragma mark - @implementation TKKSCardStudioViewController

@implementation TKKSCardStudioViewController

// [0x12052c..0x1205f8]
- (void)reloadStoreData {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("TKKSCardRepository"), @selector(shared));
    r2 = DYMsg(r1, @selector(reloadCatalogFromDisk));
    r3 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r4 = DYMsg(r3, @selector(builtinOnlyTemplates));
    self->_builtinTemplates = r4;
    r5 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r6 = DYMsg(r5, @selector(externalOnlyTemplates));
    self->_externalTemplates = r6;
    r7 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r8 = DYMsg(r7, @selector(activeInstances));
    self->_instances = r8;
    return;
}

// [0x1205f8..0x120668]
- (void)refreshPreviewLive {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(previewOverlay));
    if (!r1) goto label_0x120660;
    r2 = DYMsg(self, @selector(previewOverlay));
    r3 = DYMsg(r2, @selector(applyConfigChanges));
    r4 = DYMsg(self, @selector(previewOverlay));
    r5 = DYMsg(r4, @selector(reloadAllData));
    DYMsg(self, @selector(updateStageHintText));
    return;

label_0x120660: ;
    return;
}

// [0x120668..0x12073c]
- (void)updateStageHintText {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(headerMode));
    if (r2 != 2) goto label_0x1206f8;
    r3 = DYMsg(self, @selector(instances));
    r4 = DYMsg(r3, @selector(count));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"整页预览 · 已叠加 %lu 张 · 可滑动");
    r6 = DYMsg(self, @selector(stageHintLabel));
    r7 = DYMsg(r6, @selector(setText:), r5);
    goto label_0x120718;

label_0x1206f8: ;
    r8 = DYMsg(self, @selector(stageHintLabel));
    r9 = DYMsg(r8, @selector(setText:), @"整页预览 · 当前非卡片流模式 · 可滑动");
    r10 = DYMsg(self, @selector(view));
    r11 = DYMsg(r10, @selector(setNeedsLayout));
    return;

label_0x120718: ;
    return;
}

// [0x12073c..0x120d7c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102;
    DYVal local_0x0, local_0x28;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardStudioViewController")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_topBar = r5;
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r7 = DYMsg(self->_topBar, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(addSubview:), self->_topBar);
    r10 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_backBtn = r10;
    r11 = hook_or_fn_0x123918(@"chevron.left", @selector(viewDidLoad), 1);
    r12 = DYMsg(self->_backBtn, @selector(setImage:forState:), r11, 0);
    r13 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r14 = DYMsg(self->_backBtn, @selector(setTintColor:), r13);
    r15 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r16 = DYMsg(self->_backBtn, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(self->_backBtn, @selector(layer));
    r18 = DYMsg(r17, @selector(setCornerRadius:), 18);
    r19 = DYMsg(self->_backBtn, @selector(layer));
    r20 = DYMsg(r19, @selector(setBorderWidth:), 0.5);
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r22 = DYMsg(r21, @selector(CGColor));
    r23 = DYMsg(self->_backBtn, @selector(layer));
    r24 = DYMsg(r23, @selector(setBorderColor:), r22);
    r25 = DYMsg(self->_backBtn, @selector(addTarget:action:forControlEvents:), self, @selector(closeSelf), 64);
    r26 = DYMsg(self->_topBar, @selector(addSubview:), self->_backBtn);
    r27 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_titleLabel = r27;
    r28 = DYMsg(self->_titleLabel, @selector(setText:), @"消息页卡片工坊");
    r29 = DYMsg(self->_titleLabel, @selector(setTextAlignment:), 1);
    r30 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(closeSelf));
    r31 = DYMsg(self->_titleLabel, @selector(setFont:), r30);
    r32 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r33 = DYMsg(self->_titleLabel, @selector(setTextColor:), r32);
    r34 = DYMsg(self->_topBar, @selector(addSubview:), self->_titleLabel);
    r35 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_fullPreviewBtn = r35;
    r36 = DYMsg(self->_fullPreviewBtn, @selector(setTitle:forState:), @"全屏预览", 0);
    r37 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r38 = DYMsg(self->_fullPreviewBtn, @selector(setTitleColor:forState:), r37, 0);
    r39 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r40 = DYMsg(self->_fullPreviewBtn, @selector(setBackgroundColor:), r39);
    r41 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r39, 0);
    r42 = DYMsg(self->_fullPreviewBtn, @selector(titleLabel));
    r43 = DYMsg(r42, @selector(setFont:), r41);
    r44 = DYMsg(self->_fullPreviewBtn, @selector(layer));
    r45 = DYMsg(r44, @selector(setCornerRadius:), 16);
    r46 = DYMsg(self->_fullPreviewBtn, @selector(layer));
    r47 = DYMsg(r46, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r48 = DYMsg(self->_fullPreviewBtn, @selector(addTarget:action:forControlEvents:), self, @selector(openFullScreenPreview), 64);
    r49 = DYMsg(self->_topBar, @selector(addSubview:), self->_fullPreviewBtn);
    r50 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_stageCard = r50;
    r51 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r52 = DYMsg(self->_stageCard, @selector(setBackgroundColor:), r51);
    r53 = DYMsg(self->_stageCard, @selector(layer));
    r54 = DYMsg(r53, @selector(setCornerRadius:), 22);
    r55 = DYMsg(self->_stageCard, @selector(layer));
    r56 = DYMsg(r55, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r57 = DYMsg(self->_stageCard, @selector(layer));
    r58 = DYMsg(r57, @selector(setBorderWidth:), 0.5);
    r59 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r60 = DYMsg(r59, @selector(CGColor));
    r61 = DYMsg(self->_stageCard, @selector(layer));
    r62 = DYMsg(r61, @selector(setBorderColor:), r60);
    r63 = DYMsg(self->_stageCard, @selector(setClipsToBounds:), 1);
    r64 = DYMsg(self, @selector(view));
    r65 = DYMsg(r64, @selector(addSubview:), self->_stageCard);
    r66 = DYMsg(DYMsg(objc_getClass("TKKSMessageOverlayView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 390, 420));
    self->_previewOverlay = r66;
    r67 = DYMsg(self->_stageCard, @selector(addSubview:), self->_previewOverlay);
    r68 = hook_or_fn_0x11f7ec(self->_previewOverlay, @selector(viewDidLoad), self->_previewOverlay, @selector(openFullScreenPreview));
    r69 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_stageHintLabel = r69;
    r70 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_previewOverlay, @selector(openFullScreenPreview));
    r71 = DYMsg(self->_stageHintLabel, @selector(setFont:), r70);
    r72 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r73 = DYMsg(self->_stageHintLabel, @selector(setTextColor:), r72);
    r74 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r72, @selector(openFullScreenPreview));
    r75 = DYMsg(self->_stageHintLabel, @selector(setBackgroundColor:), r74);
    r76 = DYMsg(self->_stageHintLabel, @selector(setTextAlignment:), 1);
    r77 = DYMsg(self->_stageHintLabel, @selector(layer));
    r78 = DYMsg(r77, @selector(setCornerRadius:), 10);
    r79 = DYMsg(self->_stageHintLabel, @selector(setClipsToBounds:), 1);
    r80 = DYMsg(self->_stageHintLabel, @selector(setUserInteractionEnabled:), 0);
    r81 = DYMsg(self->_stageCard, @selector(addSubview:), self->_stageHintLabel);
    r82 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, @selector(openFullScreenPreview));
    self->_tableView = r82;
    r83 = DYMsg(self->_tableView, @selector(setDataSource:), self);
    r84 = DYMsg(self->_tableView, @selector(setDelegate:), self);
    r85 = DYMsg(self->_tableView, @selector(setShowsVerticalScrollIndicator:), 0);
    r86 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToTableView:), self->_tableView);
    r87 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 1, 8));
    r88 = DYMsg(self->_tableView, @selector(setTableHeaderView:), r87);
    r89 = DYMsg(self, @selector(view));
    r90 = DYMsg(r89, @selector(addSubview:), self->_tableView);
    *&local_0x28 = /* weak */ self;
    r91 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r92 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r93 = DYMsg(r91, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSUnifiedCardsDidChangeNotification", 0, r92, &local_0x0);
    self->_storeObserver = r93;
    r94 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r95 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r96 = DYMsg(r94, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSExternalCardsDidChangeNotification", 0, r95, &local_0x0);
    self->_extObserver = r96;
    r97 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r98 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r99 = DYMsg(r97, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSConfigDidChangeNotification", 0, r98, &local_0x0);
    self->_cfgObserver = r99;
    r100 = DYMsg(self, @selector(reloadStoreData));
    r101 = DYMsg(self, @selector(updateStageHintText));
    return;
    r102 = __Unwind_Resume(&local_0x28, &local_0x28, @"TKKSConfigDidChangeNotification", 0);
    return;
}

// [0x120d7c..0x120df8]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardStudioViewController")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    r4 = DYMsg(self, @selector(reloadStoreData));
    r5 = DYMsg(self, @selector(tableView));
    r6 = DYMsg(r5, @selector(reloadData));
    r7 = DYMsg(self, @selector(refreshPreviewLive));
    return;
}

// [0x120df8..0x120e40]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardStudioViewController")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(previewOverlay));
    r3 = DYMsg(r2, @selector(setOverlayVisibleOnScreen:), 1);
    return;
}

// [0x120e40..0x120e88]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardStudioViewController")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self, @selector(previewOverlay));
    r3 = DYMsg(r2, @selector(setOverlayVisibleOnScreen:), 0);
    return;
}

// [0x120e88..0x120f60]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(previewOverlay));
    r2 = DYMsg(r1, @selector(setOverlayVisibleOnScreen:), 0);
    if (!self->_storeObserver) goto label_0x120ee8;
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(removeObserver:), self->_storeObserver);

label_0x120ee8: ;
    if (!self->_extObserver) goto label_0x120f14;
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(removeObserver:), self->_extObserver);

label_0x120f14: ;
    if (!self->_cfgObserver) goto label_0x120f40;
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(r7, @selector(removeObserver:), self->_cfgObserver);

label_0x120f40: ;
    r9 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardStudioViewController")), @selector(dealloc));
    return;
}

// [0x120f60..0x1211ac]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x30;
    double d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardStudioViewController")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    if (d8 > 40) goto label_0x12118c;
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(safeAreaInsets));
    r10 = DYMsg(self->_topBar, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r11 = DYMsg(self->_backBtn, @selector(setFrame:), CGRectMake(16, (d10 + 8), 36, d3));
    r12 = DYMsg(self->_fullPreviewBtn, @selector(setFrame:), CGRectMake(((d8 + -16) + -76), 10, 76, d3));
    r13 = DYMsg(self->_titleLabel, @selector(setFrame:), CGRectMake(64, 10, (d8 + -160), d3));
    r14 = DYMsg(self->_stageCard, @selector(setFrame:), CGRectMake(16, ((d10 + 52) + 6), (d8 + -160), d3));
    r15 = DYMsg(self->_previewOverlay, @selector(setTransform:), &local_0x30);
    r16 = DYMsg(self->_previewOverlay, @selector(setBounds:), &local_0x30);
    r17 = DYMsg(self->_previewOverlay, @selector(setCenter:), &local_0x30);
    r18 = DYCallSDK(CGAffineTransformMakeScale, r17, @selector(viewDidLayoutSubviews), &local_0x30);
    r19 = DYMsg(self->_previewOverlay, @selector(setTransform:), &local_0x30);
    r20 = DYMsg(self->_stageHintLabel, @selector(sizeThatFits:), &local_0x30);
    r21 = DYMsg(self->_stageHintLabel, @selector(setFrame:), CGRectMake((((d8 + -32) - 18) + -10), (32 + -28), 18, 20));
    r22 = DYMsg(self->_stageCard, @selector(frame));
    r23 = DYCallSDK(CGRectGetMaxY, r22, @selector(viewDidLayoutSubviews), &local_0x30);
    r24 = DYMsg(self->_tableView, @selector(setFrame:), CGRectMake(0.0, ((((d8 + -32) - 18) + -10) + 6), 0.0, 20));

label_0x12118c: ;
    return;
}

// [0x1211ac..0x121244]
- (void)closeSelf {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(navigationController));
    if (!r1) goto label_0x121238;
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(count));
    if (r4 < 2) goto label_0x121238;
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(popViewControllerAnimated:), 1);
    return;
    DYMsg(r5, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;

label_0x121238: ;
    return;
}

// [0x121244..0x121278]
- (void)openFullScreenPreview {
    DYVal r1, r2, r3;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSCardStudioFullPreviewVC"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setModalPresentationStyle:), 0);
    r3 = DYMsg(self, @selector(presentViewController:animated:completion:), r1, 1, 0);
    return;
}

// [0x121278..0x121368]
- (void)showImportResultAlert:(id)showImportResultAlert {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!showImportResultAlert) goto label_0x121364;
    r1 = DYMsg(showImportResultAlert, @selector(autoAddedCount));
    if (!r1) goto label_0x1212e0;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(headerMode));
    if (r3 == 2) goto label_0x1212e0;
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(setHeaderMode:), 2);

label_0x1212e0: ;
    r6 = DYMsg(showImportResultAlert, @selector(importedCount));
    r7 = DYMsg(showImportResultAlert, @selector(importedCount));
    r8 = DYMsg(showImportResultAlert, @selector(summaryText));
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), self, ((r6 == 0) ? DYVal(@"info.circle" ) : DYVal(@"checkmark.circle")), ((r7 == 0) ? DYVal(@"导入提示" ) : DYVal(@"外置卡片导入完成")), r8, @"知道了", 0, @"外置卡片导入完成", @"导入提示");
    return;

label_0x121364: ;
    return;
}

// [0x121368..0x121370]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 5;
}

// [0x121370..0x1213ec]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    if (numberOfRowsInSection < 2) goto label_0x1213ac;
    if (numberOfRowsInSection == 3) goto label_0x1213b4;
    if (numberOfRowsInSection != 2) goto label_0x1213cc;
    goto label_0x1213bc;

label_0x1213ac: ;
    goto label_0x1213dc;

label_0x1213b4: ;
    r1 = DYMsg(3->_externalTemplates, @selector(count));
    goto label_0x1213dc;

label_0x1213cc: ;
    r2 = DYMsg(((r1 > 1) ? r1 : (0 + 1))->_builtinTemplates, @selector(count));
    return r2;

label_0x1213bc: ;
label_0x1213dc: ;
    return (NSInteger)DYVal();
}

// [0x1213ec..0x1214bc]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3, r4;
    DYVal v2;
    if (titleForHeaderInSection > 3) goto label_0x12147c;
    return ((0x121430 + (DYVal(0x5c2236)[titleForHeaderInSection] << 2)))(tableView, _cmd, tableView, titleForHeaderInSection);
    goto label_0x1214ac;
    r1 = DYMsg(self->_instances, @selector(count));
    goto label_0x121498;
    r2 = DYMsg(self->_externalTemplates, @selector(count));
    goto label_0x121498;
    r3 = DYMsg(self->_builtinTemplates, @selector(count));

label_0x121498: ;
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), v2);
    return r4;

label_0x12147c: ;
label_0x1214ac: ;
    return (id)DYVal();
}

// [0x1214bc..0x121618]
- (id)makeAddPillButtonWithTitle:(id)title enabled:(BOOL)enabled tag:(NSInteger)tag {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r2 = DYMsg(r1, @selector(setTitle:forState:), title, 0);
    r3 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), title, 0);
    r4 = DYMsg(r1, @selector(titleLabel));
    r5 = DYMsg(r4, @selector(setFont:), r3);
    if (!enabled) goto label_0x121554;
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    goto label_0x121560;

label_0x121554: ;
    r7 = DYMsg(v0, @selector(monoSoftBg));
    r8 = DYMsg(r1, @selector(setBackgroundColor:), r7);
    if (!(enabled & 1)) goto label_0x121588;
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    goto label_0x12159c;

label_0x121588: ;
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r11 = DYMsg(r1, @selector(setTitleColor:forState:), r10, 0);
    r12 = DYMsg(r1, @selector(setEnabled:), enabled);
    r13 = DYMsg(r1, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerRadius:), 14);
    r15 = DYMsg(r1, @selector(layer));
    r16 = DYMsg(r15, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r17 = DYMsg(r1, @selector(setFrame:), CGRectMake(0.0, 0.0, 68, 28));
    r18 = DYMsg(r1, @selector(setTag:), tag);
    r19 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), self, @selector(addTemplateTapped:), 64);
    return r1;

label_0x121560: ;
label_0x12159c: ;
    return (id)DYVal();
}

// [0x121618..0x122014]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r65, r66;
    DYVal r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r78, r79, r80, r81, r82, r83;
    DYVal r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98, r99;
    DYVal r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113, r114, r115;
    DYVal r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129, r130, r131;
    DYVal r132, tmp27, tmp64, tmp77;
    DYVal v0, v2, v3, v4;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r2, 0);
    r5 = DYMsg(r1, @selector(textLabel));
    r6 = DYMsg(r5, @selector(setFont:), r4);
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r8 = DYMsg(r1, @selector(textLabel));
    r9 = DYMsg(r8, @selector(setTextColor:), r7);
    r10 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r7, 0);
    r11 = DYMsg(r1, @selector(detailTextLabel));
    r12 = DYMsg(r11, @selector(setFont:), r10);
    r13 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r14 = DYMsg(r1, @selector(detailTextLabel));
    r15 = DYMsg(r14, @selector(setTextColor:), r13);
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r17 = DYMsg(r1, @selector(setTintColor:), r16);
    r18 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r19 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r19) goto label_0x1217f0;
    r20 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r20 != 1) goto label_0x121818;
    r21 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r22 = DYMsg(r21, @selector(headerMode));
    r23 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r24 = DYMsg(r23, @selector(hideBuiltinMessageGroups));
    r25 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r25) goto label_0x121a84;
    r26 = DYMsg(cellForRowAtIndexPath, @selector(row));
    tmp27 = ((r26 == 1) ? ((r24 != 0) ? DYVal(@"eye.slash.fill" ) : DYVal(@"eye.slash")) : @"arrow.counterclockwise");
    goto label_0x121a9c;
    r28 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r28) goto label_0x1219c0;
    r29 = DYMsg(cellForRowAtIndexPath, @selector(row));
    goto label_0x1219c8;
    r30 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r30 != 2) goto label_0x1218c8;
    r31 = DYMsg(self->_instances, @selector(count));
    if (!r31) goto label_0x121d3c;
    r32 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r33 = DYMsg(self->_instances, @selector(objectAtIndexedSubscript:), r32);
    r34 = DYMsg(r33, @selector(cardId));
    r35 = DYMsg(r18, @selector(templateForCardId:), r34);
    r36 = DYMsg(r35, @selector(engine));
    r37 = DYMsg(r36, @selector(isEqualToString:), @"html");
    r38 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r35) goto label_0x121d80;
    r39 = DYMsg(r35, @selector(name));
    goto label_0x121d90;
    r40 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r40 != 3) goto label_0x121c14;
    r41 = DYMsg(((TKKSCardStudioViewController *)(id)DYVal(r33))->_externalTemplates, @selector(count));
    if (!r41) goto label_0x121f1c;
    r42 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r43 = DYMsg(((TKKSCardStudioViewController *)(id)DYVal(r33))->_externalTemplates, @selector(objectAtIndexedSubscript:), r42);
    r44 = DYMsg(r43, @selector(cardId));
    r45 = DYMsg(r18, @selector(instanceCountForCardId:), r44);
    r46 = DYMsg(r43, @selector(name));
    r47 = DYMsg(r1, @selector(textLabel));
    r48 = DYMsg(r47, @selector(setText:), r46);
    r49 = DYMsg(r43, @selector(summary));
    r50 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已叠加 %lu 张 · %@");
    r51 = DYMsg(r1, @selector(detailTextLabel));
    r52 = DYMsg(r51, @selector(setText:), r50);
    r53 = DYMsg(cellForRowAtIndexPath, @selector(row));
    goto label_0x121d18;

label_0x1219c0: ;
    r54 = DYMsg(r33, @selector(traitCollection));
    r55 = hook_or_fn_0x1236e4(@"globe", r54);
    r56 = DYMsg(r1, @selector(imageView));
    r57 = DYMsg(r56, @selector(setImage:), r55);
    r58 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r58) goto label_0x121a58;
    r59 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r60 = DYMsg(r1, @selector(textLabel));
    if (r59 != 1) goto label_0x121b3c;
    r61 = DYMsg(r60, @selector(setText:), @"扫描 Import 导入目录（零弹窗）");
    goto label_0x121b50;

label_0x121a58: ;
    r62 = DYMsg(r1, @selector(textLabel));
    r63 = DYMsg(r62, @selector(setText:), @"本机 Safari 网页导入");
    goto label_0x121b50;

label_0x121a84: ;
    tmp64 = ((@"支持多选 .naiwacard 或仅含此格式的 ZIP 合集" == 2) ? DYVal(@"checkmark.circle.fill" ) : DYVal(@"rectangle.stack"));
    r65 = DYMsg(r62, @selector(traitCollection));
    r66 = hook_or_fn_0x1236e4(tmp64, r65);
    r67 = DYMsg(r1, @selector(imageView));
    r68 = DYMsg(r67, @selector(setImage:), r66);
    r69 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r69) goto label_0x121b74;
    r70 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r70 != 1) goto label_0x121bc0;
    r71 = DYMsg(r1, @selector(textLabel));
    r72 = DYMsg(r71, @selector(setText:), ((r55 != 0) ? DYVal(@"已关闭内置分组与筛选栏（点此恢复）" ) : DYVal(@"关闭消息页内置分组卡片与筛选栏")));
    goto label_0x121bec;

label_0x121b3c: ;
    r73 = DYMsg(@"配合外置分组卡使用时关闭下方分组避免重复", @selector(setText:), @"系统文件选择器导入");
    r74 = DYMsg(r1, @selector(detailTextLabel));
    r75 = DYMsg(r74, @selector(setText:), @"从「文件」选择单卡或合集");
    goto label_0x121c04;

label_0x121b74: ;
    r76 = DYMsg(r1, @selector(textLabel));
    tmp77 = ((@"从「文件」选择单卡或合集" == 2) ? DYVal(@"点击关闭并切回经典顶部组件；也可在消息列表预览中自由切换" ) : DYVal(@"内置卡 + 外置 .naiwacard 同屏任意混排与无限叠加"));
    r78 = DYMsg(r76, @selector(setText:), ((@"从「文件」选择单卡或合集" == 2) ? DYVal(@"已启用「统一无限卡片流」（点此关闭）" ) : DYVal(@"一键启用消息页「统一无限卡片流」")));
    goto label_0x121bec;

label_0x121bc0: ;
    r79 = DYMsg(r1, @selector(textLabel));
    r80 = DYMsg(r79, @selector(setText:), @"恢复默认 5 卡经典手账排布");

label_0x121bec: ;
    r81 = DYMsg(r1, @selector(detailTextLabel));
    r82 = DYMsg(r81, @selector(setText:), @"重置为：原生日常 + Pieces + 气泡墙 + 纪念日 + 倒计时");

label_0x121c04: ;
    r83 = DYMsg(r1, @selector(setAccessoryType:), 1);
    goto label_0x121ffc;

label_0x121c14: ;
    r84 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r85 = DYMsg(@"重置为：原生日常 + Pieces + 气泡墙 + 纪念日 + 倒计时"->_builtinTemplates, @selector(objectAtIndexedSubscript:), r84);
    r86 = DYMsg(r85, @selector(cardId));
    r87 = DYMsg(r18, @selector(instanceCountForCardId:), r86);
    r88 = DYMsg(r85, @selector(cardId));
    r89 = DYMsg(r18, @selector(canAddMoreOfCardId:), r88);
    r90 = DYMsg(r85, @selector(name));
    r91 = DYMsg(r1, @selector(textLabel));
    r92 = DYMsg(r91, @selector(setText:), r90);
    r93 = DYMsg(r85, @selector(summary));
    r94 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已添加 %lu 张 · %@");
    r95 = DYMsg(r1, @selector(detailTextLabel));
    r96 = DYMsg(r95, @selector(setText:), r94);
    r97 = DYMsg(cellForRowAtIndexPath, @selector(row));

label_0x121d18: ;
    r98 = DYMsg(v0, @selector(makeAddPillButtonWithTitle:enabled:tag:), v2, v3, v4);
    r99 = DYMsg(r1, @selector(setAccessoryView:), r98);
    goto label_0x121ff8;

label_0x121d3c: ;
    r100 = DYMsg(r1, @selector(textLabel));
    r101 = DYMsg(r100, @selector(setText:), @"当前卡片流为空");
    r102 = DYMsg(r1, @selector(detailTextLabel));
    goto label_0x121f5c;

label_0x121d80: ;
    r103 = DYMsg(r102, @selector(cardId));

label_0x121d90: ;
    r104 = DYMsg(((r89 != 0) ? DYVal(@"＋ 添加" ) : DYVal(@"限1张")), @selector(stringWithFormat:), @"#%ld  %@%@");
    r105 = DYMsg(r1, @selector(textLabel));
    r106 = DYMsg(r105, @selector(setText:), r104);
    if (!(r89 & 1)) goto label_0x121e30;
    r107 = DYMsg(r102, @selector(widthPercent));
    r108 = DYMsg(r102, @selector(glassMode));
    r109 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"外置独立实例 · 宽 %.0.0f%% · %@");
    goto label_0x121e4c;

label_0x121e30: ;
    r110 = DYMsg(r102, @selector(usesLegacyConfig));

label_0x121e4c: ;
    r111 = DYMsg(r102, @selector(cardId));
    r112 = DYMsg(r111, @selector(isEqualToString:), @"builtin_couple_board");
    if (!r112) goto label_0x121fc8;
    r113 = DYMsg(r102, @selector(usesLegacyConfig));
    if ((r113 & 1)) goto label_0x121fc8;
    r114 = DYMsg(r102, @selector(nativeConfig));
    r115 = DYMsg(r114, @selector(objectForKeyedSubscript:), @"style");
    if (!r115) goto label_0x121fcc;
    r116 = DYMsg(r102, @selector(nativeConfig));
    r117 = DYMsg(r116, @selector(objectForKeyedSubscript:), @"style");
    r118 = DYMsg(r117, @selector(integerValue));
    if (((r118 >> 63) & 1)) goto label_0x121f98;
    r119 = DYMsg(@[@"羁绊纪念日", @"时光胶囊", @"今日运势", @"心情电台", @"习惯打卡", @"液态时钟"], @selector(count));
    if (r118 >= r119) goto label_0x121f98;
    r120 = DYMsg(@[@"羁绊纪念日", @"时光胶囊", @"今日运势", @"心情电台", @"习惯打卡", @"液态时钟"], @selector(objectAtIndexedSubscript:), r118);
    goto label_0x121fa0;

label_0x121f1c: ;
    r121 = DYMsg(r1, @selector(textLabel));
    r122 = DYMsg(r121, @selector(setText:), @"暂未导入外置 .naiwacard 卡片");
    r123 = DYMsg(r1, @selector(detailTextLabel));

label_0x121f5c: ;
    r124 = DYMsg(v0, @selector(setText:), v2);
    r125 = DYMsg(((r110 != 0) ? DYVal(@"内置主实例（沿用全局配置）" ) : DYVal(@"内置独立实例（专属文案与图片）"))[0xd08], @selector(secondaryText));
    r126 = DYMsg(r1, @selector(textLabel));
    r127 = DYMsg(r126, @selector(setTextColor:), r125);
    r128 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    goto label_0x121c0c;

label_0x121f98: ;

label_0x121fa0: ;
    r129 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"独立实例 · 样式：%@");

label_0x121fcc: ;
    r130 = DYMsg(r1, @selector(detailTextLabel));
    r131 = DYMsg(r130, @selector(setText:), r129);
    r132 = DYMsg(r1, @selector(setAccessoryType:), 1);

label_0x121ff8: ;
    return r1;

label_0x1217f0: ;
label_0x121818: ;
label_0x1218c8: ;
label_0x1219c8: ;
label_0x121a9c: ;
label_0x121b50: ;
label_0x121c0c: ;
label_0x121fc8: ;
label_0x121ffc: ;
    return (id)DYVal();
}

// [0x122014..0x122164]
- (void)addTemplateTapped:(id)addTemplateTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0, v2;
    r1 = DYMsg(addTemplateTapped, @selector(tag));
    r2 = DYMsg(addTemplateTapped, @selector(tag));
    if (r1 < 0x2710) goto label_0x122070;
    if (r2 < 0x2710) goto label_0x122150;
    r3 = DYMsg(self->_externalTemplates, @selector(count));
    if ((r2 + -10000) >= r3) goto label_0x122150;
    goto label_0x12209c;

label_0x122070: ;
    if (((v0 >> 63) & 1)) goto label_0x122150;
    r4 = DYMsg(addTemplateTapped, @selector(tag));
    r5 = DYMsg(self->_builtinTemplates, @selector(count));
    if (r4 >= r5) goto label_0x122150;
    r6 = DYMsg(addTemplateTapped, @selector(tag));

label_0x12209c: ;
    r7 = DYMsg(v0, @selector(objectAtIndexedSubscript:), v2);
    if (!r7) goto label_0x122154;
    r8 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r9 = DYMsg(r7, @selector(cardId));
    r10 = DYMsg(r8, @selector(addInstanceOfCardId:), r9);
    if (!r10) goto label_0x122154;
    r11 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r12 = DYMsg(r11, @selector(headerMode));
    if (r12 == 2) goto label_0x122134;
    r13 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r14 = DYMsg(r13, @selector(setHeaderMode:), 2);

label_0x122134: ;
    r15 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r16 = DYMsg(r15, @selector(impactOccurred));
    goto label_0x122154;

label_0x122150: ;
    return;

label_0x122154: ;
    return;
}

// [0x122164..0x122d9c] // Keys: DYInsDYskinMsgHeaderMode, DYInsDYskinPrevHeaderModeBeforeFullBoard
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103;
    DYVal local_0x100, local_0x138, local_0x168, local_0x1a0, local_0x1d0, local_0x1f8, local_0x228, local_0x260, local_0x38, local_0x68, local_0x98, local_0xc8;
    DYVal stack_chk_guard, v0, v29, v8;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    *(v29 - 0x98) = /* weak */ self;
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (!r3) goto label_0x12226c;
    r4 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r4 != 1) goto label_0x1222e0;
    r5 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (!r5) goto label_0x12261c;
    r6 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r6 != 1) goto label_0x1226e4;
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(hideBuiltinMessageGroups));
    r9 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r10 = DYMsg(r9, @selector(setHideBuiltinMessageGroups:), didSelectRowAtIndexPath);
    r11 = DYMsg(self, @selector(tableView));
    r12 = DYMsg(objc_getClass("NSIndexSet"), @selector(indexSetWithIndex:), 1);
    r13 = DYMsg(r11, @selector(reloadSections:withRowAnimation:), r12, 5);
    r14 = DYMsg(self, @selector(refreshPreviewLive));
    goto label_0x122cc4;
    r15 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (!r15) goto label_0x1225c0;
    r16 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r16 != 1) goto label_0x12268c;
    r17 = DYMsg(objc_getClass("TKKSCardRepository"), @selector(shared));
    r18 = DYMsg(r17, @selector(scanImportDirectoryWithCompletion:), (v29 - 0xe8));
    goto label_0x122cc4;
    r19 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r19 != 3) goto label_0x1224ec;
    r20 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r21 = DYMsg(((TKKSCardStudioViewController *)(id)DYVal(r17))->_externalTemplates, @selector(count));
    if (r20 >= r21) goto label_0x122cc4;
    r22 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r23 = DYMsg(((TKKSCardStudioViewController *)(id)DYVal(r17))->_externalTemplates, @selector(objectAtIndexedSubscript:), r22);
    r24 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"实时预览此卡片效果", 0, &local_0x228);
    r25 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"＋ 添加一张到消息页（可无限叠加）", 1, &local_0x1f8);
    r26 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"彻底删除此外置卡片模板", 2, &local_0x1d0);
    r27 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r28 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 4);
    r29 = DYMsg(r23, @selector(name));
    r30 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r17, @"square.stack.3d.up", r29, @"外置卡片模板预览与管理", r28);
    goto label_0x122cc4;
    r31 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r31 != 4) goto label_0x1226f0;
    r32 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r33 = DYMsg(((TKKSCardStudioViewController *)(id)DYVal(r17))->_builtinTemplates, @selector(objectAtIndexedSubscript:), r32);
    r34 = DYMsg(r33, @selector(cardId));
    r35 = DYMsg(r2, @selector(canAddMoreOfCardId:), r34);
    if (!r35) goto label_0x1225b8;
    r36 = DYMsg(r33, @selector(cardId));
    r37 = DYMsg(r2, @selector(addInstanceOfCardId:), r36);
    r38 = DYMsg(objc_getClass("DAITheme")[0xd70], @selector(shared));
    r39 = DYMsg(r38, @selector(headerMode));
    if (((r39 == 2) & 1)) goto label_0x1225a0;
    r40 = DYMsg(objc_getClass("DAITheme")[0xd70], @selector(shared));
    r41 = DYMsg(r40, @selector(setHeaderMode:), 2);

label_0x1225a0: ;
    r42 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r43 = DYMsg(r42, @selector(impactOccurred));
    goto label_0x122cc4;

label_0x1225c0: ;
    r44 = DYMsg(objc_getClass("TKKSCardRepository"), @selector(shared));
    r45 = DYMsg(r44, @selector(openLocalSafariImporterWithCompletion:), (v29 - 0xc0));
    goto label_0x122cc4;

label_0x12261c: ;
    r46 = DYMsg(objc_getClass("DAITheme")[0xd70], @selector(shared));
    r47 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r48 = DYMsg(r46, @selector(headerMode));
    if (r48 != 2) goto label_0x122b98;
    r49 = DYMsg(r47, @selector(integerForKey:), @"DYInsDYskinPrevHeaderModeBeforeFullBoard");
    r50 = DYMsg(r46, @selector(setHeaderMode:), ((r49 == 2) ? 0 : @selector(iconOnlyMode)));
    r51 = DYMsg(r47, @selector(setInteger:forKey:), ((r49 == 2) ? 0 : @selector(iconOnlyMode)), @"DYInsDYskinMsgHeaderMode");
    goto label_0x122bcc;

label_0x12268c: ;
    r52 = DYMsg(v0, @selector(shared));
    r53 = DYMsg(r52, @selector(presentSystemDocumentPickerFromViewController:completion:), r44, &local_0x260);
    goto label_0x122cc4;

label_0x1226e4: ;
    r54 = DYMsg(r2, @selector(resetToDefaultBoardInstances));
    goto label_0x122cc4;
    r55 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r56 = DYMsg(((TKKSCardStudioViewController *)(id)DYVal(r44))->_instances, @selector(count));
    if (r55 >= r56) goto label_0x122cc4;
    r57 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r58 = DYMsg(((TKKSCardStudioViewController *)(id)DYVal(r44))->_instances, @selector(objectAtIndexedSubscript:), r57);
    r59 = DYMsg(r58, @selector(cardId));
    r60 = DYMsg(r2, @selector(templateForCardId:), r59);
    r61 = DYMsg(r60, @selector(engine));
    r62 = DYMsg(r61, @selector(isEqualToString:), @"html");
    r63 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r64 = DYMsg(r58, @selector(cardId));
    r65 = DYMsg(r2, @selector(canAddMoreOfCardId:), r64);
    if (!r65) goto label_0x122810;
    r66 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"再复制叠加一张相同卡片", 0, &local_0x1a0);
    r67 = DYMsg(r63, @selector(addObject:), r66);

label_0x122810: ;
    if (!r62) goto label_0x12297c;
    r68 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"单卡放大实时预览", 1, &local_0x168);
    r69 = DYMsg(r63, @selector(addObject:), r68);
    r70 = DYMsg(r58, @selector(glassMode));
    r71 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), ((r70 != 0) ? DYVal(@"切换为纯色卡片背景" ) : DYVal(@"切换为液态玻璃背景")), 1, &local_0x138);
    r72 = DYMsg(r63, @selector(addObject:), r71);
    r73 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"调整高度 / 宽度比例", 1, &local_0x100);
    r74 = DYMsg(r63, @selector(addObject:), r73);

label_0x12297c: ;
    r75 = DYMsg(r58, @selector(cardId));
    r76 = DYMsg(r75, @selector(isEqualToString:), @"builtin_couple_board");
    if (!r76) goto label_0x122a14;
    r77 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"切换此实例手账样式（6 选 1）", 1, &local_0xc8);
    r78 = DYMsg(r63, @selector(addObject:), r77);

label_0x122a14: ;
    if (!v8) goto label_0x122a78;
    r79 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"上移一位", 1, &local_0x98);
    r80 = DYMsg(r63, @selector(addObject:), r79);

label_0x122a78: ;
    r81 = DYMsg(r44[v8], @selector(count));
    if ((r79 + 1) >= r81) goto label_0x122af0;
    r82 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"下移一位", 1, &local_0x68);
    r83 = DYMsg(r63, @selector(addObject:), r82);

label_0x122af0: ;
    r84 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"移除此卡片实例", 2, &local_0x38);
    r85 = DYMsg(r63, @selector(addObject:), r84);
    r86 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r87 = DYMsg(r63, @selector(addObject:), r86);
    if (!r60) goto label_0x122c44;
    r88 = DYMsg(r60, @selector(name));
    goto label_0x122c54;

label_0x122b98: ;
    r89 = DYMsg(r58, @selector(headerMode));
    r90 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(setInteger:forKey:), r89, @"DYInsDYskinPrevHeaderModeBeforeFullBoard");
    r91 = DYMsg(r58, @selector(setHeaderMode:), 2);
    r92 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(setInteger:forKey:), 2, @"DYInsDYskinMsgHeaderMode");

label_0x122bcc: ;
    r93 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(synchronize));
    r94 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r95 = DYMsg(r94, @selector(impactOccurred));
    r96 = DYMsg(r44, @selector(tableView));
    r97 = DYMsg(objc_getClass("NSIndexSet"), @selector(indexSetWithIndex:), 1);
    r98 = DYMsg(r96, @selector(reloadSections:withRowAnimation:), r97, 5);
    r99 = DYMsg(r44, @selector(refreshPreviewLive));
    goto label_0x122cc4;

label_0x122c44: ;
    r100 = DYMsg(r58, @selector(cardId));

label_0x122c54: ;
    r101 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%ld %@");
    r102 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r44, @"slider.horizontal.3", r101, @"独立实例管理", r63);
    if (stack_chk_guard != r60) goto label_0x122ce8;
    return;

label_0x122ce8: ;
    goto label_0x122d8c;
    goto label_0x122d1c;
    goto label_0x122d8c;
    goto label_0x122d88;
    goto label_0x122d88;
    goto label_0x122d8c;
    goto label_0x122d88;
    goto label_0x122d88;
    goto label_0x122d8c;
    goto label_0x122d8c;
    goto label_0x122d88;
    goto label_0x122d8c;
    goto label_0x122d8c;
    goto label_0x122d88;
    goto label_0x122d88;
    goto label_0x122d8c;
    goto label_0x122d88;
    goto label_0x122d88;
    goto label_0x122d88;

label_0x122d88: ;
    goto label_0x122d98;
    r103 = __Unwind_Resume((v29 - 0x98));

label_0x12226c: ;
label_0x1222e0: ;
label_0x1224ec: ;
label_0x1225b8: ;
label_0x1226f0: ;
label_0x122cc4: ;
label_0x122d1c: ;
label_0x122d8c: ;
label_0x122d98: ;
    return;
}

// [0x122d9c..0x122da8]
- (id)builtinTemplates {
    return self->_builtinTemplates;
}

// [0x122da8..0x122db4]
- (void)setBuiltinTemplates:(id)builtinTemplates {
    self->_builtinTemplates = builtinTemplates;
    return;
}

// [0x122db4..0x122dc0]
- (id)externalTemplates {
    return self->_externalTemplates;
}

// [0x122dc0..0x122dcc]
- (void)setExternalTemplates:(id)externalTemplates {
    self->_externalTemplates = externalTemplates;
    return;
}

// [0x122dcc..0x122dd8]
- (id)instances {
    return self->_instances;
}

// [0x122dd8..0x122de4]
- (void)setInstances:(id)instances {
    self->_instances = instances;
    return;
}

// [0x122de4..0x122df0]
- (id)topBar {
    return self->_topBar;
}

// [0x122df0..0x122e1c]
- (void)setTopBar:(id)topBar {
    self->_topBar = topBar;
    return;
}

// [0x122e1c..0x122e28]
- (id)backBtn {
    return self->_backBtn;
}

// [0x122e28..0x122e54]
- (void)setBackBtn:(id)backBtn {
    self->_backBtn = backBtn;
    return;
}

// [0x122e54..0x122e60]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x122e60..0x122e8c]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x122e8c..0x122e98]
- (id)fullPreviewBtn {
    return self->_fullPreviewBtn;
}

// [0x122e98..0x122ec4]
- (void)setFullPreviewBtn:(id)fullPreviewBtn {
    self->_fullPreviewBtn = fullPreviewBtn;
    return;
}

// [0x122ec4..0x122ed0]
- (id)stageCard {
    return self->_stageCard;
}

// [0x122ed0..0x122efc]
- (void)setStageCard:(id)stageCard {
    self->_stageCard = stageCard;
    return;
}

// [0x122efc..0x122f08]
- (id)previewOverlay {
    return self->_previewOverlay;
}

// [0x122f08..0x122f34]
- (void)setPreviewOverlay:(id)previewOverlay {
    self->_previewOverlay = previewOverlay;
    return;
}

// [0x122f34..0x122f40]
- (id)stageHintLabel {
    return self->_stageHintLabel;
}

// [0x122f40..0x122f6c]
- (void)setStageHintLabel:(id)stageHintLabel {
    self->_stageHintLabel = stageHintLabel;
    return;
}

// [0x122f6c..0x122f78]
- (id)tableView {
    return self->_tableView;
}

// [0x122f78..0x122fa4]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x122fa4..0x122fb0]
- (id)storeObserver {
    return self->_storeObserver;
}

// [0x122fb0..0x122fdc]
- (void)setStoreObserver:(id)storeObserver {
    self->_storeObserver = storeObserver;
    return;
}

// [0x122fdc..0x122fe8]
- (id)extObserver {
    return self->_extObserver;
}

// [0x122fe8..0x123014]
- (void)setExtObserver:(id)extObserver {
    self->_extObserver = extObserver;
    return;
}

// [0x123014..0x123020]
- (id)cfgObserver {
    return self->_cfgObserver;
}

// [0x123020..0x12304c]
- (void)setCfgObserver:(id)cfgObserver {
    self->_cfgObserver = cfgObserver;
    return;
}


@end
