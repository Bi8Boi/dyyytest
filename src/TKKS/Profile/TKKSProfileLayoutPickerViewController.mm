// ============================================================================
//  TKKSProfileLayoutPickerViewController.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileLayoutPickerViewController : UITableViewController
//  Layout    : Binary Class @ 0x882690 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 17 methods, 18 helper/hook funcs
//  Class Refs: TKKSProfileLayoutCatalog, UIBarButtonItem, UIColor, UIFont, UIImage, UIImpactFeedbackGenerator, UITableViewCell
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1714a4..0x1714e0] // GlobalBlock struct @ 0x73ef60
DYVal __global_block_invoke_0x1714a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(setFrameless:), 1);
    r2 = DYMsg(arg1, @selector(setCenteredText:), 1);
    r3 = DYMsg(arg1, @selector(setShowOrbitalGlow:), 1);
    r4 = DYMsg(arg1, @selector(setAvatarSize:), 1);
    return arg1;
}

// [0x1714e0..0x171538] // GlobalBlock struct @ 0x73ef40
DYVal __global_block_invoke_0x1714e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(setAvatarOnRight:), 1);
    r2 = DYMsg(arg1, @selector(setAvatarCornerRatio:), 1);
    r3 = DYMsg(arg1, @selector(setAvatarSize:), 1);
    r4 = DYMsg(arg1, @selector(setAvatarTiltRad:), 1);
    r5 = DYMsg(arg1, @selector(setCardCornerRadius:), 1);
    r6 = DYMsg(arg1, @selector(setTopStamp:), @"✦ GLASS FLOAT");
    return arg1;
}

// [0x171538..0x171588] // GlobalBlock struct @ 0x73ef20
DYVal __global_block_invoke_0x171538(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(setShowPolaroidMat:), 1);
    r2 = DYMsg(arg1, @selector(setAvatarTiltRad:), 1);
    r3 = DYMsg(arg1, @selector(setAvatarCornerRatio:), 1);
    r4 = DYMsg(arg1, @selector(setAvatarSize:), 1);
    r5 = DYMsg(arg1, @selector(setCardCornerRadius:), 1);
    return arg1;
}

// [0x171588..0x1715d0] // GlobalBlock struct @ 0x73ef00
DYVal __global_block_invoke_0x171588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(setFrameless:), 1);
    r2 = DYMsg(arg1, @selector(setAvatarOnRight:), 1);
    r3 = DYMsg(arg1, @selector(setAvatarSize:), 1);
    r4 = DYMsg(arg1, @selector(setShowHairline:), 1);
    r5 = DYMsg(arg1, @selector(setTopStamp:), @"ISSUE 09 · PROFILE");
    return arg1;
}

// [0x1715d0..0x171614] // GlobalBlock struct @ 0x73eee0
DYVal __global_block_invoke_0x1715d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(setShowVinylDisc:), 1);
    r2 = DYMsg(arg1, @selector(setCenteredText:), 1);
    r3 = DYMsg(arg1, @selector(setFrameless:), 1);
    r4 = DYMsg(arg1, @selector(setAvatarSize:), 1);
    r5 = DYMsg(arg1, @selector(setTopStamp:), @"SIDE A · NOW PLAYING");
    return arg1;
}

// [0x171614..0x17164c] // GlobalBlock struct @ 0x73eec0
DYVal __global_block_invoke_0x171614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(setDoubleTier:), 1);
    r2 = DYMsg(arg1, @selector(setCenteredText:), 1);
    r3 = DYMsg(arg1, @selector(setAvatarSize:), 1);
    r4 = DYMsg(arg1, @selector(setCardCornerRadius:), 1);
    return arg1;
}

// [0x17164c..0x1716fc] // GlobalBlock struct @ 0x73eea0 | Refs: UIColor
DYVal __global_block_invoke_0x17164c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v4, v5;
    r1 = DYMsg(arg1, @selector(setSpineText:), @"风\n雅\n小\n志");
    r2 = DYMsg(arg1, @selector(setAvatarSize:), @"风\n雅\n小\n志");
    r3 = DYMsg(arg1, @selector(setCardCornerRadius:), @"风\n雅\n小\n志");
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"风\n雅\n小\n志", arg3, v4, v5);
    r5 = DYMsg(arg1, @selector(setTintLight:), r4);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r4, arg3, v4, v5);
    r7 = DYMsg(arg1, @selector(setTintDark:), r6);
    return r6;
}

