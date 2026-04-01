-- ***************************************************************************
-- Project:		CPE1510 Single-cycle Processor		
-- Filename:	control.vhd
-- Author:		Korvan Nameni
-- Date:			3/16/2026
-- Provides:	
-- - A control circuit for the ARMv4 ISA single-cycle processor.
-- - Use when-else to create equations for each signal.
-- ***************************************************************************
-- The following instructions must be implemented in all appropriate modes:
-- - Arithmetic: add, adds, cmp, cmn, rsb, rsbs, sub, subs 
-- - Bitwise logic: and, ands, asl, asls, asr, asrs, bic, bics, 
--		    eor, eors, lsl, lsls, lsr, lsrs, orr, ors
-- - Moves: mov, movs, mvn, mvns
-- - Load-store: ldr, str (offset indexing, + or - offset)  
-- - Conditional branch: beq, bne
-- - Unconditional branch:bal, bl 
-- ***************************************************************************
-- The following instructions are optional but make a more complete uproc 
-- - Conditional branch: 		bge: pc <- braddr if 	not (N xor V) 
-- - Conditional branch: 		blt: pc <- braddr if 	N xor V 
-- - Conditional branch: 		bgt: pc <- braddr if 	not Z and not (N xor V)
-- - Conditional branch: 		ble: pc <- braddr if 	Z or (N xor V) 
-- ***************************************************************************

-- use library packages 
-- std_logic_1164: 9-valued logic signal voltages 
library ieee;
use ieee.std_logic_1164.all;

-- functional block symbol
-- inputs
--    IBUS:	 	the 32-bit machine code instruction 
--    C,V,N,Z:	the condition code flag signals from the CPSR
-- outputs 
--    PCSEL:   0 = ground				1 = WD4 (for mov PC, LR) 
--					2 = BRADDR				3 = PC+4
--    A3SEL:   0 = Rs					1 = Rd 
--    ROTSEL:  0 = ROTATE field		1 = constant 0
--    SHAMTSEL:0 = SHAMT field		1 = R[RS] - lower five bits
--    SRC2SEL: 0 = SHIFTED RM	    	1 = immediate
--    REGWR:   0 = Regfile Write    1 = Regfile does not write 
--    ALUSEL:  0 = AND              1 = EOR
--             2 = SUB              3 = RSB
--             4 = ADD              C = ORR
--             D = MOV/SHIFTS       E = BIC
--	       F = MVN
--    CSPRWR:  0 = sample CVNZ      1 = sample CNZ		
--	       2 = sample NZ	    3 = hold, do not sample
--    MEMWR:   0 = Mem Write (STR)  1 = not an STR
--    MEMRD:   0 = Mem Read (LDR)   1 = not an LDR
--    WD4SEL:  0 = Data Mem Value   1 = ALU Value		
--	       2 = PC+4 (BL)	    3 = ground
--    A4SEL:   0 = rd		    1 = constant 14: LR

entity CONTROL is 
port(IBUS:     in  std_logic_vector(31 downto 0);
     C,V,N,Z:  in  std_logic;
     PCSEL:    out std_logic_vector(1 downto 0); 
     A3SEL:    out std_logic; 
     ROTSEL:   out std_logic; 
     SHAMTSEL: out std_logic;
     SRC2SEL:  out std_logic;
     REGWR:    out std_logic;
     ALUSEL:   out std_logic_vector(3 downto 0);
     CPSRWR:   out std_logic_vector(1 downto 0); 
     MEMWR:    out std_logic;
     MEMRD:    out std_logic;
     WD4SEL:   out std_logic_vector(1 downto 0);
     A4SEL:		out std_logic);
end entity CONTROL;

