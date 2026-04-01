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
-- Generated on "03/11/2026 11:26:08"
                                                             
-- Vhdl Test Bench(with test vectors) for design  :          REGFILE
-- 
-- Simulation tool : 3rd Party
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY REGFILE_vhd_vec_tst IS
END REGFILE_vhd_vec_tst;
ARCHITECTURE REGFILE_arch OF REGFILE_vhd_vec_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL A1 : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL A2 : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL A3 : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL A4 : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL CLK : STD_LOGIC;
SIGNAL RD1 : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL RD2 : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL RD3 : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL REGWR : STD_LOGIC;
SIGNAL RST : STD_LOGIC;
SIGNAL WD4 : STD_LOGIC_VECTOR(31 DOWNTO 0);
COMPONENT REGFILE
	PORT (
	A1 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	A2 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	A3 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	A4 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	CLK : IN STD_LOGIC;
	RD1 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
	RD2 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
	RD3 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
	REGWR : IN STD_LOGIC;
	RST : IN STD_LOGIC;
	WD4 : IN STD_LOGIC_VECTOR(31 DOWNTO 0)
	);
END COMPONENT;
BEGIN
	i1 : REGFILE
	PORT MAP (
-- list connections between master ports and signals
	A1 => A1,
	A2 => A2,
	A3 => A3,
	A4 => A4,
	CLK => CLK,
	RD1 => RD1,
	RD2 => RD2,
	RD3 => RD3,
	REGWR => REGWR,
	RST => RST,
	WD4 => WD4
	);
-- A1[3]
t_prcs_A1_3: PROCESS
BEGIN
	A1(3) <= '0';
WAIT;
END PROCESS t_prcs_A1_3;
-- A1[2]
t_prcs_A1_2: PROCESS
BEGIN
	A1(2) <= '0';
WAIT;
END PROCESS t_prcs_A1_2;
-- A1[1]
t_prcs_A1_1: PROCESS
BEGIN
	A1(1) <= '0';
WAIT;
END PROCESS t_prcs_A1_1;
-- A1[0]
t_prcs_A1_0: PROCESS
BEGIN
	A1(0) <= '0';
WAIT;
END PROCESS t_prcs_A1_0;
-- A2[3]
t_prcs_A2_3: PROCESS
BEGIN
	A2(3) <= '0';
WAIT;
END PROCESS t_prcs_A2_3;
-- A2[2]
t_prcs_A2_2: PROCESS
BEGIN
	A2(2) <= '0';
WAIT;
END PROCESS t_prcs_A2_2;
-- A2[1]
t_prcs_A2_1: PROCESS
BEGIN
	A2(1) <= '0';
WAIT;
END PROCESS t_prcs_A2_1;
-- A2[0]
t_prcs_A2_0: PROCESS
BEGIN
	A2(0) <= '0';
WAIT;
END PROCESS t_prcs_A2_0;
-- A3[3]
t_prcs_A3_3: PROCESS
BEGIN
	A3(3) <= '0';
WAIT;
END PROCESS t_prcs_A3_3;
-- A3[2]
t_prcs_A3_2: PROCESS
BEGIN
	A3(2) <= '0';
WAIT;
END PROCESS t_prcs_A3_2;
-- A3[1]
t_prcs_A3_1: PROCESS
BEGIN
	A3(1) <= '0';
WAIT;
END PROCESS t_prcs_A3_1;
-- A3[0]
t_prcs_A3_0: PROCESS
BEGIN
	A3(0) <= '0';
WAIT;
END PROCESS t_prcs_A3_0;
-- A4[3]
t_prcs_A4_3: PROCESS
BEGIN
	A4(3) <= '0';
WAIT;
END PROCESS t_prcs_A4_3;
-- A4[2]
t_prcs_A4_2: PROCESS
BEGIN
	A4(2) <= '0';
WAIT;
END PROCESS t_prcs_A4_2;
-- A4[1]
t_prcs_A4_1: PROCESS
BEGIN
	A4(1) <= '0';
WAIT;
END PROCESS t_prcs_A4_1;
-- A4[0]
t_prcs_A4_0: PROCESS
BEGIN
	A4(0) <= '0';
WAIT;
END PROCESS t_prcs_A4_0;

-- CLK
t_prcs_CLK: PROCESS
BEGIN
LOOP
	CLK <= '0';
	WAIT FOR 20000 ps;
	CLK <= '1';
	WAIT FOR 20000 ps;
	IF (NOW >= 1000000 ps) THEN WAIT; END IF;
END LOOP;
END PROCESS t_prcs_CLK;

-- RST
t_prcs_RST: PROCESS
BEGIN
	RST <= '0';
WAIT;
END PROCESS t_prcs_RST;
-- WD4[31]
t_prcs_WD4_31: PROCESS
BEGIN
	WD4(31) <= '0';
WAIT;
END PROCESS t_prcs_WD4_31;
-- WD4[30]
t_prcs_WD4_30: PROCESS
BEGIN
	WD4(30) <= '0';
WAIT;
END PROCESS t_prcs_WD4_30;
-- WD4[29]
t_prcs_WD4_29: PROCESS
BEGIN
	WD4(29) <= '0';
