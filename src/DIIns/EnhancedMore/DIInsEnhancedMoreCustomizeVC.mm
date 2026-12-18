// ============================================================================
//  DIInsEnhancedMoreCustomizeVC.mm
//  Subsystem : DIIns / EnhancedMore
//  Hierarchy : DIInsEnhancedMoreCustomizeVC : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x887898 | Instance Size: 48 bytes
//  Members   : 5 ivars, 9 properties, 28 methods, 62 helper/hook funcs
//  Pref Keys : DYInsDefaultLiveQuality, DYInsEnhancedMore_Enabled_v2, DYInsEnhancedMore_LiveEnabled_v1, DYInsEnhancedMore_LiveOrder_v1, DYInsEnhancedMore_Order_v2, DYInsEnhancedMore_PetName, DYInsEnhancedMore_PetSlug
//  Class Refs: DAITheme, NSArray, NSFileManager, NSIndexPath, NSLayoutConstraint, NSMutableArray, NSMutableDictionary, NSNumber (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3c82b8..0x3c83a4] // Keys: DYInsEnhancedMore_PetName, DYInsEnhancedMore_PetSlug | Refs: NSFileManager, NSUserDefaults
DYVal hook_or_fn_0x3c82b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(removeObjectForKey:), @"DYInsEnhancedMore_PetSlug");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(removeObjectForKey:), @"DYInsEnhancedMore_PetName");
    g_data_0x88f348 = 0;
    g_data_0x88bec9 = 1;
    r5 = DYMsg(arg0, @selector(length));
    if (!r5) goto label_0x3c8344;
    r6 = hook_or_fn_0x3bd174(r5, arg1, @"DYInsEnhancedMore_PetName", arg3);
    r7 = DYMsg(arg0, @selector(writeToFile:atomically:), r6, 1);
    r8 = hook_or_fn_0x3bd1cc(arg0, arg1, r6, 1);
    goto label_0x3c8378;
    r9 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r10 = hook_or_fn_0x3bd174(r9, arg1, r6, 1);
    r11 = DYMsg(r9, @selector(removeItemAtPath:error:), r10, 0);

label_0x3c8378: ;
    g_data_0x88f340 = v0;
    g_data_0x88beca = 1;
    r12 = hook_or_fn_0x3c6cd4(g_data_0x88f340);
    return arg0;

label_0x3c8344: ;
    return (DYVal)DYVal();
}

// [0x3c969c..0x3c97c4] // Keys: DYInsEnhancedMore_LiveEnabled_v1 | Refs: NSMutableDictionary, NSNumber, NSUserDefaults
DYVal hook_or_fn_0x3c969c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v2, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(dictionaryForKey:), @"DYInsEnhancedMore_LiveEnabled_v1");
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r4 = hook_or_fn_0x3b9f10(r3, arg1, @"DYInsEnhancedMore_LiveEnabled_v1", arg3);
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r5) goto label_0x3c97a4;

label_0x3c9714: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3c9724;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r8 = DYMsg(r2, @selector(objectForKeyedSubscript:), r7);
    if (!r8) goto label_0x3c9774;
    r9 = DYMsg(r8, @selector(boolValue));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r9);
    goto label_0x3c9778;

label_0x3c9778: ;
    r11 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), v2, r7);
    if (!r8) goto label_0x3c9788;
    if ((0 + 1) < r5) goto label_0x3c9718;
    r12 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r12) goto label_0x3c9714;
    if (stack_chk_guard != v8) goto label_0x3c97c0;
    return r3;

label_0x3c97c0: ;

label_0x3c9718: ;
label_0x3c9724: ;
label_0x3c9774: ;
label_0x3c9788: ;
label_0x3c97a4: ;
    return (DYVal)DYVal();
}

// [0x3c9fc0..0x3c9fdc]
DYVal hook_or_fn_0x3c9fc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f3b8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
}

// [0x3c9fdc..0x3c9ff8]
DYVal hook_or_fn_0x3c9fdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f3c0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
}

// [0x3c9ff8..0x3ca014]
DYVal hook_or_fn_0x3c9ff8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f3c8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
}

// [0x3ca014..0x3ca0a4]
DYVal hook_or_fn_0x3ca014(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d1 = 0.0;
    r1 = (g_data_0x88f3d0)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bec7 != 1) goto label_0x3ca09c;
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x3ca074;
    (*DYVal(0x88f370)) = /* weak */ arg0;

label_0x3ca074: ;
    r4 = DYCallSDK(CACurrentMediaTime);
    if ((d0 - d1) <= 0.1) goto label_0x3ca09c;
    g_data_0x88f658 = d0;
    r5 = hook_or_fn_0x3bbafc(r4);

label_0x3ca09c: ;
    return hook_or_fn_0x3caccc();
}

// [0x3ca0a4..0x3ca0c0]
DYVal hook_or_fn_0x3ca0a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f3e0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
}

// [0x3ca0c0..0x3ca0dc]
DYVal hook_or_fn_0x3ca0c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f3e8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
}

// [0x3ca0dc..0x3ca0f8]
DYVal hook_or_fn_0x3ca0dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f3f8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
}

// [0x3ca0f8..0x3ca12c]
DYVal hook_or_fn_0x3ca0f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88f400)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
    return r1;
}

// [0x3ca12c..0x3ca160]
DYVal hook_or_fn_0x3ca12c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88f408)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
    return r1;
}

// [0x3ca160..0x3ca17c]
DYVal hook_or_fn_0x3ca160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f410)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
}

// [0x3ca17c..0x3ca198]
DYVal hook_or_fn_0x3ca17c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f420)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
}

