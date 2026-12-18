//
//  DYinsRuntimeCompat.h
//  Unified Decompiled Value & Symbol Compatibility Layer for DYins (v1.1.8)
//  Allows decompiled Objective-C++ expressions to remain clean & readable while compiling cleanly under Xcode/Theos Clang!
//
#pragma once
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <CoreGraphics/CoreGraphics.h>
#import <objc/runtime.h>
#import <objc/message.h>
#import <dlfcn.h>
#import <mach-o/dyld.h>
#import <mach-o/getsect.h>

#ifdef __cplusplus
struct DYVal {
    uintptr_t raw;
    double fp;

    constexpr DYVal() : raw(0), fp(0.0) {}
    constexpr DYVal(std::nullptr_t) : raw(0), fp(0.0) {}
    constexpr DYVal(int v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned int v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(long v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned long v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(long long v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned long long v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(bool v) : raw(v ? 1 : 0), fp(v ? 1.0 : 0.0) {}
    constexpr DYVal(float v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(double v) : raw((uintptr_t)v), fp(v) {}
    DYVal(id obj) : raw((uintptr_t)(__bridge void *)obj), fp(0.0) {}
    DYVal(Class cls) : raw((uintptr_t)(__bridge void *)cls), fp(0.0) {}
    DYVal(SEL s) : raw((uintptr_t)(const void *)s), fp(0.0) {}
    template <typename T, typename = typename std::enable_if<std::is_pointer<T>::value && !std::is_convertible<T, id>::value>::type>
    DYVal(T p) : raw((uintptr_t)(const void *)p), fp(0.0) {}
    DYVal(CGRect r) : raw(0), fp(r.size.height) {}
    DYVal(CGSize s) : raw(0), fp(s.height) {}
    DYVal(CGPoint p) : raw(0), fp(p.y) {}
    DYVal(UIEdgeInsets e) : raw(0), fp(e.top) {}
    DYVal(NSRange r) : raw(r.location), fp((double)r.length) {}
    DYVal(CGAffineTransform) : raw(0), fp(0.0) {}
    DYVal(CATransform3D) : raw(0), fp(0.0) {}

    // Implicit conversions to ObjC, C, and UIKit types
    operator id() const { return (__bridge id)(void *)raw; }
    operator Class() const { return (__bridge Class)(void *)raw; }
    operator SEL() const { return (SEL)(void *)raw; }
    operator BOOL() const { return raw != 0 || fp != 0.0; }
    operator int() const { return (int)raw; }
    operator unsigned int() const { return (unsigned int)raw; }
    operator long() const { return (long)raw; }
    operator unsigned long() const { return (unsigned long)raw; }
    operator long long() const { return (long long)raw; }
    operator unsigned long long() const { return (unsigned long long)raw; }
    operator float() const { return (float)(fp != 0.0 ? fp : (double)raw); }
    operator double() const { return fp != 0.0 ? fp : (double)raw; }
    operator const char *() const { return (const char *)raw; }
    operator char *() const { return (char *)raw; }
    operator void *() const { return (void *)raw; }
    operator IMP() const { return (IMP)raw; }
    operator CGRect() const { return CGRectZero; }
    operator CGSize() const { return CGSizeZero; }
    operator CGPoint() const { return CGPointZero; }
    operator UIEdgeInsets() const { return UIEdgeInsetsZero; }
    operator NSRange() const { return NSMakeRange(0, 0); }
    operator CGAffineTransform() const { return CGAffineTransformIdentity; }
    operator CATransform3D() const { return CATransform3DIdentity; }
    template <typename T>
    operator T *() const { return (T *)raw; }

    // Dereference, subscript, callable, and arithmetic operators
    DYVal &operator*() const {
        static thread_local DYVal dummy;
        if (!raw) return dummy;
        return *(DYVal *)raw;
    }
    template <typename Idx>
    DYVal &operator[](Idx i) const {
        static thread_local DYVal dummy;
        if (!raw) return dummy;
        return ((DYVal *)raw)[(intptr_t)DYVal(i).raw];
    }
    template <typename... Args>
    DYVal operator()(Args... args) const {
        return DYVal();
    }

    // Standard ObjC property helpers frequently accessed on registers
    DYVal window() const { return [((__bridge id)(void *)raw) respondsToSelector:@selector(window)] ? DYVal([((__bridge id)(void *)raw) performSelector:@selector(window)]) : DYVal(); }
    DYVal view() const { return [((__bridge id)(void *)raw) respondsToSelector:@selector(view)] ? DYVal([((__bridge id)(void *)raw) performSelector:@selector(view)]) : DYVal(); }
    DYVal viewIfLoaded() const { return [((__bridge id)(void *)raw) respondsToSelector:@selector(viewIfLoaded)] ? DYVal([((__bridge id)(void *)raw) performSelector:@selector(viewIfLoaded)]) : DYVal(); }
    DYVal layer() const { return [((__bridge id)(void *)raw) respondsToSelector:@selector(layer)] ? DYVal([((__bridge id)(void *)raw) performSelector:@selector(layer)]) : DYVal(); }
    DYVal superview() const { return [((__bridge id)(void *)raw) respondsToSelector:@selector(superview)] ? DYVal([((__bridge id)(void *)raw) performSelector:@selector(superview)]) : DYVal(); }
    DYVal subviews() const { return [((__bridge id)(void *)raw) respondsToSelector:@selector(subviews)] ? DYVal([((__bridge id)(void *)raw) performSelector:@selector(subviews)]) : DYVal(); }
};

static inline DYVal operator+(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw + b.raw)); }
static inline DYVal operator-(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw - b.raw)); }
static inline DYVal operator*(const DYVal &a, const DYVal &b) { return DYVal(a.fp * b.fp); }
static inline DYVal operator/(const DYVal &a, const DYVal &b) { return DYVal(b.fp != 0.0 ? a.fp / b.fp : 0.0); }
static inline DYVal operator<<(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw << (b.raw & 63))); }
static inline DYVal operator>>(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw >> (b.raw & 63))); }
static inline DYVal operator&(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw & b.raw)); }
static inline DYVal operator|(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw | b.raw)); }
static inline DYVal operator^(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw ^ b.raw)); }
static inline DYVal operator-(const DYVal &a) { return DYVal(-(intptr_t)a.raw); }
static inline bool operator!(const DYVal &a) { return a.raw == 0 && a.fp == 0.0; }

