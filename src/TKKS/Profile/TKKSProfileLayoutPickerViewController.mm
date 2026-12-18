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
    r1 = [(id)arg1 setFrameless:1];
    r2 = [(id)arg1 setCenteredText:1];
    r3 = [(id)arg1 setShowOrbitalGlow:1];
    r4 = [(id)arg1 setAvatarSize:1];
    return arg1;
}

// [0x1714e0..0x171538] // GlobalBlock struct @ 0x73ef40
DYVal __global_block_invoke_0x1714e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 setAvatarOnRight:1];
    r2 = [(id)arg1 setAvatarCornerRatio:1];
    r3 = [(id)arg1 setAvatarSize:1];
    r4 = [(id)arg1 setAvatarTiltRad:1];
    r5 = [(id)arg1 setCardCornerRadius:1];
    r6 = [(id)arg1 setTopStamp:@"✦ GLASS FLOAT"];
    return arg1;
}

// [0x171538..0x171588] // GlobalBlock struct @ 0x73ef20
DYVal __global_block_invoke_0x171538(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg1 setShowPolaroidMat:1];
    r2 = [(id)arg1 setAvatarTiltRad:1];
    r3 = [(id)arg1 setAvatarCornerRatio:1];
    r4 = [(id)arg1 setAvatarSize:1];
    r5 = [(id)arg1 setCardCornerRadius:1];
    return arg1;
}

// [0x171588..0x1715d0] // GlobalBlock struct @ 0x73ef00
DYVal __global_block_invoke_0x171588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg1 setFrameless:1];
    r2 = [(id)arg1 setAvatarOnRight:1];
    r3 = [(id)arg1 setAvatarSize:1];
    r4 = [(id)arg1 setShowHairline:1];
    r5 = [(id)arg1 setTopStamp:@"ISSUE 09 · PROFILE"];
    return arg1;
}

// [0x1715d0..0x171614] // GlobalBlock struct @ 0x73eee0
DYVal __global_block_invoke_0x1715d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg1 setShowVinylDisc:1];
    r2 = [(id)arg1 setCenteredText:1];
    r3 = [(id)arg1 setFrameless:1];
    r4 = [(id)arg1 setAvatarSize:1];
    r5 = [(id)arg1 setTopStamp:@"SIDE A · NOW PLAYING"];
    return arg1;
}

// [0x171614..0x17164c] // GlobalBlock struct @ 0x73eec0
DYVal __global_block_invoke_0x171614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 setDoubleTier:1];
    r2 = [(id)arg1 setCenteredText:1];
    r3 = [(id)arg1 setAvatarSize:1];
    r4 = [(id)arg1 setCardCornerRadius:1];
    return arg1;
}

// [0x17164c..0x1716fc] // GlobalBlock struct @ 0x73eea0 | Refs: UIColor
DYVal __global_block_invoke_0x17164c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v4, v5;
    r1 = [(id)arg1 setSpineText:@"风\n雅\n小\n志"];
    r2 = [(id)arg1 setAvatarSize:@"风\n雅\n小\n志"];
    r3 = [(id)arg1 setCardCornerRadius:@"风\n雅\n小\n志"];
    r4 = [UIColor colorWithRed:@"风\n雅\n小\n志" green:arg3 blue:v4 alpha:v5];
    r5 = [(id)arg1 setTintLight:r4];
    r6 = [UIColor colorWithRed:r4 green:arg3 blue:v4 alpha:v5];
    r7 = [(id)arg1 setTintDark:r6];
    return r6;
}

// [0x1716fc..0x171728] // GlobalBlock struct @ 0x73ee80
DYVal __global_block_invoke_0x1716fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 setAvatarSize:arg2];
    r2 = [(id)arg1 setCardCornerRadius:arg2];
    return arg1;
}

// [0x171728..0x1717e8] // GlobalBlock struct @ 0x73ee60 | Refs: UIColor
DYVal __global_block_invoke_0x171728(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v4, v5;
    r1 = [(id)arg1 setAvatarCornerRatio:arg2];
    r2 = [(id)arg1 setAvatarSize:arg2];
    r3 = [(id)arg1 setCardCornerRadius:arg2];
    r4 = [(id)arg1 setTopStamp:@"FRAME 024 · LEICA M"];
    r5 = [UIColor colorWithRed:@"FRAME 024 · LEICA M" green:arg3 blue:v4 alpha:v5];
    r6 = [(id)arg1 setTintLight:r5];
    r7 = [UIColor colorWithRed:r5 green:arg3 blue:v4 alpha:v5];
    r8 = [(id)arg1 setTintDark:r7];
    return r7;
}

// [0x1717e8..0x171828] // GlobalBlock struct @ 0x73ee40
DYVal __global_block_invoke_0x1717e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 setAvatarCornerRatio:arg2];
    r2 = [(id)arg1 setAvatarSize:arg2];
    r3 = [(id)arg1 setCardCornerRadius:arg2];
    r4 = [(id)arg1 setTopStamp:@"FEATURED CREATOR"];
    return arg1;
}

// [0x171828..0x171868] // GlobalBlock struct @ 0x73ee20
DYVal __global_block_invoke_0x171828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg1 setShowBackDeck:1];
    r2 = [(id)arg1 setCenteredText:1];
    r3 = [(id)arg1 setShowOrbitalGlow:1];
    r4 = [(id)arg1 setCardCornerRadius:1];
    r5 = [(id)arg1 setAvatarSize:1];
    return arg1;
}

// [0x171868..0x1718ac] // GlobalBlock struct @ 0x73ee00
DYVal __global_block_invoke_0x171868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 setFrameless:1];
    r2 = [(id)arg1 setSpineText:@"个\n人\n档\n案\n·\n志"];
    r3 = [(id)arg1 setShowHairline:1];
    r4 = [(id)arg1 setAvatarSize:1];
    return arg1;
}

// [0x1718ac..0x171960] // GlobalBlock struct @ 0x73ede0 | Refs: UIColor
DYVal __global_block_invoke_0x1718ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v4, v5;
    r1 = [(id)arg1 setShowBarcode:1];
    r2 = [(id)arg1 setTopStamp:@"TK-2026  ·  BOARDING PASS  ·  VIP GATE A1"];
    r3 = [(id)arg1 setAvatarSize:@"TK-2026  ·  BOARDING PASS  ·  VIP GATE A1"];
    r4 = [(id)arg1 setCardCornerRadius:@"TK-2026  ·  BOARDING PASS  ·  VIP GATE A1"];
    r5 = [UIColor colorWithRed:@"TK-2026  ·  BOARDING PASS  ·  VIP GATE A1" green:arg3 blue:v4 alpha:v5];
    r6 = [(id)arg1 setTintLight:r5];
    r7 = [UIColor colorWithRed:r5 green:arg3 blue:v4 alpha:v5];
    r8 = [(id)arg1 setTintDark:r7];
    return r7;
}

// [0x171960..0x171a14] // GlobalBlock struct @ 0x73edc0 | Refs: UIColor
DYVal __global_block_invoke_0x171960(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v4, v5;
    r1 = [(id)arg1 setShowVinylDisc:1];
    r2 = [(id)arg1 setAvatarCornerRatio:1];
    r3 = [(id)arg1 setAvatarSize:1];
    r4 = [UIColor colorWithRed:1 green:arg3 blue:v4 alpha:v5];
    r5 = [(id)arg1 setTintLight:r4];
    r6 = [UIColor colorWithRed:r4 green:arg3 blue:v4 alpha:v5];
    r7 = [(id)arg1 setTintDark:r6];
    return r6;
}

// [0x171a14..0x171ad0] // GlobalBlock struct @ 0x73eda0 | Refs: UIColor
DYVal __global_block_invoke_0x171a14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v4, v5;
    r1 = [(id)arg1 setAvatarCornerRatio:arg2];
    r2 = [(id)arg1 setAvatarSize:arg2];
    r3 = [(id)arg1 setShowHairline:1];
    r4 = [(id)arg1 setShowOrbitalGlow:1];
    r5 = [(id)arg1 setCardCornerRadius:1];
    r6 = [UIColor colorWithRed:1 green:arg3 blue:v4 alpha:v5];
    r7 = [(id)arg1 setTintLight:r6];
    r8 = [UIColor colorWithRed:r6 green:arg3 blue:v4 alpha:v5];
    r9 = [(id)arg1 setTintDark:r8];
    return r8;
}

// [0x171ad0..0x171b18] // GlobalBlock struct @ 0x73ed80
DYVal __global_block_invoke_0x171ad0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 setShowPolaroidMat:1];
    r2 = [(id)arg1 setAvatarTiltRad:1];
    r3 = [(id)arg1 setAvatarCornerRatio:1];
    r4 = [(id)arg1 setAvatarSize:1];
    return arg1;
}

