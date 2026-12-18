// ============================================================================
//  NSUserDefaults.mm
//  Subsystem : Runtime / Categories (5 functions)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

// [0x02a614..0x02a61c]
DYVal hook_or_fn_0x02a614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x02a61c(arg0, 0, arg2, arg3);
}

// [0x02a61c..0x02a814] // Refs: NSCharacterSet, NSMutableString, NSString
DYVal hook_or_fn_0x02a61c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v0, v30;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x02a704;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(hasPrefix:), @"#");
    if (!r5) goto label_0x02a690;
    r6 = DYMsg(r4, @selector(substringFromIndex:), 1);
    r7 = DYMsg(r6, @selector(length));
    if (r7 == 3) goto label_0x02a6b4;
    r8 = DYMsg(r6, @selector(length));
    if (r8 == 6) goto label_0x02a6b4;
    r9 = DYMsg(r6, @selector(length));
    if (r9 != 8) goto label_0x02a80c;

label_0x02a6b4: ;
    r10 = DYMsg(r6, @selector(length));
    if (0 >= r10) goto label_0x02a70c;
    r11 = DYMsg(r6, @selector(characterAtIndex:), 0);
    if ((r11 - 0x30) < 10) goto label_0x02a6fc;
    if (((r11 - 0x30) - 0x41) > 37) goto label_0x02a80c;
    if (((r11 - 0x30) - 0x41) == 37) goto label_0x02a80c;

label_0x02a6fc: ;
    goto label_0x02a6bc;

label_0x02a704: ;
    goto label_0x02a7fc;
    r12 = DYMsg(r6, @selector(length));
    if (r12 != 3) goto label_0x02a76c;
    r13 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithCapacity:), 6);

label_0x02a73c: ;
    if (0 == 3) goto label_0x02a774;
    r14 = DYMsg(r6, @selector(characterAtIndex:), 0);
    r15 = DYMsg(r6, @selector(characterAtIndex:), 0);
    r16 = DYMsg(r13, @selector(appendFormat:), @"%C%C");
    goto label_0x02a73c;

label_0x02a76c: ;
    goto label_0x02a778;
    r17 = DYMsg(r6, @selector(length));
    if (!0) goto label_0x02a7a4;
    if (r17 != 6) goto label_0x02a7c4;
    r18 = DYMsg(@"FF", @selector(stringByAppendingString:), r6);
    goto label_0x02a7bc;

label_0x02a7a4: ;
    if (v0 != 8) goto label_0x02a7c4;
    r19 = DYMsg(r6, @selector(substringFromIndex:), 2);

label_0x02a7c4: ;
    r20 = DYMsg(r19, @selector(uppercaseString));
    r21 = DYMsg(@"#", @selector(stringByAppendingString:), r20);
    return r21;

label_0x02a80c: ;
    goto label_0x02a7f8;

label_0x02a690: ;
label_0x02a6bc: ;
label_0x02a70c: ;
label_0x02a774: ;
label_0x02a778: ;
label_0x02a7bc: ;
label_0x02a7f8: ;
label_0x02a7fc: ;
    return (DYVal)DYVal();
}

// [0x02a814..0x02a81c]
DYVal hook_or_fn_0x02a814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x02a61c(arg0, 1, arg2, arg3);
}

// [0x02a81c..0x02a828]
DYVal hook_or_fn_0x02a81c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x02a828(arg0, arg1, 1, arg2);
}

// [0x02a828..0x02a9ec] // Refs: NSCharacterSet, NSMutableArray, NSString
DYVal hook_or_fn_0x02a828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x02a950;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(controlCharacterSet));
    r4 = DYMsg(arg0, @selector(rangeOfCharacterFromSet:), r3);
    if (r4 != 9223372036854775807) goto label_0x02a95c;
    r5 = DYMsg(arg0, @selector(componentsSeparatedByString:), @",");
    r6 = DYMsg(r5, @selector(count));
    if (!arg1) goto label_0x02a974;
    if (r6 < 2) goto label_0x02a97c;
    r7 = DYMsg(r5, @selector(count));
    if (r7 > 8) goto label_0x02a97c;

label_0x02a8b0: ;
    r8 = DYMsg(r5, @selector(count));
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r8);
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x02a92c;

label_0x02a8e4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x02a8f4;
    r11 = DYCallSDK(objc_enumerationMutation, r5);
    r12 = hook_or_fn_0x02a61c((*DYVal(v8))[0], arg2);
    if (!r12) goto label_0x02a9b0;
    r13 = DYMsg(r9, @selector(addObject:), r12);
    if ((0 + 1) < r10) goto label_0x02a8e8;
    r14 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x02a8e4;
    r15 = DYMsg(r9, @selector(componentsJoinedByString:), @",");
    goto label_0x02a9c8;

label_0x02a950: ;
    goto label_0x02a964;

label_0x02a95c: ;

label_0x02a964: ;
    if (!arg3) goto label_0x02a9d0;
    *arg3 = v8;
    goto label_0x02a9d0;

label_0x02a974: ;
    if (v0 == 1) goto label_0x02a8b0;

label_0x02a97c: ;
    if (!arg3) goto label_0x02a9a8;
    *arg3 = ((r9 != 0) ? DYVal(@"渐变需包含 2–8 个颜色" ) : DYVal(@"固定颜色只能包含一个颜色"));
    goto label_0x02a9cc;

label_0x02a9a8: ;
    goto label_0x02a9cc;

label_0x02a9b0: ;
    if (!arg3) goto label_0x02a9c0;
    *arg3 = @"请输入 3、6 或 8 位十六进制颜色";
    if (stack_chk_guard != @"请输入 3、6 或 8 位十六进制颜色") goto label_0x02a9e8;
    return 0;

label_0x02a9e8: ;

label_0x02a8e8: ;
label_0x02a8f4: ;
label_0x02a92c: ;
label_0x02a9c0: ;
label_0x02a9c8: ;
label_0x02a9cc: ;
label_0x02a9d0: ;
    return (DYVal)DYVal();
}
