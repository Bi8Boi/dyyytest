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
    r1 = [(id)*(arg0 + 0x20) showImportResultAlert:arg1];
    return *(arg0 + 0x20);
}

// [0x1230d4..0x123100]
DYVal hook_or_fn_0x1230d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) showImportResultAlert:arg1];
    return *(arg0 + 0x20);
}

// [0x123100..0x12312c]
DYVal hook_or_fn_0x123100(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) showImportResultAlert:arg1];
    return *(arg0 + 0x20);
}

// [0x12312c..0x1231c8] // Refs: TKKSExternalCardPreviewVC
DYVal hook_or_fn_0x12312c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = [[TKKSExternalCardPreviewVC alloc] init];
    r2 = [(id)r1 setCardTemplate:arg0[0x20]];
    r3 = [arg0[0x20] glassMode];
    r4 = [(id)r1 setGlassMode:r3];
    r5 = [(id)r1 setShowAddButton:1];
    r6 = [(id)r1 setOnAddToFeed:&local_0x0];
    r7 = [(id)r1 setModalPresentationStyle:0];
    r8 = [(id)*(arg0 + 0x30) presentViewController:r1 animated:1 completion:0];
    return r1;
}

// [0x1231c8..0x12324c] // Refs: TKKSConfig
DYVal hook_or_fn_0x1231c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v19;
    r1 = [(id)arg0 cardId];
    r2 = [(id)v19 addInstanceOfCardId:r1];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 headerMode];
    if (r4 != 2) goto label_0x123228;
    return r3;

label_0x123228: ;
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 setHeaderMode:2];
    return r5;
}

// [0x12324c..0x123298] // Refs: TKKSCardRepository
DYVal hook_or_fn_0x12324c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSCardRepository shared];
    r2 = [arg0[0x20] cardId];
    r3 = [(id)r1 deleteExternalCardId:r2];
    return r1;
}

// [0x123298..0x1232bc]
DYVal hook_or_fn_0x123298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v8;
    r1 = [(id)v8 duplicateInstanceAtIndex:arg2];
    return r1;
}

// [0x1232bc..0x123314] // Refs: TKKSExternalCardPreviewVC
DYVal hook_or_fn_0x1232bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [[TKKSExternalCardPreviewVC alloc] init];
    r2 = [(id)r1 setCardTemplate:arg0[0x20]];
    r3 = [arg0[0x28] glassMode];
    r4 = [(id)r1 setGlassMode:r3];
    r5 = [(id)r1 setShowAddButton:0];
    r6 = [(id)r1 setModalPresentationStyle:0];
    r7 = [(id)*(arg0 + 0x30) presentViewController:r1 animated:1 completion:0];
    return r1;
}

// [0x123314..0x123360]
DYVal hook_or_fn_0x123314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v20;
    r1 = [(id)arg0 glassMode];
    r2 = [arg0[0x28] instanceId];
    r3 = [(id)v20 setGlassMode:arg2 forInstanceId:r2];
    return r2;
}

// [0x123360..0x123424] // Refs: TKKSCardSizeInputModalVC
DYVal hook_or_fn_0x123360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0;
    r1 = [[TKKSCardSizeInputModalVC alloc] init];
    r2 = [(id)r1 setModalTitle:@"调整外置卡尺寸"];
    r3 = [arg0[0x20] customHeight];
    r4 = [(id)r1 setInitialHeight:@"调整外置卡尺寸"];
    r5 = [arg0[0x20] widthPercent];
    r6 = [(id)r1 setInitialWidthPercent:@"调整外置卡尺寸"];
    r7 = [(id)r1 setModalPresentationStyle:5];
    r8 = [(id)r1 setModalTransitionStyle:2];
    r9 = [(id)r1 setOnSave:&local_0x0];
    r10 = [(id)*(arg0 + 0x30) presentViewController:r1 animated:1 completion:0];
    return r1;
}

// [0x123424..0x12355c] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray
DYVal hook_or_fn_0x123424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = [NSMutableArray array];
    r2 = [@[@"0 · 羁绊纪念日", @"1 · 时光胶囊进度", @"2 · 今日幸运签", @"3 · 心情电台", @"4 · 每日习惯打卡", @"5 · 极简液态时钟"] count];
    if (0 >= r2) goto label_0x1234fc;
    r3 = [@[@"0 · 羁绊纪念日", @"1 · 时光胶囊进度", @"2 · 今日幸运签", @"3 · 心情电台", @"4 · 每日习惯打卡", @"5 · 极简液态时钟"] objectAtIndexedSubscript:0];
    r4 = [DAIInsDialogAction actionWithTitle:r3 style:1 handler:&local_0x8];
    r5 = [(id)r1 addObject:r4];
    goto label_0x123478;
    r6 = [(id)r4 actionWithTitle:@"取消" style:3 handler:0];
    r7 = [(id)r1 addObject:r6];
    r8 = [DAITheme presentInsActionsDialogFromViewController:*(arg0 + 0x30) symbolName:@"sparkles" title:@"选择此卡专属样式" message:@"修改后上方整页预览即时刷新" actions:r1];
    return r1;

label_0x123478: ;
label_0x1234fc: ;
    return (DYVal)DYVal();
}

// [0x12355c..0x12356c]
DYVal hook_or_fn_0x12355c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 moveInstanceAtIndex:arg2 toIndex:(arg2 - 1)];
}

// [0x12356c..0x12357c]
DYVal hook_or_fn_0x12356c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 moveInstanceAtIndex:arg2 toIndex:(arg2 + 1)];
}

// [0x12357c..0x123588]
DYVal hook_or_fn_0x12357c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 removeInstanceAtIndex:arg2];
}