// [0x1716fc..0x171728] // GlobalBlock struct @ 0x73ee80
DYVal __global_block_invoke_0x1716fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(setAvatarSize:), arg2);
    r2 = DYMsg(arg1, @selector(setCardCornerRadius:), arg2);
    return arg1;
}

// [0x171728..0x1717e8] // GlobalBlock struct @ 0x73ee60 | Refs: UIColor
DYVal __global_block_invoke_0x171728(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v4, v5;
    r1 = DYMsg(arg1, @selector(setAvatarCornerRatio:), arg2);
    r2 = DYMsg(arg1, @selector(setAvatarSize:), arg2);
    r3 = DYMsg(arg1, @selector(setCardCornerRadius:), arg2);
    r4 = DYMsg(arg1, @selector(setTopStamp:), @"FRAME 024 · LEICA M");
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"FRAME 024 · LEICA M", arg3, v4, v5);
    r6 = DYMsg(arg1, @selector(setTintLight:), r5);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r5, arg3, v4, v5);
    r8 = DYMsg(arg1, @selector(setTintDark:), r7);
    return r7;
}

// [0x1717e8..0x171828] // GlobalBlock struct @ 0x73ee40
DYVal __global_block_invoke_0x1717e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(setAvatarCornerRatio:), arg2);
    r2 = DYMsg(arg1, @selector(setAvatarSize:), arg2);
    r3 = DYMsg(arg1, @selector(setCardCornerRadius:), arg2);
    r4 = DYMsg(arg1, @selector(setTopStamp:), @"FEATURED CREATOR");
    return arg1;
}

// [0x171828..0x171868] // GlobalBlock struct @ 0x73ee20
DYVal __global_block_invoke_0x171828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(setShowBackDeck:), 1);
    r2 = DYMsg(arg1, @selector(setCenteredText:), 1);
    r3 = DYMsg(arg1, @selector(setShowOrbitalGlow:), 1);
    r4 = DYMsg(arg1, @selector(setCardCornerRadius:), 1);
    r5 = DYMsg(arg1, @selector(setAvatarSize:), 1);
    return arg1;
}

// [0x171868..0x1718ac] // GlobalBlock struct @ 0x73ee00
DYVal __global_block_invoke_0x171868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(setFrameless:), 1);
    r2 = DYMsg(arg1, @selector(setSpineText:), @"个\n人\n档\n案\n·\n志");
    r3 = DYMsg(arg1, @selector(setShowHairline:), 1);
    r4 = DYMsg(arg1, @selector(setAvatarSize:), 1);
    return arg1;
}

// [0x1718ac..0x171960] // GlobalBlock struct @ 0x73ede0 | Refs: UIColor
DYVal __global_block_invoke_0x1718ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v4, v5;
    r1 = DYMsg(arg1, @selector(setShowBarcode:), 1);
    r2 = DYMsg(arg1, @selector(setTopStamp:), @"TK-2026  ·  BOARDING PASS  ·  VIP GATE A1");
    r3 = DYMsg(arg1, @selector(setAvatarSize:), @"TK-2026  ·  BOARDING PASS  ·  VIP GATE A1");
    r4 = DYMsg(arg1, @selector(setCardCornerRadius:), @"TK-2026  ·  BOARDING PASS  ·  VIP GATE A1");
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"TK-2026  ·  BOARDING PASS  ·  VIP GATE A1", arg3, v4, v5);
    r6 = DYMsg(arg1, @selector(setTintLight:), r5);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r5, arg3, v4, v5);
    r8 = DYMsg(arg1, @selector(setTintDark:), r7);
    return r7;
}

// [0x171960..0x171a14] // GlobalBlock struct @ 0x73edc0 | Refs: UIColor
DYVal __global_block_invoke_0x171960(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v4, v5;
    r1 = DYMsg(arg1, @selector(setShowVinylDisc:), 1);
    r2 = DYMsg(arg1, @selector(setAvatarCornerRatio:), 1);
    r3 = DYMsg(arg1, @selector(setAvatarSize:), 1);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, arg3, v4, v5);
    r5 = DYMsg(arg1, @selector(setTintLight:), r4);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r4, arg3, v4, v5);
    r7 = DYMsg(arg1, @selector(setTintDark:), r6);
    return r6;
}

