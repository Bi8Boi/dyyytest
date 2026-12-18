// ============================================================================
//  DY778LAAppearanceSample.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAAppearanceSample : DY778LAPage
//  Layout    : Binary Class @ 0x884a58 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 5 methods, 0 helper/hook funcs
//  Class Refs: DY778LAAnchorCell, NSDictionary
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LAAppearanceSample

@implementation DY778LAAppearanceSample

// [0x27b054..0x27b11c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [super viewDidLoad];
    r2 = [self heading];
    r3 = [(id)r2 setText:@"直播数据分析"];
    r4 = [self subtitle];
    r5 = [(id)r4 setText:@"样式预览 · 示例数据"];
    r6 = [self actions];
    r7 = hook_or_fn_0x2c24e4(@"全部刷新", @"arrow.clockwise", 0, 0);
    r8 = [(id)r6 addArrangedSubview:r7];
    r9 = [self addCloseAction];
    return;
}

// [0x27b11c..0x27b120]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return 2;
}

// [0x27b120..0x27b138]
- (id)tableView:(id)tableView viewForHeaderInSection:(NSInteger)viewForHeaderInSection {
    return hook_or_fn_0x2c9620(@"当前主播", @"antenna.radiowaves.left.and.right", 0, viewForHeaderInSection);
}

// [0x27b138..0x27b148]
- (double)tableView:(id)tableView heightForHeaderInSection:(NSInteger)heightForHeaderInSection {
    return 44;
}

// [0x27b148..0x27b2cc]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x60, local_0x8;
    DYVal stack_chk_guard;
    r1 = [[DY778LAAnchorCell alloc] initWithStyle:0 reuseIdentifier:0];
    r2 = [cellForRowAtIndexPath row];
    r3 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x8 count:11];
    r4 = [cellForRowAtIndexPath row];
    r5 = [(id)r1 bind:r3 current:(r4 == 0) rankLoading:0 roomLoading:0];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x27b2c8;
    return r1;

label_0x27b2c8: ;
    return (id)DYVal();
}

@end
