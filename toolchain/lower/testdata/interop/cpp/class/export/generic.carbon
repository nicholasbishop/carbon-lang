// Part of the Carbon Language project, under the Apache License v2.0 with LLVM
// Exceptions. See /LICENSE for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
// INCLUDE-FILE: toolchain/testing/testdata/min_prelude/int.carbon
//
// AUTOUPDATE
// TIP: To test this file alone, run:
// TIP:   bazel test //toolchain/testing:file_test --test_arg=--file_tests=toolchain/lower/testdata/interop/cpp/class/export/generic.carbon
// TIP: To dump output, run:
// TIP:   bazel run //toolchain/testing:file_test -- --dump_output --file_tests=toolchain/lower/testdata/interop/cpp/class/export/generic.carbon

// --- generic_class.carbon
library "[[@TEST_NAME]]";
import Cpp;

class C(T: type) {
  var t: T;
}

inline Cpp '''
class A {};
class B {};

void F() {
  Carbon::C<A> c1;
  c1.t = A();
  Carbon::C<B> c2;
  c2.t = B();
}
''';

fn Run() {
  Cpp.F();
}

// --- generic_class_method_call.carbon
library "[[@TEST_NAME]]";
import Cpp;

class ClassWithMethod(T: type) {
  // CHECK:STDERR:        ╭─┤ generic_class_method_call.carbon:[[@LINE+9]]:3
  // CHECK:STDERR: ->     │   fn M(unused ref self) {}
  // CHECK:STDERR:        ·   ━━━━━━━━━━━┳┯━━━━━━━━━━
  // CHECK:STDERR:        ·              ┗━━━┫ error: cannot implicitly convert expression of type
  // CHECK:STDERR:        ·               │  ┃        `ClassWithMethod(i32)` to `ClassWithMethod(T)`
  // CHECK:STDERR:        ·               │  ┃        [ConversionFailure]
  // CHECK:STDERR:        ·               ╰────┤ initializing function parameter [InCallToFunctionParam]
  // CHECK:STDERR:        ╰────
  // CHECK:STDERR:
  fn M(unused ref self) {}
}

inline Cpp '''
void FMethodCall() {
  Carbon::ClassWithMethod<int> c;
  c.M();
}
''';

fn Run() {
  Cpp.FMethodCall();
}