// [0x171a14..0x171ad0] // GlobalBlock struct @ 0x73eda0 | Refs: UIColor
DYVal __global_block_invoke_0x171a14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v4, v5;
    r1 = DYMsg(arg1, @selector(setAvatarCornerRatio:), arg2);
    r2 = DYMsg(arg1, @selector(setAvatarSize:), arg2);
    r3 = DYMsg(arg1, @selector(setShowHairline:), 1);
    r4 = DYMsg(arg1, @selector(setShowOrbitalGlow:), 1);
    r5 = DYMsg(arg1, @selector(setCardCornerRadius:), 1);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, arg3, v4, v5);
    r7 = DYMsg(arg1, @selector(setTintLight:), r6);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r6, arg3, v4, v5);
    r9 = DYMsg(arg1, @selector(setTintDark:), r8);
    return r8;
}

// [0x171ad0..0x171b18] // GlobalBlock struct @ 0x73ed80
DYVal __global_block_invoke_0x171ad0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(setShowPolaroidMat:), 1);
    r2 = DYMsg(arg1, @selector(setAvatarTiltRad:), 1);
    r3 = DYMsg(arg1, @selector(setAvatarCornerRatio:), 1);
    r4 = DYMsg(arg1, @selector(setAvatarSize:), 1);
    return arg1;
}

// [0x171b18..0x171b3c] // GlobalBlock struct @ 0x73ed60
DYVal __global_block_invoke_0x171b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(setCenteredText:), 1);
    r2 = DYMsg(arg1, @selector(setCardCornerRadius:), 1);
    return arg1;
}

// [0x171b3c..0x171b74] // GlobalBlock struct @ 0x73ed40
DYVal __global_block_invoke_0x171b3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(setCenteredText:), 1);
    r2 = DYMsg(arg1, @selector(setShowOrbitalGlow:), 1);
    r3 = DYMsg(arg1, @selector(setFrameless:), 1);
    r4 = DYMsg(arg1, @selector(setAvatarSize:), 1);
    return arg1;
}

#pragma mark - @implementation TKKSProfileLayoutPickerViewController

@implementation TKKSProfileLayoutPickerViewController

// [0x171b74..0x171c90]
- (id)initWithTitle:(id)title selectedMode:(NSInteger)selectedMode onSelect:(id /* block */)onSelect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileLayoutPickerViewController")), @selector(initWithStyle:), 2);
    if (!r1) goto label_0x171c7c;
    r2 = DYMsg(r1, @selector(setTitle:), ((title == 0) ? DYVal(@"选择主页排版（18 套精雕）" ) : DYVal(title)));
    ((TKKSProfileLayoutPickerViewController *)(id)DYVal(r1))->_selectedMode = selectedMode;
    r3 = DYMsg(onSelect, @selector(copy));
    ((TKKSProfileLayoutPickerViewController *)(id)DYVal(r1))->_onSelect = r3;
    r4 = DYMsg(objc_getClass("TKKSProfileLayoutCatalog"), @selector(allSpecs));
    r5 = DYMsg(r4, @selector(count));
    r6 = DYMsg(r4, @selector(subarrayWithRange:), 0);
    ((TKKSProfileLayoutPickerViewController *)(id)DYVal(r1))->_classicSpecs = r6;
    r7 = DYMsg(r4, @selector(count));
    if (r7 < 9) goto label_0x171c50;
    r8 = DYMsg(r4, @selector(count));
    r9 = DYMsg(r4, @selector(subarrayWithRange:), 8);
    goto label_0x171c54;

label_0x171c54: ;
    ((TKKSProfileLayoutPickerViewController *)(id)DYVal(r1))->_bespokeSpecs = NSArray0__struct;
    if (r7 < 9) goto label_0x171c78;
    return r1;

label_0x171c50: ;
label_0x171c78: ;
label_0x171c7c: ;
    return (id)DYVal();
}

