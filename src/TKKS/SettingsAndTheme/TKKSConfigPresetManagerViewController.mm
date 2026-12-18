// ============================================================================
//  TKKSConfigPresetManagerViewController.mm
//  Subsystem : TKKS / SettingsAndTheme
//  Hierarchy : TKKSConfigPresetManagerViewController : UITableViewController
//  Layout    : Binary Class @ 0x8807a0 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 15 methods, 12 helper/hook funcs
//  Class Refs: DAIInsDialogAction, DAITheme, NSMutableArray, NSNotificationCenter, NSOperationQueue, NSString, TKKSConfigPresetStore, UIAlertAction (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x04a258..0x04a298] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x04a258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(presetId));
    r2 = DYMsg(v19, @selector(applyPresetWithId:), r1);
    r3 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r4 = DYMsg(r3, @selector(impactOccurred));
    return r3;
}

// [0x04a298..0x04a378] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x04a298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"保存当前配置为新方案", 0, 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), &local_0x38);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x8);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(arg0[0x30], @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;
}

// [0x04a378..0x04a3c8] // Refs: TKKSConfigPresetManagerViewController, UINavigationController
DYVal hook_or_fn_0x04a378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfigPresetManagerViewController"), @selector(new));
    r2 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r1);
    r3 = DYMsg(arg0[0x20], @selector(presentViewController:animated:completion:), r2, 1, 0);
    return r2;
}

// [0x04a3c8..0x04a3cc]
DYVal hook_or_fn_0x04a3c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);
}

// [0x04ad6c..0x04adac] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x04ad6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(presetId));
    r2 = DYMsg(v19, @selector(applyPresetWithId:), r1);
    r3 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r4 = DYMsg(r3, @selector(impactOccurred));
    return r3;
}

// [0x04adac..0x04addc]
DYVal hook_or_fn_0x04adac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(presetId));
    r2 = DYMsg(v19, @selector(overwritePresetWithId:), r1);
    return r1;
}

// [0x04addc..0x04aed4] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x04addc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x38;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"重命名方案", 0, 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), &local_0x38);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x0);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(*(arg0 + 0x30), @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;
}

// [0x04aed4..0x04af04]
DYVal hook_or_fn_0x04aed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(presetId));
    r2 = DYMsg(v19, @selector(deletePresetWithId:), r1);
    return r1;
}

// [0x04af04..0x04af24]
DYVal hook_or_fn_0x04af04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), arg2, arg3);
}

// [0x04af24..0x04af44]
DYVal hook_or_fn_0x04af24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x04af44..0x04af7c]
DYVal hook_or_fn_0x04af44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(name));
    r2 = DYMsg(arg1, @selector(setText:), r1);
    return r1;
}

// [0x04af7c..0x04b008]
DYVal hook_or_fn_0x04af7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v20;
    r1 = DYMsg(arg0, @selector(presetId));
    r2 = DYMsg(arg0[0x30], @selector(textFields));
    r3 = DYMsg(r2, @selector(firstObject));
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(v20, @selector(renamePresetWithId:toName:), r1, ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
    return r1;
}

#pragma mark - @implementation TKKSConfigPresetManagerViewController

@implementation TKKSConfigPresetManagerViewController

// [0x04a3cc..0x04a3f8]
- (id)init {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSConfigPresetManagerViewController")), @selector(initWithStyle:), 2);
    return r1;
}

// [0x04a3f8..0x04a580]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x28;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSConfigPresetManagerViewController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(setTitle:), @"配置方案预设 · 左上角快切");
    r3 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithBarButtonSystemItem:target:action:), 0, self, @selector(closeSelf));
    r4 = DYMsg(self, @selector(navigationItem));
    r5 = DYMsg(r4, @selector(setRightBarButtonItem:), r3);
    r6 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithBarButtonSystemItem:target:action:), 4, self, @selector(addPresetTapped));
    r7 = DYMsg(self, @selector(navigationItem));
    r8 = DYMsg(r7, @selector(setLeftBarButtonItem:), r6);
    *&local_0x28 = /* weak */ self;
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r11 = DYMsg(r9, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSConfigPresetsDidChangeNotification", 0, r10, &local_0x0);
    self->_observer = r11;
    r12 = DYMsg(objc_getClass("TKKSConfigPresetStore"), @selector(shared));
    r13 = DYMsg(r12, @selector(allPresets));
    self->_presets = r13;
    return;
    goto label_0x04a56c;
    goto label_0x04a578;
    r14 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, @"TKKSConfigPresetsDidChangeNotification", 0);

label_0x04a56c: ;
label_0x04a578: ;
    return;
}

// [0x04a580..0x04a5e8]
- (void)dealloc {
    DYVal r1, r2, r3;
    if (!self->_observer) goto label_0x04a5c8;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self->_observer);

label_0x04a5c8: ;
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSConfigPresetManagerViewController")), @selector(dealloc));
    return;
}

// [0x04a5e8..0x04a5ec]
- (void)closeSelf {
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x04a5ec..0x04a6dc]
- (void)addPresetTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"将当前配置保存为新方案", @"消息页点左上角按钮即可在不同方案间一秒切换", 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), &local_0x28);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x0);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(self, @selector(presentViewController:animated:completion:), r1, 1, 0);
    return;
}

