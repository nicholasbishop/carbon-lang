// Part of the Carbon Language project, under the Apache License v2.0 with LLVM
// Exceptions. See /LICENSE for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
// INCLUDE-FILE: toolchain/testing/testdata/min_prelude/int.carbon
//
// AUTOUPDATE
// TIP: To test this file alone, run:
// TIP:   bazel test //toolchain/testing:file_test --test_arg=--file_tests=toolchain/check/testdata/interop/cpp/class/export/generic.carbon
// TIP: To dump output, run:
// TIP:   bazel run //toolchain/testing:file_test -- --dump_output --file_tests=toolchain/check/testdata/interop/cpp/class/export/generic.carbon

// --- generic_class_method_call.carbon
library "[[@TEST_NAME]]";
import Cpp;

//@dump-sem-ir-begin
class A {}

class C(T: type) {
  // CHECK:STDERR:        ╭─┤ generic_class_method_call.carbon:[[@LINE+9]]:3
  // CHECK:STDERR: ->     │   fn F(unused ref self) {}
  // CHECK:STDERR:        ·   ━━━━━━━━━━━┳┯━━━━━━━━━━
  // CHECK:STDERR:        ·              ┗━━━┫ error: cannot implicitly convert expression of type `C(A)` to
  // CHECK:STDERR:        ·               │  ┃        `C(T)`
  // CHECK:STDERR:        ·               │  ┃        [ConversionFailure]
  // CHECK:STDERR:        ·               ╰────┤ initializing function parameter [InCallToFunctionParam]
  // CHECK:STDERR:        ╰────
  // CHECK:STDERR:
  fn F(unused ref self) {}
}

inline Cpp '''
void G() {
  Carbon::C<Carbon::A> c;
  c.F();
}
''';
//@dump-sem-ir-end

