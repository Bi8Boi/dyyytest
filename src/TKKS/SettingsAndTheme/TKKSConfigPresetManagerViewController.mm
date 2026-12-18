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
    r1 = [(id)arg0 presetId];
    r2 = [(id)v19 applyPresetWithId:r1];
    r3 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r4 = [(id)r3 impactOccurred];
    return r3;
}

// [0x04a298..0x04a378] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x04a298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    r1 = [UIAlertController alertControllerWithTitle:@"保存当前配置为新方案" message:0 preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x38];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x8];
    r6 = [(id)r1 addAction:r5];
    r7 = [arg0[0x30] presentViewController:r1 animated:1 completion:0];
    return r1;
}

// [0x04a378..0x04a3c8] // Refs: TKKSConfigPresetManagerViewController, UINavigationController
DYVal hook_or_fn_0x04a378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfigPresetManagerViewController new];
    r2 = [[UINavigationController alloc] initWithRootViewController:r1];
    r3 = [arg0[0x20] presentViewController:r2 animated:1 completion:0];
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
    r1 = [(id)arg0 presetId];
    r2 = [(id)v19 applyPresetWithId:r1];
    r3 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r4 = [(id)r3 impactOccurred];
    return r3;
}

// [0x04adac..0x04addc]
DYVal hook_or_fn_0x04adac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19;
    r1 = [(id)arg0 presetId];
    r2 = [(id)v19 overwritePresetWithId:r1];
    return r1;
}

// [0x04addc..0x04aed4] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x04addc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x38;
    r1 = [UIAlertController alertControllerWithTitle:@"重命名方案" message:0 preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x38];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x0];
    r6 = [(id)r1 addAction:r5];
    r7 = [(id)*(arg0 + 0x30) presentViewController:r1 animated:1 completion:0];
    return r1;
}

// [0x04aed4..0x04af04]
DYVal hook_or_fn_0x04aed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19;
    r1 = [(id)arg0 presetId];
    r2 = [(id)v19 deletePresetWithId:r1];
    return r1;
}

// [0x04af04..0x04af24]
DYVal hook_or_fn_0x04af04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), arg2, arg3);
}

// [0x04af24..0x04af44]
DYVal hook_or_fn_0x04af24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x04af44..0x04af7c]
DYVal hook_or_fn_0x04af44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] name];
    r2 = [(id)arg1 setText:r1];
    return r1;
}

// [0x04af7c..0x04b008]
DYVal hook_or_fn_0x04af7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v20;
    r1 = [(id)arg0 presetId];
    r2 = [arg0[0x30] textFields];
    r3 = [(id)r2 firstObject];
    r4 = [(id)r3 text];
    r5 = [(id)v20 renamePresetWithId:r1 toName:((r4 == 0) ? @"" : r4)];
    return r1;
}

#pragma mark - @implementation TKKSConfigPresetManagerViewController

@implementation TKKSConfigPresetManagerViewController

// [0x04a3cc..0x04a3f8]
- (id)init {
    DYVal r1;
    r1 = [super initWithStyle:2];
    return r1;
}

// [0x04a3f8..0x04a580]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x28;
    r1 = [super viewDidLoad];
    r2 = [self setTitle:@"配置方案预设 · 左上角快切"];
    r3 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:0 target:self action:@selector(closeSelf)];
    r4 = [self navigationItem];
    r5 = [(id)r4 setRightBarButtonItem:r3];
    r6 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:4 target:self action:@selector(addPresetTapped)];
    r7 = [self navigationItem];
    r8 = [(id)r7 setLeftBarButtonItem:r6];
    *&local_0x28 = /* weak */ self;
    r9 = NSNotificationCenter.defaultCenter;
    r10 = [NSOperationQueue mainQueue];
    r11 = [(id)r9 addObserverForName:@"TKKSConfigPresetsDidChangeNotification" object:0 queue:r10 usingBlock:&local_0x0];
    self->_observer = r11;
    r12 = [TKKSConfigPresetStore shared];
    r13 = [(id)r12 allPresets];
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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self->_observer];

label_0x04a5c8: ;
    r3 = [super dealloc];
    return;
}

// [0x04a5e8..0x04a5ec]
- (void)closeSelf {
    [self dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x04a5ec..0x04a6dc]
- (void)addPresetTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    r1 = [UIAlertController alertControllerWithTitle:@"将当前配置保存为新方案" message:@"消息页点左上角按钮即可在不同方案间一秒切换" preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x28];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x0];
    r6 = [(id)r1 addAction:r5];
    r7 = [self presentViewController:r1 animated:1 completion:0];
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
    r1 = [self->_presets count];
    return ((r1 > 1) ? r1 : (0 + 1));
    return 1;