// [0x3ca198..0x3ca1b4]
DYVal hook_or_fn_0x3ca198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f428)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
}

// [0x3ca1b4..0x3ca1dc]
DYVal hook_or_fn_0x3ca1b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f438)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cb040(arg0, arg1, arg2, arg3);
}

// [0x3ca1dc..0x3ca204]
DYVal hook_or_fn_0x3ca1dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f440)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
}

// [0x3ca204..0x3ca22c]
DYVal hook_or_fn_0x3ca204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f448)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
}

// [0x3ca22c..0x3ca25c]
DYVal hook_or_fn_0x3ca22c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88f450)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x3ca25c..0x3ca2c8]
DYVal hook_or_fn_0x3ca25c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v2;
    double d8 = 0.0;
    if ((g_data_0x88becd & 1)) goto label_0x3ca2b4;
    r1 = hook_or_fn_0x3bdcf8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3ca2b4;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3ca2b4;
    if ((d8 + -1) <= 0.02) goto label_0x3ca2b4;
    goto label_0x3ca2c0;

label_0x3ca2b4: ;

label_0x3ca2c0: ;
    return (v2)();
}

// [0x3ca2c8..0x3ca334]
DYVal hook_or_fn_0x3ca2c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v2;
    double d8 = 0.0;
    if ((g_data_0x88becd & 1)) goto label_0x3ca320;
    r1 = hook_or_fn_0x3bdcf8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3ca320;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3ca320;
    if ((d8 + -1) <= 0.02) goto label_0x3ca320;
    goto label_0x3ca32c;

label_0x3ca320: ;

label_0x3ca32c: ;
    return (v2)();
}

// [0x3ca334..0x3ca35c]
DYVal hook_or_fn_0x3ca334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f470)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cb040(arg0, arg1, arg2, arg3);
}

// [0x3ca35c..0x3ca384]
DYVal hook_or_fn_0x3ca35c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f478)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
}

// [0x3ca384..0x3ca3ac]
DYVal hook_or_fn_0x3ca384(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f480)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
}

// [0x3ca3ac..0x3ca3dc]
DYVal hook_or_fn_0x3ca3ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88f488)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x3ca3dc..0x3ca404]
DYVal hook_or_fn_0x3ca3dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f490)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
}

// [0x3ca404..0x3ca470]
DYVal hook_or_fn_0x3ca404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v2;
    double d8 = 0.0;
    if ((g_data_0x88becd & 1)) goto label_0x3ca45c;
    r1 = hook_or_fn_0x3bdcf8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3ca45c;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3ca45c;
    if ((d8 + -1) <= 0.02) goto label_0x3ca45c;
    goto label_0x3ca468;

label_0x3ca45c: ;

label_0x3ca468: ;
    return (v2)();
}

// [0x3ca470..0x3ca4dc]
DYVal hook_or_fn_0x3ca470(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v2;
    double d8 = 0.0;
    if ((g_data_0x88becd & 1)) goto label_0x3ca4c8;
    r1 = hook_or_fn_0x3bdcf8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3ca4c8;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3ca4c8;
    if ((d8 + -1) <= 0.02) goto label_0x3ca4c8;
    goto label_0x3ca4d4;

label_0x3ca4c8: ;

label_0x3ca4d4: ;
    return (v2)();
}

// [0x3ca4dc..0x3ca504]
DYVal hook_or_fn_0x3ca4dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f4b0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cb040(arg0, arg1, arg2, arg3);
}

// [0x3ca504..0x3ca52c]
DYVal hook_or_fn_0x3ca504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f4b8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
}

// [0x3ca52c..0x3ca554]
DYVal hook_or_fn_0x3ca52c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f4c0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
}

// [0x3ca554..0x3ca584]
DYVal hook_or_fn_0x3ca554(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88f4c8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x3ca584..0x3ca5ac]
DYVal hook_or_fn_0x3ca584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f4d0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
}

// [0x3ca5ac..0x3ca618]
DYVal hook_or_fn_0x3ca5ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v2;
    double d8 = 0.0;
    if ((g_data_0x88becd & 1)) goto label_0x3ca604;
    r1 = hook_or_fn_0x3bdcf8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3ca604;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3ca604;
    if ((d8 + -1) <= 0.02) goto label_0x3ca604;
    goto label_0x3ca610;

label_0x3ca604: ;

label_0x3ca610: ;
    return (v2)();
}

// [0x3ca618..0x3ca640]
DYVal hook_or_fn_0x3ca618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f4e8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cb040(arg0, arg1, arg2, arg3);
}

// [0x3ca640..0x3ca668]
DYVal hook_or_fn_0x3ca640(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f4f0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
}

// [0x3ca668..0x3ca690]
DYVal hook_or_fn_0x3ca668(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f4f8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
}

// [0x3ca690..0x3ca6c0]
DYVal hook_or_fn_0x3ca690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88f500)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x3ca6c0..0x3ca6e8]
DYVal hook_or_fn_0x3ca6c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f508)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3cae10(arg0, arg1, arg2, arg3);
}

// [0x3ca6e8..0x3ca754]
DYVal hook_or_fn_0x3ca6e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v2;
    double d8 = 0.0;
    if ((g_data_0x88becd & 1)) goto label_0x3ca740;
    r1 = hook_or_fn_0x3bdcf8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3ca740;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3ca740;
    if ((d8 + -1) <= 0.02) goto label_0x3ca740;
    goto label_0x3ca74c;

label_0x3ca740: ;

label_0x3ca74c: ;
    return (v2)();
}

