#ifndef EXPONENTIAL_SHIMS_H
#define EXPONENTIAL_SHIMS_H

// The C math library's exponentials and logarithms, through the compiler's builtins: one declaration for every
// platform, Embedded Swift included, where no platform C module can be imported.

#define EXPONENTIAL_SHIM static inline __attribute__((__always_inline__))

EXPONENTIAL_SHIM double exponential_exp(double x) { return __builtin_exp(x); }
EXPONENTIAL_SHIM double exponential_expm1(double x) { return __builtin_expm1(x); }
EXPONENTIAL_SHIM double exponential_exp2(double x) { return __builtin_exp2(x); }
EXPONENTIAL_SHIM double exponential_log(double x) { return __builtin_log(x); }
EXPONENTIAL_SHIM double exponential_log1p(double x) { return __builtin_log1p(x); }
EXPONENTIAL_SHIM double exponential_log2(double x) { return __builtin_log2(x); }
EXPONENTIAL_SHIM double exponential_log10(double x) { return __builtin_log10(x); }

EXPONENTIAL_SHIM float exponential_expf(float x) { return __builtin_expf(x); }
EXPONENTIAL_SHIM float exponential_expm1f(float x) { return __builtin_expm1f(x); }
EXPONENTIAL_SHIM float exponential_exp2f(float x) { return __builtin_exp2f(x); }
EXPONENTIAL_SHIM float exponential_logf(float x) { return __builtin_logf(x); }
EXPONENTIAL_SHIM float exponential_log1pf(float x) { return __builtin_log1pf(x); }
EXPONENTIAL_SHIM float exponential_log2f(float x) { return __builtin_log2f(x); }
EXPONENTIAL_SHIM float exponential_log10f(float x) { return __builtin_log10f(x); }

#if !defined(_WIN32) && !defined(__ANDROID__) && (defined(__i386__) || defined(__x86_64__))
EXPONENTIAL_SHIM long double exponential_expl(long double x) { return __builtin_expl(x); }
EXPONENTIAL_SHIM long double exponential_expm1l(long double x) { return __builtin_expm1l(x); }
EXPONENTIAL_SHIM long double exponential_exp2l(long double x) { return __builtin_exp2l(x); }
EXPONENTIAL_SHIM long double exponential_logl(long double x) { return __builtin_logl(x); }
EXPONENTIAL_SHIM long double exponential_log1pl(long double x) { return __builtin_log1pl(x); }
EXPONENTIAL_SHIM long double exponential_log2l(long double x) { return __builtin_log2l(x); }
EXPONENTIAL_SHIM long double exponential_log10l(long double x) { return __builtin_log10l(x); }
#endif

#endif