// CHECK:STDOUT: --- generic_class_method_call.carbon = $generic_class_method_call
// CHECK:STDOUT:
// CHECK:STDOUT: constants {
// CHECK:STDOUT:   type: type = facet_type <type> [concrete]
// CHECK:STDOUT:   %A: type = class_type @A [concrete]
// CHECK:STDOUT:   %empty_struct_type: type = struct_type {} [concrete]
// CHECK:STDOUT:   %complete_type: <witness> = complete_type_witness %empty_struct_type [concrete]
// CHECK:STDOUT:   %.Self.frozen: type = symbolic_binding .Self [symbolic_self]
// CHECK:STDOUT:   %pattern_type.9a5: type = pattern_type type [concrete]
// CHECK:STDOUT:   %T.patt: %pattern_type.9a5 = symbolic_binding_pattern T, 0 [symbolic]
// CHECK:STDOUT:   %T: type = symbolic_binding T, 0 [symbolic]
// CHECK:STDOUT:   %C.type: type = parameterized_class_name_type @C [concrete]
// CHECK:STDOUT:   %empty_tuple.type: type = tuple_type () [concrete]
// CHECK:STDOUT:   %C.generic: %C.type = struct_value () [concrete]
// CHECK:STDOUT:   %C.04a: type = class_type @C, @C(%T) [symbolic]
// CHECK:STDOUT:   %pattern_type.563: type = pattern_type %C.04a [symbolic]
// CHECK:STDOUT:   %self.param_patt.5ca: %pattern_type.563 = ref_param_pattern [symbolic]
// CHECK:STDOUT:   %self.patt.96c: %pattern_type.563 = wrapper_binding_pattern self, %self.param_patt.5ca [symbolic]
// CHECK:STDOUT:   %C.F.type.877: type = fn_type @C.F, @C(%T) [symbolic]
// CHECK:STDOUT:   %C.F.889: %C.F.type.877 = struct_value () [symbolic]
// CHECK:STDOUT:   %require_complete.095: <witness> = require_complete_type %C.04a [symbolic]
// CHECK:STDOUT:   %C.7a3: type = class_type @C, @C(%A) [concrete]
// CHECK:STDOUT:   %C.F.type.d93: type = fn_type @C.F, @C(%A) [concrete]
// CHECK:STDOUT:   %C.F.e00: %C.F.type.d93 = struct_value () [concrete]
// CHECK:STDOUT:   %pattern_type.a69: type = pattern_type %C.7a3 [concrete]
// CHECK:STDOUT:   %self.param_patt.0e3: %pattern_type.a69 = ref_param_pattern [concrete]
// CHECK:STDOUT:   %self.patt.40f3af.1: %pattern_type.a69 = wrapper_binding_pattern self, %self.param_patt.0e3 [concrete]
// CHECK:STDOUT:   %C.F.specific_fn: <specific function> = specific_function %C.F.889, @C.F(%T) [symbolic]
// CHECK:STDOUT:   %Dest: type = symbolic_binding Dest, 0 [symbolic]
// CHECK:STDOUT:   %ImplicitAs.type.b02: type = facet_type <@ImplicitAs, @ImplicitAs(%Dest)> [symbolic]
// CHECK:STDOUT:   %Self.862: %ImplicitAs.type.b02 = symbolic_binding Self, 1 [symbolic]
// CHECK:STDOUT:   %ImplicitAs.assoc_type.07d: type = assoc_entity_type @ImplicitAs, @ImplicitAs(%Dest) [symbolic]
// CHECK:STDOUT:   %ImplicitAs.WithSelf.Convert.type.eae: type = fn_type @ImplicitAs.WithSelf.Convert, @ImplicitAs.WithSelf(%Dest, %Self.862) [symbolic]
// CHECK:STDOUT:   %ImplicitAs.WithSelf.Convert.699: %ImplicitAs.WithSelf.Convert.type.eae = struct_value () [symbolic]
// CHECK:STDOUT:   %ImplicitAs.type.bf0: type = facet_type <@ImplicitAs, @ImplicitAs(%C.04a)> [symbolic]
// CHECK:STDOUT:   %ImplicitAs.assoc_type.ef1: type = assoc_entity_type @ImplicitAs, @ImplicitAs(%C.04a) [symbolic]
// CHECK:STDOUT:   %assoc0.2d7: %ImplicitAs.assoc_type.ef1 = assoc_entity element0, imports.%Core.import_ref.a03 [symbolic]
// CHECK:STDOUT:   %assoc0.3a5: %ImplicitAs.assoc_type.07d = assoc_entity element0, imports.%Core.import_ref.9e1 [symbolic]
// CHECK:STDOUT: }
// CHECK:STDOUT:
// CHECK:STDOUT: imports {
// CHECK:STDOUT:   %Cpp: <namespace> = namespace file.%Cpp.import_cpp, [concrete] {
// CHECK:STDOUT:     import Cpp//...
// CHECK:STDOUT:   }
// CHECK:STDOUT:   %Core.import_ref.383: @ImplicitAs.WithSelf.%ImplicitAs.assoc_type (%ImplicitAs.assoc_type.07d) = import_ref Core//prelude/parts/as, loc{{\d+_\d+}}, loaded [symbolic = @ImplicitAs.WithSelf.%assoc0 (constants.%assoc0.3a5)]
// CHECK:STDOUT:   %Core.import_ref.a03: @ImplicitAs.WithSelf.%ImplicitAs.WithSelf.Convert.type (%ImplicitAs.WithSelf.Convert.type.eae) = import_ref Core//prelude/parts/as, loc{{\d+_\d+}}, loaded [symbolic = @ImplicitAs.WithSelf.%ImplicitAs.WithSelf.Convert (constants.%ImplicitAs.WithSelf.Convert.699)]
// CHECK:STDOUT:   %Core.import_ref.9e1 = import_ref Core//prelude/parts/as, loc{{\d+_\d+}}, unloaded
// CHECK:STDOUT: }
// CHECK:STDOUT:
// CHECK:STDOUT: file {
// CHECK:STDOUT:   %A.decl: type = class_decl @A [concrete = constants.%A] {} {}
// CHECK:STDOUT:   %C.decl: %C.type = class_decl @C [concrete = constants.%C.generic] {
// CHECK:STDOUT:     %T.patt.loc7_10.1: %pattern_type.9a5 = symbolic_binding_pattern T, 0 [symbolic = %T.patt.loc7_10.2 (constants.%T.patt)]
// CHECK:STDOUT:   } {
// CHECK:STDOUT:     %.loc7_12.1: type = splice_block %.loc7_12.2 [concrete = type] {
// CHECK:STDOUT:       %.Self.frozen: type = symbolic_binding .Self [symbolic_self = constants.%.Self.frozen]
// CHECK:STDOUT:       %.loc7_12.2: type = type_literal type [concrete = type]
// CHECK:STDOUT:     }
// CHECK:STDOUT:     %T.loc7_10.2: type = symbolic_binding T, 0 [symbolic = %T.loc7_10.1 (constants.%T)]
// CHECK:STDOUT:   }
// CHECK:STDOUT:   %Cpp.ref: <namespace> = name_ref Cpp, imports.%Cpp [concrete = imports.%Cpp]
// CHECK:STDOUT:   inline_cpp "void G() {\n  Carbon::C<Carbon::A> c;\n  c.F();\n}\n"
// CHECK:STDOUT: }
// CHECK:STDOUT:
// CHECK:STDOUT: class @A {
// CHECK:STDOUT:   %complete_type: <witness> = complete_type_witness constants.%empty_struct_type [concrete = constants.%complete_type]
// CHECK:STDOUT:   complete_type_witness = %complete_type
// CHECK:STDOUT:
// CHECK:STDOUT: !members:
// CHECK:STDOUT:   .Self = constants.%A
// CHECK:STDOUT: }
// CHECK:STDOUT:
// CHECK:STDOUT: generic class @C(%T.loc7_10.2: type) {
// CHECK:STDOUT:   %T.patt.loc7_10.2: %pattern_type.9a5 = symbolic_binding_pattern T, 0 [symbolic = %T.patt.loc7_10.2 (constants.%T.patt)]
// CHECK:STDOUT:   %T.loc7_10.1: type = symbolic_binding T, 0 [symbolic = %T.loc7_10.1 (constants.%T)]
// CHECK:STDOUT:
// CHECK:STDOUT: !definition:
// CHECK:STDOUT:   %C.F.type: type = fn_type @C.F, @C(%T.loc7_10.1) [symbolic = %C.F.type (constants.%C.F.type.877)]
// CHECK:STDOUT:   %C.F: @C.%C.F.type (%C.F.type.877) = struct_value () [symbolic = %C.F (constants.%C.F.889)]
// CHECK:STDOUT:
// CHECK:STDOUT:   class {
// CHECK:STDOUT:     %C.F.decl: @C.%C.F.type (%C.F.type.877) = fn_decl @C.F [symbolic = @C.%C.F (constants.%C.F.889)] {
// CHECK:STDOUT:       %self.param_patt.loc17_19.1: @C.F.%pattern_type (%pattern_type.563) = ref_param_pattern [symbolic = %self.param_patt.loc17_19.2 (constants.%self.param_patt.5ca)]
// CHECK:STDOUT:       %self.patt.loc17_19.1: @C.F.%pattern_type (%pattern_type.563) = wrapper_binding_pattern self, %self.param_patt.loc17_19.1 [symbolic = %self.patt.loc17_19.2 (constants.%self.patt.96c)]
// CHECK:STDOUT:     } {
// CHECK:STDOUT:       %self.param: ref @C.F.%C (%C.04a) = ref_param call_param0
// CHECK:STDOUT:       %.loc17_19.1: type = splice_block %Self.ref [symbolic = %C (constants.%C.04a)] {
// CHECK:STDOUT:         %.loc17_19.2: type = specific_constant constants.%C.04a, @C(constants.%T) [symbolic = %C (constants.%C.04a)]
// CHECK:STDOUT:         %Self.ref: type = name_ref Self, %.loc17_19.2 [symbolic = %C (constants.%C.04a)]
// CHECK:STDOUT:       }
// CHECK:STDOUT:       %self: ref @C.F.%C (%C.04a) = wrapper_binding self, %self.param
// CHECK:STDOUT:     }
// CHECK:STDOUT:     %complete_type: <witness> = complete_type_witness constants.%empty_struct_type [concrete = constants.%complete_type]
// CHECK:STDOUT:     complete_type_witness = %complete_type
// CHECK:STDOUT:
// CHECK:STDOUT:   !members:
// CHECK:STDOUT:     .Self = constants.%C.04a
// CHECK:STDOUT:     .F = %C.F.decl
// CHECK:STDOUT:     .C = <poisoned>
// CHECK:STDOUT:   }
// CHECK:STDOUT: }
// CHECK:STDOUT:
// CHECK:STDOUT: generic fn @C.F(@C.%T.loc7_10.2: type) {
// CHECK:STDOUT:   %T: type = symbolic_binding T, 0 [symbolic = %T (constants.%T)]
// CHECK:STDOUT:   %C: type = class_type @C, @C(%T) [symbolic = %C (constants.%C.04a)]
// CHECK:STDOUT:   %pattern_type: type = pattern_type %C [symbolic = %pattern_type (constants.%pattern_type.563)]
// CHECK:STDOUT:   %self.param_patt.loc17_19.2: @C.F.%pattern_type (%pattern_type.563) = ref_param_pattern [symbolic = %self.param_patt.loc17_19.2 (constants.%self.param_patt.5ca)]
// CHECK:STDOUT:   %self.patt.loc17_19.2: @C.F.%pattern_type (%pattern_type.563) = wrapper_binding_pattern self, %self.param_patt.loc17_19.2 [symbolic = %self.patt.loc17_19.2 (constants.%self.patt.96c)]
// CHECK:STDOUT:
// CHECK:STDOUT: !definition:
// CHECK:STDOUT:   %require_complete: <witness> = require_complete_type %C [symbolic = %require_complete (constants.%require_complete.095)]
// CHECK:STDOUT:
// CHECK:STDOUT:   fn(%self.param: ref @C.F.%C (%C.04a)) {
// CHECK:STDOUT:   !entry:
// CHECK:STDOUT:     return
// CHECK:STDOUT:   }
// CHECK:STDOUT: }
// CHECK:STDOUT:
// CHECK:STDOUT: fn @C.F__carbon_thunk(%self.param: ref %C.7a3) {
// CHECK:STDOUT: !entry:
// CHECK:STDOUT:   %.loc17_25.1: %C.F.type.877 = specific_constant @C.%C.F.decl, @C(constants.%T) [symbolic = constants.%C.F.889]
// CHECK:STDOUT:   %F__carbon_thunk.ref: %C.F.type.877 = name_ref F__carbon_thunk, %.loc17_25.1 [symbolic = constants.%C.F.889]
// CHECK:STDOUT:   %C.F.bound: <bound method> = bound_method %self.param, %F__carbon_thunk.ref
// CHECK:STDOUT:   %C.F.specific_fn: <specific function> = specific_function %F__carbon_thunk.ref, @C.F(constants.%T) [symbolic = constants.%C.F.specific_fn]
// CHECK:STDOUT:   %bound_method: <bound method> = bound_method %self.param, %C.F.specific_fn
// CHECK:STDOUT:   %ImplicitAs.type: type = facet_type <@ImplicitAs, @ImplicitAs(constants.%C.04a)> [symbolic = constants.%ImplicitAs.type.bf0]
// CHECK:STDOUT:   %.loc17_25.2: %ImplicitAs.assoc_type.ef1 = specific_constant imports.%Core.import_ref.383, @ImplicitAs.WithSelf(constants.%C.04a, constants.%Self.862) [symbolic = constants.%assoc0.2d7]
// CHECK:STDOUT:   %Convert.ref: %ImplicitAs.assoc_type.ef1 = name_ref Convert, %.loc17_25.2 [symbolic = constants.%assoc0.2d7]
// CHECK:STDOUT:   %.loc17_25.3: %C.04a = converted %self.param, <error> [concrete = <error>]
// CHECK:STDOUT:   %C.F.call: init %empty_tuple.type = call %bound_method(<error>)
// CHECK:STDOUT:   return
// CHECK:STDOUT: }
// CHECK:STDOUT:
// CHECK:STDOUT: specific @C(constants.%T) {
// CHECK:STDOUT:   %T.patt.loc7_10.2 => constants.%T.patt
// CHECK:STDOUT:   %T.loc7_10.1 => constants.%T
// CHECK:STDOUT:
// CHECK:STDOUT: !definition:
// CHECK:STDOUT:   %C.F.type => constants.%C.F.type.877
// CHECK:STDOUT:   %C.F => constants.%C.F.889
// CHECK:STDOUT: }
// CHECK:STDOUT:
// CHECK:STDOUT: specific @C.F(constants.%T) {
// CHECK:STDOUT:   %T => constants.%T
// CHECK:STDOUT:   %C => constants.%C.04a
// CHECK:STDOUT:   %pattern_type => constants.%pattern_type.563
// CHECK:STDOUT:   %self.param_patt.loc17_19.2 => constants.%self.param_patt.5ca
// CHECK:STDOUT:   %self.patt.loc17_19.2 => constants.%self.patt.96c
// CHECK:STDOUT:
// CHECK:STDOUT: !definition:
// CHECK:STDOUT:   %require_complete => constants.%require_complete.095
// CHECK:STDOUT: }
// CHECK:STDOUT:
// CHECK:STDOUT: specific @C(file.%A.decl) {
// CHECK:STDOUT:   %T.patt.loc7_10.2 => constants.%T.patt
// CHECK:STDOUT:   %T.loc7_10.1 => constants.%A
// CHECK:STDOUT: }
// CHECK:STDOUT:
// CHECK:STDOUT: specific @C(constants.%A) {
// CHECK:STDOUT:   %T.patt.loc7_10.2 => constants.%T.patt
// CHECK:STDOUT:   %T.loc7_10.1 => constants.%A
// CHECK:STDOUT:
// CHECK:STDOUT: !definition:
// CHECK:STDOUT:   %C.F.type => constants.%C.F.type.d93
// CHECK:STDOUT:   %C.F => constants.%C.F.e00
// CHECK:STDOUT: }
// CHECK:STDOUT:
// CHECK:STDOUT: specific @C.F(constants.%A) {
// CHECK:STDOUT:   %T => constants.%A
// CHECK:STDOUT:   %C => constants.%C.7a3
// CHECK:STDOUT:   %pattern_type => constants.%pattern_type.a69
// CHECK:STDOUT:   %self.param_patt.loc17_19.2 => constants.%self.param_patt.0e3
// CHECK:STDOUT:   %self.patt.loc17_19.2 => constants.%self.patt.40f3af.1
// CHECK:STDOUT: }
// CHECK:STDOUT:
