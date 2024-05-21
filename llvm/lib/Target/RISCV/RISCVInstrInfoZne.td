//===-- RISCVInstrInfoZfh.td - RISC-V 'Zne' instructions ---*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file describes the neuromorphic instructions for RISC-V extended
// instructions, named 'Zne' extended, version 2.0.
//
//===----------------------------------------------------------------------===//

//===----------------------------------------------------------------------===//
// Operand and SDNode transformation definitions.
//===----------------------------------------------------------------------===//

// def riscv_lw_wv   : SDNode<"RISCVISD::LW_WV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
//             			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_ld_wv   : SDNode<"RISCVISD::LD_WV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
//             			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_lw_sv   : SDNode<"RISCVISD::LW_SV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
//             			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_ld_sv   : SDNode<"RISCVISD::LD_SV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
//             			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_ld_v    : SDNode<"RISCVISD::LD_V",   SDTypeProfile<0, 2, [
// 						   SDTCisInt<0>, SDTCisPtrTy<1>]>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;

// def riscv_sw_v    : SDNode<"RISCVISD::SW_V",   SDTypeProfile<0, 2, [
// 						   SDTCisInt<0>, SDTCisPtrTy<1>]>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;
// def riscv_sd_v    : SDNode<"RISCVISD::SD_V",   SDTypeProfile<0, 2, [
// 						   SDTCisInt<0>, SDTCisPtrTy<1>]>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;

// def riscv_la_wv   : SDNode<"RISCVISD::LA_WV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
//             			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_la_sv   : SDNode<"RISCVISD::LA_SV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
//             			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;

// def riscv_movw_v  : SDNode<"RISCVISD::MOVW_V",   SDTypeProfile<0, 2, [
// 						   SDTCisInt<0>, SDTCisInt<1>]>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;
// def riscv_movd_v  : SDNode<"RISCVISD::MOVD_V",   SDTypeProfile<0, 2, [
// 						   SDTCisInt<0>, SDTCisInt<1>]>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;
// def riscv_movd_g  : SDNode<"RISCVISD::MOVD_G",   SDTypeProfile<1, 1, []>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;

// def riscv_movw_wv : SDNode<"RISCVISD::MOVW_WV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
//             			   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_movd_wv : SDNode<"RISCVISD::MOVD_WV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
//             			   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_movw_sv : SDNode<"RISCVISD::MOVW_SV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
//             			   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_movd_sv : SDNode<"RISCVISD::MOVD_SV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
//             			   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;

// def riscv_movw_so : SDNode<"RISCVISD::MOVW_SO",   SDTypeProfile<0, 2, [SDTCisInt<0>,
//             			   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_mova_so : SDNode<"RISCVISD::MOVA_SO",   SDTypeProfile<0, 0, []>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;

// def riscv_acch    : SDNode<"RISCVISD::ACCH",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
// 						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_acca    : SDNode<"RISCVISD::ACCA",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
// 						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_accm    : SDNode<"RISCVISD::ACCM",   SDTypeProfile<0, 1, [SDTCisInt<0>]>, 
// 						  [SDNPHasChain, SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;
// def riscv_doth    : SDNode<"RISCVISD::DOTH",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
// 						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_dota    : SDNode<"RISCVISD::DOTA",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
// 						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;

// def riscv_upds    : SDNode<"RISCVISD::UPDS",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
// 						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_updg    : SDNode<"RISCVISD::UPDG",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
// 						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, 
// 						   SDNPMayStore, SDNPMayLoad]>;
// def riscv_upda    : SDNode<"RISCVISD::UPDA",   SDTypeProfile<0, 0, []>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;

// def riscv_mac_ns  : SDNode<"RISCVISD::MAC_NS",   SDTypeProfile<1, 2, []>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;

// def riscv_clrs_ns : SDNode<"RISCVISD::CLRS_NS",   SDTypeProfile<0, 1, [SDTCisInt<0>]>,
// 						   [SDNPHasChain, SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;
// def riscv_clrg_ns : SDNode<"RISCVISD::CLRG_NS",   SDTypeProfile<0, 1, [SDTCisInt<0>]>,
// 						   [SDNPHasChain, SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;
// def riscv_clra_ns : SDNode<"RISCVISD::CLRA_NS",   SDTypeProfile<0, 0, []>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;
// def riscv_clra_v  : SDNode<"RISCVISD::CLRA_V",   SDTypeProfile<0, 0, []>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;

// def riscv_sync    : SDNode<"RISCVISD::SYNC",   SDTypeProfile<0, 0, []>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;