// [0x3ca754..0x3ca7c0]
DYVal hook_or_fn_0x3ca754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v2;
    double d8 = 0.0;
    if ((g_data_0x88becd & 1)) goto label_0x3ca7ac;
    r1 = hook_or_fn_0x3bdcf8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3ca7ac;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3ca7ac;
    if ((d8 + -1) <= 0.02) goto label_0x3ca7ac;
    goto label_0x3ca7b8;

label_0x3ca7ac: ;

label_0x3ca7b8: ;
    return (v2)();
}

// [0x3ca7c0..0x3ca860]
DYVal hook_or_fn_0x3ca7c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, w1;
    r1 = (g_data_0x88f528)(arg0, arg1, arg2, arg3);
    if ((g_data_0x88becd & 1)) goto label_0x3ca840;
    r2 = hook_or_fn_0x3bdcf8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x3ca840;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3ca840;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setPlaybackSpeed:), arg2, arg3);
    if (!(r3 & 1)) goto label_0x3ca834;
    g_data_0x88becd = 1;
    r4 = DYMsg(arg0, @selector(setPlaybackSpeed:), arg2);

label_0x3ca830: ;
    g_data_0x88becd = 0;

label_0x3ca834: ;
    return arg0;

label_0x3ca840: ;
    return v0;
    if (w1 != 1) goto label_0x3ca85c;
    r5 = DYCallSDK(objc_begin_catch);
    r6 = DYCallSDK(objc_end_catch, r5);
    goto label_0x3ca830;

label_0x3ca85c: ;
    r7 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x3ca860..0x3ca8cc]
DYVal hook_or_fn_0x3ca860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v2;
    double d8 = 0.0;
    if ((g_data_0x88becd & 1)) goto label_0x3ca8b8;
    r1 = hook_or_fn_0x3bdcf8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3ca8b8;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3ca8b8;
    if ((d8 + -1) <= 0.02) goto label_0x3ca8b8;
    goto label_0x3ca8c4;

label_0x3ca8b8: ;

label_0x3ca8c4: ;
    return (v2)();
}

// [0x3ca8cc..0x3ca96c]
DYVal hook_or_fn_0x3ca8cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, w1;
    r1 = (g_data_0x88f540)(arg0, arg1, arg2, arg3);
    if ((g_data_0x88becd & 1)) goto label_0x3ca94c;
    r2 = hook_or_fn_0x3bdcf8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x3ca94c;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3ca94c;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setPlaybackSpeed:), arg2, arg3);
    if (!(r3 & 1)) goto label_0x3ca940;
    g_data_0x88becd = 1;
    r4 = DYMsg(arg0, @selector(setPlaybackSpeed:), arg2);

label_0x3ca93c: ;
    g_data_0x88becd = 0;

label_0x3ca940: ;
    return arg0;

label_0x3ca94c: ;
    return v0;
    if (w1 != 1) goto label_0x3ca968;
    r5 = DYCallSDK(objc_begin_catch);
    r6 = DYCallSDK(objc_end_catch, r5);
    goto label_0x3ca93c;

label_0x3ca968: ;
    r7 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x3ca96c..0x3ca994]
DYVal hook_or_fn_0x3ca96c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88f550)(arg0, arg1, arg2, arg3);
    (*DYVal(0x88f380)) = /* weak */ arg0;
    g_data_0x88f650 = (g_data_0x88f650 + 1);
    r2 = hook_or_fn_0x3cad4c(arg0, arg0, arg2, arg3);
    return hook_or_fn_0x3caccc(r2, arg0, arg2, arg3);
}

// [0x3ca994..0x3ca9bc]
DYVal hook_or_fn_0x3ca994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88f558)(arg0, arg1, arg2, arg3);
    (*DYVal(0x88f380)) = /* weak */ arg0;
    g_data_0x88f650 = (g_data_0x88f650 + 1);
    r2 = hook_or_fn_0x3cad4c(arg0, arg0, arg2, arg3);
    return hook_or_fn_0x3caccc(r2, arg0, arg2, arg3);
}

// [0x3ca9bc..0x3caa44]
DYVal hook_or_fn_0x3ca9bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d1 = 0.0;
    r1 = (g_data_0x88f560)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x3caa14;
    (*DYVal(0x88f380)) = /* weak */ arg0;
    if (g_data_0x88bec8 != 1) goto label_0x3caa3c;
    r4 = DYCallSDK(CACurrentMediaTime, arg0, arg0, arg2, arg3);
    if ((d0 - d1) <= 0.12) goto label_0x3caa3c;
    g_data_0x88f668 = d0;
    r5 = hook_or_fn_0x3bec78(r4, arg0, arg2, arg3);

label_0x3caa3c: ;
    return hook_or_fn_0x3caccc();

label_0x3caa14: ;
    return (DYVal)DYVal();
}

// [0x3caa44..0x3caa60]
DYVal hook_or_fn_0x3caa44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f568)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3caccc(r1, arg1, arg2, arg3);
}

// [0x3caa60..0x3caa9c]
DYVal hook_or_fn_0x3caa60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f570)(arg0, arg1, arg2, arg3);
    if ((*DYVal(0x88f380)) != arg0) goto label_0x3caa94;
    (*DYVal(0x88f380)) = /* weak */ 0;

label_0x3caa94: ;
    return hook_or_fn_0x3caccc();
}

// [0x3caa9c..0x3caaf0]
DYVal hook_or_fn_0x3caa9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0;
    r1 = (g_data_0x88f580)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bec8 != 1) goto label_0x3caae8;
    r2 = DYCallSDK(CACurrentMediaTime, r1, arg1, arg2, arg3);
    if ((d0 - d1) <= 0.1) goto label_0x3caae8;
    g_data_0x88f668 = d0;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x3cacb4, arg2, arg3);