-- circuit description 
architecture DATAFLOW of CONTROL is 
   -- declare signals for the IBUS bit fields 
   -- data processing: fields used for implementing arithmetic  
   signal COND : std_logic_vector(3 downto 0);
   signal OPCODE: std_logic_vector(1 downto 0);
   signal I: std_logic;
   signal CMD: std_logic_vector(3 downto 0);
   signal S: std_logic;
   -- load-store: fields used to implement load-store
   signal IBAR: std_logic;
   signal PUBWL: std_logic_vector(4 downto 0);
   signal L: std_logic;
   -- branch: fields used to help implement branches and MOV PC,LR
   signal BL: std_logic:= '0'; -- the branch L bit is a different bit than memory L
   signal RD: std_logic_vector(3 downto 0);
	signal RM: std_logic_vector(3 downto 0); 
	signal BIT4: std_logic;
	
	
begin
   -- assign IBUS bits to internal signals 
   COND <= IBUS(31 downto 28);
   OPCODE <= IBUS(27 downto 26);
   I <= IBUS(25);
   CMD <= IBUS(24 downto 21);
   S <= IBUS(20);
   IBAR <= IBUS(5);
   PUBWL <= IBUS(24 downto 20);
   L <= IBUS(24) ; -- memory instruction L bit
   BL <= IBUS(24) ; -- branch instruction L bit
   RD <= IBUS(15 downto 12); -- destination register
	RM <= IBUS(3 downto 0); 
	BIT4 <= IBUS(4); -- convenience for writing equations
	
   -- write output equations using when-else syntax 
   -- include rows from data processing, load-store, and branch truth tables
   PCSEL <= B"10" when COND=X"1" and OPCODE=B"10" and BL='0' and Z='0' else -- bne taking branch
            B"10" when COND=X"0" and OPCODE=B"10" and BL='0' and Z='1' else -- beq taking branch
	    B"10" when COND=X"E" and OPCODE=B"10" and BL = '0' else -- branch always 
            B"10" when COND=X"E" and OPCODE=B"10" and BL='1' else -- branch link 
	    B"01" when COND=X"E" and OPCODE=B"00" and CMD=X"D" and RD="1111" and 
                  RM="1110" else -- mov pc,lr
	    B"11"; -- PC+4 for all other instructions 

   A3SEL <= '1' when COND=X"E" and OPCODE="01" and PUBWL="11000" else -- str
				'1' when COND=X"E" and OPCODE="01" and PUBWL="10000" else -- str
            '0'; -- all other instructions
   
	ROTSEL <= '0' when COND=X"E" and OPCODE=B"00" and I='1' else --immediate dp ?!?
				'1' when COND=X"E" and OPCODE=B"01" and I='0' else -- immediate load store