def riscv_lw_wv   : SDNode<"RISCVISD::LW_WV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_ld_wv   : SDNode<"RISCVISD::LD_WV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_lw_sv   : SDNode<"RISCVISD::LW_SV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_ld_sv   : SDNode<"RISCVISD::LD_SV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_ld_v    : SDNode<"RISCVISD::LD_V",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;

def riscv_sw_v    : SDNode<"RISCVISD::SW_V",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_sd_v    : SDNode<"RISCVISD::SD_V",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;

def riscv_la_wv   : SDNode<"RISCVISD::LA_WV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_la_sv   : SDNode<"RISCVISD::LA_SV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisPtrTy<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;

def riscv_movw_v  : SDNode<"RISCVISD::MOVW_V",   SDTypeProfile<0, 2, [SDTCisInt<0>, 
						   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_movd_v  : SDNode<"RISCVISD::MOVD_V",   SDTypeProfile<0, 2, [SDTCisInt<0>, 
						   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_movd_g  : SDNode<"RISCVISD::MOVD_G",   SDTypeProfile<1, 1, [SDTCisInt<0>, 
               SDTCisSameAs<0, 1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore, 
               SDNPMayLoad, SDNPInGlue]>;

def riscv_movw_wv : SDNode<"RISCVISD::MOVW_WV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_movd_wv : SDNode<"RISCVISD::MOVD_WV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_movw_sv : SDNode<"RISCVISD::MOVW_SV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_movd_sv : SDNode<"RISCVISD::MOVD_SV",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;

def riscv_movw_so : SDNode<"RISCVISD::MOVW_SO",   SDTypeProfile<0, 2, [SDTCisInt<0>,
            			   SDTCisInt<1>]>, [SDNPHasChain, SDNPSideEffect, 
						   SDNPMayStore, SDNPMayLoad, SDNPInGlue]>;
// def riscv_mova_so : SDNode<"RISCVISD::MOVA_SO",   SDTypeProfile<0, 0, []>, [SDNPHasChain, 
// 						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad, SDNPInGlue]>;
def riscv_mova_so : SDNode<"RISCVISD::MOVA_SO",   SDTypeProfile<0, 0, []>, [SDNPHasChain, 
						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;

def riscv_acch    : SDNode<"RISCVISD::ACCH",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_acca    : SDNode<"RISCVISD::ACCA",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_accm    : SDNode<"RISCVISD::ACCM",   SDTypeProfile<0, 1, [SDTCisInt<0>]>, 
 						   [SDNPHasChain, SDNPSideEffect, SDNPMayStore, SDNPMayLoad, 
						    SDNPInGlue]>;
def riscv_doth    : SDNode<"RISCVISD::DOTH",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
def riscv_dota    : SDNode<"RISCVISD::DOTA",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;

def riscv_upds    : SDNode<"RISCVISD::UPDS",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;

def riscv_updg    : SDNode<"RISCVISD::UPDG",   SDTypeProfile<0, 2, [SDTCisSameAs<0, 1>,
						   SDTCisInt<0>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore,
						   SDNPMayLoad, SDNPInGlue]>;
// def riscv_upda    : SDNode<"RISCVISD::UPDA",   SDTypeProfile<0, 0, []>, [SDNPHasChain, 
// 							SDNPSideEffect, SDNPMayStore, SDNPMayLoad, SDNPInGlue]>;
def riscv_upda    : SDNode<"RISCVISD::UPDA",   SDTypeProfile<0, 0, []>, [SDNPHasChain, 
							SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;

def riscv_mac_ns  : SDNode<"RISCVISD::MAC_NS",   SDTypeProfile<1, 2, [SDTCisInt<0>, 
              SDTCisSameAs<0, 1>]>, [SDNPHasChain, SDNPSideEffect, SDNPMayStore, 
              SDNPMayLoad, SDNPInGlue]>;

def riscv_clrs_ns : SDNode<"RISCVISD::CLRS_NS",   SDTypeProfile<0, 1, [SDTCisInt<0>]>,
						   [SDNPHasChain, SDNPSideEffect, SDNPMayStore, SDNPMayLoad, 
						    SDNPInGlue]>;
def riscv_clrg_ns : SDNode<"RISCVISD::CLRG_NS",   SDTypeProfile<0, 1, [SDTCisInt<0>]>,
						   [SDNPHasChain, SDNPSideEffect, SDNPMayStore, SDNPMayLoad, 
						    SDNPInGlue]>;
// def riscv_clra_ns : SDNode<"RISCVISD::CLRA_NS",   SDTypeProfile<0, 0, []>,
//  						   [SDNPHasChain, SDNPSideEffect, SDNPMayStore, SDNPMayLoad, 
// 						    SDNPInGlue]>;
// def riscv_clra_v  : SDNode<"RISCVISD::CLRA_V",   SDTypeProfile<0, 0, []>, [SDNPHasChain,
// 							SDNPSideEffect, SDNPMayStore, SDNPMayLoad, SDNPInGlue]>;
def riscv_clra_ns : SDNode<"RISCVISD::CLRA_NS",   SDTypeProfile<0, 0, []>,
 						   [SDNPHasChain, SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;
def riscv_clra_v  : SDNode<"RISCVISD::CLRA_V",   SDTypeProfile<0, 0, []>, [SDNPHasChain,
							SDNPSideEffect, SDNPMayStore, SDNPMayLoad]>;

def riscv_sync    : SDNode<"RISCVISD::SYNC",   SDTypeProfile<0, 0, []>, [SDNPHasChain, 
						   SDNPSideEffect, SDNPMayStore, SDNPMayLoad, SDNPOutGlue]>;

//===----------------------------------------------------------------------===//
// RISC-V specific DAG Nodes.
//===----------------------------------------------------------------------===//

let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
class ZneLoadTwoArgI<bits<3> funct3, string opcodestr>
	: RVInstI<funct3, OPC_OP_ZNE, (outs),
		   (ins GPR:$rd, simm12:$imm12, GPR:$rs1),
		    opcodestr, "$rd, ${imm12}(${rs1})">;

let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
class ZneLoadTwoArgR<bits<7> funct7, string opcodestr>
	: RVInstR<funct7, 0b111, OPC_OP_ZNE, (outs),
		   (ins GPR:$rd, GPR:$rs1),
		    opcodestr, "$rd, $rs1">{
	let rs2 = 0b00000;			
}

let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
class ZneLoadSPMR<bits<7> funct7, string opcodestr>
	: RVInstR<funct7, 0b111, OPC_OP_ZNE, (outs),
		   (ins GPR:$rs1, GPR:$rs2),
		    opcodestr, "$rs1, $rs2">{
	let rd = 0b00000;			
}

// let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
// class ZneLoadSPMR<bits<7> funct7, string opcodestr>
// 	: RVInstR<funct7, 0b111, OPC_OP_ZNE, (outs),
// 		   (ins GPR:$rs1, GPRL16:$rs2),
// 		    opcodestr, "$rs1, $rs2">;

let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
class ZneSaveTwoArgS<bits<3> funct3, string opcodestr>
	: RVInstS<funct3, OPC_OP_ZNE, (outs),
		   (ins GPR:$rs2, simm12:$imm12, GPR:$rs1),
		    opcodestr, "$rs2, ${imm12}(${rs1})">;

let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
class ZneDebugOneArgR<bits<7> funct7, string opcodestr>
	: RVInstR<funct7, 0b111, OPC_OP_ZNE, (outs GPR:$rd),
		   (ins GPR:$rs1),
		    opcodestr, "$rd, $rs1">{
  let rs2 = 0b00000;					
}

class ZneCalcNoArgR<bits<7> funct7, string opcodestr, dag outs>
	: RVInstR<funct7, 0b111, OPC_OP_ZNE, outs,
		   (ins),
		    opcodestr, "">{
  let rs1 = 0b00000;
  let rs2 = 0b00000;
  let rd = 0b00000;
}

class ZneCalcOneArgR<bits<7> funct7, string opcodestr, dag outs>
	: RVInstR<funct7, 0b111, OPC_OP_ZNE, outs,
		   (ins GPR:$rs2),
		    opcodestr, "$rs2">{
  let rd = 0b00000;
  let rs1 = 0b00000;
}

class ZneCalcTwoArgR<bits<7> funct7, string opcodestr, dag outs>
	: RVInstR<funct7, 0b111, OPC_OP_ZNE, outs,
		   (ins GPR:$rs1, GPR:$rs2),
		    opcodestr, "$rs1, $rs2">{
  let rd = 0b00000;
}

class ZneCalcTwoArgRet<bits<7> funct7, string opcodestr, dag outs>
	: RVInstR<funct7, 0b111, OPC_OP_ZNE, outs,
		   (ins GPR:$rs1, GPR:$rs2),
		    opcodestr, "$rd, $rs1, $rs2">;

class ZneCalcXuanTieR<bits<7> funct7, string opcodestr, dag outs>
	: RVInstR<funct7, 0b000, OPC_CUSTOM_0, outs,
		   (ins),
		    opcodestr, "">{
  let rs1 = 0b00000;
  let rs2 = 0b11000;
  let rd = 0b00000;
}

let Predicates = [HasStdExtZne] in {

	def LW_WV : ZneLoadTwoArgI<0b000, "lw.wv">;
	def LD_WV : ZneLoadTwoArgI<0b001, "ld.wv">;

	def LW_SV : ZneLoadTwoArgI<0b010, "lw.sv">;
	def LD_SV : ZneLoadTwoArgI<0b011, "ld.sv">;

	def LD_V  : ZneLoadTwoArgI<0b100, "ld.v">;

	def SW_V  : ZneSaveTwoArgS<0b101, "sw.v">;
	def SD_V  : ZneSaveTwoArgS<0b110, "sd.v">;

	def LA_WV : ZneLoadSPMR<0b0000000, "la.wv">;
	def LA_SV : ZneLoadSPMR<0b0010000, "la.sv">;

let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in {
	def MOVW_V   : ZneCalcTwoArgR<0b0000001, "movw.v", (outs)>;
	def MOVD_V   : ZneCalcTwoArgR<0b0010001, "movd.v", (outs)>;

	def MOVD_G   : ZneDebugOneArgR<0b1000001, "movd.g">;

	def MOVW_WV  : ZneCalcTwoArgR<0b0000010, "movw.wv", (outs)>;
	def MOVD_WV  : ZneCalcTwoArgR<0b0010010, "movd.wv", (outs)>;

	def MOVW_SV  : ZneCalcTwoArgR<0b0000011, "movw.sv", (outs)>;
	def MOVD_SV  : ZneCalcTwoArgR<0b0010011, "movd.sv", (outs)>;

	def MOVW_SO  : ZneCalcTwoArgR<0b0000100, "movw.so", (outs)>;
	def MOVA_SO  : ZneCalcNoArgR<0b0010100, "mova.so", (outs)>;

	def ACCH     : ZneCalcTwoArgR<0b0000101, "acch", (outs)>;
	def ACCA     : ZneCalcTwoArgR<0b0010101, "acca", (outs)>;
	def ACCM     : ZneCalcOneArgR<0b0100101, "accm", (outs)>;
	def DOTH     : ZneCalcTwoArgR<0b0000110, "doth", (outs)>;
	def DOTA     : ZneCalcTwoArgR<0b0010110, "dota", (outs)>;

	def UPDS     : ZneCalcTwoArgR<0b0000111, "upds", (outs)>;
	def UPDG     : ZneCalcTwoArgR<0b0010111, "updg", (outs)>;
	def UPDA     : ZneCalcNoArgR<0b0100111, "upda", (outs)>;

	def MAC_NS   : ZneCalcTwoArgRet<0b0001000, "mac.ns", (outs GPR:$rd)>;

	def CLRS_NS  : ZneCalcOneArgR<0b0001001, "clrs.ns", (outs)>;
	def CLRG_NS  : ZneCalcOneArgR<0b0011001, "clrg.ns", (outs)>;
	def CLRA_NS  : ZneCalcNoArgR<0b0101001, "clra.ns", (outs)>;
	def CLRA_V   : ZneCalcNoArgR<0b0111001, "clra.v", (outs)>;

	def SYNC     : ZneCalcXuanTieR<0b0000000, "sync", (outs)>;
}
} // Predicates = [HasStdExtZne]

class PatZneLoadTwoArgI<SDPatternOperator Opcode, RVInst Inst>
	: Pat<(Opcode (XLenVT GPR:$rd), (XLenVT GPR:$rs1)), (Inst GPR:$rd, 0, GPR:$rs1)>;

class PatZneLoadTwoArgR<SDPatternOperator Opcode, RVInst Inst>
	: Pat<(Opcode (XLenVT GPR:$rd), (XLenVT GPR:$rs1)), (Inst GPR:$rd, GPR:$rs1)>;

class PatZneLoadSPMR<SDPatternOperator Opcode, RVInst Inst>
	: Pat<(Opcode (XLenVT GPR:$rs1), (XLenVT GPR:$rs2)), (Inst GPR:$rs1, GPR:$rs2)>;

class PatZneSaveTwoArgS<SDPatternOperator Opcode, RVInst Inst>
	: Pat<(Opcode (XLenVT GPR:$rs2), (XLenVT GPR:$rs1)), (Inst GPR:$rs2, 0, GPR:$rs1)>;

class PatZneDebugOneArgR<SDPatternOperator Opcode, RVInst Inst>
	: Pat<(Opcode (XLenVT GPR:$rs1)), (Inst GPR:$rs1)>;

class PatZneCalcNoArgR<SDPatternOperator Opcode, RVInst Inst>
	: Pat<(Opcode), (Inst)>;

class PatZneCalcOneArgR<SDPatternOperator Opcode, RVInst Inst>
	: Pat<(Opcode (XLenVT GPR:$rs2)), (Inst GPR:$rs2)>;

class PatZneCalcTwoArgR<SDPatternOperator Opcode, RVInst Inst>
	: Pat<(Opcode (XLenVT GPR:$rs1), (XLenVT GPR:$rs2)), (Inst GPR:$rs1, GPR:$rs2)>;

class PatZneCalcTwoArgRet<SDPatternOperator Opcode, RVInst Inst>
	: Pat<(Opcode (XLenVT GPR:$rs1), (XLenVT GPR:$rs2)), (Inst GPR:$rs1, GPR:$rs2)>;

def : PatZneLoadTwoArgI<riscv_lw_wv, LW_WV>;
def : PatZneLoadTwoArgI<riscv_ld_wv, LD_WV>;
def : PatZneLoadTwoArgI<riscv_lw_sv, LW_SV>;
def : PatZneLoadTwoArgI<riscv_ld_sv, LD_SV>;
def : PatZneLoadTwoArgI<riscv_ld_v, LD_V>;

def : PatZneSaveTwoArgS<riscv_sw_v, SW_V>;
def : PatZneSaveTwoArgS<riscv_sd_v, SD_V>;

def : PatZneLoadSPMR<riscv_la_wv, LA_WV>;
def : PatZneLoadSPMR<riscv_la_sv, LA_SV>;

def : PatZneCalcTwoArgR<riscv_movw_v, MOVW_V>;
def : PatZneCalcTwoArgR<riscv_movd_v, MOVD_V>;

def : PatZneDebugOneArgR<riscv_movd_g, MOVD_G>;

def : PatZneCalcTwoArgR<riscv_movw_wv, MOVW_WV>;
def : PatZneCalcTwoArgR<riscv_movd_wv, MOVD_WV>;
def : PatZneCalcTwoArgR<riscv_movw_sv, MOVW_SV>;
def : PatZneCalcTwoArgR<riscv_movd_sv, MOVD_SV>;

def : PatZneCalcTwoArgR<riscv_movw_so, MOVW_SO>;
def : PatZneCalcNoArgR<riscv_mova_so, MOVA_SO>;

def : PatZneCalcTwoArgR<riscv_acch, ACCH>;
def : PatZneCalcTwoArgR<riscv_acca, ACCA>;
def : PatZneCalcOneArgR<riscv_accm, ACCM>;
def : PatZneCalcTwoArgR<riscv_doth, DOTH>;
def : PatZneCalcTwoArgR<riscv_dota, DOTA>;

def : PatZneCalcTwoArgR<riscv_upds, UPDS>;
def : PatZneCalcTwoArgR<riscv_updg, UPDG>;
def : PatZneCalcNoArgR<riscv_upda, UPDA>;

def : PatZneCalcTwoArgRet<riscv_mac_ns, MAC_NS>;

def : PatZneCalcOneArgR<riscv_clrs_ns, CLRS_NS>;
def : PatZneCalcOneArgR<riscv_clrg_ns, CLRG_NS>;
def : PatZneCalcNoArgR<riscv_clra_ns, CLRA_NS>;
def : PatZneCalcNoArgR<riscv_clra_v, CLRA_V>;

def : PatZneCalcNoArgR<riscv_sync, SYNC>;
def : PatZneCalcNoArgR<int_riscv_calc_sync, SYNC>;

def : PatZneCalcNoArgR<int_riscv_calc_mov_1024, MOVA_SO>;
def : PatZneCalcNoArgR<int_riscv_calc_lif_1024, UPDA>;
def : PatZneCalcNoArgR<int_riscv_clear_nsr_1024, CLRA_NS>;
def : PatZneCalcNoArgR<int_riscv_clear_all_1024, CLRA_V>;

// def : Pattern<(int_riscv_calc_mov_1024), [(SYNC), (MOVA_SO)]>;
// def : Pattern<(int_riscv_calc_lif_1024), [(SYNC), (UPDA)]>;
// def : Pattern<(int_riscv_clear_nsr_1024), [(SYNC), (CLRA_NS)]>;
// def : Pattern<(int_riscv_clear_all_1024), [(SYNC), (CLRA_V)]>;
// Cannot handle instructions producing instructions with temporaries yet!