// [0x171b18..0x171b3c] // GlobalBlock struct @ 0x73ed60
DYVal __global_block_invoke_0x171b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 setCenteredText:1];
    r2 = [(id)arg1 setCardCornerRadius:1];
    return arg1;
}

// [0x171b3c..0x171b74] // GlobalBlock struct @ 0x73ed40
DYVal __global_block_invoke_0x171b3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 setCenteredText:1];
    r2 = [(id)arg1 setShowOrbitalGlow:1];
    r3 = [(id)arg1 setFrameless:1];
    r4 = [(id)arg1 setAvatarSize:1];
    return arg1;
}

#pragma mark - @implementation TKKSProfileLayoutPickerViewController

@implementation TKKSProfileLayoutPickerViewController

// [0x171b74..0x171c90]
- (id)initWithTitle:(id)title selectedMode:(NSInteger)selectedMode onSelect:(id /* block */)onSelect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [super initWithStyle:2];
    if (!r1) goto label_0x171c7c;
    r2 = [(id)r1 setTitle:((title == 0) ? @"选择主页排版（18 套精雕）" : title)];
    r1->_selectedMode = selectedMode;
    r3 = onSelect.copy;
    r1->_onSelect = r3;
    r4 = [TKKSProfileLayoutCatalog allSpecs];
    r5 = [(id)r4 count];
    r6 = [(id)r4 subarrayWithRange:0];
    r1->_classicSpecs = r6;
    r7 = [(id)r4 count];
    if (r7 < 9) goto label_0x171c50;
    r8 = [(id)r4 count];
    r9 = [(id)r4 subarrayWithRange:8];
    goto label_0x171c54;

label_0x171c54: ;
    r1->_bespokeSpecs = NSArray0__struct;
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
    r1 = [super viewDidLoad];
    r2 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:0 target:self action:@selector(closeSelf)];
    r3 = [self navigationItem];
    r4 = [(id)r3 setRightBarButtonItem:r2];
    return;
}

// [0x171d00..0x171d04]
- (void)closeSelf {
    [self dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x171d04..0x171d08]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x171d08..0x171d2c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return [self[0x87da8c[((numberOfRowsInSection == 0) ? 0xbac : 0xba8)]] count];
}

// [0x171d2c..0x171d48]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal tmp1;
    tmp1 = ((titleForHeaderInSection == 0) ? @"全新精雕 10 套（N1–N10 · 预览同款 1:1 还原）" : @"经典精修 8 套（P1–P8）");
    return tmp1;
}

// [0x171d48..0x171f34]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:0];
    r2 = [cellForRowAtIndexPath section];
    r3 = [cellForRowAtIndexPath row];
    r4 = [self[0x87da8c[((r2 == 0) ? 0xbac : 0xba8)]] objectAtIndexedSubscript:r3];
    r5 = [(id)r4 mode];
    r6 = [(id)r4 title];
    r7 = [(id)r1 textLabel];
    r8 = [(id)r7 setText:r6];
    r9 = [UIFont systemFontOfSize:r6 weight:0];
    r10 = [(id)r1 textLabel];
    r11 = [(id)r10 setFont:r9];
    r12 = [(id)r4 subtitle];
    r13 = [(id)r1 detailTextLabel];
    r14 = [(id)r13 setText:r12];
    r15 = [UIColor secondaryLabelColor];
    r16 = [(id)r1 detailTextLabel];
    r17 = [(id)r16 setTextColor:r15];
    r18 = [(id)r4 symbolName];
    r19 = [UIImage systemImageNamed:r18];
    r20 = [(id)r1 imageView];
    r21 = [(id)r20 setImage:r19];
    r22 = [(id)r4 accentColor];
    r23 = [(id)r1 imageView];
    r24 = [(id)r23 setTintColor:r22];
    r25 = [(id)r1 setAccessoryType:((r5 == self->_selectedMode) ? 3 : 0)];
    return r1;
}

// [0x171f34..0x171fec]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath section];
    r3 = [didSelectRowAtIndexPath row];
    r4 = [self[0x87da8c[((r2 == 0) ? 0xbac : 0xba8)]] objectAtIndexedSubscript:r3];
    r5 = [(id)r4 mode];
    self->_selectedMode = r5;
    if (!self->_onSelect) goto label_0x171fc0;
    r6 = [(id)r4 mode];
    r7 = (self->_onSelect[0x10])(self->_onSelect, r6, r3, 1);
    r8 = [tableView reloadData];
    r9 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r10 = [(id)r9 impactOccurred];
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

// [0x17204c..0x172078]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