--				'1' when OPCODE=B"10" else --branch
				'1'; --dont cares
	
	SHAMTSEL <= '0' when COND=X"E" and OPCODE=B"00" and I='0' and BIT4='0' else --dp reg
					'1' when COND=X"E" and OPCODE=B"00" and I='0' and BIT4='1' else --dp rsr
					'0' when COND=X"E" and OPCODE=B"01" and I='1' and BIT4='0'; --load store reg
	
	SRC2SEL <= '1' when COND=X"E" and OPCODE=B"00" and I='1' else-- dp immediate (rotate)
					'1' when COND=X"E" and OPCODE=B"01" and I='0' else --ldr immediate
					'0' when COND=X"E" and OPCODE=B"01" and I='1' else --load store register
					'0' when COND=X"E" and OPCODE=B"00" and I='0' else-- dp r/sr
					'0';
	
	REGWR <= '1' when COND=X"E" and OPCODE=B"00" and CMD=B"1010" else --cmp
				'1' when COND=X"E" and OPCODE=B"00" and CMD=B"1011" else --cmn
				'1' when COND=X"E" and OPCODE=B"01" and PUBWL="11000" else --str
				'1' when COND=X"E" and OPCODE=B"01" and PUBWL="10000" else --str
				'1' when OPCODE=B"10" else --branch
				'0' when COND=X"E" and OPCODE=B"00" else --rest of dp
				'0' when COND=X"E" and OPCODE=B"01" and PUBWL="10001" else --ldr
				'0' when COND=X"E" and OPCODE=B"01" and PUBWL="11001"; --ldr
	
	
	ALUSEL <="0010" when COND=X"E" and OPCODE=B"00" and CMD="1010" else --cmp
				CMD when COND=X"E" and OPCODE=B"00" else --data processing
				"0100" when COND=X"E" and OPCODE=B"01" and PUBWL="11001" else --pubwl condition
				"0100" when COND=X"E" and OPCODE=B"01" and PUBWL="11000" else --pubwl condition
				"0010" when COND=X"E" and OPCODE=B"01" and PUBWL="10000" else --pubwl condition
				"0010" when COND=X"E" and OPCODE=B"01" and PUBWL="10001" else --pubwl condition
				"0110";
	
	CPSRWR <= "11" when COND=X"E" and OPCODE=B"00" and S='0' else --s bit off
				"00" when COND=X"E" and OPCODE=B"00" and CMD="0100" and S='1' else --adds
				"00" when COND=X"E" and OPCODE=B"00" and CMD="1011" and S='1' else --cmn
				"00" when COND=X"E" and OPCODE=B"00" and CMD="1010" and S='1' else --cmp
				"00" when COND=X"E" and OPCODE=B"00" and CMD="0011" and S='1' else --rsbs
				"00" when COND=X"E" and OPCODE=B"00" and CMD="0010" and S='1' else --subs
				
				"01" when COND=X"E" and OPCODE=B"00" and CMD="0000" and S='1' else --ands
				"01" when COND=X"E" and OPCODE=B"00" and CMD="1101" and S='1' else --asrs lsls movs lsrs
				"01" when COND=X"E" and OPCODE=B"00" and CMD="1110" and S='1' else --bics
				"01" when COND=X"E" and OPCODE=B"00" and CMD="0001" and S='1' else --eors
				"01" when COND=X"E" and OPCODE=B"00" and CMD="1111" and S='1' else --mvns
				"01" when COND=X"E" and OPCODE=B"00" and CMD="1100" and S='1' else --orrs
				"11"; --dont cares/everything else
	
	MEMWR <= '1' when COND=X"E" and OPCODE=B"01" and PUBWL="11001" else --pubwl condition ldr 
				'1' when COND=X"E" and OPCODE=B"01" and PUBWL="10001" else --pubwl condition  ldr
				'1' when OPCODE=B"10" else --branch
				'0' when COND=X"E" and OPCODE=B"01" and PUBWL="11000" else --pubwl condition str 
				'0' when COND=X"E" and OPCODE=B"01" and PUBWL="11000" else --pubwl condition str
				'1' when COND=X"E" and OPCODE=B"00"; --dp
				
				
	
	MEMRD <= '1' when COND=X"E" and OPCODE=B"01" and PUBWL="11000" else --pubwl condition str
				'1' when COND=X"E" and OPCODE=B"01" and PUBWL="10000" else --pubwl condition  str
				'1' when OPCODE=B"10" else --branch
				'0' when COND=X"E" and OPCODE=B"01" and PUBWL="11001" else --pubwl condition ldr 
				'0' when COND=X"E" and OPCODE=B"01" and PUBWL="10001" else --pubwl condition  ldr
				'1' when COND=X"E" and OPCODE=B"00"; --dp
	
	WD4SEL <="01" when COND=X"E" and OPCODE=B"00" else --data processing
				"01" when COND=X"E" and OPCODE=B"01" and PUBWL="11000" else --store
				"01" when COND=X"E" and OPCODE=B"01" and PUBWL="10000" else --store
				"00" when COND=X"E" and OPCODE=B"01" and PUBWL="11001" else -- load 
				"00" when COND=X"E" and OPCODE=B"01" and PUBWL="10001"; -- load 
	
	A4SEL <= '1' when COND=X"E" and OPCODE=B"10" and BL='1' else --branch link
				'0';
				 
end architecture DATAFLOW;