// [0x04a6dc..0x04a6e0]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x04a6e0..0x04a704]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1;
    if (!numberOfRowsInSection) goto label_0x04a700;
    r1 = DYMsg(self->_presets, @selector(count));
    return ((r1 > 1) ? r1 : (0 + 1));
    return 1;

label_0x04a700: ;
    return (NSInteger)DYVal();
}

// [0x04a704..0x04a754]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2;
    if (!titleForHeaderInSection) goto label_0x04a748;
    r1 = DYMsg(self->_presets, @selector(count));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已保存方案（共 %lu 套 · 点击应用/更新/改名/删除）");
    return r2;

label_0x04a748: ;
    return @"快捷保存";
}

// [0x04a754..0x04aa2c]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, 0);
    r2 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r2) goto label_0x04a920;
    r3 = DYMsg(self->_presets, @selector(count));
    if (!r3) goto label_0x04a9a0;
    r4 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r5 = DYMsg(self->_presets, @selector(objectAtIndexedSubscript:), r4);
    r6 = DYMsg(r5, @selector(presetId));
    r7 = DYMsg(objc_getClass("TKKSConfigPresetStore"), @selector(shared));
    r8 = DYMsg(r7, @selector(activePresetId));
    r9 = DYMsg(r6, @selector(isEqualToString:), r8);
    r10 = DYMsg(r5, @selector(name));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%@");
    r12 = DYMsg(r1, @selector(textLabel));
    r13 = DYMsg(r12, @selector(setText:), r11);
    r14 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r11, 0);
    r15 = DYMsg(r1, @selector(textLabel));
    r16 = DYMsg(r15, @selector(setFont:), r14);
    r17 = DYMsg(r5, @selector(summary));
    r18 = DYMsg(r1, @selector(detailTextLabel));
    r19 = DYMsg(r18, @selector(setText:), r17);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r21 = DYMsg(r1, @selector(detailTextLabel));
    r22 = DYMsg(r21, @selector(setTextColor:), r20);
    r23 = DYMsg(r1, @selector(setAccessoryType:), 1);
    goto label_0x04aa1c;

label_0x04a920: ;
    r24 = DYMsg(r1, @selector(textLabel));
    r25 = DYMsg(r24, @selector(setText:), @"＋ 将当前全套配置存为新方案");
    r26 = DYMsg(objc_getClass("UIColor"), @selector(systemBlueColor));
    r27 = DYMsg(r1, @selector(textLabel));
    r28 = DYMsg(r27, @selector(setTextColor:), r26);
    r29 = DYMsg(r1, @selector(detailTextLabel));
    r30 = DYMsg(r29, @selector(setText:), @"保存当前卡片流、内置分组开关、主页排版、外观与玻璃参数");
    r31 = DYMsg(r1, @selector(setAccessoryType:), 1);
    goto label_0x04aa1c;

label_0x04a9a0: ;
    r32 = DYMsg(r1, @selector(textLabel));
    r33 = DYMsg(r32, @selector(setText:), @"暂无保存的配置方案");
    r34 = DYMsg(r1, @selector(detailTextLabel));
    r35 = DYMsg(r34, @selector(setText:), @"点击上方「＋」即可保存多套配置，供消息页左上角一键快切");
    r36 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r37 = DYMsg(r1, @selector(textLabel));
    r38 = DYMsg(r37, @selector(setTextColor:), r36);
    r39 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    return r1;

label_0x04aa1c: ;
    return (id)DYVal();
}

// [0x04aa2c..0x04acf0]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x38, local_0x70, local_0x8, local_0xa0;
    DYVal v0, v29;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (!r2) goto label_0x04acb8;
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r4 = DYMsg(self->_presets, @selector(count));
    if (r3 >= r4) goto label_0x04acc0;
    r5 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r6 = DYMsg(self->_presets, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(objc_getClass("TKKSConfigPresetStore"), @selector(shared));
    *(v29 - 0x70) = /* weak */ self;
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r9 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"立即应用此方案", 0, &local_0xa0);
    r10 = DYMsg(r8, @selector(addObject:), r9);
    r11 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"用当前设置覆盖更新", 1, &local_0x70);
    r12 = DYMsg(r8, @selector(addObject:), r11);
    r13 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"重命名方案", 1, &local_0x38);
    r14 = DYMsg(r8, @selector(addObject:), r13);
    r15 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"删除此方案", 2, &local_0x8);
    r16 = DYMsg(r8, @selector(addObject:), r15);
    r17 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r18 = DYMsg(r8, @selector(addObject:), r17);
    r19 = DYMsg(r6, @selector(name));
    r20 = DYMsg(r6, @selector(summary));
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"square.stack.3d.up", r19, r20, r8);
    goto label_0x04acc0;

label_0x04acb8: ;
    r22 = DYMsg(self, @selector(addPresetTapped));
    return;
    goto label_0x04acdc;
    goto label_0x04ace8;

label_0x04acdc: ;
    r23 = __Unwind_Resume(v0);

label_0x04acc0: ;
label_0x04ace8: ;
    return;
}

// [0x04acf0..0x04acfc]
- (id)presets {
    return self->_presets;
}

// [0x04acfc..0x04ad08]
- (void)setPresets:(id)presets {
    self->_presets = presets;
    return;
}

// [0x04ad08..0x04ad14]
- (id)observer {
    return self->_observer;
}

// [0x04ad14..0x04ad40]
- (void)setObserver:(id)observer {
    self->_observer = observer;
    return;
}


@end