// [0x123588..0x123620] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x123588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSNumber numberWithInteger:arg0[0x30]];
    r2 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r3 = [arg0[0x28] instanceId];
    r4 = [arg0[0x20] updateNativeConfig:r2 forInstanceId:r3];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x12361c;
    return r1;

label_0x12361c: ;
    return (DYVal)DYVal();
}

// [0x123620..0x123660]
DYVal hook_or_fn_0x123620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19, v4;
    r1 = [(id)arg0 instanceId];
    r2 = [(id)v19 setCustomHeight:r1 widthPercent:arg3 forInstanceId:v4];
    return r1;
}

// [0x123660..0x1236e4] // Refs: TKKSConfig
DYVal hook_or_fn_0x123660(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v19;
    r1 = [(id)arg0 cardId];
    r2 = [(id)v19 addInstanceOfCardId:r1];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 headerMode];
    if (r4 != 2) goto label_0x1236c0;
    return r3;

label_0x1236c0: ;
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 setHeaderMode:2];
    return r5;
}

// [0x1236e4..0x123794]
DYVal hook_or_fn_0x1236e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x30;
    r1 = [(id)arg1 performAsCurrentTraitCollection:&local_0x0];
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
    r1 = [[UIGraphicsImageRenderer alloc] initWithSize:arg2];
    r2 = [(id)r1 imageWithActions:&local_0x8];
    *(arg0[0x28][0x8] + 0x28) = r2;
    return r1;
}

// [0x123820..0x123918] // Refs: DAITheme, UIBezierPath
DYVal hook_or_fn_0x123820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    r1 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r2 = [DAITheme monoSoftBg];
    r3 = [(id)r2 setFill];
    r4 = [(id)r1 fill];
    r5 = hook_or_fn_0x123918(arg0[0x20], arg1, arg2, arg3);
    if (!r5) goto label_0x123908;
    r6 = [DAITheme primaryText];
    r7 = [(id)r5 imageWithTintColor:r6 renderingMode:1];
    r8 = [(id)r7 size];
    if (14 <= 0.0) goto label_0x1238ec;
    if (0.0 <= 0.0) goto label_0x1238ec;

label_0x1238ec: ;
    r9 = [(id)r7 drawInRect:v2];
    return r1;

label_0x123908: ;
    return (DYVal)DYVal();
}

// [0x123918..0x123994] // Refs: UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x123918(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:arg3];
    r2 = [UIImage systemImageNamed:arg0 withConfiguration:r1];
    r3 = [(id)r2 imageWithRenderingMode:2];
    return r3;
}

#pragma mark - @implementation TKKSCardStudioViewController

@implementation TKKSCardStudioViewController

// [0x12052c..0x1205f8]
- (void)reloadStoreData {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [TKKSCardRepository shared];
    r2 = [(id)r1 reloadCatalogFromDisk];
    r3 = [TKKSUnifiedCardStore shared];
    r4 = [(id)r3 builtinOnlyTemplates];
    self->_builtinTemplates = r4;
    r5 = [TKKSUnifiedCardStore shared];
    r6 = [(id)r5 externalOnlyTemplates];
    self->_externalTemplates = r6;
    r7 = [TKKSUnifiedCardStore shared];
    r8 = [(id)r7 activeInstances];
    self->_instances = r8;
    return;
}

// [0x1205f8..0x120668]
- (void)refreshPreviewLive {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self previewOverlay];
    if (!r1) goto label_0x120660;
    r2 = [self previewOverlay];
    r3 = [(id)r2 applyConfigChanges];
    r4 = [self previewOverlay];
    r5 = [(id)r4 reloadAllData];
    [self updateStageHintText];
    return;

label_0x120660: ;
    return;
}

// [0x120668..0x12073c]
- (void)updateStageHintText {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 headerMode];
    if (r2 != 2) goto label_0x1206f8;
    r3 = [self instances];
    r4 = [(id)r3 count];
    r5 = [NSString stringWithFormat:@"整页预览 · 已叠加 %lu 张 · 可滑动"];
    r6 = [self stageHintLabel];
    r7 = [(id)r6 setText:r5];
    goto label_0x120718;

