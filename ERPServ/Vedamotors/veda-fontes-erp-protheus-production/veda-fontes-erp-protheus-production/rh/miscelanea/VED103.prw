#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"
#INCLUDE "FiveWin.ch"
#INCLUDE "avprint.ch"
//#INCLUDE "Eiclo150.ch"
#INCLUDE "Colors.ch"

/*/
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Recibo de Pagamento Salário Gráfico                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³Autor     ³ Carlos Fernando Guedes        Data: 08/04/2010             ³±±
±±³Cliente   ³ VedaMotors                    Módulo: Gestão de Pessoal    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function VED103()
cPerg := "VED103"            
cPerg := PADR(cPerg,10)

ValidPerg()
if !Pergunte(cPerg,.T.)
	Return
endif

#define ARIAL_NEGR_10        oFont1
#define ARIAL_NEGR_12        oFont2
#define ARIAL_NORM_12        oFont3
#define ARIAL_NEGR_18        oFont4
#define ARIAL_NORM_10        oFont5                
#define ARIAL_NORM_06        oFont6                

AVPRINT oPrn NAME "REGFUNC"

DEFINE FONT oFont1  NAME "ARIAL"          SIZE 0,10  BOLD OF oPrn
DEFINE FONT oFont2  NAME "ARIAL"          SIZE 0,12  BOLD OF oPrn
DEFINE FONT oFont3  NAME "ARIAL"          SIZE 0,12       OF oPrn
DEFINE FONT oFont4  NAME "ARIAL"          SIZE 0,18  BOLD OF oPrn 
DEFINE FONT oFont5  NAME "ARIAL"          SIZE 0,10       OF oPrn
DEFINE FONT oFont6  NAME "ARIAL"          SIZE 0,06       OF oPrn

//oPrn:Preview()  		// Visualiza antes de imprimir   oPrint:Preview() 

Processa({||AthImprime()},"Selecionando ... ") 

AVENDPAGE

AVENDPRINT

oFont1:End()

Return

*-----------------------------*
Static Function AthImprime()
*-----------------------------*
Local nLin:= 50, nCol := 1, cQuery := ''
Local vTst:= .F.
Local X
AVNEWPAGE            
cMes := substr(dtos(mv_par01),05,02)
cAno := substr(dtos(mv_par01),01,04)
cAnoMes := cAno+cMes
cExtMes := MesExtenso(mv_par01)
IF cAnoMes = GETMV("MV_FOLMES")
	cTab := retSqlName("SRC")
else
	cTab := "RC"+cEmpAnt+SUBSTR(cAnoMes,03,02)+substr(cAnoMes,05,02)
endif
if mv_par02 = 4 .AND. CANO > SUBSTR(GETMV("MV_FOLMES"),01,04)
	cTab := "RI"+cEmpAnt+SUBSTR(cAnoMes,03,02)+"13"          
elseif mv_par02 = 4 .AND. CANO <= SUBSTR(GETMV("MV_FOLMES"),01,04)
	cTab := retSqlName("SRI")
endif                                              
Sitfol := MV_PAR09
sitfolC := ""
FOR X := 1 TO LEN(sitfol)
	sitfolc := sitfolc +"'"+ SUBSTR(sitfol,X,1)+"',"
NEXT X
sitfolC := SUBSTR(sitfolc,01,(LEN(ALLTRIM(sitfolc))-1))
categor := ALLTRIM(MV_PAR10)
ccatfun := ""
FOR X := 1 TO LEN(categor)
	ccatfun := ccatfun +"'"+ SUBSTR(categor,X,1)+"',"
NEXT X
ccatfun := SUBSTR(ccatfun,01,(LEN(ALLTRIM(ccatfun))-1))

                //  SELEÇÃO DOS FUNCIONÁRIOS
cQuery := ''
cQuery += " SELECT RA_FILIAL, RA_MAT, RA_NOME, RA_ADMISSA, RA_CODFUNC, RA_BCDEPSA, RA_CTDEPSA, RA_NASC, RA_SALARIO, RJ_DESC, RA_CC, CTT_DESC01, RA_CATFUNC, RA_HRSMES "
cQuery += "FROM "+retSqlName("SRA")+" RA, "+RetSqlName("CTT")+" CTT, "+RetSqlName("SRJ")+" RJ "
cQuery += "WHERE RA_FILIAL 	BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
cQuery += "AND RA_CC  		BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
cQuery += "AND RA_MAT 		BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
cQuery += "AND RA_SITFOLH 	IN ("+sitfolc+") "
cQuery += "AND RA_CATFUNC 	IN ("+ccatfun+") "
cQuery += "AND RA.D_E_L_E_T_ = '' "
cQuery += "AND CTT_FILIAL 	= '"+XFILIAL("CTT")+"' "
cQuery += "AND CTT_CUSTO 	= RA_CC "
cQuery += "AND CTT.D_E_L_E_T_ = '' "
cQuery += "AND RJ_FILIAL 	= '"+XFILIAL("SRJ")+"' "
cQuery += "AND RJ_FUNCAO	= RA_CODFUNC "
cQuery += "AND RJ.D_E_L_E_T_ = '' "
if mv_par14 == 1
	cQuery += "ORDER BY RA_FILIAL, RA_CC, RA_NOME "
elseif mv_par14 == 2
	cQuery += "ORDER BY RA_FILIAL, RA_CC, RA_MAT "
elseif mv_par14 == 3
	cQuery += "ORDER BY RA_FILIAL, RA_NOME "
elseif mv_par14 == 4
	cQuery += "ORDER BY RA_FILIAL, RA_MAT "
endif
cQuery := ChangeQuery(cQuery)
If Select("TRB") > 0
	dbSelectARea("TRB")
	dbCloseArea()
Endif
TCQUERY cQuery NEW ALIAS "TRB"  //&cAlias
							                 //   SELEÇÃO DOS VALORES DE PROVENTOS E DESCONTOS
if mv_par02 = 1  //adto
	cQuery := ''
	cQuery += " SELECT RC_FILIAL, RC_MAT, RC_PD, RC_HORAS, RC_VALOR, RV_TIPOCOD, RV_DESC, RC_DATA "
	cQuery += "FROM "+RetSqlName("SRV")+" SRV, "+cTab+" RC "
	cQuery += "WHERE RV_FILIAL = '"+XFILIAL("SRV")+"' "
	cQuery += "AND RV_TIPOCOD	IN ('1','2') "
	cQuery += "AND RV_CODFOL 	IN ('006','008','009','151','152', ' ') "
	cQuery += "AND SRV.D_E_L_E_T_ = '' "
	cQuery += "AND RC_FILIAL 	BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
	cQuery += "AND RC_MAT 		BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
	cQuery += "AND RC_PD  		= RV_COD "            
	cQuery += "AND RC_CC  		BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
	cQuery += "AND RC_SEMANA    = '"+MV_PAR15+"' "
	cQuery += "AND RC.D_E_L_E_T_ = '' "
	cQuery += "ORDER BY RC_FILIAL, RC_MAT, RV_TIPOCOD, RC_PD "
	cQuery := ChangeQuery(cQuery)
elseif mv_par02 = 2 // folha
	cQuery := ''
	cQuery += " SELECT RC_FILIAL, RC_MAT, RC_PD, RC_HORAS, RC_VALOR, RV_TIPOCOD, RV_DESC, RC_DATA  "
	cQuery += "FROM "+RetSqlName("SRV")+" SRV, "+cTab+" RC "
	cQuery += "WHERE RV_FILIAL = '"+XFILIAL("SRV")+"' "
	cQuery += "AND RV_TIPOCOD	IN ('1','2') "
	cQuery += "AND RV_COD  		> '' "
	cQuery += "AND SRV.D_E_L_E_T_ = '' "
	cQuery += "AND RC_FILIAL 	BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
	cQuery += "AND RC_MAT 		BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
	cQuery += "AND RC_PD  		= RV_COD "            
	cQuery += "AND RC_CC  		BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
	cQuery += "AND RC_SEMANA    = '"+MV_PAR15+"' "
	cQuery += "AND RC.D_E_L_E_T_ = '' "
	cQuery += "ORDER BY RC_FILIAL, RC_MAT, RV_TIPOCOD, RC_PD "
	cQuery := ChangeQuery(cQuery)

elseif mv_par02 = 3 // 1a.parcela 13
	cQuery := ''
	cQuery += " SELECT RC_FILIAL, RC_MAT, RC_PD, RC_HORAS, RC_VALOR, RV_TIPOCOD, RV_DESC , RC_DATA "
	cQuery += "FROM "+RetSqlName("SRV")+" SRV, "+cTab+" RC "
	cQuery += "WHERE RV_FILIAL = '"+XFILIAL("SRV")+"' "
	cQuery += "AND RV_CODFOL   = '0022' "
	cQuery += "AND SRV.D_E_L_E_T_ = '' "
	cQuery += "AND RC_FILIAL 	BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
	cQuery += "AND RC_MAT 		BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
	cQuery += "AND RC_PD  		= RV_COD "            
	cQuery += "AND RC_CC  		BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
	cQuery += "AND RC.D_E_L_E_T_ = '' "
	cQuery += "ORDER BY RC_FILIAL, RC_MAT, RV_TIPOCOD, RC_PD "
	cQuery := ChangeQuery(cQuery)

elseif mv_par02 = 4 // 2a.parcela 13
	cQuery := ''
	cQuery += " SELECT RI_FILIAL, RI_MAT, RI_PD, RI_HORAS, RI_VALOR, RV_TIPOCOD, RV_DESC , RI_DATA "
	cQuery += "FROM "+RetSqlName("SRV")+" SRV, "+cTab+" RI "
	cQuery += "WHERE RV_FILIAL = '"+XFILIAL("SRV")+"' "
	cQuery += "AND RV_TIPOCOD	IN ('1','2') "
	cQuery += "AND RV_COD  		> '' "
	cQuery += "AND SRV.D_E_L_E_T_ = '' "
	cQuery += "AND RI_FILIAL 	BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
	cQuery += "AND RI_MAT 		BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
	cQuery += "AND RI_PD  		= RV_COD "            
	cQuery += "AND RI_CC  		BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
	cQuery += "AND RI.D_E_L_E_T_ = '' "
	cQuery += "ORDER BY RI_FILIAL, RI_MAT, RV_TIPOCOD, RI_PD "
	cQuery := ChangeQuery(cQuery)
endif

If Select("TRB4") > 0
	dbSelectARea("TRB4")
	dbCloseArea()
Endif
TCQUERY cQuery NEW ALIAS "TRB4" //&cAlias
TCSETFIELD("TRB4","RC_HORAS  ","N",12,02)
TCSETFIELD("TRB4","RC_VALOR  ","N",12,02)

bStru := {}               
aadd(bStru,{"FILIAL  " ,"C",02,0})  
aadd(bStru,{"MATRIC  " ,"C",06,0})  
aadd(bStru,{"PD      " ,"C",03,0}) 
aadd(bStru,{"HORAS   " ,"N",12,2}) 
aadd(bStru,{"VALOR   " ,"N",12,2}) 
aadd(bStru,{"TIPOCOD"  ,"C",01,0}) 
aadd(bStru,{"DESCR   " ,"C",30,0}) 
aadd(bStru,{"DATAPG	 " ,"D",08,0})
If (Select("TRB1") <> 0)
 dbSelectArea("TRB1")
 dbCloseArea()
Endif
cArq := Criatrab(bStru,.T.)
dbUseArea(.T.,,cArq,"TRB1", NIL,.F.)
cIndice := "FILIAL+MATRIC+TIPOCOD+PD"
IndRegua("TRB1",cArq,cIndice,,,OemToAnsi("Selecionando Registros..."))

DbSelectArea("TRB4")
dbGotop()              
While !EOF()	
	DbSelectArea("TRB1")
	RecLock('TRB1',.T.)          
	IF MV_PAR02 = 4
		FILIAL		:= TRB4->RI_FILIAL
		MATRIC   	:= TRB4->RI_MAT
		PD      	:= TRB4->RI_PD
		HORAS    	:= TRB4->RI_HORAS
		VALOR    	:= TRB4->RI_VALOR
		TIPOCOD 	:= TRB4->RV_TIPOCOD
		DESCR   	:= TRB4->RV_DESC
		DATAPG		:= STOD(TRB4->RI_DATA)
	ELSE
		FILIAL		:= TRB4->RC_FILIAL
		MATRIC   	:= TRB4->RC_MAT
		PD      	:= TRB4->RC_PD
		HORAS    	:= TRB4->RC_HORAS
		VALOR    	:= TRB4->RC_VALOR
		TIPOCOD 	:= TRB4->RV_TIPOCOD
		DESCR   	:= TRB4->RV_DESC      
		DATAPG		:= STOD(TRB4->RC_DATA)		
	ENDIF
	MSUNLOCK('TRB1')	
	DbSelectArea("TRB4")
	DBSKIP()
Enddo       
If (Select("TRB4") <> 0)
 dbSelectArea("TRB4")
 dbCloseArea()
Endif


if !mv_par02= 4							                 //   SELEÇÃO DAS BASES
	cQuery := ''
	cQuery += "SELECT RC_FILIAL, RC_MAT, (SELECT SUM(RC_VALOR) "
	cQuery += "FROM "+RetSqlName("SRV")+" RV1, "+cTab+" RC "
	cQuery += "where RV1.D_E_L_E_T_ <> '*' AND RC.D_E_L_E_T_ <> '*' "
	if mv_par02 = 2 //folha
		//cQuery += "and RV1.RV_CODFOL IN ('013','014','019','020','221','399','338') "
		cQuery += "and RV1.RV_CODFOL IN ('0013','0014','0019','0020','0221','0399','0338') "
	elseif mv_par02 = 3 // 1a.parc.13.salario
		//cQuery += "and RV1.RV_CODFOL = '999' "
		cQuery += "and RV1.RV_CODFOL = '0999' "
	endif
	cQuery += "and RV1.RV_COD = RC_PD "
	cQuery += "and RC1.RC_FILIAL = RC_FILIAL "
	cQuery += "and RC1.RC_MAT = RC_MAT) AS BASEINSS, "
	
	cQuery += "(select SUM(RC_VALOR) "
	cQuery += "FROM "+RetSqlName("SRV")+" RV1, "+cTab+" RC2 "
	cQuery += "where RV1.D_E_L_E_T_ <> '*' AND RC2.D_E_L_E_T_ <> '*' "
	if mv_par02 = 2 //folha
		//cQuery += "and RV1.RV_CODFOL IN ('108','017','294','293') "
		cQuery += "and RV1.RV_CODFOL IN ('0108','0017','0294','0293') "
	elseif mv_par02 = 3 // 1a.parc.13.salario
		//cQuery += "and RV1.RV_CODFOL = '108' "
		cQuery += "and RV1.RV_CODFOL = '0108' "
	endif
	cQuery += "and RV1.RV_COD = RC2.RC_PD "   
	cQuery += "and RC1.RC_FILIAL = RC_FILIAL "	
	cQuery += "and RC1.RC_MAT = RC_MAT) AS BASEFGTS, "
	
	cQuery += "(select SUM(RC_VALOR) "                       
	cQuery += "FROM "+RetSqlName("SRV")+" RV1, "+cTab+" RC3 "
	cQuery += "where RV1.D_E_L_E_T_ <> '*' AND RC3.D_E_L_E_T_ <> '*' "
	if mv_par02 = 2 //folha
		//cQuery += "and RV1.RV_CODFOL IN ('015','016','027') "
		cQuery += "and RV1.RV_CODFOL IN ('0015','0016','0027') "
	elseif mv_par02 = 3 // 1a.parc.13.salario
		//cQuery += "and RV1.RV_CODFOL = '999' "
		cQuery += "and RV1.RV_CODFOL = '0999' "
	elseif mv_par02 = 1 // adto
		//cQuery += "and RV1.RV_CODFOL = '151' "
		cQuery += "and RV1.RV_CODFOL = '0151' "
	endif
	cQuery += "and RV1.RV_COD = RC3.RC_PD "   
	cQuery += "and RC1.RC_FILIAL = RC_FILIAL "	
	cQuery += "and RC1.RC_MAT = RC_MAT) AS BASEIRRF, "
	
	cQuery += "(select SUM(RC_VALOR) "
	cQuery += "FROM "+RetSqlName("SRV")+" RV1, "+cTab+" RC4 "
	cQuery += "where RV1.D_E_L_E_T_ <> '*' AND RC4.D_E_L_E_T_ <> '*' "
	if mv_par02 = 2 //folha
		//cQuery += "and RV1.RV_CODFOL IN ('214','109','339','400','018') "
		cQuery += "and RV1.RV_CODFOL IN ('0214','0109','0339','0400','0018') "
	elseif mv_par02 = 3 // 1a.parc.13.salario
		//cQuery += "and RV1.RV_CODFOL = '109' "
		cQuery += "and RV1.RV_CODFOL = '0109' "
	endif
	cQuery += "and RV1.RV_COD = RC4.RC_PD "   
	cQuery += "and RC1.RC_FILIAL = RC_FILIAL "	
	cQuery += "and RC1.RC_MAT = RC_MAT) AS VLRFGTS, "
	
	cQuery += "(select SUM(RC_VALOR) "
	cQuery += "FROM "+RetSqlName("SRV")+" RV1, "+cTab+" RC5 "
	cQuery += "where RV1.D_E_L_E_T_ <> '*' AND RC5.D_E_L_E_T_ <> '*' "
	//cQuery += "and RV1.RV_CODFOL IN ('318') "
	cQuery += "and RV1.RV_CODFOL IN ('0318') "
	cQuery += "and RV1.RV_COD = RC5.RC_PD "   
	cQuery += "and RC1.RC_FILIAL = RC_FILIAL "	
	cQuery += "and RC1.RC_MAT = RC_MAT) AS SAL_BASE "
	
	cQuery += "FROM "+cTab+" RC1 "
	cQuery += "where RC1.D_E_L_E_T_ <> '*' "
	cQuery += "AND RC1.RC_MAT 		BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
	cQuery += "group by RC1.RC_FILIAL,RC1.RC_MAT "
	cQuery += "order by RC1.RC_FILIAL,RC1.RC_MAT "
	cQuery := ChangeQuery(cQuery)
		
elseif mv_par02 = 4 // 2a.parc.13.salario
	cQuery := ''
	cQuery += "SELECT RI_FILIAL, RI_MAT, (SELECT SUM(RI_VALOR) "
	cQuery += "FROM "+RetSqlName("SRV")+" RV1, "+cTab+" RI "
	cQuery += "where RV1.D_E_L_E_T_ <> '*' AND RI.D_E_L_E_T_ <> '*' "
	cQuery += "and RV1.RV_CODFOL IN ('019','020') "
	cQuery += "and RV1.RV_COD = RI_PD "       
	cQuery += "and RV1.RV_FILIAL = RI_FILIAL "  //"and RI1.RC_FILIAL = RI_FILIAL "  TONI    
	cQuery += "and RI1.RI_MAT = RI_MAT) AS BASEINSS, "
	
	cQuery += "(select SUM(RI_VALOR) "
	cQuery += "FROM "+RetSqlName("SRV")+" RV1, "+cTab+" RI2 "
	cQuery += "where RV1.D_E_L_E_T_ <> '*' AND RI2.D_E_L_E_T_ <> '*' "
	cQuery += "and RV1.RV_CODFOL = '108' "
	cQuery += "and RV1.RV_COD = RI2.RI_PD "
	cQuery += "and RI1.RI_MAT = RI_MAT) AS BASEFGTS, "
	
	cQuery += "(select SUM(RI_VALOR) "                       
	cQuery += "FROM "+RetSqlName("SRV")+" RV1, "+cTab+" RI3 "
	cQuery += "where RV1.D_E_L_E_T_ <> '*' AND RI3.D_E_L_E_T_ <> '*' "
	cQuery += "and RV1.RV_CODFOL = '027' "
	cQuery += "and RV1.RV_COD = RI3.RI_PD "
	cQuery += "and RI1.RI_FILIAL = RI_FILIAL "	
	cQuery += "and RI1.RI_MAT = RI_MAT) AS BASEIRRF, "
	
	cQuery += "(select SUM(RI_VALOR) "
	cQuery += "FROM "+RetSqlName("SRV")+" RV1, "+cTab+" RI4 "
	cQuery += "where RV1.D_E_L_E_T_ <> '*' AND RI4.D_E_L_E_T_ <> '*' "
	cQuery += "and RV1.RV_CODFOL = '109' "
	cQuery += "and RV1.RV_COD = RI4.RI_PD "     
	cQuery += "and RI1.RI_FILIAL = RI_FILIAL "	
	cQuery += "and RI1.RI_MAT = RI_MAT) AS VLRFGTS, "
	
	cQuery += "(select SUM(RI_VALOR) "
	cQuery += "FROM "+RetSqlName("SRV")+" RV1, "+cTab+" RI5 "
	cQuery += "where RV1.D_E_L_E_T_ <> '*' AND RI5.D_E_L_E_T_ <> '*' "
	cQuery += "and RV1.RV_CODFOL IN ('019','020') "
	cQuery += "and RV1.RV_COD = RI5.RI_PD "     
	cQuery += "and RI1.RI_FILIAL = RI_FILIAL "	
	cQuery += "and RI1.RI_MAT = RI_MAT) AS SAL_BASE "
	
	cQuery += "FROM "+cTab+" RI1 "
	cQuery += "where RI1.D_E_L_E_T_ <> '*' "
	cQuery += "AND RI1.RI_MAT 		BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
	cQuery += "group by RI1.RI_FILIAL,RI1.RI_MAT "
	cQuery += "order by RI1.RI_FILIAL,RI1.RI_MAT "
	cQuery := ChangeQuery(cQuery)
endif

//MemoWrite("TRB1.SQL",cQuery)

//if !mv_par02 = 1
	If Select("TRB2") > 0
		dbSelectARea("TRB2")
		dbCloseArea()
	Endif
	TCQUERY cQuery NEW ALIAS "TRB2" //&cAlias
	TCSETFIELD("TRB2","BASEINSS  ","N",12,02)
	TCSETFIELD("TRB2","BASEFGTS  ","N",12,02)
	TCSETFIELD("TRB2","BASEIRRF  ","N",12,02)
	TCSETFIELD("TRB2","VLRFGTS   ","N",12,02)
	TCSETFIELD("TRB2","SAL_BASE  ","N",12,02)
	
	bStru := {}               
	aadd(bStru,{"FILIAL  " ,"C",02,0})  
	aadd(bStru,{"MATRIC  " ,"C",06,0})  
	aadd(bStru,{"BASEINSS" ,"N",12,2}) 
	aadd(bStru,{"BASEFGTS" ,"N",12,2}) 
	aadd(bStru,{"BASEIRRF" ,"N",12,2}) 
	aadd(bStru,{"VLRFGTS"  ,"N",12,2}) 
	aadd(bStru,{"SAL_BASE" ,"N",12,2}) 
	If (Select("TRB3") <> 0)
	 dbSelectArea("TRB3")
	 dbCloseArea()
	Endif
	cArq := Criatrab(bStru,.T.)
	dbUseArea(.T.,,cArq,"TRB3", NIL,.F.)
	cIndice := "FILIAL+MATRIC"
	IndRegua("TRB3",cArq,cIndice,,,OemToAnsi("Selecionando Registros..."))
	
	DbSelectArea("TRB2")
	dbGotop()
	While !EOF()	
		dbSelectArea("SRA")
		dbsetorder(1)                      
		IF MV_PAR02 = 4
			dbseek(xfilial("SRA")+TRB2->RI_MAT)
		ELSE
			dbseek(xfilial("SRA")+TRB2->RC_MAT)		
		ENDIF
		DbSelectArea("TRB3")
		RecLock('TRB3',.T.)          
		if mv_par02 = 4 // 2a.parc.13.salario
			FILIAL		:= TRB2->RI_FILIAL
			MATRIC   	:= TRB2->RI_MAT
		else	
			FILIAL		:= TRB2->RC_FILIAL
			MATRIC   	:= TRB2->RC_MAT
		endif
		BASEINSS	:= TRB2->BASEINSS
		BASEFGTS 	:= TRB2->BASEFGTS
		BASEIRRF 	:= TRB2->BASEIRRF
		VLRFGTS 	:= TRB2->VLRFGTS                    
		nSal1 :=	fBuscaSal(MV_PAR01)    // protheus10
		
		if nSal1 = 0
			SAL_BASE	:= SRA->RA_SALARIO // TRB2->SAL_BASE
		else               
			SAL_BASE	:= nSal1		
		endif
		MSUNLOCK('TRB3')	
		DbSelectArea("TRB2")
		DBSKIP()
	Enddo       
	If (Select("TRB2") <> 0)
	 dbSelectArea("TRB2")
	 dbCloseArea()
	Endif
//ENDIF              

/*
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ MONTAGEM DO RECIBO GRAFICO                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±*/

cConR  := 'N'
nPag   := 1
nCopia := 1
nAjuste	:= 50+25//+200
dbSelectArea("TRB")
dbGoTop()
While !EOF()
	dbSelectArea("TRB3")
	if Dbseek(TRB->RA_FILIAL+TRB->RA_MAT)
		dbSelectArea("TRB1")
		dbGoTop()
		if dbseek(TRB->RA_FILIAL+TRB->RA_MAT)
			grafcabec(nLin,@cConR)	
			if nPag = 1
				nlin := 550
			else
				nlin := 2090+nAjuste   //2290  A4
			endif			                        
			nProv := 0
			nDesc := 0
			nLiq  := 0                    
			grafverba(nLin,@nPag,nProv,nDesc,nLiq,cMes,@cConR)	
			if nPag > 1
				AVNEWPAGE
				nPag := 0
				nLin := 50
			endif
		 	nPag ++      
			if nPag = 1
				nlin := 50
			else
				nlin := 1590+nAjuste  // 1790 A4
			endif	
		endif
	endif	
	dbSelectArea("TRB")
	if MV_PAR12 > 1
		nCopia++
	else
		dbskip()
	endif
	if nCopia > mv_par12
		nCopia := 1
		dbskip()
	endif
enddo	

                                                                    
Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CABEÇALHO DO RECIBO GRAFICO                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ grafcabec()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function grafcabec(nLin)
                        
oPrn:Box(nLin,0050,nLin+1500,2400)  //50  ou 1790
Color := CLR_HBLUE
// logo da empresa
// ---------------------------------------------------------------
//IF FILE(aBancos[nPOS,3])
//	oPrn ayBitmap( 2150+nAjust1, 0050,aBancos[nPOS,3],450,060 )
//endif
//----------------------------------------------------------------

oPrn:Say(nLin+20,0750,"DEMONSTRATIVO DE PAGAMENTO" ,ARIAL_NEGR_18,,Color)
if mv_par02 = 1
	cRecibo := cExtMes+"/"+cAno + " - (Adto)"
elseif mv_par02 = 2
	cRecibo := cExtMes+"/"+cAno + " - (Folha)"		
elseif mv_par02 = 3
	cRecibo := cExtMes+"/"+cAno + " - (1a.Parc.13 Salário)"		
elseif mv_par02 = 4
	cRecibo := cExtMes+"/"+cAno + " - (13.Salário)"		
endif
//22
nCol1 := Len(cRecibo)
if nCol1 > 22
	nCol1 := 0950 - ((nCol1 - 22)*14)
else
	nCol1 := 0950

endif
oPrn:Say(nLin+70,nCol1,cRecibo,ARIAL_NEGR_18,,Color)	                                            
oPrn:Line(nLin+150,0050,nLin+150,2400)
oPrn:Say(nLin+180,0100,SM0->M0_NOMECOM,ARIAL_NEGR_12,,Color)	                                            
oPrn:Say(nLin+180,1800,"CNPJ: "+SM0->M0_CGC,ARIAL_NORM_12)	                                            
oPrn:Say(nLin+230,0100,"Endereço: "+SM0->M0_ENDCOB,ARIAL_NORM_12)	                                            
oPrn:Say(nLin+230,0900,"Cidade: "+SM0->M0_CIDCOB,ARIAL_NORM_12)	                                            
oPrn:Say(nLin+230,1800,"Estado: "+SM0->M0_ESTCOB,ARIAL_NORM_12)	                                            
oPrn:Say(nLin+310,0100,TRB->RA_NOME+"  ("+TRB->RA_MAT+")",ARIAL_NEGR_12,,Color)	                                            
oPrn:Say(nLin+310,1800,"Admissão "+Dtoc(STOD(TRB->RA_ADMISSA)),ARIAL_NORM_12)	                                            
oPrn:Say(nLin+360,0100,"Função: "+TRB->RA_CODFUNC+"  "+TRB->RJ_DESC,ARIAL_NORM_10)	                                            
oPrn:Say(nLin+360,0900,"C.Custo: "+ALLTRIM(TRB->RA_CC) + " "+ALLTRIM(TRB->CTT_DESC01),ARIAL_NORM_10)	                                            
if alltrim(TRB->RA_CTDEPSA) > ''
	oPrn:Say(nLin+360,1800,"Bco/Conta: "+SUBSTR(TRB->RA_BCDEPSA,01,03)+"/"+TRB->RA_CTDEPSA,ARIAL_NORM_12)	                                            
endif
oPrn:Line(nLin+420,0050,nLin+420,2400)  // 470
oPrn:Box(nLin+420,1600,nLin+1330,2400)    // box dos valores
oPrn:Line(nLin+420,2000,nLin+1330,2000)  // linha dos valores
oPrn:Say(nLin+440,0100,"Cod.  Descrição",ARIAL_NEGR_10)	                                            
oPrn:Say(nLin+440,1300,"Ref.",ARIAL_NEGR_10)	                                            
oPrn:Say(nLin+440,1700,"Provento",ARIAL_NEGR_10)	                                            
oPrn:Say(nLin+440,2100,"Desconto",ARIAL_NEGR_10)	                                            
oPrn:Line(nLin+480,0050,nLin+480,2400) 

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CABEÇALHO DO RECIBO GRAFICO                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ grafverba()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                  17 VERBAS        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function grafverba(nLin,nPag,nProv,nDesc,nLiq,cMes)

// MONTAGEM DAS VERBAS DO MES	
nQtde := 0
dbSelectArea("TRB1")
dbGoTop()
dbseek(TRB->RA_FILIAL+TRB->RA_MAT)
dDtPg := TRB1->DATAPG
While !eof() .AND. TRB1->FILIAL = TRB->RA_FILIAL .and. TRB1->MATRIC = TRB->RA_MAT
	oPrn:Say(nlin,0100,TRB1->PD+"  "+TRB1->DESCR,ARIAL_NORM_10)	                                            
	cHoras := alltrim(Transform(TRB1->HORAS,"@E 999,999,999.99"))
	nCol := len(cHoras)
	if nCol < 14
		cHoras := space((10-nCol)*2)+cHoras
	endif
	oPrn:Say(nlin,1250,cHoras,ARIAL_NORM_10)	           
	cValor := alltrim(Transform(TRB1->VALOR,"@E 999,999,999.99"))                                 
	nCol := len(cValor)
	if nCol < 14
		cValor := space((14-nCol)*2)+cValor
	endif				
	if TRB1->TIPOCOD = '1'
		nProv += TRB1->VALOR
		oPrn:Say(nlin,1700,cValor,ARIAL_NORM_10)	                                            
	ELSE
		nDesc += TRB1->VALOR
		oPrn:Say(nlin,2100,cValor,ARIAL_NORM_10)	                                            
	ENDIF
	nLin += 40                   
	nQtde++
	if nQtde > 16
	        nQtde := 0                                                                                                          
	        Color := CLR_RED
			oPrn:Say(nlin+100,0600," C  O  N  T  I  N  U  A . . .",ARIAL_NORM_12,,Color)
//			grafrodap(nLin,nProv,nDesc,nQtde)
			if nLin > 2840
    	    	nlin := 1295                                           
				oPrn:Line(nLin,0050,nLin,2400)    			//1345,0050,1345,2400	        
				AVNEWPAGE
				nPag := 0
				nlin := 050  
				grafcabec(nLin,@cConR)	
				nlin := 550  				
			else
	        	nlin := 1295                                           
				oPrn:Line(nLin,0050,nLin,2400)    			//1345,0050,1345,2400	        			
				nlin := 1590+nAjuste   // 1790 A4			
				grafcabec(nLin,@cConR)	
			endif
			nPag ++  

			if nLin > 1200
				nlin := 2090+nAjuste  //2290 A4
				nLin += 40                   
			endif
			dbSelectArea("TRB1")
	endif	
	dbskip()
enddo    

if nPag = 1
	nlin := 1295  //1345
else
	nlin := 2835+nAjuste	  //3035 A4 
endif	
grafrodap(nLin,nProv,nDesc,nPag,cMes,dDtPg)

Return (nPag)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CABEÇALHO DO RECIBO GRAFICO                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ grafrodap()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function grafrodap(nLin,nProv,nDesc,nPag,cMes,dDtPg)

oPrn:Line(nLin,0050,nLin,2400)    			//1345,0050,1345,2400
nLin += 5
IF SUBSTR(TRB->RA_NASC,05,02) = cMes
	oPrn:Say(nLin,0100," > > >    F  E  L  I  Z    A  N  I  V  E  R  S  A  R  I  O    < < < ",ARIAL_NORM_10)	                                            
	oPrn:Say(nLin+040,0100,alltrim(MV_PAR13),ARIAL_NORM_10)	                                            
ELSE
	oPrn:Say(nLin,0100,alltrim(MV_PAR13),ARIAL_NORM_10)	                                            
ENDIF


oPrn:Say(nLin,1300,"TOTAL ->",ARIAL_NEGR_10)	                                            
cProv := alltrim(Transform(nProv,"@E 999,999,999.99"))                                 
cDesc := alltrim(Transform(nDesc,"@E 999,999,999.99"))                                 
nCol := len(cProv)   
if nCol < 14
	cProv := space((14-nCol)*2)+cProv
endif
oPrn:Say(nLin,1700,cProv,ARIAL_NEGR_10)	                                            
nCol := len(cDesc)	
if nCol < 14
	cDesc := space((14-nCol)*2)+cDesc
endif
oPrn:Say(nLin,2100,cDesc,ARIAL_NEGR_10)	      //1350,2150,
nLiq := nProv - nDesc
cLiq := alltrim(Transform(nliq,"@E 999,999,999.99"))                                 
nCol := len(cLiq)	
if nCol < 14
	cLiq := space((14-nCol)*2)+cLiq
endif
nLin += 40   
Color := CLR_RED                                    
oPrn:Say(nLin,1650,"L I Q U I D O   ->",ARIAL_NEGR_10,,Color)	        
oPrn:Say(nLin,2100,cLiq,ARIAL_NEGR_10,,Color)	     //1390,2150
nLin += 40	
oPrn:Line(nLin,0050,nLin,2400)    //1430,0050,1430,2400) 
nLin += 10	                                                   
if MV_PAR11 = 1 .and. !MV_PAR02 = 1
	Color := CLR_BLUE
	oPrn:Say(nLin,0100,"Salário Base",ARIAL_NORM_10,,Color)	                                            
	oPrn:Say(nLin,0780,"Base FGTS              Valor FGTS",ARIAL_NORM_10,,Color)	                                            
	oPrn:Say(nLin,1500,"Base IRRF Folha/Ferias",ARIAL_NORM_10,,Color)	                                            
	oPrn:Say(nLin,2000,"Base INSS",ARIAL_NORM_10,,Color)	                    //1440,2000,
	nLin += 30                                                                                        
                                   
	dbSelectArea("SRA")               
	dbGotop()
	dbSetOrder(1)
	dbseek(xfilial("SRA")+TRB->RA_MAT)
	nSal1 := fBuscaSal(MV_PAR01) //,TRB->RA_MAT)    // protheus10
//	nSal1 := fSalHist(MV_PAR01,TRB->RA_MAT)
		
	if nSal1 = 0
	   nSal1 := SRA->RA_SALARIO // TRB2->SAL_BASE
	endif
//	IF TRB->RA_CATFUNC = 'H'
//		cSalBs	:= alltrim(Transform(TRB3->SAL_BASE / TRB->RA_HRSMES,"@E 999,999,999.99"))                                 
//		oPrn:Say(nLin,0140,cSalBs,ARIAL_NORM_10,,Color)	                                            
//	ELSE
		cSalBs	:= alltrim(Transform(nSal1,"@E 999,999,999.99"))                                 	
		oPrn:Say(nLin,0120,cSalBs,ARIAL_NORM_10,,Color)	                                            		
//	ENDIF
	cBsInss	:= alltrim(Transform(TRB3->BASEINSS,"@E 999,999,999.99"))                                 
	cBsFgts	:= alltrim(Transform(TRB3->BASEFGTS,"@E 999,999,999.99"))                                 
	cBsIrrf	:= alltrim(Transform(TRB3->BASEIRRF,"@E 999,999,999.99"))                                 
	cVlfgts	:= alltrim(Transform(TRB3->VLRFGTS ,"@E 999,999,999.99"))                                 

	oPrn:Say(nLin,0800,cBsFgts,ARIAL_NORM_10,,Color)	                                            
	oPrn:Say(nLin,1150,cVlFgts,ARIAL_NORM_10,,Color)  //ajusta
	oPrn:Say(nLin,1650,cBsIrrf,ARIAL_NORM_10,,Color)	                                            
	oPrn:Say(nLin,2030,cBsInss,ARIAL_NORM_10,,Color)	       			//1470,2000
