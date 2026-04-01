-- Copyright (C) 2018  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details.

-- *****************************************************************************
-- This file contains a Vhdl test bench with test vectors .The test vectors     
-- are exported from a vector file in the Quartus Waveform Editor and apply to  
-- the top level entity of the current Quartus project .The user can use this   
-- testbench to simulate his design using a third-party simulation tool .       
-- *****************************************************************************
-- Generated on "03/16/2026 15:29:31"
                                                             
-- Vhdl Test Bench(with test vectors) for design  :          ROTATOR
-- 
-- Simulation tool : 3rd Party
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY ROTATOR_vhd_vec_tst IS
END ROTATOR_vhd_vec_tst;
ARCHITECTURE ROTATOR_arch OF ROTATOR_vhd_vec_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL B : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL NUM : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL ROT : STD_LOGIC_VECTOR(3 DOWNTO 0);
COMPONENT ROTATOR
	PORT (
	B : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
	NUM : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
	ROT : IN STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
END COMPONENT;
BEGIN
	i1 : ROTATOR
	PORT MAP (
-- list connections between master ports and signals
	B => B,
	NUM => NUM,
	ROT => ROT
	);
-- NUM[31]
t_prcs_NUM_31: PROCESS
BEGIN
	NUM(31) <= '0';
WAIT;
END PROCESS t_prcs_NUM_31;
-- NUM[30]
t_prcs_NUM_30: PROCESS
BEGIN
	NUM(30) <= '0';
WAIT;
END PROCESS t_prcs_NUM_30;
-- NUM[29]
t_prcs_NUM_29: PROCESS
BEGIN
	NUM(29) <= '0';
WAIT;
END PROCESS t_prcs_NUM_29;
-- NUM[28]
t_prcs_NUM_28: PROCESS
BEGIN
	NUM(28) <= '0';
WAIT;
END PROCESS t_prcs_NUM_28;
-- NUM[27]
t_prcs_NUM_27: PROCESS
BEGIN
	NUM(27) <= '0';
WAIT;
END PROCESS t_prcs_NUM_27;
-- NUM[26]
t_prcs_NUM_26: PROCESS
BEGIN
	NUM(26) <= '0';
WAIT;
END PROCESS t_prcs_NUM_26;
-- NUM[25]
t_prcs_NUM_25: PROCESS
BEGIN
	NUM(25) <= '0';
WAIT;
END PROCESS t_prcs_NUM_25;
-- NUM[24]
t_prcs_NUM_24: PROCESS
BEGIN
	NUM(24) <= '0';
WAIT;
END PROCESS t_prcs_NUM_24;
-- NUM[23]
t_prcs_NUM_23: PROCESS
BEGIN
	NUM(23) <= '0';
WAIT;
END PROCESS t_prcs_NUM_23;
-- NUM[22]
t_prcs_NUM_22: PROCESS
BEGIN
	NUM(22) <= '0';
WAIT;
END PROCESS t_prcs_NUM_22;
-- NUM[21]
t_prcs_NUM_21: PROCESS
BEGIN
	NUM(21) <= '0';
WAIT;
END PROCESS t_prcs_NUM_21;
-- NUM[20]
t_prcs_NUM_20: PROCESS
BEGIN
	NUM(20) <= '0';
WAIT;
END PROCESS t_prcs_NUM_20;
-- NUM[19]
t_prcs_NUM_19: PROCESS
BEGIN
	NUM(19) <= '0';
WAIT;
END PROCESS t_prcs_NUM_19;
-- NUM[18]
t_prcs_NUM_18: PROCESS
BEGIN
	NUM(18) <= '0';
WAIT;
END PROCESS t_prcs_NUM_18;
-- NUM[17]
t_prcs_NUM_17: PROCESS
BEGIN
	NUM(17) <= '0';
WAIT;
END PROCESS t_prcs_NUM_17;
-- NUM[16]
t_prcs_NUM_16: PROCESS
BEGIN
	NUM(16) <= '0';
WAIT;
END PROCESS t_prcs_NUM_16;
-- NUM[15]
t_prcs_NUM_15: PROCESS
BEGIN
	NUM(15) <= '0';
WAIT;
END PROCESS t_prcs_NUM_15;
-- NUM[14]
t_prcs_NUM_14: PROCESS
BEGIN
	NUM(14) <= '0';
WAIT;
END PROCESS t_prcs_NUM_14;
-- NUM[13]
t_prcs_NUM_13: PROCESS
BEGIN
	NUM(13) <= '0';
WAIT;
END PROCESS t_prcs_NUM_13;
-- NUM[12]
t_prcs_NUM_12: PROCESS
BEGIN
	NUM(12) <= '0';
WAIT;
END PROCESS t_prcs_NUM_12;
-- NUM[11]
t_prcs_NUM_11: PROCESS
BEGIN
	NUM(11) <= '0';
WAIT;
END PROCESS t_prcs_NUM_11;
-- NUM[10]
t_prcs_NUM_10: PROCESS
BEGIN
	NUM(10) <= '0';
WAIT;
END PROCESS t_prcs_NUM_10;
-- NUM[9]
t_prcs_NUM_9: PROCESS
BEGIN
	NUM(9) <= '0';
WAIT;
END PROCESS t_prcs_NUM_9;
-- NUM[8]
t_prcs_NUM_8: PROCESS
BEGIN
	NUM(8) <= '0';
WAIT;
END PROCESS t_prcs_NUM_8;
-- NUM[7]
t_prcs_NUM_7: PROCESS
BEGIN
	NUM(7) <= '1';
WAIT;
END PROCESS t_prcs_NUM_7;
-- NUM[6]
t_prcs_NUM_6: PROCESS
BEGIN
	NUM(6) <= '1';
WAIT;
END PROCESS t_prcs_NUM_6;
-- NUM[5]
t_prcs_NUM_5: PROCESS
BEGIN
	NUM(5) <= '1';
WAIT;
END PROCESS t_prcs_NUM_5;
-- NUM[4]
t_prcs_NUM_4: PROCESS
BEGIN
	NUM(4) <= '1';
WAIT;
END PROCESS t_prcs_NUM_4;
-- NUM[3]
t_prcs_NUM_3: PROCESS
BEGIN
	NUM(3) <= '1';
WAIT;
END PROCESS t_prcs_NUM_3;
-- NUM[2]
t_prcs_NUM_2: PROCESS
BEGIN
	NUM(2) <= '1';
WAIT;
END PROCESS t_prcs_NUM_2;
-- NUM[1]
t_prcs_NUM_1: PROCESS
BEGIN
	NUM(1) <= '1';
WAIT;
END PROCESS t_prcs_NUM_1;
-- NUM[0]
t_prcs_NUM_0: PROCESS
BEGIN
	NUM(0) <= '1';
WAIT;
END PROCESS t_prcs_NUM_0;
-- ROT[3]
t_prcs_ROT_3: PROCESS
BEGIN
	ROT(3) <= '0';
WAIT;
END PROCESS t_prcs_ROT_3;
-- ROT[2]
t_prcs_ROT_2: PROCESS
BEGIN
	ROT(2) <= '1';
WAIT;
END PROCESS t_prcs_ROT_2;
-- ROT[1]
t_prcs_ROT_1: PROCESS
BEGIN
	ROT(1) <= '0';
WAIT;
END PROCESS t_prcs_ROT_1;
-- ROT[0]
t_prcs_ROT_0: PROCESS
BEGIN
	ROT(0) <= '0';
WAIT;
END PROCESS t_prcs_ROT_0;
END ROTATOR_arch;