label_0x3caae8: ;
    return v0;
}

// [0x3caaf0..0x3cab38]
DYVal hook_or_fn_0x3caaf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0;
    r1 = (g_data_0x88f588)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bec8 != 1) goto label_0x3cab30;
    r2 = DYCallSDK(CACurrentMediaTime, r1, arg1, arg2, arg3);
    if ((d0 - d1) <= 0.14) goto label_0x3cab30;
    g_data_0x88f668 = d0;
    return hook_or_fn_0x3bec78(r2, arg1, arg2, arg3);

label_0x3cab30: ;
    return v0;
}

// [0x3cab38..0x3cab70]
DYVal hook_or_fn_0x3cab38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3bc304(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3cab5c;
    return 1;

label_0x3cab5c: ;
    return (g_data_0x88f598)(arg0, arg1, g_data_0x88f598);
}

// [0x3cab70..0x3caba8]
DYVal hook_or_fn_0x3cab70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3bc304(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3cab94;
    return 1;

label_0x3cab94: ;
    return (g_data_0x88f5a8)(arg0, arg1, g_data_0x88f5a8);
}

// [0x3caba8..0x3cabe0]
DYVal hook_or_fn_0x3caba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3bc304(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3cabcc;
    return 1;

label_0x3cabcc: ;
    return (g_data_0x88f5b8)(arg0, arg1, g_data_0x88f5b8);
}

// [0x3cabe0..0x3cac18]
DYVal hook_or_fn_0x3cabe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3bc304(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3cac04;
    return 1;

label_0x3cac04: ;
    return (g_data_0x88f5c0)(arg0, arg1, g_data_0x88f5c0);
}

// [0x3cac18..0x3cac50]
DYVal hook_or_fn_0x3cac18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3bc304(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3cac3c;
    return 1;

label_0x3cac3c: ;
    return (g_data_0x88f5d0)(arg0, arg1, g_data_0x88f5d0);
}

// [0x3cac50..0x3cacb4] // Keys: DYInsDefaultLiveQuality | Refs: NSUserDefaults
DYVal hook_or_fn_0x3cac50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88f5e0)(arg0, arg1, arg2, arg3);
    (*DYVal(0x88f388)) = /* weak */ arg0;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(integerForKey:), @"DYInsDefaultLiveQuality");
    if (r3 < 1) goto label_0x3caca8;
    r4 = hook_or_fn_0x3c0948(arg0, r3, @"DYInsDefaultLiveQuality", arg3);

label_0x3caca8: ;
    return arg0;
}

// [0x3cacb4..0x3caccc] // GlobalBlock struct @ 0x74a698
DYVal __global_block_invoke_0x3cacb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v30;
    if (g_data_0x88bec8 != 1) goto label_0x3cacc8;
    return hook_or_fn_0x3bec78(v30, arg1, arg2, arg3);

label_0x3cacc8: ;
    return v0;
}

// [0x3caccc..0x3cad40]
DYVal hook_or_fn_0x3caccc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x3bdcf8(arg0, arg1, arg2, arg3);
    if ((g_data_0x88bec7 & 1)) goto label_0x3cad38;
    if ((g_data_0x88bed0 & 1)) goto label_0x3cad38;
    g_data_0x88bed0 = 1;
    r2 = DYCallSDK(dispatch_time, 0, 0x2625a00, arg2, arg3);
    return DYCallSDK(dispatch_after, r2, dispatch_main_q, __global_block_0x3cad40, arg3);

label_0x3cad38: ;
    return v0;
}

// [0x3cad40..0x3cad4c] // GlobalBlock struct @ 0x74a5c8
DYVal __global_block_invoke_0x3cad40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88bed0 = 0;
    return hook_or_fn_0x3bb500(arg0, arg1, arg2, arg3);
}

// [0x3cad4c..0x3cadf8]
DYVal hook_or_fn_0x3cad4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (g_data_0x88bec8 != 1) goto label_0x3cade4;
    r1 = hook_or_fn_0x3bec78(v30, arg1, arg2, arg3);
    r2 = DYMsg(@[@(0.15), @(0.45), @(0.9)], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x3cade4;

label_0x3cada8: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88bec8))) goto label_0x3cadb8;
    r3 = DYCallSDK(objc_enumerationMutation, @[@(0.15), @(0.45), @(0.9)]);
    r4 = DYMsg((*DYVal(v8))[0], @selector(doubleValue));
    r5 = DYCallSDK(dispatch_time, 0);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, __global_block_0x3cadf8);
    if ((0 + 1) < r2) goto label_0x3cadac;
    r7 = DYMsg(@[@(0.15), @(0.45), @(0.9)], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x3cada8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3cadf4;
    return r7;

label_0x3cadf4: ;

label_0x3cadac: ;
label_0x3cadb8: ;
label_0x3cade4: ;
    return (DYVal)DYVal();
}

// [0x3cadf8..0x3cae10] // GlobalBlock struct @ 0x74a678
DYVal __global_block_invoke_0x3cadf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v30;
    if (g_data_0x88bec8 != 1) goto label_0x3cae0c;
    return hook_or_fn_0x3bec78(v30, arg1, arg2, arg3);

label_0x3cae0c: ;
    return v0;
}