label_0x1206f8: ;
    r8 = [self stageHintLabel];
    r9 = [(id)r8 setText:@"整页预览 · 当前非卡片流模式 · 可滑动"];
    r10 = [self view];
    r11 = [(id)r10 setNeedsLayout];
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
    r1 = [super viewDidLoad];
    r2 = [DAITheme canvasBg];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [UIView new];
    self->_topBar = r5;
    r6 = [DAITheme canvasBg];
    r7 = [self->_topBar setBackgroundColor:r6];
    r8 = [self view];
    r9 = [(id)r8 addSubview:self->_topBar];
    r10 = [UIButton buttonWithType:1];
    self->_backBtn = r10;
    r11 = hook_or_fn_0x123918(@"chevron.left", @selector(viewDidLoad), 1);
    r12 = [self->_backBtn setImage:r11 forState:0];
    r13 = [DAITheme primaryText];
    r14 = [self->_backBtn setTintColor:r13];
    r15 = [DAITheme cardBg];
    r16 = [self->_backBtn setBackgroundColor:r15];
    r17 = [self->_backBtn layer];
    r18 = [(id)r17 setCornerRadius:18];
    r19 = [self->_backBtn layer];
    r20 = [(id)r19 setBorderWidth:0.5];
    r21 = [DAITheme cardBorder];
    r22 = [(id)r21 CGColor];
    r23 = [self->_backBtn layer];
    r24 = [(id)r23 setBorderColor:r22];
    r25 = [self->_backBtn addTarget:self action:@selector(closeSelf) forControlEvents:64];
    r26 = [self->_topBar addSubview:self->_backBtn];
    r27 = [UILabel new];
    self->_titleLabel = r27;
    r28 = [self->_titleLabel setText:@"消息页卡片工坊"];
    r29 = [self->_titleLabel setTextAlignment:1];
    r30 = [UIFont systemFontOfSize:1 weight:@selector(closeSelf)];
    r31 = [self->_titleLabel setFont:r30];
    r32 = [DAITheme primaryText];
    r33 = [self->_titleLabel setTextColor:r32];
    r34 = [self->_topBar addSubview:self->_titleLabel];
    r35 = [UIButton buttonWithType:0];
    self->_fullPreviewBtn = r35;
    r36 = [self->_fullPreviewBtn setTitle:@"全屏预览" forState:0];
    r37 = [DAITheme monoAccentFg];
    r38 = [self->_fullPreviewBtn setTitleColor:r37 forState:0];
    r39 = [DAITheme monoAccentBg];
    r40 = [self->_fullPreviewBtn setBackgroundColor:r39];
    r41 = [UIFont systemFontOfSize:r39 weight:0];
    r42 = [self->_fullPreviewBtn titleLabel];
    r43 = [(id)r42 setFont:r41];
    r44 = [self->_fullPreviewBtn layer];
    r45 = [(id)r44 setCornerRadius:16];
    r46 = [self->_fullPreviewBtn layer];
    r47 = [(id)r46 setCornerCurve:(*kCACornerCurveContinuous)];
    r48 = [self->_fullPreviewBtn addTarget:self action:@selector(openFullScreenPreview) forControlEvents:64];
    r49 = [self->_topBar addSubview:self->_fullPreviewBtn];
    r50 = [UIView new];
    self->_stageCard = r50;
    r51 = [DAITheme cardBg];
    r52 = [self->_stageCard setBackgroundColor:r51];
    r53 = [self->_stageCard layer];
    r54 = [(id)r53 setCornerRadius:22];
    r55 = [self->_stageCard layer];
    r56 = [(id)r55 setCornerCurve:(*kCACornerCurveContinuous)];
    r57 = [self->_stageCard layer];
    r58 = [(id)r57 setBorderWidth:0.5];
    r59 = [DAITheme cardBorder];
    r60 = [(id)r59 CGColor];
    r61 = [self->_stageCard layer];
    r62 = [(id)r61 setBorderColor:r60];
    r63 = [self->_stageCard setClipsToBounds:1];
    r64 = [self view];
    r65 = [(id)r64 addSubview:self->_stageCard];
    r66 = [[TKKSMessageOverlayView alloc] initWithFrame:CGRectMake(0.0, 0.0, 390, 420)];
    self->_previewOverlay = r66;
    r67 = [self->_stageCard addSubview:self->_previewOverlay];
    r68 = hook_or_fn_0x11f7ec(self->_previewOverlay, @selector(viewDidLoad), self->_previewOverlay, @selector(openFullScreenPreview));
    r69 = [UILabel new];
    self->_stageHintLabel = r69;
    r70 = [UIFont systemFontOfSize:self->_previewOverlay weight:@selector(openFullScreenPreview)];
    r71 = [self->_stageHintLabel setFont:r70];
    r72 = [UIColor whiteColor];
    r73 = [self->_stageHintLabel setTextColor:r72];
    r74 = [UIColor colorWithWhite:r72 alpha:@selector(openFullScreenPreview)];
    r75 = [self->_stageHintLabel setBackgroundColor:r74];
    r76 = [self->_stageHintLabel setTextAlignment:1];
    r77 = [self->_stageHintLabel layer];
    r78 = [(id)r77 setCornerRadius:10];
    r79 = [self->_stageHintLabel setClipsToBounds:1];
    r80 = [self->_stageHintLabel setUserInteractionEnabled:0];
    r81 = [self->_stageCard addSubview:self->_stageHintLabel];
    r82 = [[UITableView alloc] initWithFrame:2 style:@selector(openFullScreenPreview)];
    self->_tableView = r82;
    r83 = [self->_tableView setDataSource:self];
    r84 = [self->_tableView setDelegate:self];
    r85 = [self->_tableView setShowsVerticalScrollIndicator:0];
    r86 = [DAITheme applyAmberStyleToTableView:self->_tableView];
    r87 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 1, 8)];
    r88 = [self->_tableView setTableHeaderView:r87];
    r89 = [self view];
    r90 = [(id)r89 addSubview:self->_tableView];
    *&local_0x28 = /* weak */ self;
    r91 = NSNotificationCenter.defaultCenter;
    r92 = [NSOperationQueue mainQueue];
    r93 = [(id)r91 addObserverForName:@"TKKSUnifiedCardsDidChangeNotification" object:0 queue:r92 usingBlock:&local_0x0];
    self->_storeObserver = r93;
    r94 = NSNotificationCenter.defaultCenter;
    r95 = [NSOperationQueue mainQueue];
    r96 = [(id)r94 addObserverForName:@"TKKSExternalCardsDidChangeNotification" object:0 queue:r95 usingBlock:&local_0x0];
    self->_extObserver = r96;
    r97 = NSNotificationCenter.defaultCenter;
    r98 = [NSOperationQueue mainQueue];
    r99 = [(id)r97 addObserverForName:@"TKKSConfigDidChangeNotification" object:0 queue:r98 usingBlock:&local_0x0];
    self->_cfgObserver = r99;
    r100 = [self reloadStoreData];
    r101 = [self updateStageHintText];
    return;
    r102 = __Unwind_Resume(&local_0x28, &local_0x28, @"TKKSConfigDidChangeNotification", 0);
    return;
}

