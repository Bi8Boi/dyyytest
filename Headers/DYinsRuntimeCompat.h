//
//  DYinsRuntimeCompat.h
//  Unified Decompiled Value & Symbol Compatibility Layer for DYins (v1.1.8)
//  Verified with Clang 17 (-fobjc-runtime=ios-14.0 -fobjc-arc -std=gnu++17)
//
#pragma once
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <CoreGraphics/CoreGraphics.h>
#import <CoreMedia/CoreMedia.h>
#import <objc/runtime.h>
#import <objc/message.h>
#import <dlfcn.h>
#import <mach-o/dyld.h>
#import <mach-o/getsect.h>

#ifdef __cplusplus
#include <type_traits>

struct DYVal {
    uintptr_t raw;
    double fp;

    constexpr DYVal() : raw(0), fp(0.0) {}
    constexpr DYVal(std::nullptr_t) : raw(0), fp(0.0) {}
    constexpr DYVal(bool v) : raw(v ? 1 : 0), fp(v ? 1.0 : 0.0) {}
    constexpr DYVal(char v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(signed char v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned char v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(short v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned short v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(int v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned int v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(long v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned long v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(long long v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned long long v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(float v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(double v) : raw((uintptr_t)v), fp(v) {}

    // Construct from ANY Objective-C object pointer (id, NSString*, UIView*, id<Proto>, blocks) under ARC!
    template <typename T, typename std::enable_if<std::is_convertible<T, id>::value, int>::type = 0>
    DYVal(T obj) : raw((uintptr_t)(__bridge void *)(id)obj), fp(0.0) {}

    // Construct from Class or SEL or non-ObjC C pointers (void*, const char*, struct CGImage*, function ptrs)
    DYVal(Class cls) : raw((uintptr_t)(__bridge void *)cls), fp(0.0) {}
    DYVal(SEL s) : raw((uintptr_t)(const void *)s), fp(0.0) {}
    template <typename T, typename std::enable_if<std::is_pointer<T>::value && !std::is_convertible<T, id>::value && !std::is_same<T, Class>::value && !std::is_same<T, SEL>::value, int>::type = 0>
    DYVal(T p) : raw((uintptr_t)(const void *)p), fp(0.0) {}

    // Construct from common CoreGraphics / UIKit / CoreMedia value structs
    DYVal(CGRect r) : raw(0), fp(r.size.height) {}
    DYVal(CGSize s) : raw(0), fp(s.height) {}
    DYVal(CGPoint p) : raw(0), fp(p.y) {}
    DYVal(UIEdgeInsets e) : raw(0), fp(e.top) {}
    DYVal(NSDirectionalEdgeInsets e) : raw(0), fp(e.top) {}
    DYVal(UIOffset o) : raw(0), fp(o.vertical) {}
    DYVal(NSRange r) : raw(r.location), fp((double)r.length) {}
    DYVal(CGAffineTransform) : raw(0), fp(0.0) {}
    DYVal(CATransform3D) : raw(0), fp(0.0) {}
    DYVal(CMTime t) : raw((uintptr_t)t.value), fp((double)t.value) {}
    DYVal(CMTimeRange) : raw(0), fp(0.0) {}
    DYVal(CAFrameRateRange) : raw(0), fp(0.0) {}

    // Implicit conversion to ANY Objective-C object pointer (id, NSString*, UIView*, id<Proto>, blocks) under ARC!
    template <typename T, typename std::enable_if<std::is_convertible<T, id>::value, int>::type = 0>
    operator T() const { return (__bridge T)(void *)raw; }

    // Implicit conversion to Class, SEL, IMP, and non-ObjC C pointers (void*, const char*, struct CGImage*, int*)
    operator Class() const { return (__bridge Class)(void *)raw; }
    operator SEL() const { return (SEL)(void *)raw; }
    operator IMP() const { return (IMP)(void *)raw; }
    operator void *() const { return (void *)raw; }
    template <typename T, typename std::enable_if<!std::is_convertible<T *, id>::value && !std::is_function<T>::value && !std::is_void<T>::value && !std::is_same<T *, Class>::value && !std::is_same<T *, SEL>::value, int>::type = 0>
    operator T *() const { return (T *)raw; }

    // Implicit conversion to primitive scalars & structs
    explicit operator bool() const { return raw != 0 || fp != 0.0; }
    operator signed char() const { return (signed char)raw; }
    operator char() const { return (char)raw; }
    operator unsigned char() const { return (unsigned char)raw; }
    operator short() const { return (short)raw; }
    operator unsigned short() const { return (unsigned short)raw; }
    operator int() const { return (int)raw; }
    operator unsigned int() const { return (unsigned int)raw; }
    operator long() const { return (long)raw; }
    operator unsigned long() const { return (unsigned long)raw; }
    operator long long() const { return (long long)raw; }
    operator unsigned long long() const { return (unsigned long long)raw; }
    operator float() const { return (float)(fp != 0.0 ? fp : (double)raw); }
    operator double() const { return fp != 0.0 ? fp : (double)raw; }
    operator CGRect() const { return CGRectZero; }
    operator CGSize() const { return CGSizeZero; }
    operator CGPoint() const { return CGPointZero; }
    operator UIEdgeInsets() const { return UIEdgeInsetsZero; }
    operator NSDirectionalEdgeInsets() const { return NSDirectionalEdgeInsetsZero; }
    operator UIOffset() const { return UIOffsetZero; }
    operator NSRange() const { return NSMakeRange(0, 0); }
    operator CGAffineTransform() const { return CGAffineTransformIdentity; }
    operator CATransform3D() const { return CATransform3DIdentity; }
    operator CMTime() const { return kCMTimeZero; }
    operator CMTimeRange() const { return kCMTimeRangeZero; }
    operator CAFrameRateRange() const { return CAFrameRateRangeDefault; }

    // Dereference, subscript & indirect function call operators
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

template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator+(const DYVal &a, T b) { return a + DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator+(T a, const DYVal &b) { return DYVal(a) + b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator-(const DYVal &a, T b) { return a - DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator-(T a, const DYVal &b) { return DYVal(a) - b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator*(const DYVal &a, T b) { return a * DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator*(T a, const DYVal &b) { return DYVal(a) * b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator/(const DYVal &a, T b) { return a / DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator/(T a, const DYVal &b) { return DYVal(a) / b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator&(const DYVal &a, T b) { return a & DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator|(const DYVal &a, T b) { return a | DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator^(const DYVal &a, T b) { return a ^ DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator<<(const DYVal &a, T b) { return a << DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline DYVal operator>>(const DYVal &a, T b) { return a >> DYVal(b); }

// Pointer + DYVal offset arithmetic
template <typename T>
static inline DYVal operator+(T *p, const DYVal &b) { return DYVal((uintptr_t)p + b.raw); }
template <typename T>
static inline DYVal operator+(const DYVal &a, T *p) { return DYVal(a.raw + (uintptr_t)p); }

static inline bool operator==(const DYVal &a, const DYVal &b) { return a.raw == b.raw; }
static inline bool operator!=(const DYVal &a, const DYVal &b) { return a.raw != b.raw; }
static inline bool operator<(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw < (intptr_t)b.raw; }
static inline bool operator>(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw > (intptr_t)b.raw; }
static inline bool operator<=(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw <= (intptr_t)b.raw; }
static inline bool operator>=(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw >= (intptr_t)b.raw; }

template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator==(const DYVal &a, T b) { return a == DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator==(T a, const DYVal &b) { return DYVal(a) == b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator!=(const DYVal &a, T b) { return a != DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator!=(T a, const DYVal &b) { return DYVal(a) != b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator<(const DYVal &a, T b) { return a < DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator<(T a, const DYVal &b) { return DYVal(a) < b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator>(const DYVal &a, T b) { return a > DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator>(T a, const DYVal &b) { return DYVal(a) > b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator<=(const DYVal &a, T b) { return a <= DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator<=(T a, const DYVal &b) { return DYVal(a) <= b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator>=(const DYVal &a, T b) { return a >= DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value, int>::type = 0>
static inline bool operator>=(T a, const DYVal &b) { return DYVal(a) >= b; }

template <typename T, typename std::enable_if<std::is_convertible<T, id>::value || std::is_pointer<T>::value, int>::type = 0>
static inline bool operator==(const DYVal &a, T b) { return a == DYVal(b); }
template <typename T, typename std::enable_if<std::is_convertible<T, id>::value || std::is_pointer<T>::value, int>::type = 0>
static inline bool operator==(T a, const DYVal &b) { return DYVal(a) == b; }
template <typename T, typename std::enable_if<std::is_convertible<T, id>::value || std::is_pointer<T>::value, int>::type = 0>
static inline bool operator!=(const DYVal &a, T b) { return a != DYVal(b); }
template <typename T, typename std::enable_if<std::is_convertible<T, id>::value || std::is_pointer<T>::value, int>::type = 0>
static inline bool operator!=(T a, const DYVal &b) { return DYVal(a) != b; }

// C++17 Compile-Time Arity & Type Adapter for Apple iOS SDK C Functions:
namespace dyins_detail {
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
DYVal DYins_GatedHookMethod(DYVal moduleName = 0, DYVal cls = 0, DYVal sel = 0, DYVal newIMP = 0, DYVal origOut = 0);
DYVal DYins_GatedAddMethod(DYVal moduleName = 0, DYVal cls = 0, DYVal sel = 0, DYVal newIMP = 0, DYVal types = 0);
DYVal DYins_RawSwizzleOrAddMethod(DYVal cls = 0, DYVal sel = 0, DYVal newIMP = 0, DYVal origOut = 0);
DYVal DYins_GatedRunModuleBlock(DYVal moduleName = 0, DYVal block = 0);
DYVal DYins_ParseSemVerString(DYVal verStr = 0, DYVal majOut = 0, DYVal minOut = 0, DYVal patOut = 0);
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