// [0x3cae10..0x3caf7c]
DYVal hook_or_fn_0x3cae10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x30, local_0x78, local_0x8, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    if ((g_data_0x88becd & 1)) goto label_0x3caf44;
    r1 = hook_or_fn_0x3bdcf8(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x3caf44;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3caf44;
    r2 = hook_or_fn_0x3caf7c(arg0, v30, arg2, arg3);
    if ((r2 & 1)) goto label_0x3caf44;
    *&local_0x78 = /* weak */ arg0;
    r3 = hook_or_fn_0x3bfb24(arg0, 0, arg2, arg3);
    r4 = DYMsg(@[@(0.1), @(0.35), @(0.8)], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x80, 16);
    if (!r4) goto label_0x3caf3c;

label_0x3caed8: ;
    if ((*DYVal(v8)) == g_data_0x611000) goto label_0x3caee8;
    r5 = DYCallSDK(objc_enumerationMutation, @[@(0.1), @(0.35), @(0.8)]);

label_0x3caee8: ;
    r6 = DYMsg(v8[0], @selector(doubleValue));
    r7 = DYCallSDK(dispatch_time, 0);
    r8 = DYCallSDK(dispatch_after, r7, dispatch_main_q, &local_0x8);
    if ((0 + 1) < r4) goto label_0x3caedc;
    r9 = DYMsg(@[@(0.1), @(0.35), @(0.8)], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x80, 16);
    if (r9) goto label_0x3caed8;
    if (stack_chk_guard != v8) goto label_0x3caf58;
    return arg0;

label_0x3caf58: ;
    goto label_0x3caf68;
    goto label_0x3caf68;
    goto label_0x3caf68;

label_0x3caf68: ;
    goto label_0x3caf78;
    r10 = __Unwind_Resume(&local_0x78);

label_0x3caedc: ;
label_0x3caf3c: ;
label_0x3caf44: ;
label_0x3caf78: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsEnhancedMoreCustomizeVC

@implementation DIInsEnhancedMoreCustomizeVC

// [0x3c83a4..0x3c83d4]
- (id)loadEditableLiveOrder {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3b9cb0(self);
    r2 = DYMsg(r1, @selector(removeObject:), @"plugin_settings");
    return r1;
}

// [0x3c83d4..0x3c8510]
- (void)saveEditableLiveOrder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    r1 = hook_or_fn_0x3b9cb0(self, v30);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(r1, @selector(count));
    if (0 >= r3) goto label_0x3c8470;
    r4 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(isEqualToString:), @"plugin_settings");
    if ((r5 & 1)) goto label_0x3c8468;
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r7 = DYMsg(r2, @selector(addObject:), r6);

label_0x3c8468: ;
    goto label_0x3c841c;

label_0x3c8470: ;
    r8 = DYMsg(r2, @selector(count));
    r9 = DYMsg(self, @selector(liveOrder));
    r10 = DYMsg(r9, @selector(count));
    if (0 >= ((r8 < r10) ? DYVal(r8 ) : DYVal(r10))) goto label_0x3c84f8;
    r11 = DYMsg(self, @selector(liveOrder));
    r12 = DYMsg(r11, @selector(objectAtIndexedSubscript:), 0);
    r13 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(r13, @selector(unsignedIntegerValue));
    r15 = DYMsg(r1, @selector(setObject:atIndexedSubscript:), r12, r14);
    goto label_0x3c8474;

label_0x3c84f8: ;
    r16 = hook_or_fn_0x3b9e7c(r1);
    return;

label_0x3c841c: ;
label_0x3c8474: ;
    return;
}

// [0x3c8510..0x3c8ac0]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal stack_chk_guard, v29;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsEnhancedMoreCustomizeVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = hook_or_fn_0x3b9aec(r2, @selector(viewDidLoad), r2);
    r6 = DYMsg(self, @selector(setOrder:), r5);
    r7 = hook_or_fn_0x3c0fec(r5, @selector(viewDidLoad), r5);
    r8 = DYMsg(self, @selector(setEnabledMap:), r7);
    r9 = DYMsg(self, @selector(loadEditableLiveOrder));
    r10 = DYMsg(self, @selector(setLiveOrder:), r9);
    r11 = hook_or_fn_0x3c969c(r9, @selector(viewDidLoad), r9);
    r12 = DYMsg(self, @selector(setLiveEnabledMap:), r11);
    r13 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"恢复默认", self, @selector(resetDefaults));
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x68), 1);
    r15 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, @"快捷菜单自定义", r14);
    r16 = DYMsg(self, @selector(view));
    r17 = DYMsg(r16, @selector(addSubview:), r15);
    r18 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, @"快捷菜单自定义");
    r19 = DYMsg(self, @selector(setTableView:), r18);
    r20 = DYMsg(self, @selector(tableView));
    r21 = DYMsg(r20, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r22 = DYMsg(self, @selector(tableView));
    r23 = DYMsg(r22, @selector(setDataSource:), self);
    r24 = DYMsg(self, @selector(tableView));
    r25 = DYMsg(r24, @selector(setDelegate:), self);
    r26 = DYMsg(self, @selector(tableView));
    r27 = DYMsg(r26, @selector(setEditing:), 1);
    r28 = DYMsg(self, @selector(tableView));
    r29 = DYMsg(r28, @selector(setAllowsSelectionDuringEditing:), 1);
    r30 = DYMsg(self, @selector(tableView));
    r31 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToTableView:), r30);
    r32 = DYMsg(self, @selector(view));
    r33 = DYMsg(self, @selector(tableView));
    r34 = DYMsg(r32, @selector(addSubview:), r33);
    r35 = DYMsg(r15, @selector(topAnchor));
    r36 = DYMsg(self, @selector(view));
    r37 = DYMsg(r36, @selector(topAnchor));
    r38 = DYMsg(r35, @selector(constraintEqualToAnchor:), r37);
    r39 = DYMsg(r15, @selector(leadingAnchor));
    r40 = DYMsg(self, @selector(view));
    r41 = DYMsg(r40, @selector(leadingAnchor));
    r42 = DYMsg(r39, @selector(constraintEqualToAnchor:), r41);
    r43 = DYMsg(r15, @selector(trailingAnchor));
    r44 = DYMsg(self, @selector(view));
    r45 = DYMsg(r44, @selector(trailingAnchor));
    r46 = DYMsg(r43, @selector(constraintEqualToAnchor:), r45);
    r47 = DYMsg(r15, @selector(bottomAnchor));
    r48 = DYMsg(self, @selector(view));
    r49 = DYMsg(r48, @selector(safeAreaLayoutGuide));
    r50 = DYMsg(r49, @selector(topAnchor));
    r51 = DYMsg(r47, @selector(constraintEqualToAnchor:constant:), r50, @"快捷菜单自定义");
    r52 = DYMsg(self, @selector(tableView));
    r53 = DYMsg(r52, @selector(topAnchor));
    r54 = DYMsg(r15, @selector(bottomAnchor));
    r55 = DYMsg(r53, @selector(constraintEqualToAnchor:), r54);
    r56 = DYMsg(self, @selector(tableView));
    r57 = DYMsg(r56, @selector(leadingAnchor));
    r58 = DYMsg(self, @selector(view));
    r59 = DYMsg(r58, @selector(leadingAnchor));
    r60 = DYMsg(r57, @selector(constraintEqualToAnchor:), r59);
    r61 = DYMsg(self, @selector(tableView));
    r62 = DYMsg(r61, @selector(trailingAnchor));
    r63 = DYMsg(self, @selector(view));
    r64 = DYMsg(r63, @selector(trailingAnchor));
    r65 = DYMsg(r62, @selector(constraintEqualToAnchor:), r64);
    r66 = DYMsg(self, @selector(tableView));
    r67 = DYMsg(r66, @selector(bottomAnchor));
    r68 = DYMsg(self, @selector(view));
    r69 = DYMsg(r68, @selector(bottomAnchor));
    r70 = DYMsg(r67, @selector(constraintEqualToAnchor:), r69);
    r71 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 8);
    r72 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r71);
    if (stack_chk_guard != 0x404b000000000000) goto label_0x3c8abc;
    return;