// [0x120d7c..0x120df8]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    r4 = [self reloadStoreData];
    r5 = [self tableView];
    r6 = [(id)r5 reloadData];
    r7 = [self refreshPreviewLive];
    return;
}

// [0x120df8..0x120e40]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self previewOverlay];
    r3 = [(id)r2 setOverlayVisibleOnScreen:1];
    return;
}

// [0x120e40..0x120e88]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self previewOverlay];
    r3 = [(id)r2 setOverlayVisibleOnScreen:0];
    return;
}

// [0x120e88..0x120f60]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self previewOverlay];
    r2 = [(id)r1 setOverlayVisibleOnScreen:0];
    if (!self->_storeObserver) goto label_0x120ee8;
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 removeObserver:self->_storeObserver];

label_0x120ee8: ;
    if (!self->_extObserver) goto label_0x120f14;
    r5 = NSNotificationCenter.defaultCenter;
    r6 = [(id)r5 removeObserver:self->_extObserver];

label_0x120f14: ;
    if (!self->_cfgObserver) goto label_0x120f40;
    r7 = NSNotificationCenter.defaultCenter;
    r8 = [(id)r7 removeObserver:self->_cfgObserver];

label_0x120f40: ;
    r9 = [super dealloc];
    return;
}

// [0x120f60..0x1211ac]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x30;
    double d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    if (d8 > 40) goto label_0x12118c;
    r8 = [self view];
    r9 = [(id)r8 safeAreaInsets];
    r10 = [self->_topBar setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r11 = [self->_backBtn setFrame:CGRectMake(16, (d10 + 8), 36, d3)];
    r12 = [self->_fullPreviewBtn setFrame:CGRectMake(((d8 + -16) + -76), 10, 76, d3)];
    r13 = [self->_titleLabel setFrame:CGRectMake(64, 10, (d8 + -160), d3)];
    r14 = [self->_stageCard setFrame:CGRectMake(16, ((d10 + 52) + 6), (d8 + -160), d3)];
    r15 = [self->_previewOverlay setTransform:&local_0x30];
    r16 = [self->_previewOverlay setBounds:&local_0x30];
    r17 = [self->_previewOverlay setCenter:&local_0x30];
    r18 = DY_SDK_CALL(CGAffineTransformMakeScale, r17, @selector(viewDidLayoutSubviews), &local_0x30);
    r19 = [self->_previewOverlay setTransform:&local_0x30];
    r20 = [self->_stageHintLabel sizeThatFits:&local_0x30];
    r21 = [self->_stageHintLabel setFrame:CGRectMake((((d8 + -32) - 18) + -10), (32 + -28), 18, 20)];
    r22 = [self->_stageCard frame];
    r23 = DY_SDK_CALL(CGRectGetMaxY, r22, @selector(viewDidLayoutSubviews), &local_0x30);
    r24 = [self->_tableView setFrame:CGRectMake(0.0, ((((d8 + -32) - 18) + -10) + 6), 0.0, 20)];

label_0x12118c: ;
    return;
}

// [0x1211ac..0x121244]
- (void)closeSelf {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self navigationController];
    if (!r1) goto label_0x121238;
    r2 = [self navigationController];
    r3 = [(id)r2 viewControllers];
    r4 = [(id)r3 count];
    if (r4 < 2) goto label_0x121238;
    r5 = [self navigationController];
    r6 = [(id)r5 popViewControllerAnimated:1];
    return;
    [(id)r5 dismissViewControllerAnimated:1 completion:0];
    return;

label_0x121238: ;
    return;
}

// [0x121244..0x121278]
- (void)openFullScreenPreview {
    DYVal r1, r2, r3;
    r1 = [[TKKSCardStudioFullPreviewVC alloc] init];
    r2 = [(id)r1 setModalPresentationStyle:0];
    r3 = [self presentViewController:r1 animated:1 completion:0];
    return;
}

// [0x121278..0x121368]
- (void)showImportResultAlert:(id)showImportResultAlert {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!showImportResultAlert) goto label_0x121364;
    r1 = [showImportResultAlert autoAddedCount];
    if (!r1) goto label_0x1212e0;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 headerMode];
    if (r3 == 2) goto label_0x1212e0;
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 setHeaderMode:2];

label_0x1212e0: ;
    r6 = [showImportResultAlert importedCount];
    r7 = [showImportResultAlert importedCount];
    r8 = [showImportResultAlert summaryText];
    r9 = [DAITheme presentInsDialogFromViewController:self symbolName:((r6 == 0) ? @"info.circle" : @"checkmark.circle") title:((r7 == 0) ? @"导入提示" : @"外置卡片导入完成") message:r8 primaryButtonTitle:@"知道了" secondaryButtonTitle:0 onPrimary:@"外置卡片导入完成" onSecondary:@"导入提示"];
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
    r1 = [3->_externalTemplates count];
    goto label_0x1213dc;

label_0x1213cc: ;
    r2 = [((r1 > 1) ? r1 : (0 + 1))->_builtinTemplates count];
    return r2;

label_0x1213bc: ;
label_0x1213dc: ;
    return (NSInteger)DYVal();
}

// [0x1213ec..0x1214bc]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3, r4;
    DYVal v2;
    if (titleForHeaderInSection hi 3) goto label_0x12147c;
    return ((0x121430 + (0x5c2236[titleForHeaderInSection] << 2)))(tableView, _cmd, tableView, titleForHeaderInSection);
    goto label_0x1214ac;
    r1 = [self->_instances count];
    goto label_0x121498;
    r2 = [self->_externalTemplates count];
    goto label_0x121498;
    r3 = [self->_builtinTemplates count];