else
	nLin += 30
endif
nLin += 40
oPrn:Line(nLin,0050,nLin,2400) 						//1510,0050,1510,2400
nLin += 20                                  
oPrn:Say(nLin,0100,"Data Pgto : ______/______/________ ",ARIAL_NORM_10)	                                            
oPrn:Say(nLin+10,1200,"Ass.: _________________________________________________",ARIAL_NORM_10)	                                            


Return (nPag)

/*
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ MONTAGEM DAS PERGUNTAS DO RECIBO                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidPerg()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±*/
Static Function ValidPerg()

dbSelectArea("SX1")
dbSetOrder(1)
if !dbseek(cPerg)
	//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng  	,cVar    ,cTipo,nTam,nDec,nPres,cGSC,cValid		,cF3	, cGrpSxg,cPyme	,cVar01		,cDef01,cDefSpa1,cDefEng1,cCnt01, cDef02,cDefSpa2,cDefEng2,cDef03		,cDefSpa3,cDefEng3 , cDef04		,cDefSpa4,cDefEng4, cDef05		,cDefSpa5,cDefEng5, aHelpPor,aHelpEng,aHelpSpa,cHelp)
	PutSx1(cPerg,"01"	  ,"Data de Referencia ?","",""	,"mv_ch1","D"  ,08,0,0		   ,"G" ,""			,""		,""		 ,""	,"mv_par01"	,""    ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""	   	,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cPerg,"02"	  ,"Imprimir Recibos?   ","","" ,"mv_ch2","N"  ,01,0,2		   ,"C" ,""			,""		,""		 ,""	,"mv_par02"	,"Adto",""		,""		 ,""	,"Folha",""		 ,""	  ,"1a.Parc.13"	,""	  	 ,""	   	,"2a.Parc.13",""	,""			,""			,""	 	 ,""		,{""},{""},{""})
	PutSx1(cPerg,"03"	  ,"Filial De ?    		","","" ,"mv_ch3","C"  ,02,0,0		   ,"G" ,""			,"XM0"	,""		 ,""	,"mv_par03"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cPerg,"04"	  ,"Filial Ate ?   		","","" ,"mv_ch4","C"  ,02,0,0		   ,"G" ,""			,"XM0"	,""		 ,""	,"mv_par04"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cPerg,"05"	  ,"C.Custo de ?   		","","" ,"mv_ch5","C"  ,09,0,0		   ,"G" ,""			,"CTT"	,"004"	 ,""	,"mv_par05"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cPerg,"06"	  ,"C.Custo Ate?   		","","" ,"mv_ch6","C"  ,09,0,0		   ,"G" ,""			,"CTT"	,"004"	 ,""	,"mv_par06"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cPerg,"07"	  ,"Matricula de ? 		","","" ,"mv_ch7","C"  ,06,0,0		   ,"G" ,""			,"SRA"	,""		 ,""	,"mv_par07"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cPerg,"08"	  ,"Matricula Ate? 		","","" ,"mv_ch8","C"  ,06,0,0		   ,"G" ,"naovazio"	,"SRA"	,""		 ,""	,"mv_par08"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cPerg,"09"	  ,"Situacoes a Imp? 	","","" ,"mv_ch9","C"  ,05,0,0		   ,"G" ,"fSituacao",""		,""		 ,""	,"mv_par09"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""},".RHSITUA.")
	PutSx1(cPerg,"10"	  ,"Categorias a Imp?	","","" ,"mv_cha","C"  ,15,0,0		   ,"G" ,"fCategoria",""	,""		 ,""	,"mv_par10"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""},".RHCATEG.")
	PutSx1(cPerg,"11"	  ,"Imprime Bases ?		","","" ,"mv_chb","C"  ,01,0,1		   ,"C" ,""			,""		,""		 ,""	,"mv_par11"	,"Sim" ,""		,""		 ,""	,"Nao"	,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""},"")
	PutSx1(cPerg,"12"	  ,"Qtde de Copias ? 	","","" ,"mv_chc","N"  ,01,0,0		   ,"C" ,""			,""		,""		 ,""	,"mv_par12"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cPerg,"13"	  ,"Mensagem 1 ?     	","","" ,"mv_chd","C"  ,70,0,0		   ,"G" ,""			,""		,""		 ,""	,"mv_par13"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cPerg,"14"	  ,"Ordem Impressão		","","" ,"mv_che","C"  ,01,0,1		   ,"C" ,""			,""		,""		 ,""	,"mv_par14"	,"C.Custo+Alfabetica" ,"","",""	,"C.Custo Matricula","","","Alfabetica" ,""	  	 ,""		,"Matricula",""		,""			,""			,""		 ,""		,{""},{""},{""},"")
	PutSx1(cPerg,"15"	  ,"Semana         		","","" ,"mv_chf","C"  ,02,0,0		   ,"C" ,""			,""		,""		 ,""	,"mv_par15"	,"" ,"","",""	,""		 ,""	,""		,"" 	 ,""  	  ,""			,""		 ,""		,""			,""			,""		 ,""		,{""},{""},{""},"")
	
endif

Return