label_0x3c8abc: ;
    return;
}

// [0x3c8ac0..0x3c8b0c]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsEnhancedMoreCustomizeVC")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    return;
}

// [0x3c8b0c..0x3c8c48] // Keys: DYInsEnhancedMore_Enabled_v2, DYInsEnhancedMore_LiveEnabled_v1, DYInsEnhancedMore_LiveOrder_v1, DYInsEnhancedMore_Order_v2
- (void)resetDefaults {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(removeObjectForKey:), @"DYInsEnhancedMore_Order_v2");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(removeObjectForKey:), @"DYInsEnhancedMore_Enabled_v2");
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(removeObjectForKey:), @"DYInsEnhancedMore_LiveOrder_v1");
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(removeObjectForKey:), @"DYInsEnhancedMore_LiveEnabled_v1");
    r9 = hook_or_fn_0x3b9aec(r7, @"DYInsEnhancedMore_LiveEnabled_v1");
    r10 = DYMsg(self, @selector(setOrder:), r9);
    r11 = hook_or_fn_0x3c0fec(r9, r9);
    r12 = DYMsg(self, @selector(setEnabledMap:), r11);
    r13 = DYMsg(self, @selector(loadEditableLiveOrder));
    r14 = DYMsg(self, @selector(setLiveOrder:), r13);
    r15 = hook_or_fn_0x3c969c(r13, r13);
    r16 = DYMsg(self, @selector(setLiveEnabledMap:), r15);
    r17 = DYMsg(self, @selector(tableView));
    r18 = DYMsg(r17, @selector(reloadData));
    r19 = hook_or_fn_0x4b5278(r17, r15);
    hook_or_fn_0x3ba01c(@"已恢复默认功能与排序", 0, 2);
    return;
}

// [0x3c8c48..0x3c8c4c]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x3c8c4c..0x3c8c7c]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    return ((titleForHeaderInSection == 0) ? DYVal(@"视频页快捷菜单 · 开关与拖动排序" ) : DYVal(@"直播间悬浮菜单 · 开关与拖动排序"));
}

// [0x3c8c7c..0x3c8ca8]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    return ((titleForFooterInSection == 1) ? DYVal(@"支持此处拖动排序，也支持在直播间悬浮菜单内直接长按拖动排序（插件设置始终保留）。" ) : DYVal(0));
}

// [0x3c8ca8..0x3c8ce8]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!numberOfRowsInSection) goto label_0x3c8cc8;
    r1 = DYMsg(self, @selector(liveOrder));
    goto label_0x3c8cd4;

label_0x3c8cc8: ;
    r2 = DYMsg(v0, @selector(order));
    r3 = DYMsg(r2, @selector(count));
    return r3;

label_0x3c8cd4: ;
    return (NSInteger)DYVal();
}

// [0x3c8ce8..0x3c9108]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v3, v30, v8;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r1);
    r3 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r4 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r4) goto label_0x3c8df4;
    r5 = DYMsg(self, @selector(liveOrder));
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = hook_or_fn_0x3b9f10(r7, v30, r6, 0);
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r9) goto label_0x3c8f6c;

label_0x3c8d90: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3c8da0;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x3c8da0: ;
    r11 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r12 = DYMsg(r11, @selector(isEqualToString:), r7);
    if ((r12 & 1)) goto label_0x3c8de4;
    if ((0 + 1) < r9) goto label_0x3c8d94;
    r13 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x3c8d90;
    goto label_0x3c8de8;