label_0x121498: ;
    r4 = [NSString stringWithFormat:v2];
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
    r1 = [UIButton buttonWithType:0];
    r2 = [(id)r1 setTitle:title forState:0];
    r3 = [UIFont systemFontOfSize:title weight:0];
    r4 = [(id)r1 titleLabel];
    r5 = [(id)r4 setFont:r3];
    if (!enabled) goto label_0x121554;
    r6 = [DAITheme monoAccentBg];
    goto label_0x121560;

label_0x121554: ;
    r7 = [(id)v0 monoSoftBg];
    r8 = [(id)r1 setBackgroundColor:r7];
    if (!(enabled & 1)) goto label_0x121588;
    r9 = [DAITheme monoAccentFg];
    goto label_0x12159c;

label_0x121588: ;
    r10 = [DAITheme secondaryText];
    r11 = [(id)r1 setTitleColor:r10 forState:0];
    r12 = [(id)r1 setEnabled:enabled];
    r13 = [(id)r1 layer];
    r14 = [(id)r13 setCornerRadius:14];
    r15 = [(id)r1 layer];
    r16 = [(id)r15 setCornerCurve:(*kCACornerCurveContinuous)];
    r17 = [(id)r1 setFrame:CGRectMake(0.0, 0.0, 68, 28)];
    r18 = [(id)r1 setTag:tag];
    r19 = [(id)r1 addTarget:self action:@selector(addTemplateTapped:) forControlEvents:64];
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
    r1 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:0];
    r2 = [DAITheme cardBg];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIFont systemFontOfSize:r2 weight:0];
    r5 = [(id)r1 textLabel];
    r6 = [(id)r5 setFont:r4];
    r7 = [DAITheme primaryText];
    r8 = [(id)r1 textLabel];
    r9 = [(id)r8 setTextColor:r7];
    r10 = [UIFont systemFontOfSize:r7 weight:0];
    r11 = [(id)r1 detailTextLabel];
    r12 = [(id)r11 setFont:r10];
    r13 = [DAITheme secondaryText];
    r14 = [(id)r1 detailTextLabel];
    r15 = [(id)r14 setTextColor:r13];
    r16 = [DAITheme primaryText];
    r17 = [(id)r1 setTintColor:r16];
    r18 = [TKKSUnifiedCardStore shared];
    r19 = [cellForRowAtIndexPath section];
    if (!r19) goto label_0x1217f0;
    r20 = [cellForRowAtIndexPath section];
    if (r20 != 1) goto label_0x121818;
    r21 = [TKKSConfig shared];
    r22 = [(id)r21 headerMode];
    r23 = [TKKSConfig shared];
    r24 = [(id)r23 hideBuiltinMessageGroups];
    r25 = [cellForRowAtIndexPath row];
    if (!r25) goto label_0x121a84;
    r26 = [cellForRowAtIndexPath row];
    tmp27 = ((r26 == 1) ? ((r24 != 0) ? @"eye.slash.fill" : @"eye.slash") : @"arrow.counterclockwise");
    goto label_0x121a9c;
    r28 = [cellForRowAtIndexPath row];
    if (!r28) goto label_0x1219c0;
    r29 = [cellForRowAtIndexPath row];
    goto label_0x1219c8;
    r30 = [cellForRowAtIndexPath section];
    if (r30 != 2) goto label_0x1218c8;
    r31 = [self->_instances count];
    if (!r31) goto label_0x121d3c;
    r32 = [cellForRowAtIndexPath row];
    r33 = [self->_instances objectAtIndexedSubscript:r32];
    r34 = [(id)r33 cardId];
    r35 = [(id)r18 templateForCardId:r34];
    r36 = [(id)r35 engine];
    r37 = [(id)r36 isEqualToString:@"html"];
    r38 = [cellForRowAtIndexPath row];
    if (!r35) goto label_0x121d80;
    r39 = [(id)r35 name];
    goto label_0x121d90;
    r40 = [cellForRowAtIndexPath section];
    if (r40 != 3) goto label_0x121c14;
    r41 = [r33->_externalTemplates count];
    if (!r41) goto label_0x121f1c;
    r42 = [cellForRowAtIndexPath row];
    r43 = [r33->_externalTemplates objectAtIndexedSubscript:r42];
    r44 = [(id)r43 cardId];
    r45 = [(id)r18 instanceCountForCardId:r44];
    r46 = [(id)r43 name];
    r47 = [(id)r1 textLabel];
    r48 = [(id)r47 setText:r46];
    r49 = [(id)r43 summary];
    r50 = [NSString stringWithFormat:@"已叠加 %lu 张 · %@"];
    r51 = [(id)r1 detailTextLabel];
    r52 = [(id)r51 setText:r50];
    r53 = [cellForRowAtIndexPath row];
    goto label_0x121d18;

label_0x1219c0: ;
    r54 = [(id)r33 traitCollection];
    r55 = hook_or_fn_0x1236e4(@"globe", r54);
    r56 = [(id)r1 imageView];
    r57 = [(id)r56 setImage:r55];
    r58 = [cellForRowAtIndexPath row];
    if (!r58) goto label_0x121a58;
    r59 = [cellForRowAtIndexPath row];
    r60 = [(id)r1 textLabel];
    if (r59 != 1) goto label_0x121b3c;
    r61 = [(id)r60 setText:@"扫描 Import 导入目录（零弹窗）"];
    goto label_0x121b50;

