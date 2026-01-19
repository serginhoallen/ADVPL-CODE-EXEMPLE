#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GwDissidio     บ Autor ณ Diego Bueno  บ Data ณ  20/06/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica a consistencia das verbas geradas de Dissidio.    บฑฑ
ฑฑบ          ณ com o valor pago em Folha.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function GwDissidio

Local nIndice
Local cQuery := ""

Private cPerg   := "GWDISSIDIO" 
////////////////////////////////////////////////////////////////////////
///Cria as perguntas no SX1
////////////////////////////////////////////////////////////////////////
ValPerg()
if !Pergunte(cPerg,.t.)
	return
endif
                                     	
nIndice := Str(mv_par08/100)

// Inverte Mes Ano para AnoMes   022016
mv_par05 := substr(mv_par05,3,4)+substr(mv_par05,1,2) 
mv_par06 := substr(mv_par06,3,4)+substr(mv_par06,1,2) 
mv_par07 := substr(mv_par07,3,4)+substr(mv_par07,1,2) 

DbSelectArea("SRA")
SRA->(DbSetORder(1))					 

DbSelectArea("SRD")
SRD->(DbSetOrder(1)) //RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC

dbSelectArea("RHH")
RHH->(dbSetOrder(2)) //RHH_FILIAL+RHH_MAT+RHH_DATA+RHH_MESANO+RHH_VB+RHH_CC+RHH_ITEM+RHH_CLVL                                                                                          
RHH->(DbGoTop())  

ProcRegua(RecCount())

//RHH->(DbSeek(mv_par01+mv_par03+mv_par05))  //RHH_FILIAL+RHH_MAT+RHH_DATA

While !RHH->(Eof())	 
	IncProc("Processando matrํcula: " + RHH->RHH_MAT )

	if RHH->RHH_MESANO == mv_par07 .And. RHH->RHH_VB <> "000"  ;
				   	 .And. RHH->RHH_FILIAL >= mv_par01 .And. RHH->RHH_FILIAL <= mv_par02 ;
					 .And. RHH->RHH_MAT    >= mv_par03 .And. RHH->RHH_MAT    <= mv_par04 ;
					 .And. RHH->RHH_DATA   >= mv_par05 .And. RHH->RHH_DATA   <= mv_par06					 
		 
		if SRA->(DbSeek(RHH->RHH_FILIAL+RHH->RHH_MAT)) ;
			.And. SRA->RA_SINDICA == mv_par11 ;
			.And. DtoS(SRA->RA_ADMISSA) >= DtoS(mv_par09) ;
			.And. DtoS(SRA->RA_ADMISSA) <= DtoS(mv_par10) ;
			.And. SRA->RA_CODFUNC >= mv_par12	;
			.And. SRA->RA_CODFUNC <= mv_par13

				RecLock( "RHH" , .F. )   	
				RHH->(dbDelete())
				RHH->(MsUnlock())	    	    
		endif
		
	endif
		
	RHH->(DbSkip()) 
End