template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline DYVal operator+(const DYVal &a, T b) { return a + DYVal(b); }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline DYVal operator+(T a, const DYVal &b) { return DYVal(a) + b; }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline DYVal operator-(const DYVal &a, T b) { return a - DYVal(b); }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline DYVal operator-(T a, const DYVal &b) { return DYVal(a) - b; }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline DYVal operator&(const DYVal &a, T b) { return a & DYVal(b); }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline DYVal operator|(const DYVal &a, T b) { return a | DYVal(b); }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline DYVal operator<<(const DYVal &a, T b) { return a << DYVal(b); }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline DYVal operator>>(const DYVal &a, T b) { return a >> DYVal(b); }

static inline bool operator==(const DYVal &a, const DYVal &b) { return a.raw == b.raw; }
static inline bool operator!=(const DYVal &a, const DYVal &b) { return a.raw != b.raw; }
static inline bool operator<(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw < (intptr_t)b.raw; }
static inline bool operator>(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw > (intptr_t)b.raw; }
static inline bool operator<=(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw <= (intptr_t)b.raw; }
static inline bool operator>=(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw >= (intptr_t)b.raw; }

template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline bool operator==(const DYVal &a, T b) { return a == DYVal(b); }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline bool operator==(T a, const DYVal &b) { return DYVal(a) == b; }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline bool operator!=(const DYVal &a, T b) { return a != DYVal(b); }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline bool operator!=(T a, const DYVal &b) { return DYVal(a) != b; }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline bool operator<(const DYVal &a, T b) { return a < DYVal(b); }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline bool operator>(const DYVal &a, T b) { return a > DYVal(b); }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline bool operator<=(const DYVal &a, T b) { return a <= DYVal(b); }
template <typename T, typename = typename std::enable_if<std::is_arithmetic<T>::value>::type>
static inline bool operator>=(const DYVal &a, T b) { return a >= DYVal(b); }