label_0x121a58: ;
    r62 = [(id)r1 textLabel];
    r63 = [(id)r62 setText:@"本机 Safari 网页导入"];
    goto label_0x121b50;

label_0x121a84: ;
    tmp64 = ((@"支持多选 .naiwacard 或仅含此格式的 ZIP 合集" == 2) ? @"checkmark.circle.fill" : @"rectangle.stack");
    r65 = [(id)r62 traitCollection];
    r66 = hook_or_fn_0x1236e4(tmp64, r65);
    r67 = [(id)r1 imageView];
    r68 = [(id)r67 setImage:r66];
    r69 = [cellForRowAtIndexPath row];
    if (!r69) goto label_0x121b74;
    r70 = [cellForRowAtIndexPath row];
    if (r70 != 1) goto label_0x121bc0;
    r71 = [(id)r1 textLabel];
    r72 = [(id)r71 setText:((r55 != 0) ? @"已关闭内置分组与筛选栏（点此恢复）" : @"关闭消息页内置分组卡片与筛选栏")];
    goto label_0x121bec;

label_0x121b3c: ;
    r73 = [@"配合外置分组卡使用时关闭下方分组避免重复" setText:@"系统文件选择器导入"];
    r74 = [(id)r1 detailTextLabel];
    r75 = [(id)r74 setText:@"从「文件」选择单卡或合集"];
    goto label_0x121c04;

label_0x121b74: ;
    r76 = [(id)r1 textLabel];
    tmp77 = ((@"从「文件」选择单卡或合集" == 2) ? @"点击关闭并切回经典顶部组件；也可在消息列表预览中自由切换" : @"内置卡 + 外置 .naiwacard 同屏任意混排与无限叠加");
    r78 = [(id)r76 setText:((@"从「文件」选择单卡或合集" == 2) ? @"已启用「统一无限卡片流」（点此关闭）" : @"一键启用消息页「统一无限卡片流」")];
    goto label_0x121bec;

label_0x121bc0: ;
    r79 = [(id)r1 textLabel];
    r80 = [(id)r79 setText:@"恢复默认 5 卡经典手账排布"];

label_0x121bec: ;
    r81 = [(id)r1 detailTextLabel];
    r82 = [(id)r81 setText:@"重置为：原生日常 + Pieces + 气泡墙 + 纪念日 + 倒计时"];

label_0x121c04: ;
    r83 = [(id)r1 setAccessoryType:1];
    goto label_0x121ffc;

label_0x121c14: ;
    r84 = [cellForRowAtIndexPath row];
    r85 = [@"重置为：原生日常 + Pieces + 气泡墙 + 纪念日 + 倒计时"->_builtinTemplates objectAtIndexedSubscript:r84];
    r86 = [(id)r85 cardId];
    r87 = [(id)r18 instanceCountForCardId:r86];
    r88 = [(id)r85 cardId];
    r89 = [(id)r18 canAddMoreOfCardId:r88];
    r90 = [(id)r85 name];
    r91 = [(id)r1 textLabel];
    r92 = [(id)r91 setText:r90];
    r93 = [(id)r85 summary];
    r94 = [NSString stringWithFormat:@"已添加 %lu 张 · %@"];
    r95 = [(id)r1 detailTextLabel];
    r96 = [(id)r95 setText:r94];
    r97 = [cellForRowAtIndexPath row];

label_0x121d18: ;
    r98 = [(id)v0 makeAddPillButtonWithTitle:v2 enabled:v3 tag:v4];
    r99 = [(id)r1 setAccessoryView:r98];
    goto label_0x121ff8;

label_0x121d3c: ;
    r100 = [(id)r1 textLabel];
    r101 = [(id)r100 setText:@"当前卡片流为空"];
    r102 = [(id)r1 detailTextLabel];
    goto label_0x121f5c;

label_0x121d80: ;
    r103 = [(id)r102 cardId];

label_0x121d90: ;
    r104 = [((r89 != 0) ? @"＋ 添加" : @"限1张") stringWithFormat:@"#%ld  %@%@"];
    r105 = [(id)r1 textLabel];
    r106 = [(id)r105 setText:r104];
    if (!(r89 & 1)) goto label_0x121e30;
    r107 = [(id)r102 widthPercent];
    r108 = [(id)r102 glassMode];
    r109 = [NSString stringWithFormat:@"外置独立实例 · 宽 %.0f%% · %@"];
    goto label_0x121e4c;

label_0x121e30: ;
    r110 = [(id)r102 usesLegacyConfig];

label_0x121e4c: ;
    r111 = [(id)r102 cardId];
    r112 = [(id)r111 isEqualToString:@"builtin_couple_board"];
    if (!r112) goto label_0x121fc8;
    r113 = [(id)r102 usesLegacyConfig];
    if ((r113 & 1)) goto label_0x121fc8;
    r114 = [(id)r102 nativeConfig];
    r115 = [(id)r114 objectForKeyedSubscript:@"style"];
    if (!r115) goto label_0x121fcc;
    r116 = [(id)r102 nativeConfig];
    r117 = [(id)r116 objectForKeyedSubscript:@"style"];
    r118 = [(id)r117 integerValue];
    if (((r118 >> 63) & 1)) goto label_0x121f98;
    r119 = [@[@"羁绊纪念日", @"时光胶囊", @"今日运势", @"心情电台", @"习惯打卡", @"液态时钟"] count];
    if (r118 >= r119) goto label_0x121f98;
    r120 = [@[@"羁绊纪念日", @"时光胶囊", @"今日运势", @"心情电台", @"习惯打卡", @"液态时钟"] objectAtIndexedSubscript:r118];
    goto label_0x121fa0;