cQuery := "	SELECT  "
cQuery += "	 RD_FILIAL AS RHH_FILIAL, "
cQuery += "	 RD_MAT AS RHH_MAT, "
cQuery += "	 RD_CC AS RHH_CC, "
cQuery += "	 RD_PD AS RHH_VB, "
cQuery += "	 RD_VALOR AS RHH_VL, "
cQuery += "	 RD_DATARQ AS RHH_DATA,  "
cQuery += "	 RV_CODCOM_ AS RHH_VERBA, "
cQuery += "	 (RD_VALOR*"+nIndice+")+RD_VALOR AS RHH_CALC, "
cQuery += "	 RD_VALOR*"+nIndice+" AS RHH_VALOR, "
cQuery += "	 0 AS RHH_INDICE, "
cQuery += "	 0 AS RHH_VLRAUM, "
cQuery += "	 '003' AS RHH_TPOAUM, "
cQuery += "	 RV_COMPL_ AS RHH_COMPL_, "
cQuery += "	 RD_SEMANA AS RHH_SEMANA,  "
cQuery += "	 ' ' AS RHH_INTEGR, "
cQuery += "	 '"+mv_par07+"' AS RHH_MESANO,   "
cQuery += "	 SRD.RD_TIPO1 AS RHH_TIPO1, "
cQuery += "	 SRD.RD_TIPO2 AS RHH_TIPO2, "
cQuery += "	 SRD.RD_HORAS AS RHH_HORAS, "
cQuery += "	 1 AS RHH_PARC,	  "
cQuery += "	 ' ' AS RHH_SEQ, "
cQuery += "	 0 AS RHH_QTDSEM, "
cQuery += "	 SRD.RD_DATPGT AS RHH_DTPGT, "
cQuery += "	 SRD.RD_ITEM AS RHH_ITEM, "
cQuery += "	 SRD.RD_CLVL AS RHH_CLVL, "
cQuery += "	 ' ' AS RHH_IDCMPL, "
cQuery += "	 ' ' AS RHH_SINDIC, "
cQuery += "	 ' ' AS RHH_GRRA, "
cQuery += "	 ' ' AS RHH_RRA, "
cQuery += "	 ' ' AS RHH_DTACOR "
cQuery += "	FROM "+RetSQLName("SRD")+" SRD "
cQuery += "	INNER JOIN "+RetSQLName("SRV")+" SRV ON RV_FILIAL = ' ' AND RV_COD = RD_PD "
cQuery += "		AND SRD.D_E_L_E_T_ = SRV.D_E_L_E_T_ "
cQuery += "	INNER JOIN "+RetSQLName("SRA")+" SRA ON RA_FILIAL = RD_FILIAL AND RA_MAT = RD_MAT "
cQuery += "		AND SRD.D_E_L_E_T_ = SRA.D_E_L_E_T_ "
cQuery += "	WHERE SRD.D_E_L_E_T_ <> '*' "
cQuery += "		AND SRD.RD_FILIAL >= '"+mv_par01+"' AND SRD.RD_FILIAL <= '"+mv_par02+"' " 
cQuery += "		AND SRD.RD_MAT >= '"+mv_par03+"' AND SRD.RD_MAT <= '"+mv_par04+"' " 
cQuery += "		AND SRD.RD_DATARQ >= '"+mv_par05+"' "
cQuery += "		AND SRD.RD_DATARQ <= '"+mv_par06+"' "  
cQuery += "		AND SRA.RA_ADMISSA >= '"+DtoS(mv_par09)+"' "
cQuery += "		AND SRA.RA_ADMISSA <= '"+DtoS(mv_par10)+"' "  
cQuery += "		AND SRA.RA_SINDICA = '"+mv_par11+"' "
cQuery += "		AND SRA.RA_CODFUNC >= '"+mv_par12+"' "
cQuery += "		AND SRA.RA_CODFUNC <= '"+mv_par13+"' "  
cQuery += "		AND SRV.RV_COMPL_ = 'S' "
cQuery += "		AND SRV.RV_CODCOM_ <> ' ' "
cQuery += "		GROUP BY RD_FILIAL,RD_MAT,RD_CC ,RD_PD,RD_VALOR,RD_DATARQ ,RV_CODCOM_, "
cQuery += "		RD_VALOR,RV_COMPL_,RD_SEMANA,SRD.RD_TIPO1,SRD.RD_TIPO2,SRD.RD_HORAS, "
cQuery += "		SRD.RD_DATPGT,SRD.RD_ITEM,SRD.RD_CLVL "

cQuery := ChangeQuery(cQuery)

//MemoWrite("C:\temp\dissidio.sql",cQuery)
	
if Select("DISSIDIO") > 0                       
	DISSIDIO->(DbCloseArea())
endif

TcQuery cQuery New Alias "DISSIDIO" 
TcSetField("DISSIDIO","RHH_VL","N",17,2)
TcSetField("DISSIDIO","RHH_CALC","N",17,2)
TcSetField("DISSIDIO","RHH_VALOR","N",17,2)
TcSetField("DISSIDIO","RHH_INDICE","N",17,2)
TcSetField("DISSIDIO","RHH_VLRAUM","N",17,2)
TcSetField("DISSIDIO","RHH_HORAS","N",17,2)
TcSetField("DISSIDIO","RHH_PARC","N",17,2)
TcSetField("DISSIDIO","RHH_QTDSEM","N",17,2)
TcSetField("DISSIDIO","RHH_QTDSEM","N",17,2)
TcSetField("DISSIDIO","RHH_DTACOR","D",08,0)
TcSetField("DISSIDIO","RHH_DTPGT","D",08,0)

ProcRegua(RecCount())