WAIT;
END PROCESS t_prcs_WD4_29;
-- WD4[28]
t_prcs_WD4_28: PROCESS
BEGIN
	WD4(28) <= '0';
WAIT;
END PROCESS t_prcs_WD4_28;
-- WD4[27]
t_prcs_WD4_27: PROCESS
BEGIN
	WD4(27) <= '0';
WAIT;
END PROCESS t_prcs_WD4_27;
-- WD4[26]
t_prcs_WD4_26: PROCESS
BEGIN
	WD4(26) <= '0';
WAIT;
END PROCESS t_prcs_WD4_26;
-- WD4[25]
t_prcs_WD4_25: PROCESS
BEGIN
	WD4(25) <= '0';
WAIT;
END PROCESS t_prcs_WD4_25;
-- WD4[24]
t_prcs_WD4_24: PROCESS
BEGIN
	WD4(24) <= '0';
WAIT;
END PROCESS t_prcs_WD4_24;
-- WD4[23]
t_prcs_WD4_23: PROCESS
BEGIN
	WD4(23) <= '0';
WAIT;
END PROCESS t_prcs_WD4_23;
-- WD4[22]
t_prcs_WD4_22: PROCESS
BEGIN
	WD4(22) <= '0';
WAIT;
END PROCESS t_prcs_WD4_22;
-- WD4[21]
t_prcs_WD4_21: PROCESS
BEGIN
	WD4(21) <= '0';
WAIT;
END PROCESS t_prcs_WD4_21;
-- WD4[20]
t_prcs_WD4_20: PROCESS
BEGIN
	WD4(20) <= '0';
WAIT;
END PROCESS t_prcs_WD4_20;
-- WD4[19]
t_prcs_WD4_19: PROCESS
BEGIN
	WD4(19) <= '0';
WAIT;
END PROCESS t_prcs_WD4_19;
-- WD4[18]
t_prcs_WD4_18: PROCESS
BEGIN
	WD4(18) <= '0';
WAIT;
END PROCESS t_prcs_WD4_18;
-- WD4[17]
t_prcs_WD4_17: PROCESS
BEGIN
	WD4(17) <= '0';
WAIT;
END PROCESS t_prcs_WD4_17;
-- WD4[16]
t_prcs_WD4_16: PROCESS
BEGIN
	WD4(16) <= '0';
WAIT;
END PROCESS t_prcs_WD4_16;
-- WD4[15]
t_prcs_WD4_15: PROCESS
BEGIN
	WD4(15) <= '0';
WAIT;
END PROCESS t_prcs_WD4_15;
-- WD4[14]
t_prcs_WD4_14: PROCESS
BEGIN
	WD4(14) <= '0';
WAIT;
END PROCESS t_prcs_WD4_14;
-- WD4[13]
t_prcs_WD4_13: PROCESS
BEGIN
	WD4(13) <= '0';
WAIT;
END PROCESS t_prcs_WD4_13;
-- WD4[12]
t_prcs_WD4_12: PROCESS
BEGIN
	WD4(12) <= '0';
WAIT;
END PROCESS t_prcs_WD4_12;
-- WD4[11]
t_prcs_WD4_11: PROCESS
BEGIN
	WD4(11) <= '0';
WAIT;
END PROCESS t_prcs_WD4_11;
-- WD4[10]
t_prcs_WD4_10: PROCESS
BEGIN
	WD4(10) <= '0';
WAIT;
END PROCESS t_prcs_WD4_10;
-- WD4[9]
t_prcs_WD4_9: PROCESS
BEGIN
	WD4(9) <= '0';
WAIT;
END PROCESS t_prcs_WD4_9;
-- WD4[8]
t_prcs_WD4_8: PROCESS
BEGIN
	WD4(8) <= '0';
WAIT;
END PROCESS t_prcs_WD4_8;
-- WD4[7]
t_prcs_WD4_7: PROCESS
BEGIN
	WD4(7) <= '0';
WAIT;
END PROCESS t_prcs_WD4_7;
-- WD4[6]
t_prcs_WD4_6: PROCESS
BEGIN
	WD4(6) <= '0';
WAIT;
END PROCESS t_prcs_WD4_6;
-- WD4[5]
t_prcs_WD4_5: PROCESS
BEGIN
	WD4(5) <= '0';
WAIT;
END PROCESS t_prcs_WD4_5;
-- WD4[4]
t_prcs_WD4_4: PROCESS
BEGIN
	WD4(4) <= '0';
WAIT;
END PROCESS t_prcs_WD4_4;
-- WD4[3]
t_prcs_WD4_3: PROCESS
BEGIN
	WD4(3) <= '0';
WAIT;
END PROCESS t_prcs_WD4_3;
-- WD4[2]
t_prcs_WD4_2: PROCESS
BEGIN
	WD4(2) <= '0';
WAIT;
END PROCESS t_prcs_WD4_2;
-- WD4[1]
t_prcs_WD4_1: PROCESS
BEGIN
	WD4(1) <= '0';
WAIT;
END PROCESS t_prcs_WD4_1;
-- WD4[0]
t_prcs_WD4_0: PROCESS
BEGIN
	WD4(0) <= '0';
WAIT;
END PROCESS t_prcs_WD4_0;
END REGFILE_arch;