label_0x121f1c: ;
    r121 = [(id)r1 textLabel];
    r122 = [(id)r121 setText:@"暂未导入外置 .naiwacard 卡片"];
    r123 = [(id)r1 detailTextLabel];

label_0x121f5c: ;
    r124 = [(id)v0 setText:v2];
    r125 = [((r110 != 0) ? @"内置主实例（沿用全局配置）" : @"内置独立实例（专属文案与图片）")[0xd08] secondaryText];
    r126 = [(id)r1 textLabel];
    r127 = [(id)r126 setTextColor:r125];
    r128 = [(id)r1 setSelectionStyle:0];
    goto label_0x121c0c;

label_0x121f98: ;

label_0x121fa0: ;
    r129 = [NSString stringWithFormat:@"独立实例 · 样式：%@"];

label_0x121fcc: ;
    r130 = [(id)r1 detailTextLabel];
    r131 = [(id)r130 setText:r129];
    r132 = [(id)r1 setAccessoryType:1];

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
    r1 = [addTemplateTapped tag];
    r2 = [addTemplateTapped tag];
    if (r1 < 0x2710) goto label_0x122070;
    if (r2 < 0x2710) goto label_0x122150;
    r3 = [self->_externalTemplates count];
    if ((r2 + -10000) >= r3) goto label_0x122150;
    goto label_0x12209c;

label_0x122070: ;
    if (((v0 >> 63) & 1)) goto label_0x122150;
    r4 = [addTemplateTapped tag];
    r5 = [self->_builtinTemplates count];
    if (r4 >= r5) goto label_0x122150;
    r6 = [addTemplateTapped tag];

label_0x12209c: ;
    r7 = [(id)v0 objectAtIndexedSubscript:v2];
    if (!r7) goto label_0x122154;
    r8 = [TKKSUnifiedCardStore shared];
    r9 = [(id)r7 cardId];
    r10 = [(id)r8 addInstanceOfCardId:r9];
    if (!r10) goto label_0x122154;
    r11 = [TKKSConfig shared];
    r12 = [(id)r11 headerMode];
    if (r12 == 2) goto label_0x122134;
    r13 = [TKKSConfig shared];
    r14 = [(id)r13 setHeaderMode:2];

label_0x122134: ;
    r15 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r16 = [(id)r15 impactOccurred];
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [TKKSUnifiedCardStore shared];
    *(v29 - 0x98) = /* weak */ self;
    r3 = [didSelectRowAtIndexPath section];
    if (!r3) goto label_0x12226c;
    r4 = [didSelectRowAtIndexPath section];
    if (r4 != 1) goto label_0x1222e0;
    r5 = [didSelectRowAtIndexPath row];
    if (!r5) goto label_0x12261c;
    r6 = [didSelectRowAtIndexPath row];
    if (r6 != 1) goto label_0x1226e4;
    r7 = [TKKSConfig shared];
    r8 = [(id)r7 hideBuiltinMessageGroups];
    r9 = [TKKSConfig shared];
    r10 = [(id)r9 setHideBuiltinMessageGroups:didSelectRowAtIndexPath];
    r11 = [self tableView];
    r12 = [NSIndexSet indexSetWithIndex:1];
    r13 = [(id)r11 reloadSections:r12 withRowAnimation:5];
    r14 = [self refreshPreviewLive];
    goto label_0x122cc4;
    r15 = [didSelectRowAtIndexPath row];
    if (!r15) goto label_0x1225c0;
    r16 = [didSelectRowAtIndexPath row];
    if (r16 != 1) goto label_0x12268c;
    r17 = [TKKSCardRepository shared];
    r18 = [(id)r17 scanImportDirectoryWithCompletion:(v29 - 0xe8)];
    goto label_0x122cc4;
    r19 = [didSelectRowAtIndexPath section];
    if (r19 != 3) goto label_0x1224ec;
    r20 = [didSelectRowAtIndexPath row];
    r21 = [r17->_externalTemplates count];
    if (r20 >= r21) goto label_0x122cc4;
    r22 = [didSelectRowAtIndexPath row];
    r23 = [r17->_externalTemplates objectAtIndexedSubscript:r22];
    r24 = [DAIInsDialogAction actionWithTitle:@"实时预览此卡片效果" style:0 handler:&local_0x228];
    r25 = [DAIInsDialogAction actionWithTitle:@"＋ 添加一张到消息页（可无限叠加）" style:1 handler:&local_0x1f8];
    r26 = [DAIInsDialogAction actionWithTitle:@"彻底删除此外置卡片模板" style:2 handler:&local_0x1d0];
    r27 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r28 = [NSArray arrayWithObjects:(v29 - 0x90) count:4];
    r29 = [(id)r23 name];
    r30 = [DAITheme presentInsActionsDialogFromViewController:r17 symbolName:@"square.stack.3d.up" title:r29 message:@"外置卡片模板预览与管理" actions:r28];
    goto label_0x122cc4;
    r31 = [didSelectRowAtIndexPath section];
    if (r31 != 4) goto label_0x1226f0;
    r32 = [didSelectRowAtIndexPath row];
    r33 = [r17->_builtinTemplates objectAtIndexedSubscript:r32];
    r34 = [(id)r33 cardId];
    r35 = [(id)r2 canAddMoreOfCardId:r34];
    if (!r35) goto label_0x1225b8;
    r36 = [(id)r33 cardId];
    r37 = [(id)r2 addInstanceOfCardId:r36];
    r38 = [DAITheme[0xd70] shared];
    r39 = [(id)r38 headerMode];
    if (((r39 == 2) & 1)) goto label_0x1225a0;
    r40 = [DAITheme[0xd70] shared];
    r41 = [(id)r40 setHeaderMode:2];