While !DISSIDIO->(EOF())

	IncProc("Gravando matrํcula: " + DISSIDIO->RHH_MAT )
   
	RecLock("RHH",.T.)
		RHH->RHH_FILIAL := DISSIDIO->RHH_FILIAL
		RHH->RHH_MAT := DISSIDIO->RHH_MAT
		RHH->RHH_CC := DISSIDIO->RHH_CC
		RHH->RHH_VB := DISSIDIO->RHH_VB
		RHH->RHH_VL := DISSIDIO->RHH_VL
		RHH->RHH_DATA := DISSIDIO->RHH_DATA
		RHH->RHH_VERBA := DISSIDIO->RHH_VERBA
		RHH->RHH_CALC := DISSIDIO->RHH_CALC
		RHH->RHH_VALOR := DISSIDIO->RHH_VALOR
		RHH->RHH_INDICE := DISSIDIO->RHH_INDICE
		RHH->RHH_VLRAUM := DISSIDIO->RHH_VLRAUM
		RHH->RHH_TPOAUM := DISSIDIO->RHH_TPOAUM
		RHH->RHH_COMPL_ := DISSIDIO->RHH_COMPL_
		RHH->RHH_SEMANA := DISSIDIO->RHH_SEMANA
		RHH->RHH_INTEGR := DISSIDIO->RHH_INTEGR
		RHH->RHH_MESANO := DISSIDIO->RHH_MESANO
		RHH->RHH_TIPO1 := DISSIDIO->RHH_TIPO1
		RHH->RHH_TIPO2 := DISSIDIO->RHH_TIPO2
		RHH->RHH_HORAS := DISSIDIO->RHH_HORAS
		RHH->RHH_PARC := DISSIDIO->RHH_PARC
		RHH->RHH_SEQ := DISSIDIO->RHH_SEQ
		RHH->RHH_QTDSEM := DISSIDIO->RHH_QTDSEM
		RHH->RHH_DTPGT := MV_PAR14
		RHH->RHH_ITEM := DISSIDIO->RHH_ITEM
		RHH->RHH_CLVL := DISSIDIO->RHH_CLVL
		RHH->RHH_IDCMPL := DISSIDIO->RHH_IDCMPL
		RHH->RHH_SINDIC := DISSIDIO->RHH_SINDIC
		RHH->RHH_GRRA := DISSIDIO->RHH_GRRA
		RHH->RHH_RRA := DISSIDIO->RHH_RRA
		RHH->RHH_DTACOR  := DISSIDIO->RHH_DTACOR
	RHH->(MsUnlock())

	DISSIDIO->(DbSkip())
End 

Return



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ ValPerg()  ณ Autor ณ Diego Bueno               ณ Data ณ20/03/2014ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Cria perguntas no SX1	                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObservacao ณ                                                                  ณฑฑ
ฑฑณ           ณ                                                                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function ValPerg()
_sAlias	:=	Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg 	:=	PADR(cPerg,10)

putSx1( cPerg,"01","Filial De  ?"	,"."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
putSx1( cPerg,"02","Filial Ate ?"	,"."     ,"."       ,"mv_CH2","C",02,0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
putSx1( cPerg,"03","Matricula De?"	,"."     ,"."       ,"mv_CH3","C",06,0,0,"G","","SRA","","","MV_PAR03","","","","","","","","","","","","","","","","")
putSx1( cPerg,"04","Matricula Ate?"	,"."     ,"."       ,"mv_CH4","C",06,0,0,"G","","SRA","","","MV_PAR04","","","","","","","","","","","","","","","","")
putSx1( cPerg,"05","Ref. De     ?"	,"."     ,"."       ,"mv_CH5","C",06,0,0,"G","","   ","","","MV_PAR05","","","","","","","","","","","","","","","","")
putSx1( cPerg,"06","Ref. Ate    ?"	,"."     ,"."       ,"mv_CH6","C",06,0,0,"G","","   ","","","MV_PAR06","","","","","","","","","","","","","","","","")
putSx1( cPerg,"07","Gerar Em    ?"	,"."     ,"."       ,"mv_CH7","C",06,0,0,"G","","   ","","","MV_PAR07","","","","","","","","","","","","","","","","")
putSx1( cPerg,"08","Indice      ?"	,"."     ,"."       ,"mv_CH8","N",07,2,0,"G","","   ","","","MV_PAR08","","","","","","","","","","","","","","","","")
putSx1( cPerg,"09","Admissao De ?"  ,"."     ,"."       ,"mv_CH9","D",08,0,0,"G","","   ","","","MV_PAR09","","","","","","","","","","","","","","","","")
putSx1( cPerg,"10","Admissao Ate?"  ,"."     ,"."       ,"mv_CHA","D",08,0,0,"G","","   ","","","MV_PAR10","","","","","","","","","","","","","","","","")
putSx1( cPerg,"11","Sindicato   ?"	,"."     ,"."       ,"mv_CHB","C",02,0,0,"G","","RCE","","","MV_PAR11","","","","","","","","","","","","","","","","")
putSx1( cPerg,"12","Funcao De   ?"	,"."     ,"."       ,"mv_CHC","C",05,0,0,"G","","SRJ","","","MV_PAR12","","","","","","","","","","","","","","","","")
putSx1( cPerg,"13","Funcao Ate  ?"	,"."     ,"."       ,"mv_CHD","C",05,0,0,"G","","SRJ","","","MV_PAR13","","","","","","","","","","","","","","","","")
putSx1( cPerg,"14","Data Pagto  ?"  ,"."     ,"."       ,"mv_CHE","D",08,0,0,"G","","   ","","","MV_PAR14","","","","","","","","","","","","","","","","")
dbSelectArea(_sAlias)
Return  