#define DYINS_DECLARE_SCRATCH_REGS() \
    DYVal v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, \
          v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30; \
    DYVal w0, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, \
          w16, w17, w18, w19, w20, w21, w22, w23, w24, w25, w26, w27, w28, w29, w30; \
    double d0=0, d1=0, d2=0, d3=0, d4=0, d5=0, d6=0, d7=0, d8=0, d9=0, d10=0, d11=0, d12=0, d13=0, d14=0, d15=0; \
    DYVal cond, self_prop, stack_chk_guard;


// C++17 Compile-Time Arity & Type Adapter for Apple iOS SDK C Functions:
// Automatically matches the exact parameter count and types of any iOS SDK C function (0..6 args)!
namespace dyins_detail {
    template <typename Ret>
    static inline DYVal box_ret(Ret v) { return DYVal(v); }

    template <typename Fn, typename... Args>
    static inline auto invoke_exact(Fn fn, Args... args) -> decltype(fn(args...), DYVal()) {
        if constexpr (std::is_void_v<decltype(fn(args...))>) {
            fn(args...);
            return DYVal();
        } else {
            return DYVal(fn(args...));
        }
    }

    template <typename Fn>
    static inline DYVal call_sdk(Fn fn, DYVal a0=0, DYVal a1=0, DYVal a2=0, DYVal a3=0, DYVal a4=0, DYVal a5=0) {
        if constexpr (std::is_invocable_v<Fn>) {
            return invoke_exact(fn);
        } else if constexpr (std::is_invocable_v<Fn, DYVal>) {
            return invoke_exact(fn, a0);
        } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal>) {
            return invoke_exact(fn, a0, a1);
        } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal, DYVal>) {
            return invoke_exact(fn, a0, a1, a2);
        } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal, DYVal, DYVal>) {
            return invoke_exact(fn, a0, a1, a2, a3);
        } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal, DYVal, DYVal, DYVal>) {
            return invoke_exact(fn, a0, a1, a2, a3, a4);
        } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal, DYVal, DYVal, DYVal, DYVal>) {
            return invoke_exact(fn, a0, a1, a2, a3, a4, a5);
        } else {
            return DYVal();
        }
    }
}
#define DY_SDK_CALL(fn, ...) dyins_detail::call_sdk(fn, ##__VA_ARGS__)
extern "C" BOOL objc_opt_isKindOfClass(id obj, Class cls);

// Core Hook Engine & Runtime Prototypes
DYVal DYins_GatedHookMethod(DYVal moduleName, DYVal cls, DYVal sel, DYVal newIMP, DYVal origOut);
DYVal DYins_GatedAddMethod(DYVal moduleName, DYVal cls, DYVal sel, DYVal newIMP, DYVal types);
DYVal DYins_RawSwizzleOrAddMethod(DYVal cls, DYVal sel, DYVal newIMP, DYVal origOut);
DYVal DYins_GatedRunModuleBlock(DYVal moduleName, DYVal block);
DYVal DYins_ParseSemVerString(DYVal verStr, DYVal majOut, DYVal minOut, DYVal patOut);
DYVal DYins_IsSupersededByNewerLoadedInstance(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DYins_HookGate_EnsureInitialized(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DYins_HookGate_FlushDeferredModules(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DYins_HookGate_IsModuleAllowedNow(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DYins_PrefBoolForKey(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DKSettingsRegisterItemBlock(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DKMakeSwitchSettingItem(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DKSettingsAttachOnChangeBlock(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DKPrefBool(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
#endif
