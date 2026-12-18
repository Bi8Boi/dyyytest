// ============================================================================
//  TKKSFilterPillBar.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSFilterPillBar : UIView
//  Layout    : Binary Class @ 0x882280 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 14 methods, 0 helper/hook funcs
//  Class Refs: NSArray, NSLayoutConstraint, NSMutableArray, TKKSConfig, TKKSGlassCardView, UIButton, UIColor, UIFont
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSFilterPillBar

@implementation TKKSFilterPillBar

// [0x1360fc..0x136140]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x136134;
    r2 = [(id)r1 setupPills];

label_0x136134: ;
    return r1;
}

// [0x136140..0x1364f4]
- (void)setupPills {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x80;
    DYVal stack_chk_guard, v3;
    r1 = [UIColor clearColor];
    r2 = [self setBackgroundColor:r1];
    r3 = [NSMutableArray array];
    r4 = [NSMutableArray array];
    r5 = [@[@"全部", @"未读", @"置顶", @"群聊"] count];
    if (0 >= r5) goto label_0x136494;
    r6 = [[TKKSGlassCardView alloc] initWithCornerRadius:r1 tintAlpha:v3];
    r7 = [(id)r6 setInteractiveGlass:1];
    r8 = [self addSubview:r6];
    r9 = [(id)r3 addObject:r6];
    r10 = [UIButton buttonWithType:0];
    r11 = [(id)r10 setTag:0];
    r12 = [(id)r10 setTranslatesAutoresizingMaskIntoConstraints:0];
    r13 = [@[@"全部", @"未读", @"置顶", @"群聊"] objectAtIndexedSubscript:0];
    r14 = [(id)r10 setTitle:r13 forState:0];
    r15 = [UIFont systemFontOfSize:r13 weight:0];
    r16 = [(id)r10 titleLabel];
    r17 = [(id)r16 setFont:r15];
    r18 = [(id)r10 setContentHorizontalAlignment:0];
    r19 = [(id)r10 setContentVerticalAlignment:0];
    r20 = [(id)r10 addTarget:self action:@selector(handleButtonTap:) forControlEvents:64];
    r21 = [(id)r6 contentView];
    r22 = [(id)r21 addSubview:r10];
    r23 = [(id)r10 leadingAnchor];
    r24 = [(id)r6 contentView];
    r25 = [(id)r24 leadingAnchor];
    r26 = [(id)r23 constraintEqualToAnchor:r25];
    r27 = [(id)r10 trailingAnchor];
    r28 = [(id)r6 contentView];
    r29 = [(id)r28 trailingAnchor];
    r30 = [(id)r27 constraintEqualToAnchor:r29];
    r31 = [(id)r10 topAnchor];
    r32 = [(id)r6 contentView];
    r33 = [(id)r32 topAnchor];
    r34 = [(id)r31 constraintEqualToAnchor:r33];
    r35 = [(id)r10 bottomAnchor];
    r36 = [(id)r6 contentView];
    r37 = [(id)r36 bottomAnchor];
    r38 = [(id)r35 constraintEqualToAnchor:r37];
    r39 = [NSArray arrayWithObjects:&local_0x80 count:4];
    r40 = [NSLayoutConstraint activateConstraints:r39];
    r41 = [(id)r4 addObject:r10];
    goto label_0x1361cc;

label_0x136494: ;
    r42 = [(id)r3 copy];
    self->_pillCards = r42;
    r43 = [(id)r4 copy];
    self->_buttons = r43;
    self->_selectedTab = 0;
    r44 = [self refreshSelectionVisuals];
    if ((*stack_chk_guard) != 0) goto label_0x1364f0;
    return;

label_0x1364f0: ;

label_0x1361cc: ;
    return;
}

// [0x1364f4..0x136504]
- (void)setSelectedTab:(NSInteger)selectedTab {
    self->_selectedTab = selectedTab;
    return;
}

// [0x136504..0x136578]
- (void)handleButtonTap:(id)handleButtonTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = [handleButtonTap tag];
    r2 = [self selectedTab];
    if (r1 == r2) goto label_0x136570;
    r3 = [self setSelectedTab:r1];
    r4 = [self onSelectTab];
    if (!r4) goto label_0x136570;
    r5 = [self onSelectTab];
    (r5[0x10])(r5, r1, r1);
    return;
    return;

label_0x136570: ;
    return;
}

// [0x136578..0x136898]
- (void)refreshSelectionVisuals {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x20;
    DYVal v2, v3, v4, v5;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 textColorForZone:0];
    if (!r2) goto label_0x1365cc;
    goto label_0x1365f8;

label_0x1365cc: ;
    r3 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x1365f8: ;
    r4 = [(id)r2 colorWithAlphaComponent:v2];
    if (!r4) goto label_0x136628;
    goto label_0x136640;

label_0x136628: ;
    r5 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r6 = [(id)r2 colorWithAlphaComponent:__global_block_0x13e4fc];
    if (!r6) goto label_0x136674;
    goto label_0x1366bc;

label_0x136674: ;
    r7 = [UIColor colorWithDynamicProvider:&local_0x20];
    r8 = [TKKSConfig shared];
    r9 = [(id)r8 messageFilterOrder];

label_0x1366f8: ;
    r10 = [self buttons];
    r11 = [(id)r10 count];
    if (0 >= r11) goto label_0x136870;
    r12 = [(id)r9 count];
    if (0 >= r12) goto label_0x136740;
    r13 = [(id)r9 objectAtIndexedSubscript:0];
    r14 = [(id)r13 integerValue];

label_0x136740: ;
    r15 = [self selectedTab];
    r16 = [self pillCards];
    r17 = [(id)r16 objectAtIndexedSubscript:0];
    r18 = [self buttons];
    r19 = [(id)r18 objectAtIndexedSubscript:0];
    r20 = [(id)r19 setTag:r14];
    r21 = [TKKSConfig shared];
    r22 = [(id)r21 messageFilterTitleForTab:r14];
    r23 = [(id)r19 currentTitle];
    r24 = [(id)r23 isEqualToString:r22];
    if ((r24 & 1)) goto label_0x1367e4;
    r25 = [(id)r19 setTitle:r22 forState:0];

label_0x1367e4: ;
    r26 = [(id)r17 setTintAlpha:v2];
    r27 = [(id)r17 setGlassTintColor:((r14 == r15) ? ((r14 == r15) ? 8 : 0) : 0)];
    r28 = hook_or_fn_0x13ebe0(0, ((r14 == r15) ? ((r14 == r15) ? 8 : 0) : 0));
    r29 = [(id)r19 titleLabel];
    r30 = [(id)r29 setFont:r28];
    r31 = [(id)r19 setTitleColor:((r14 == r15) ? r3 : 0x610db0) forState:0];
    goto label_0x1366f8;
    return;

label_0x136640: ;
label_0x1366bc: ;
label_0x136870: ;
    return;
}

// [0x136898..0x136974]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self bounds];

label_0x136908: ;
    r4 = [self pillCards];
    r5 = [(id)r4 count];
    if (0 >= r5) goto label_0x13696c;
    r6 = [self pillCards];
    r7 = [(id)r6 objectAtIndexedSubscript:0];
    r8 = [(id)r7 setFrame:CGRectMake(d0, d1, d2, 38)];
    goto label_0x136908;

label_0x13696c: ;
    return;
}

// [0x136974..0x136980]
- (NSInteger)selectedTab {
    return self->_selectedTab;
}

// [0x136980..0x13698c]
- (id /* block */)onSelectTab {
    return self->_onSelectTab;
}

// [0x13698c..0x136998]
- (void)setOnSelectTab:(id /* block */)onSelectTab {
    self->_onSelectTab = onSelectTab;
    return;
}

// [0x136998..0x1369a4]
- (id)pillCards {
    return self->_pillCards;
}

// [0x1369a4..0x1369d0]
- (void)setPillCards:(id)pillCards {
    self->_pillCards = pillCards;
    return;
}

// [0x1369d0..0x1369dc]
- (id)buttons {
    return self->_buttons;
}

// [0x1369dc..0x136a08]
- (void)setButtons:(id)buttons {
    self->_buttons = buttons;
    return;
}

// [0x136a08..0x136a34]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