label_0x3c8de8: ;
    goto label_0x3c8f70;

label_0x3c8df4: ;
    r14 = DYMsg(@selector(iconOnlyMode), @selector(order));
    r15 = DYMsg((0 + 1), @selector(row));
    r16 = DYMsg(r14, @selector(objectAtIndexedSubscript:), r15);
    r17 = hook_or_fn_0x3c0f40(r16, r15);
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"title");
    r19 = DYMsg(r1, @selector(textLabel));
    r20 = DYMsg(r19, @selector(setText:), ((r18 == 0) ? DYVal(r16 ) : DYVal(r18)));
    r21 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r18 == 0) ? DYVal(r16 ) : DYVal(r18)), v3);
    r22 = DYMsg(r1, @selector(textLabel));
    r23 = DYMsg(r22, @selector(setFont:), r21);
    r24 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"icon");
    r25 = hook_or_fn_0x41bf20(((r24 == 0) ? DYVal(@"sparkles" ) : DYVal(r24)), @"icon");
    r26 = DYMsg(r25, @selector(imageWithRenderingMode:), 2);
    r27 = DYMsg(r1, @selector(imageView));
    r28 = DYMsg(r27, @selector(setImage:), r26);
    r29 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r30 = DYMsg(r1, @selector(imageView));
    r31 = DYMsg(r30, @selector(setTintColor:), r29);
    r32 = DYMsg(@selector(iconOnlyMode), @selector(enabledMap));
    r33 = DYMsg(r32, @selector(objectForKeyedSubscript:), r16);
    r34 = DYMsg(r33, @selector(boolValue));
    goto label_0x3c90b4;

label_0x3c8f6c: ;
    r35 = DYMsg(0, @selector(objectForKeyedSubscript:), @"title");
    r36 = DYMsg(r1, @selector(textLabel));
    r37 = DYMsg(r36, @selector(setText:), ((r35 == 0) ? DYVal(r16 ) : DYVal(r35)));
    r38 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r35 == 0) ? DYVal(r16 ) : DYVal(r35)), v3);
    r39 = DYMsg(r1, @selector(textLabel));
    r40 = DYMsg(r39, @selector(setFont:), r38);
    r41 = DYMsg(0, @selector(objectForKeyedSubscript:), @"icon");
    r42 = hook_or_fn_0x41bf20(((r41 == 0) ? DYVal(@"sparkles" ) : DYVal(r41)), @"icon");
    r43 = DYMsg(r42, @selector(imageWithRenderingMode:), 2);
    r44 = DYMsg(r1, @selector(imageView));
    r45 = DYMsg(r44, @selector(setImage:), r43);
    r46 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r47 = DYMsg(r1, @selector(imageView));
    r48 = DYMsg(r47, @selector(setTintColor:), r46);
    r49 = DYMsg(@selector(iconOnlyMode), @selector(liveEnabledMap));
    r50 = DYMsg(r49, @selector(objectForKeyedSubscript:), r16);
    r51 = DYMsg(r50, @selector(boolValue));
    r52 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r51, @selector(iconOnlyMode), @selector(toggleLiveItemSwitch:));
    r53 = DYMsg((0 + 1), @selector(row));
    r54 = DYMsg(r52, @selector(setTag:), r53);
    r55 = DYMsg(r1, @selector(setEditingAccessoryView:), r52);
    if (stack_chk_guard != @selector(searchChanged)) goto label_0x3c9104;
    return r1;

label_0x3c9104: ;

label_0x3c8d94: ;
label_0x3c8de4: ;
label_0x3c8f70: ;
label_0x3c90b4: ;
    return (id)DYVal();
}

// [0x3c9108..0x3c9208] // Keys: DYInsEnhancedMore_Enabled_v2
- (void)toggleItemSwitch:(id)toggleItemSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(toggleItemSwitch, @selector(tag));
    if (((r1 >> 63) & 1)) goto label_0x3c91fc;
    r2 = DYMsg(toggleItemSwitch, @selector(tag));
    r3 = DYMsg(self, @selector(order));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x3c91fc;
    r5 = DYMsg(self, @selector(order));
    r6 = DYMsg(toggleItemSwitch, @selector(tag));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(toggleItemSwitch, @selector(isOn));
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r8);
    r10 = DYMsg(self, @selector(enabledMap));
    r11 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), r9, r7);
    r12 = DYMsg(self, @selector(enabledMap));
    if (!r12) goto label_0x3c91f0;
    r13 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r14 = DYMsg(r13, @selector(setObject:forKey:), r12, @"DYInsEnhancedMore_Enabled_v2");
    r15 = hook_or_fn_0x4b5278(r12, r12, @"DYInsEnhancedMore_Enabled_v2");

label_0x3c91fc: ;
    return;

label_0x3c91f0: ;
    return;
}

// [0x3c9208..0x3c9324] // Keys: DYInsEnhancedMore_LiveEnabled_v1
- (void)toggleLiveItemSwitch:(id)toggleLiveItemSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(toggleLiveItemSwitch, @selector(tag));
    if (((r1 >> 63) & 1)) goto label_0x3c9318;
    r2 = DYMsg(toggleLiveItemSwitch, @selector(tag));
    r3 = DYMsg(self, @selector(liveOrder));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x3c9318;
    r5 = DYMsg(self, @selector(liveOrder));
    r6 = DYMsg(toggleLiveItemSwitch, @selector(tag));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(toggleLiveItemSwitch, @selector(isOn));
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r8);
    r10 = DYMsg(self, @selector(liveEnabledMap));
    r11 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), r9, r7);
    r12 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r13 = DYMsg(self, @selector(liveEnabledMap));
    r14 = DYMsg(r13, @selector(copy));
    r15 = DYMsg(r12, @selector(setObject:forKey:), r14, @"DYInsEnhancedMore_LiveEnabled_v1");
    r16 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r17 = DYMsg(r16, @selector(synchronize));