label_0x04a700: ;
    return (NSInteger)DYVal();
}

// [0x04a704..0x04a754]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2;
    if (!titleForHeaderInSection) goto label_0x04a748;
    r1 = [self->_presets count];
    r2 = [NSString stringWithFormat:@"已保存方案（共 %lu 套 · 点击应用/更新/改名/删除）"];
    return r2;

label_0x04a748: ;
    return @"快捷保存";
}

// [0x04a754..0x04aa2c]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    r1 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:0];
    r2 = [cellForRowAtIndexPath section];
    if (!r2) goto label_0x04a920;
    r3 = [self->_presets count];
    if (!r3) goto label_0x04a9a0;
    r4 = [cellForRowAtIndexPath row];
    r5 = [self->_presets objectAtIndexedSubscript:r4];
    r6 = [(id)r5 presetId];
    r7 = [TKKSConfigPresetStore shared];
    r8 = [(id)r7 activePresetId];
    r9 = [(id)r6 isEqualToString:r8];
    r10 = [(id)r5 name];
    r11 = [NSString stringWithFormat:@"%@%@"];
    r12 = [(id)r1 textLabel];
    r13 = [(id)r12 setText:r11];
    r14 = [UIFont systemFontOfSize:r11 weight:0];
    r15 = [(id)r1 textLabel];
    r16 = [(id)r15 setFont:r14];
    r17 = [(id)r5 summary];
    r18 = [(id)r1 detailTextLabel];
    r19 = [(id)r18 setText:r17];
    r20 = [UIColor secondaryLabelColor];
    r21 = [(id)r1 detailTextLabel];
    r22 = [(id)r21 setTextColor:r20];
    r23 = [(id)r1 setAccessoryType:1];
    goto label_0x04aa1c;

label_0x04a920: ;
    r24 = [(id)r1 textLabel];
    r25 = [(id)r24 setText:@"＋ 将当前全套配置存为新方案"];
    r26 = [UIColor systemBlueColor];
    r27 = [(id)r1 textLabel];
    r28 = [(id)r27 setTextColor:r26];
    r29 = [(id)r1 detailTextLabel];
    r30 = [(id)r29 setText:@"保存当前卡片流、内置分组开关、主页排版、外观与玻璃参数"];
    r31 = [(id)r1 setAccessoryType:1];
    goto label_0x04aa1c;

label_0x04a9a0: ;
    r32 = [(id)r1 textLabel];
    r33 = [(id)r32 setText:@"暂无保存的配置方案"];
    r34 = [(id)r1 detailTextLabel];
    r35 = [(id)r34 setText:@"点击上方「＋」即可保存多套配置，供消息页左上角一键快切"];
    r36 = [UIColor secondaryLabelColor];
    r37 = [(id)r1 textLabel];
    r38 = [(id)r37 setTextColor:r36];
    r39 = [(id)r1 setSelectionStyle:0];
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath section];
    if (!r2) goto label_0x04acb8;
    r3 = [didSelectRowAtIndexPath row];
    r4 = [self->_presets count];
    if (r3 >= r4) goto label_0x04acc0;
    r5 = [didSelectRowAtIndexPath row];
    r6 = [self->_presets objectAtIndexedSubscript:r5];
    r7 = [TKKSConfigPresetStore shared];
    *(v29 - 0x70) = /* weak */ self;
    r8 = [NSMutableArray array];
    r9 = [DAIInsDialogAction actionWithTitle:@"立即应用此方案" style:0 handler:&local_0xa0];
    r10 = [(id)r8 addObject:r9];
    r11 = [DAIInsDialogAction actionWithTitle:@"用当前设置覆盖更新" style:1 handler:&local_0x70];
    r12 = [(id)r8 addObject:r11];
    r13 = [DAIInsDialogAction actionWithTitle:@"重命名方案" style:1 handler:&local_0x38];
    r14 = [(id)r8 addObject:r13];
    r15 = [DAIInsDialogAction actionWithTitle:@"删除此方案" style:2 handler:&local_0x8];
    r16 = [(id)r8 addObject:r15];
    r17 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r18 = [(id)r8 addObject:r17];
    r19 = [(id)r6 name];
    r20 = [(id)r6 summary];
    r21 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"square.stack.3d.up" title:r19 message:r20 actions:r8];
    goto label_0x04acc0;

label_0x04acb8: ;
    r22 = [self addPresetTapped];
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

// [0x04ad40..0x04ad6c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