label_0x1225a0: ;
    r42 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r43 = [(id)r42 impactOccurred];
    goto label_0x122cc4;

label_0x1225c0: ;
    r44 = [TKKSCardRepository shared];
    r45 = [(id)r44 openLocalSafariImporterWithCompletion:(v29 - 0xc0)];
    goto label_0x122cc4;

label_0x12261c: ;
    r46 = [DAITheme[0xd70] shared];
    r47 = NSUserDefaults.standardUserDefaults;
    r48 = [(id)r46 headerMode];
    if (r48 != 2) goto label_0x122b98;
    r49 = [(id)r47 integerForKey:@"DYInsDYskinPrevHeaderModeBeforeFullBoard"];
    r50 = [(id)r46 setHeaderMode:((r49 == 2) ? 0 : @selector(iconOnlyMode))];
    r51 = [(id)r47 setInteger:((r49 == 2) ? 0 : @selector(iconOnlyMode)) forKey:@"DYInsDYskinMsgHeaderMode"];
    goto label_0x122bcc;

label_0x12268c: ;
    r52 = [(id)v0 shared];
    r53 = [(id)r52 presentSystemDocumentPickerFromViewController:r44 completion:&local_0x260];
    goto label_0x122cc4;

label_0x1226e4: ;
    r54 = [(id)r2 resetToDefaultBoardInstances];
    goto label_0x122cc4;
    r55 = [didSelectRowAtIndexPath row];
    r56 = [r44->_instances count];
    if (r55 >= r56) goto label_0x122cc4;
    r57 = [didSelectRowAtIndexPath row];
    r58 = [r44->_instances objectAtIndexedSubscript:r57];
    r59 = [(id)r58 cardId];
    r60 = [(id)r2 templateForCardId:r59];
    r61 = [(id)r60 engine];
    r62 = [(id)r61 isEqualToString:@"html"];
    r63 = [NSMutableArray array];
    r64 = [(id)r58 cardId];
    r65 = [(id)r2 canAddMoreOfCardId:r64];
    if (!r65) goto label_0x122810;
    r66 = [DAIInsDialogAction actionWithTitle:@"再复制叠加一张相同卡片" style:0 handler:&local_0x1a0];
    r67 = [(id)r63 addObject:r66];

label_0x122810: ;
    if (!r62) goto label_0x12297c;
    r68 = [DAIInsDialogAction actionWithTitle:@"单卡放大实时预览" style:1 handler:&local_0x168];
    r69 = [(id)r63 addObject:r68];
    r70 = [(id)r58 glassMode];
    r71 = [DAIInsDialogAction actionWithTitle:((r70 != 0) ? @"切换为纯色卡片背景" : @"切换为液态玻璃背景") style:1 handler:&local_0x138];
    r72 = [(id)r63 addObject:r71];
    r73 = [DAIInsDialogAction actionWithTitle:@"调整高度 / 宽度比例" style:1 handler:&local_0x100];
    r74 = [(id)r63 addObject:r73];

label_0x12297c: ;
    r75 = [(id)r58 cardId];
    r76 = [(id)r75 isEqualToString:@"builtin_couple_board"];
    if (!r76) goto label_0x122a14;
    r77 = [DAIInsDialogAction actionWithTitle:@"切换此实例手账样式（6 选 1）" style:1 handler:&local_0xc8];
    r78 = [(id)r63 addObject:r77];

label_0x122a14: ;
    if (!v8) goto label_0x122a78;
    r79 = [DAIInsDialogAction actionWithTitle:@"上移一位" style:1 handler:&local_0x98];
    r80 = [(id)r63 addObject:r79];

label_0x122a78: ;
    r81 = [r44[v8] count];
    if ((r79 + 1) >= r81) goto label_0x122af0;
    r82 = [DAIInsDialogAction actionWithTitle:@"下移一位" style:1 handler:&local_0x68];
    r83 = [(id)r63 addObject:r82];

label_0x122af0: ;
    r84 = [DAIInsDialogAction actionWithTitle:@"移除此卡片实例" style:2 handler:&local_0x38];
    r85 = [(id)r63 addObject:r84];
    r86 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r87 = [(id)r63 addObject:r86];
    if (!r60) goto label_0x122c44;
    r88 = [(id)r60 name];
    goto label_0x122c54;

label_0x122b98: ;
    r89 = [(id)r58 headerMode];
    r90 = [DAIInsDialogAction setInteger:r89 forKey:@"DYInsDYskinPrevHeaderModeBeforeFullBoard"];
    r91 = [(id)r58 setHeaderMode:2];
    r92 = [DAIInsDialogAction setInteger:2 forKey:@"DYInsDYskinMsgHeaderMode"];

label_0x122bcc: ;
    r93 = [DAIInsDialogAction synchronize];
    r94 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r95 = [(id)r94 impactOccurred];
    r96 = [(id)r44 tableView];
    r97 = [NSIndexSet indexSetWithIndex:1];
    r98 = [(id)r96 reloadSections:r97 withRowAnimation:5];
    r99 = [(id)r44 refreshPreviewLive];
    goto label_0x122cc4;

label_0x122c44: ;
    r100 = [(id)r58 cardId];

label_0x122c54: ;
    r101 = [NSString stringWithFormat:@"#%ld %@"];
    r102 = [DAITheme presentInsActionsDialogFromViewController:r44 symbolName:@"slider.horizontal.3" title:r101 message:@"独立实例管理" actions:r63];
    if ((*stack_chk_guard) != r60) goto label_0x122ce8;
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

// [0x12304c..0x1230a8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
