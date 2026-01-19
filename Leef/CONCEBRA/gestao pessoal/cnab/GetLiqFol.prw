#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO6     บAutor  ณMicrosiga           บ Data ณ  08/27/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function GetLiqFol(cMatricula,lSoma)
DEFAULT lSoma := .f.
nRet := 0         

/*---- LIQUIDO DE FOLHA ---- Diego Bueno - 28/12/2015 - adicionado checagem do parametro */  
if mv_par02 == 1     
	/*----- LIQUIDO MENSAL --------*/
	cStmt :=  "SELECT RC_VALOR FROM " + RetSQLName("SRC")
	cStmt +=  " WHERE RC_MAT = '"+ cMatricula + "' AND RC_PD = '799' AND D_E_L_E_T_ = ' ' "
	
	cStmt :=  ChangeQuery(cStmt)
	
	if Select("TRBLIQ799") <>  0
		TRBLIQ799->( DBCloseArea())
	endif
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cStmt), "TRBLIQ799", .F., .T.)
	TCSetField("TRBLIQ799", "RC_VALOR", "N",12,2)
	
	nRet +=  TRBLIQ799->RC_VALOR  
	TRBLIQ799->( DBCloseArea())
endif		
		
/*---- LIQUIDO DE FERIAS ----*/  
if mv_par05 == 1                 
	if Select("LIQFER") <>  0
		LIQFER->( DBCloseArea())
	endif

	BEGINSQL ALIAS "LIQFER"
	
	SELECT RR_VALOR FROM %table:SRR% SRR
	WHERE RR_MAT = %Exp:cMatricula% 
	AND RR_FILIAL >= %Exp:MV_PAR08% 
	AND RR_FILIAL <= %Exp:MV_PAR09%
	AND RR_PD = '495'
	AND SRR.%notdel% 
	AND RR_TIPO3 = 'F' 
	AND RR_DATA >= %Exp:dtos(mv_par24)% AND RR_DATA <= %Exp:MV_PAR25%               

	ENDSQL          

	nRet +=  LIQFER->RR_VALOR  

endif

/*---- LIQUIDO DE RESCISAO ----*/  
if mv_par28 == 1

	if Select("LIQRES") <>  0
		LIQRES->( DBCloseArea())
	endif

	BEGINSQL ALIAS "LIQRES"
	
	SELECT RR_VALOR FROM %table:SRR% SRR
	WHERE RR_MAT = %Exp:cMatricula% 
	AND RR_FILIAL >= %Exp:MV_PAR08% 
	AND RR_FILIAL <= %Exp:MV_PAR09%
	AND SRR.%notdel% 
	AND RR_TIPO3 = 'R' 
	AND RR_PD = '496'
	AND SRR.%notdel%
	AND RR_DATA >= %Exp:dtos(mv_par24)% AND RR_DATA <= %Exp:MV_PAR25%               

	ENDSQL          

	nRet +=  LIQRES->RR_VALOR  
endif


/*---- LIQUIDO DE 131 ----*/  
if mv_par03 == 1
	if Select("LIQ131") <>  0
		LIQ131->( DBCloseArea())
	endif

	BEGINSQL ALIAS "LIQ131"
	
	SELECT RC_VALOR FROM %table:SRC% SRC
	WHERE RC_MAT = %Exp:cMatricula% 
	AND RC_FILIAL >= %Exp:MV_PAR08% 
	AND RC_FILIAL <= %Exp:MV_PAR09%
	AND SRC.%notdel% 
	AND RC_PD IN ('201','199') 
	AND SRC.%notdel%
	AND RC_DATA >= %Exp:dtos(mv_par24)% AND RC_DATA <= %Exp:MV_PAR25%               

	ENDSQL          

	nRet +=  LIQ131->RC_VALOR  
endif


/*---- LIQUIDO DA 132 ----*/  
if mv_par04 == 1

	if Select("LIQ132") <>  0
		LIQ132->( DBCloseArea())
	endif

	BEGINSQL ALIAS "LIQ132"
	
	SELECT RI_VALOR FROM %table:SRI% SRI
	WHERE RI_MAT = %Exp:cMatricula% 
	AND RI_FILIAL >= %Exp:MV_PAR08% 
	AND RI_FILIAL <= %Exp:MV_PAR09%
	AND SRI.%notdel% 
	AND RI_PD = '796' 
	AND SRI.%notdel%
	AND RI_DATA >= %Exp:dtos(mv_par24)% AND RI_DATA <= %Exp:MV_PAR25%               

	ENDSQL          

	nRet +=  LIQ132->RI_VALOR  
endif

if lSoma
	__TOT799 += nRet
endif	

Return nRet