// [0x171c90..0x171d00]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileLayoutPickerViewController")), @selector(viewDidLoad));
    r2 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithBarButtonSystemItem:target:action:), 0, self, @selector(closeSelf));
    r3 = DYMsg(self, @selector(navigationItem));
    r4 = DYMsg(r3, @selector(setRightBarButtonItem:), r2);
    return;
}

// [0x171d00..0x171d04]
- (void)closeSelf {
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x171d04..0x171d08]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x171d08..0x171d2c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return DYMsg(self[DYVal(0x87da8c)[((numberOfRowsInSection == 0) ? DYVal(0xbac ) : DYVal(0xba8))]], @selector(count));
}

// [0x171d2c..0x171d48]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal tmp1;
    tmp1 = ((titleForHeaderInSection == 0) ? DYVal(@"全新精雕 10 套（N1–N10 · 预览同款 1) : DYVal(1 还原）" : @"经典精修 8 套（P1–P8）"));
    return tmp1;
}

// [0x171d48..0x171f34]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, 0);
    r2 = DYMsg(cellForRowAtIndexPath, @selector(section));
    r3 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r4 = DYMsg(self[DYVal(0x87da8c)[((r2 == 0) ? DYVal(0xbac ) : DYVal(0xba8))]], @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(r4, @selector(mode));
    r6 = DYMsg(r4, @selector(title));
    r7 = DYMsg(r1, @selector(textLabel));
    r8 = DYMsg(r7, @selector(setText:), r6);
    r9 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r6, 0);
    r10 = DYMsg(r1, @selector(textLabel));
    r11 = DYMsg(r10, @selector(setFont:), r9);
    r12 = DYMsg(r4, @selector(subtitle));
    r13 = DYMsg(r1, @selector(detailTextLabel));
    r14 = DYMsg(r13, @selector(setText:), r12);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r16 = DYMsg(r1, @selector(detailTextLabel));
    r17 = DYMsg(r16, @selector(setTextColor:), r15);
    r18 = DYMsg(r4, @selector(symbolName));
    r19 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), r18);
    r20 = DYMsg(r1, @selector(imageView));
    r21 = DYMsg(r20, @selector(setImage:), r19);
    r22 = DYMsg(r4, @selector(accentColor));
    r23 = DYMsg(r1, @selector(imageView));
    r24 = DYMsg(r23, @selector(setTintColor:), r22);
    r25 = DYMsg(r1, @selector(setAccessoryType:), ((r5 == self->_selectedMode) ? DYVal(3 ) : DYVal(0)));
    return r1;
}

// [0x171f34..0x171fec]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r4 = DYMsg(self[DYVal(0x87da8c)[((r2 == 0) ? DYVal(0xbac ) : DYVal(0xba8))]], @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(r4, @selector(mode));
    self->_selectedMode = r5;
    if (!self->_onSelect) goto label_0x171fc0;
    r6 = DYMsg(r4, @selector(mode));
    r7 = (self->_onSelect[0x10])(self->_onSelect, r6, r3, 1);
    r8 = DYMsg(tableView, @selector(reloadData));
    r9 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r10 = DYMsg(r9, @selector(impactOccurred));
    return;

label_0x171fc0: ;
    return;
}

// [0x171fec..0x171ff8]
- (NSInteger)selectedMode {
    return self->_selectedMode;
}

// [0x171ff8..0x172004]
- (void)setSelectedMode:(NSInteger)selectedMode {
    self->_selectedMode = selectedMode;
    return;
}

// [0x172004..0x172010]
- (id /* block */)onSelect {
    return self->_onSelect;
}

// [0x172010..0x17201c]
- (void)setOnSelect:(id /* block */)onSelect {
    self->_onSelect = onSelect;
    return;
}

// [0x17201c..0x172028]
- (id)bespokeSpecs {
    return self->_bespokeSpecs;
}

// [0x172028..0x172034]
- (void)setBespokeSpecs:(id)bespokeSpecs {
    self->_bespokeSpecs = bespokeSpecs;
    return;
}

// [0x172034..0x172040]
- (id)classicSpecs {
    return self->_classicSpecs;
}

// [0x172040..0x17204c]
- (void)setClassicSpecs:(id)classicSpecs {
    self->_classicSpecs = classicSpecs;
    return;
}


@end