label_0x3c9318: ;
    return;
}

// [0x3c9324..0x3c9328]
- (NSInteger)tableView:(id)tableView editingStyleForRowAtIndexPath:(id)editingStyleForRowAtIndexPath {
    return 0;
}

// [0x3c9328..0x3c932c]
- (BOOL)tableView:(id)tableView shouldIndentWhileEditingRowAtIndexPath:(id)shouldIndentWhileEditingRowAtIndexPath {
    return 0;
}

// [0x3c932c..0x3c9330]
- (BOOL)tableView:(id)tableView canMoveRowAtIndexPath:(id)canMoveRowAtIndexPath {
    return 1;
}

// [0x3c9330..0x3c93f4]
- (id)tableView:(id)tableView targetIndexPathForMoveFromRowAtIndexPath:(id)targetIndexPathForMoveFromRowAtIndexPath toProposedIndexPath:(id)toProposedIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(toProposedIndexPath, @selector(section));
    r2 = DYMsg(targetIndexPathForMoveFromRowAtIndexPath, @selector(section));
    if (r1 != r2) goto label_0x3c936c;
    goto label_0x3c93e0;
    r3 = DYMsg(targetIndexPathForMoveFromRowAtIndexPath, @selector(section));
    if (!r3) goto label_0x3c9388;
    r4 = DYMsg(toProposedIndexPath, @selector(liveOrder));
    goto label_0x3c9398;

label_0x3c9388: ;
    r5 = DYMsg(toProposedIndexPath, @selector(order));
    r6 = DYMsg(r5, @selector(count));
    r7 = DYMsg(toProposedIndexPath, @selector(section));
    r8 = DYMsg(targetIndexPathForMoveFromRowAtIndexPath, @selector(section));
    r9 = DYMsg(targetIndexPathForMoveFromRowAtIndexPath, @selector(section));
    r10 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), ((r7 < r8) ? 0 : (((r6 > 1) ? r6 : (0 + 1)) - 1)), r9);
    return r10;

label_0x3c936c: ;
label_0x3c9398: ;
label_0x3c93e0: ;
    return (id)DYVal();
}

// [0x3c93f4..0x3c9550]
- (void)tableView:(id)tableView moveRowAtIndexPath:(id)moveRowAtIndexPath toIndexPath:(id)toIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = DYMsg(moveRowAtIndexPath, @selector(section));
    r2 = DYMsg(toIndexPath, @selector(section));
    if (r1 != r2) goto label_0x3c953c;
    r3 = DYMsg(moveRowAtIndexPath, @selector(section));
    if (!r3) goto label_0x3c94ac;
    r4 = DYMsg(self, @selector(liveOrder));
    r5 = DYMsg(moveRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(self, @selector(liveOrder));
    r8 = DYMsg(moveRowAtIndexPath, @selector(row));
    r9 = DYMsg(r7, @selector(removeObjectAtIndex:), r8);
    r10 = DYMsg(self, @selector(liveOrder));
    r11 = DYMsg(toIndexPath, @selector(row));
    r12 = DYMsg(r10, @selector(insertObject:atIndex:), r6, r11);
    r13 = DYMsg(self, @selector(saveEditableLiveOrder));
    goto label_0x3c9534;

label_0x3c94ac: ;
    r14 = DYMsg(self, @selector(order));
    r15 = DYMsg(moveRowAtIndexPath, @selector(row));
    r16 = DYMsg(r14, @selector(objectAtIndexedSubscript:), r15);
    r17 = DYMsg(self, @selector(order));
    r18 = DYMsg(moveRowAtIndexPath, @selector(row));
    r19 = DYMsg(r17, @selector(removeObjectAtIndex:), r18);
    r20 = DYMsg(self, @selector(order));
    r21 = DYMsg(toIndexPath, @selector(row));
    r22 = DYMsg(r20, @selector(insertObject:atIndex:), r16, r21);
    r23 = DYMsg(self, @selector(order));
    r24 = hook_or_fn_0x3b9ec4(r23, r16, r21);
    r25 = DYMsg(tableView, @selector(reloadData));
    return;

label_0x3c9534: ;
label_0x3c953c: ;
    return;
}

// [0x3c9550..0x3c955c]
- (id)tableView {
    return self->_tableView;
}

// [0x3c955c..0x3c9588]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x3c9588..0x3c9594]
- (id)order {
    return self->_order;
}

// [0x3c9594..0x3c95c0]
- (void)setOrder:(id)order {
    self->_order = order;
    return;
}

// [0x3c95c0..0x3c95cc]
- (id)enabledMap {
    return self->_enabledMap;
}

// [0x3c95cc..0x3c95f8]
- (void)setEnabledMap:(id)enabledMap {
    self->_enabledMap = enabledMap;
    return;
}

// [0x3c95f8..0x3c9604]
- (id)liveOrder {
    return self->_liveOrder;
}

// [0x3c9604..0x3c9630]
- (void)setLiveOrder:(id)liveOrder {
    self->_liveOrder = liveOrder;
    return;
}

// [0x3c9630..0x3c963c]
- (id)liveEnabledMap {
    return self->_liveEnabledMap;
}

// [0x3c963c..0x3c9668]
- (void)setLiveEnabledMap:(id)liveEnabledMap {
    self->_liveEnabledMap = liveEnabledMap;
    return;
}


@end
