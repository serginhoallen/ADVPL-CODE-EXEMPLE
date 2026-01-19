#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё RECIBOGF Ё Autor Ё ACTVS - CRI           Ё Data Ё 19/09/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Recibo da Folha de pagamento                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠'
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

User Function ReciboGF()

Local j,i,ix
Private nQtdIten := 30

cPerg   :="ReciboGF  "
dbSelectArea("SX1")
If !dbSeek(cPerg+'19')
	
	dbSeek(cPerg)
	While SX1->X1_GRUPO==cPerg .and.!Eof()
		Reclock("SX1",.F.,.F.)
		dbDelete()
		MsUnlock()
		dbSkip()
	End
	
	aRegistros:={}
	//                   grupo  od   perg                           variV    t   tm  d p gsc vd		             v1      dp  	 		 de di c1 v2 dp 			 	 de di c2 v3 dp  			 	 de di c3 v4 dp  				 de di c4 v5 dp  de di c5 f3    py xg hl Pic X
	AADD(aRegistros,{cPerg,"01","Filial de			?"," "," ","mv_ch1","C",6	,0,0,"G",""				,"mv_par01"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","","SM0"	,"","","","",""})
	AADD(aRegistros,{cPerg,"02","Filial atИ	  		?"," "," ","mv_ch2","C",6	,0,0,"G",""				,"mv_par02"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","","SM0"	,"","","","",""})
	AADD(aRegistros,{cPerg,"03","Matricula de		?"," "," ","mv_ch3","C",6	,0,0,"G",""				,"mv_par03"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","","SRA"	,"","","","",""})
	AADD(aRegistros,{cPerg,"04","Matricula atИ		?"," "," ","mv_ch4","C",6	,0,0,"G",""				,"mv_par04"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","","SRA"	,"","","","",""})
	AADD(aRegistros,{cPerg,"05","Centro de Custo de	?"," "," ","mv_ch5","C",12	,0,0,"G",""				,"mv_par05"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","","CTT"	,"","","","",""})
	AADD(aRegistros,{cPerg,"06","Centro Custo ate	?"," "," ","mv_ch6","C",12	,0,0,"G",""				,"mv_par06"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","","CTT"	,"","","","",""})
	AADD(aRegistros,{cPerg,"07","MЙs Corrente		?"," "," ","mv_ch7","D",8	,0,0,"G",""				,"mv_par07"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"08","SituaГЦo 			?"," "," ","mv_ch8","C",5	,0,0,"G","fSituacao()"	,"mv_par08"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"09","Categoria 			?"," "," ","mv_ch9","C",15	,0,0,"G","fCategoria()"	,"mv_par09"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"10","Mensagem 1 		?"," "," ","mv_cha","C",34	,0,0,"G",""				,"mv_par10"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"11","Mensagem 2 		?"," "," ","mv_chb","C",34	,0,0,"G",""				,"mv_par11"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"12","Mensagem 3 		?"," "," ","mv_chc","C",34	,0,0,"G",""				,"mv_par12"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"13","Mensagem PadrЦo1	?"," "," ","mv_chd","C",1	,0,0,"G",""				,"mv_par13"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"14","Mensagem PadrЦo2	?"," "," ","mv_che","C",1	,0,0,"G",""				,"mv_par14"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"15","Ordem		  		?"," "," ","mv_chf","N",01	,0,0,"C",""				,"mv_par15"	,"1. Matricula"	,"","","","","2. Nome"			,"","","","","3. C.Custo"		,"","","","","4. Desc C.Custo"	,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"16","Imprime     		?"," "," ","mv_chg","N",01	,0,0,"C",""				,"mv_par16"	,"1. Uma Via"	,"","","","","2. Duas Vias"		,"","","","",""					,"","","","",""					,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"17","Tipo        		?"," "," ","mv_chh","N",01	,0,0,"C",""				,"mv_par17"	,"1. Folha"		,"","","","","2. Adiantamento"	,"","","","","3. 1a Parc 13o"	,"","","","","4. 2a Pa137 13o"	,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"18","Apenas Lq Maior que?"," "," ","mv_chi","N",14	,2,0,"G",""				,"mv_par18"	,""				,"","","","",""					,"","","","",""					,"","","","",""					,"","","","",""	,"","","",""	,"","","","",""})
	AADD(aRegistros,{cPerg,"19","Tem Email ?"," "," ","mv_chj","N",01	,0,0,"C",""				,"mv_par19"	,"1. Sim"		,"","","","","2. NЦo"	,"","","","","3. Ambos"	,"","","","",""	,"","","","",""	,"","","",""	,"","","","",""})
	
	For i:=1 to Len(aRegistros)
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegistros[i,j])
		Next
		MsUnlock()
	Next
Endif

If !pergunte(cPerg,.t.)
	Return
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Parametros                                              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFlIni  := MV_PAR01
cFlFim  := MV_PAR02
cMAtIni := Alltrim(MV_PAR03)
cMatFim := Alltrim(MV_PAR04)
cCCIni  := MV_PAR05
cCCfim  := MV_PAR06
cMesCor := DTOS(MV_PAR07)
cSit    := MV_PAR08
cCat    := MV_PAR09
cMsg1   := MV_PAR10
cMsg2   := MV_PAR11
cMsg3   := MV_PAR12
cMsg1p  := Alltrim(MV_PAR13)
cMsg2p  := Alltrim(MV_PAR14)
nOrdem  := mv_par15
nVias   := mv_par16
nTipo   := Mv_Par17
nFilLiq := Mv_Par18
nemail   := mv_par19

ClI1   	:= 10   //40
ClI2   	:= 1780 //1600 //1630
LnI1    := 35
LinI    := 30

cBmp 	:= 	'lgmid' + sm0->m0_codigo + ".png" 
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fontes                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

oFt0106		:= TFont():New("Courier New"	,06,06,,.F.,,,,.T.,.F.)
oFt0108		:= TFont():New("Courier New"	,08,08,,.F.,,,,.T.,.F.)
oFt0106n	:= TFont():New("Courier New"	,06,06,,.T.,,,,.T.,.F.)
oFt0109n	:= TFont():New("Courier New"	,09,09,,.T.,,,,.T.,.F.)
oFt0110 	:= TFont():New("Courier New"	,10,10,,.F.,,,,.T.,.F.)
oFt0110n	:= TFont():New("Courier New"	,10,10,,.T.,,,,.T.,.F.)
oFt0112 	:= TFont():New("Courier New"	,12,12,,.F.,,,,.T.,.F.)
oFt0112n	:= TFont():New("Courier New"	,12,12,,.T.,,,,.T.,.F.)
oFt0115		:= TFont():New("Courier New"	,15,15,,.F.,,,,.T.,.F.)
oFt0115n	:= TFont():New("Courier New"	,15,15,,.T.,,,,.T.,.F.)
oFt0117		:= TFont():New("Courier New"	,17,17,,.F.,,,,.T.,.F.)
oFt0117n	:= TFont():New("Courier New"	,17,17,,.T.,,,,.T.,.F.)
oFt0120		:= TFont():New("Courier New"	,20,20,,.F.,,,,.T.,.F.)
oFt0120n	:= TFont():New("Courier New"	,20,20,,.T.,,,,.T.,.F.)

oFt0209		:= TFont():New("Tahoma"			,09,09,,.F.,,,,.T.,.F.)
oFt0209n	:= TFont():New("Tahoma"			,09,09,,.T.,,,,.T.,.F.)
oFt0210		:= TFont():New("Tahoma"			,10,10,,.F.,,,,.T.,.F.)
oFt0210n	:= TFont():New("Tahoma"			,10,10,,.T.,,,,.T.,.F.)
oFt0211		:= TFont():New("Tahoma"			,11,11,,.F.,,,,.T.,.F.)
oFt0211n	:= TFont():New("Tahoma"			,11,11,,.T.,,,,.T.,.F.)
oFt0214n 	:= TFont():New("Tahoma"			,11,11,,.T.,,,,.T.,.F.)

oFt0307n	:= TFont():New("Arial"			,07,07,,.T.,,,,.T.,.F.)
oFt0308n	:= TFont():New("Arial"			,08,08,,.T.,,,,.T.,.F.)
oFt0310 	:= TFont():New("Arial"			,10,10,,.F.,,,,.T.,.F.)
oFt0310n	:= TFont():New("Arial"			,10,10,,.T.,,,,.T.,.F.)
oFt0312 	:= TFont():New("Arial"			,12,12,,.F.,,,,.T.,.F.)
oFt0312n	:= TFont():New("Arial"			,12,12,,.T.,,,,.T.,.F.)
oFt0314		:= TFont():New("Arial"			,14,14,,.F.,,,,.T.,.F.)
oFt0314n	:= TFont():New("Arial"			,14,14,,.T.,,,,.T.,.F.)
oFt0316		:= TFont():New("Arial"			,16,16,,.F.,,,,.T.,.F.)
oFt0316n	:= TFont():New("Arial"			,16,16,,.T.,,,,.T.,.F.)
oFt0318		:= TFont():New("Arial"			,18,18,,.F.,,,,.T.,.T.)
oFt0318n	:= TFont():New("Arial"			,18,18,,.T.,,,,.T.,.T.)

oFt0412n	:= TFont():New("Times New Roman",12,12,,.T.,,,,.T.,.F.)
oFt0410n	:= TFont():New("Times New Roman",10,10,,.T.,,,,.F.,.F.)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Abrindo Tabelas                                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectarea("SRC")
DbSelectarea("SX6")
DbSelectarea("SRD")
DbSelectarea("SM0")
DbSelectarea("CTT")
DbSelectarea("SRJ")
DbSelectarea("SRV")
DbSelectarea("SRA")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria Objeto de Impressao                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrn := TMSPrinter():New()
oPrn:SetPaperSize(9) // 9=A4 1=Carta
oPrn:SetLandscape()             //Define que a impressao deve ser RETRATO//
oPrn:Setup()


Processa({|| OkProc()},"Imprimindo Folha ...")// Substituido pelo assistente de conversao do AP5 IDE em 17/02/01 ==>    Processa({|| Execute(OkProc)},"Adptando arquivo")



Static Function OkProc()
***************
Local ix
//здддддддддддддддддддддддддддддддддддддддддддд©
//ЁMonta Query Principal do Recibo de PagamentoЁ
//юдддддддддддддддддддддддддддддддддддддддддддды

cFiltro := "FROM "+RetSqlName("SRA")+" SRA "
If EMPTY(xFilial("CTT"))
	cFiltro += "JOIN "+RetSqlName("CTT")+" CTT ON CTT_FILIAL = '  ' AND CTT_CUSTO = RA_CC "
ELSE
	cFiltro += "JOIN "+RetSqlName("CTT")+" CTT ON CTT_FILIAL = RA_FILIAL AND CTT_CUSTO = RA_CC "
ENDIF
If EMPTY(xFilial("SRJ"))
	cFiltro += " JOIN "+RetSqlName("SRJ")+" SRJ ON RJ_FILIAL = '  ' AND RJ_FUNCAO = RA_CODFUNC "
ELSE
	cFiltro += " JOIN "+RetSqlName("SRJ")+" SRJ ON RJ_FILIAL = RA_FILIAL AND RJ_FUNCAO = RA_CODFUNC "
ENDIF

cFiltro += " WHERE SRA.D_E_L_E_T_ <> '*' AND CTT.D_E_L_E_T_ <> '*'  AND SRJ.D_E_L_E_T_ <> '*' "
cFiltro += " AND RA_FILIAL BETWEEN '"+cFlIni+"' AND '"+cFlFim+"' "
cFiltro += " AND RA_MAT BETWEEN '"+cMAtIni+"' AND '"+cMatFim+"' "
cFiltro += " AND RA_CC BETWEEN '"+cCCIni+"' AND '"+cCCfim+"' "

cTSit := ""
cTSep := ""
FOR ix:= 1 TO LEN(cSit)
	cTSit := cTSit+cTSep+"'"+SUBS(cSit,ix,1)+"'"
	cTSep := ","
NEXT
cFiltro += " AND RA_SITFOLH IN ("+cTSit+") "

cTSit := ""
cTSep := ""
FOR ix:= 1 TO LEN(cCat)
	cTSit := cTSit+cTSep+"'"+SUBS(cCat,ix,1)+"'"
	cTSep := ","
NEXT
cFiltro += " AND RA_CATFUNC IN ("+cTSit+") "

if nemail == 1 
cFiltro += " AND RA_EMAIL <> ' ' "
elseif nemail == 2 
cFiltro += " AND RA_EMAIL = ' ' "
endif


cOrder := " ORDER BY "
If nOrdem == 1
	cOrder += "RA_FILIAL,RA_MAT "
ElseIf nOrdem == 2
	cOrder += "RA_FILIAL,RA_NOME "
ElseIf nOrdem == 3
	cOrder += "RA_FILIAL,RA_CC,RA_MAT "
ElseIf nOrdem == 4
	cOrder += "RA_FILIAL,CTT_DESC01,RA_MAT "
Endif

nQtdReg := 0
cQuery := "SELECT COUNT(*) AS QTD "
cQuery += cFiltro
if !empty(Select("TRBRA"))
	dbSelectArea("TRBRA")
	dbCloseArea()
endif
TCQuery cQuery NEW ALIAS "TRBRA"   



TRBRA->(dbGotop())

nQtdReg := TRBRA->(QTD)

cQuery := " SELECT RA_FILIAL,RA_MAT,RA_NOME,RA_ENDEREC,RA_BAIRRO,RA_MUNICIP,RA_CEP,RA_ADMISSA,RA_CODFUNC,RJ_DESC,RA_CC,CTT_DESC01,RA_NUMCP,RA_NASC,RA_BCDEPSA,RA_CTDEPSA,RA_SALARIO "
cQuery += cFiltro
cQuery += cOrder  

//memowrite("C:\folha.txt", cQuery)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё DEBUG SQL      INICIO                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aDest := FCREATE('ReciboSRA.SQL', 0)
FWRITE(aDest,cQuery)
FClose(aDest)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё	DEBUG SQL      FINAL                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

if !empty(Select("TRBRA"))
	dbSelectArea("TRBRA")
	dbCloseArea()
endif
TCQuery cQuery NEW ALIAS "TRBRA"

TCSETFIELD("TRBRA","RA_ADMISSA","D")
TCSETFIELD("TRBRA","RA_NASC","D")


TRBRA->(dbGotop())

PROCREGUA(nQtdReg)

aEmpCab  := {}
aFuncCab := {}
aFuncMov := {}
aFuncTot := {}
aFuncRod := {}
aFuncMen := {}

While TRBRA->(!Eof())
	
	If len(aFuncCab) < 2
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Coleta de dados do Movimento,Totais e Rodape        	        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		xTmpMov := {}
		xTmpTot := {}
		xTmpRop := {}
		
		
		buscaMov(@xTmpMov,@xTmpTot,@xTmpRop)
		
		If len(xTmpMov) == 0
			TRBRA->(dbskip())
			loop
		endif
		
		// Atualiza matriz de movimento
		AADD(aFuncMov,xTmpMov)
		IF nVias == 2
			AADD(aFuncMov,xTmpMov)
		ENDIF
		
		// Atualiza matriz de Totais
		AADD(aFuncTot,xTmpTot)
		IF nVias == 2
			AADD(aFuncTot,xTmpTot)
		ENDIF
		
		
		// Atualiza matriz de rodape
		AADD(aFuncRod,xTmpRop)
		IF nVias == 2
			AADD(aFuncRod,xTmpRop)
		ENDIF
		
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Coleta de dados da empresa                       	         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		ncodEmp := SM0->M0_CODIGO
		aAreaM0 := SM0->(GETAREA())
		SM0->(DBSETORDER(1))
		xTemp := {}
		IF SM0->(DBSEEK(ncodEmp+TRBRA->RA_FILIAL))
			AADD(xTemp,SM0->M0_CODIGO)  	// [1] CODIGO DA EMPRESA
			AADD(xTemp,SM0->M0_CODFIL)  	// [2] CODIGO DA FILIAL
			AADD(xTemp,SM0->M0_NOMECOM) 	// [3] NOME     DA EMPRESA
			AADD(xTemp,SM0->M0_CGC)     	// [4] CGC      DA EMPRESA
			IF nTipo == 1 //. Folha
				AADD(xTemp,"DEMONSTRATIVO DE FOLHA DE PAGAMENTO")
				AADD(XTemp,SUBSTR(cMesCor,5,2) +"/"+SUBSTR(cMesCor,1,4))
			ElseIF nTipo == 2 //. Adiantamento
				AADD(xTemp,"DEMONSTRATIVO DE ADIANTAMENTO")
				AADD(XTemp,SUBSTR(cMesCor,5,2) +"/"+SUBSTR(cMesCor,1,4))
			ElseIF nTipo == 3 //. 1a Parc 13o
				AADD(xTemp,"DEMONSTRATIVO DE 13o 1a PARCELA")
				AADD(XTemp,"13/"+SUBSTR(cMesCor,1,4))
			ElseIF nTipo == 4 //. 2a Parc 13o
				AADD(xTemp,"DEMONSTRATIVO DE 13o 2a PARCELA")
				AADD(XTemp,"13/"+SUBSTR(cMesCor,1,4))
			Endif
		ELSE
			AADD(xTemp,space(02))  		// [1] CODIGO DA EMPRESA
			AADD(xTemp,space(02))  		// [2] CODIGO DA FILIAL
			AADD(xTemp,space(50)) 		// [3] NOME     DA EMPRESA
			AADD(xTemp,space(14))     	// [4] CGC      DA EMPRESA
			AADD(xTemp,space(35))     	// [5] DESCRICAO DO RECIBO
			AADD(xTemp,space(07))     	// [6] REFERENCIA
		ENDIF
		SM0->( RESTAREA(aAreaM0) )
		
		AADD(aEmpCab,xTemp)
		IF nVias == 2
			AADD(aEmpCab,xTemp)
		ENDIF
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Coleta de dados do Funcionario                   	        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		xTemp := {}
		aadd(xTemp,TRBRA->RA_FILIAL)  	//[01]
		aadd(xTemp,TRBRA->RA_MAT)      	//[02]
		aadd(xTemp,TRBRA->RA_NOME)		//[03]
		aadd(xTemp,ALLTRIM(SM0->M0_ENDCOB))	//[04]
		aadd(xTemp,ALLTRIM(SM0->M0_BAIRCOB))	    //[05]
		aadd(xTemp,ALLTRIM(SM0->M0_CIDCOB))  	//[06]
		aadd(xTemp,ALLTRIM(SM0->M0_CEPCOB))  	//[07]
		//aadd(xTemp,TRBRA->RA_ENDEREC)	//[04]
		//aadd(xTemp,TRBRA->RA_BAIRRO)	//[05]
		//aadd(xTemp,TRBRA->RA_MUNICIP)	//[06]
		//aadd(xTemp,TRBRA->RA_CEP)		//[07]
		aadd(xTemp,TRBRA->RA_ADMISSA)	//[08]
		aadd(xTemp,TRBRA->RA_CODFUNC)	//[09]
		aadd(xTemp,TRBRA->RJ_DESC)		//[10]
		aadd(xTemp,TRBRA->RA_CC)		//[11]
		aadd(xTemp,TRBRA->CTT_DESC01)	//[12]
		aadd(xTemp,TRBRA->RA_NUMCP)		//[13]
		
		aadd(xTemp,TRBRA->RA_BCDEPSA)  	//[14]
		aadd(xTemp,TRBRA->RA_CTDEPSA)	//[15]
		
		AADD(aFuncCab,xTemp)
		IF nVias == 2
			AADD(aFuncCab,xTemp)
		ENDIF
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Coleta de dados da Mensagem                        	         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		xTemp := buscaMen()
		AADD(aFuncMen,xTemp)
		IF nVias == 2
			AADD(aFuncMen,xTemp)
		ENDIF
		
		
	endif
	
	If Len(aFuncCab) == 2
		
		ImpRec(2)
		
		aEmpCab  := {}
		aFuncCab := {}
		aFuncMov := {}
		aFuncRod := {}
		aFuncTot := {}
		aFuncMen := {}
		
	endif
	
	TRBRA->(dbskip())
	
End

If Len(aFuncCab) == 1
	ImpRec(1)
endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Finaliza                                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrn:EndPage()  // fim de pagina
DbCloseArea("SRC")
DbCloseArea("SRD")
DbCloseArea("SM0")
DbCloseArea("CTT")
DbCloseArea("SRJ")
DbCloseArea("SRV")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё mostra a pagina
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

oPrn:Preview()

Return


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁImpRec    ╨Autor  ЁMicrosiga           ╨ Data Ё  07/07/10   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Imprime recibo de pagamento                                ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function ImpRec(pQtd)

oPrn:StartPage() 			//Inicia uma nova pagina
MontaRec(pQtd)
ImpDados(pQtd)
oPrn:EndPage()


Return(.t.)


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁMontaRec  ╨Autor  ЁMicrosiga           ╨ Data Ё  07/07/10   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Imprime o LayOut do Recibo                                 ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function MontaRec(pQtd)
Local ix
For ix := 1 to pQtd
	
	ColI1 := if(ix == 1,ClI1,ClI2)
	
	
	//здддддддддддддддддд©
	//ЁContorno PrincipalЁ
	//юдддддддддддддддддды
	oPrn:Box(LinI ,ColI1 ,LinI+2300, ColI1+1530)	// Contorno Geral  
	
	
   
	
   //	oPrn:SayBitmap( LinI ,ColI1,GetSrvProfString("STARTPATH","")+cbnp,150, 70 ) //LinI+1500, ColI1+700 )
	
	//зддддддддддддддддддддддддддддддддддд©
	//ЁBloco 1 - Titulo e Logo da Empresa Ё
	//юддддддддддддддддддддддддддддддддддды
	oPrn:Box(LinI ,ColI1 ,LinI+0110, ColI1+1530) // Desenha Contorno do Titulo
	
	//зддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 2 - Nome da Empresa e Referencia Ё
	//юддддддддддддддддддддддддддддддддддддддды
	oPrn:Box( LinI+110		, ColI1			, LinI+200	, ColI1+1300)	//	Contorno Empresa
	cTexto := "EMPRESA"
	oPrn:say( LinI+115	 	, ColI1+20		, cTexto	, oFt0108)		//	Empresa      
	
	oPrn:Box( LinI+110		, ColI1+900		, LinI+200	, ColI1+1300)	//	Contorno cnpj
	cTexto := "CNPJ"
	oPrn:say( LinI+115		, ColI1+900+20 	, cTexto	, oFt0108)		//cnpj
	
	
	//--------------------------------------------------------------------------------------------------
	oPrn:Box( LinI+110		, ColI1+1300   	, LinI+200	, ColI1+1530)	//	Contorno Referencia
	cTexto := "REFERйNCIA"
	oPrn:say( LinI+115		, ColI1+1300+20	, cTexto	, oFt0108)		//	REferencia  
	
	//--------------------------------------------------------------------------------------------------
	oPrn:Box( LinI+200		, ColI1+1300	, LinI+290	, ColI1+1530)	//	Contorno CEP
	cTexto := "CEP"
	oPrn:say( LinI+205		, ColI1+1300+20	, cTexto	, oFt0108)		//	CEP       
	
	
	//здддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 4 - Endereco, Cidade e Cep do Funcionario Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддды  
	
	//290 295
	oPrn:Box( LinI+200		, ColI1			, LinI+290	, ColI1+900)	//	Contorno Endereco
	cTexto := "ENDEREгO"
	oPrn:say( LinI+205		, ColI1+20 		, cTexto	, oFt0108)		//ENDERECO                                   [
	//--------------------------------------------------------------------------------------------------
	oPrn:Box( LinI+200		, ColI1+900		, LinI+290	, ColI1+1300)	//	Contorno CIDADE
	cTexto := "CIDADE"
	oPrn:say( LinI+205		, ColI1+900+20 	, cTexto	, oFt0108)		//CIDADE

	
	//здддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 3 - Matricula e Nome do funcionario Ё
	//юдддддддддддддддддддддддддддддддддддддддддды  
	
	//200 205
	oPrn:Box(LinI+290		, ColI1			, LinI+380	, ColI1+205)						//	Contorno Matricula
	cTexto := "MATRICULA"
	oPrn:say(LinI+295		, ColI1+20		, cTexto	, oFt0108)						//MATRICULA
	
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+290		, ColI1+205		, LinI+380	, ColI1+1530)				//	Contorno Nome
	cTexto := "NOME"
	oPrn:say(LinI+295		, ColI1+205+20 	, cTexto	, oFt0108)					//NOME
	

	
	//здддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 5 - Admissao, Funcao, CC, CTPS      Ё
	//юдддддддддддддддддддддддддддддддддддддддддды
	
	oPrn:Box(LinI+380		, ColI1			, LinI+470	, ColI1+205)			//	Contorno Dta Admissao
	cTexto := "ADMISSцO"
	oPrn:say(LinI+385		, ColI1+20		, cTexto	, oFt0108)		//	DATA ADMISSAO
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+380		, ColI1+205 	, LinI+470	, ColI1+740)			//	Contorno Cargo
	cTexto := "FUNCAO"
	oPrn:say(LinI+385		, ColI1+205+25 	, cTexto	, oFt0108)		//	CARGO
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+380		, ColI1+740			, LinI+470	, ColI1+1530)	// Contorno C. CUSTO
	cTexto := "C.CUSTO"
	oPrn:say(LinI+385		, ColI1+750+20 		, cTexto	, oFt0108)		// C. CUSTO
	//--------------------------------------------------------------------------------------------------
   //	oPrn:Box(LinI+380		, ColI1+1300		, LinI+470	, ColI1+1530)			// Contorno CTPS
   //	cTexto := "CTPS"
	//oPrn:say(LinI+385		, ColI1+1300+20		, cTexto	, oFt0108)		// CTPS
	
	//здддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 5 - Admissao, Funcao, CC, CTPS      Ё
	//юдддддддддддддддддддддддддддддддддддддддддды
	oPrn:Box(LinI+470		, ColI1				, LinI+530		, ColI1+100)//	Contorno COD
	cTexto := "CсD"
	oPrn:say(LinI+470+20	, ColI1+20			, cTexto		, oFt0108)	//COD VERBA
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+470		, ColI1+100			, LinI+530		, ColI1+740)//	Contorno DESCRICAO
	cTexto := "DESCRIгцO"
	oPrn:say(LinI+470+20	, ColI1+100+20		, cTexto		, oFt0108)	//DESCRICAO
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+470		, ColI1+740			, LinI+530		, ColI1+870)//	Contorno ref.
	cTexto := "REF."
	oPrn:say(LinI+470+20	, ColI1+740+20		, cTexto		, oFt0108)	//REFERENTE
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+470		, ColI1+870		    , LinI+530		, ColI1+1200)//	Contorno Vencimento
	cTexto := "PROVENTOS"
	oPrn:say(LinI+470+20	, ColI1+870+20 		, cTexto		, oFt0108)	//VENCIMENTO
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+470		, ColI1+1200		, LinI+530		, ColI1+1530)//	Contorno DESCONTO
	cTexto := "DESCONTOS"
	oPrn:say(LinI+470+20	, ColI1+1200+20		, cTexto		, oFt0108)	//DESCONTO
	
	//--------------------------------------------------------------------------------------------------
	
	oPrn:Box(LinI+530		, ColI1				, LinI+1800, ColI1+100)//	Contorno GRADE CODIGO
	oPrn:Box(LinI+530		, ColI1+100			, LinI+1800, ColI1+740)//	Contorno GRADE DESCRICAO
	oPrn:Box(LinI+530		, ColI1+740			, LinI+1800, ColI1+870)//	Contorno GRADE REFERENCIA
	oPrn:Box(LinI+530		, ColI1+870 		, LinI+1800, ColI1+1200)//	Contorno GRADE VENCIMENTO
	oPrn:Box(LinI+530		, ColI1+1200		, LinI+1800, ColI1+1530)//	Contorno GRADE DESCONTOS
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 6 - Mensagem,Total de Proventos e Total de Descontos Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	//oPrn:Box(LinI+1800	, ColI1     		, LinI+2160, ColI1+870)		// Contorno GRADE Mensagem
	//cTexto := "Mensagem"
	//oPrn:say(LinI+1800+20	, ColI1+20  		, cTexto	, oFt0108)
	
	
	oPrn:Box(LinI+1800		, ColI1     		, LinI+2000, ColI1+870)		// Contorno GRADE Mensagem
  	cTexto := "DECLARO TER RECEBIDO A IMPORTANCIA LIQUIDA  DESCRIMINADA NESTE RECIBO"
   	oPrn:say(LinI+2000+10	, ColI1+60 		, cTexto	, oFt0108)
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+1800		, ColI1+870    		, LinI+1900 , ColI1+1200)	// Contorno GRADE Proventos
	cTexto := "Total de Proventos"
	oPrn:say(LinI+1800+20	, ColI1+870+20		, cTexto	, oFt0108)
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+1800		, ColI1+1200   		, LinI+1900 , ColI1+1530) 	// Contorno GRADE Descontos
	cTexto := "Total de Descontos"
	oPrn:say(LinI+1800+20	, ColI1+1200+20		, cTexto	, oFt0108)
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 7 - Total Liquido                                    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oPrn:Box(LinI+1900		, ColI1+870    		, LinI+2000 , ColI1+1530)//	Contorno GRADE REFERENCIA
	cTexto := "Total Liquido"
	oPrn:say(LinI+1900+20	, ColI1+870+20		, cTexto	, oFt0108)
	
	//oPrn:Box(LinI+1980		, ColI1    		, LinI+2160 , ColI1+1530)//	Contorno GRADE REFERENCIA
	cTexto := "_____/_____/_____           ____________________________ "
	oPrn:say(LinI+2090, ColI1+05		, cTexto	, oFt0108)
	
	cTexto := "      Data                        Assinatura         "
	oPrn:say(LinI+2120, ColI1+05		, cTexto	, oFt0108)
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 8 - SALARIO BASE,SAL. CONTR. INSS, BASE CALC. FGTS,FGTS DO MйS,BASE CALC. IRRF,FAIXA IRRF Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	oPrn:Box(LinI+2160		, ColI1   			, LinI+2250 , ColI1+255)//	Contorno GRADE REFERENCIA
	cTexto := "SALARIO BASE"
	oPrn:say(LinI+2155+20	, ColI1+20 		    ,  cTexto	, oFt0108)	// SALARIO BASE
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+2160		, ColI1+255   		, LinI+2250 , ColI1+510)//	Contorno GRADE REFERENCIA
	cTexto := "SAL.CTB.INSS"
	oPrn:say(LinI+2155+20	, ColI1+255+20 		, cTexto, oFt0108)	// SAL. CNTR. INSS
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+2160		, ColI1+510   		, LinI+2250 , ColI1+765)//	Contorno GRADE REFERENCIA
	cTexto := "BS.CALC.FGTS"
	oPrn:say(LinI+2155+20	, ColI1+510+20 		, cTexto	, oFt0108)	// BASE CALC. FGTS
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+2160		, ColI1+765   		, LinI+2250 , ColI1+1020)//	Contorno GRADE REFERENCIA
	cTexto := "FGTS DO MйS"
	oPrn:say(LinI+2155+20	, ColI1+765+20		, cTexto, oFt0108)	// FGTS DO MйS
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+2160		, ColI1+1020   		, LinI+2250 , ColI1+1275)//	Contorno GRADE REFERENCIA
	cTexto := "BS.CALC.IRRF"
	oPrn:say(LinI+2155+20	, ColI1+1020+20 	, cTexto, oFt0108)	// BASE CALC. IRRF
	//--------------------------------------------------------------------------------------------------
	oPrn:Box(LinI+2160		, ColI1+1275   		, LinI+2250 , ColI1+1530)//	Contorno GRADE REFERENCIA
	cTexto := "FAIXA IRRF"
	oPrn:say(LinI+2155+20	, ColI1+1275+20		, cTexto, oFt0108)	// FAIXA IRRF
	
	
	//здддддддддддддддддддддддддддддддд©
	//ЁBloco 9 - Banco Agencia e Conta Ё
	//юдддддддддддддддддддддддддддддддды
	
	
	//cTexto := SRA->RA_BCDEPSA + SPACE(2) +SUBSTR(SRA->RA_BCDEPSA,4,5) +SPACE(2)+SRA->RA_CTDEPSA
	//cTexto := SUBSTR(SRA->RA_BCDEPSA,1,3) + SPACE(2) +SUBSTR(SRA->RA_BCDEPSA,4,5) +SPACE(2)+SRA->RA_CTDEPSA
	//oPrn:say(LinI+2265		, ColI1+20 , cTexto, oFt0110)	// BANCO/AGENICA/CONTA
	
Next

Return(.t.)


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁImpDados  ╨Autor  ЁMicrosiga           ╨ Data Ё  07/07/10   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Imprime o LayOut do Recibo                                 ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function ImpDados(pQtd)
Local ij,ix

For ix := 1 to pQtd
	
	ColI1 := if(ix == 1,ClI1,ClI2)
	
	//зддддддддддддддддддддддддддддддддддд©
	//ЁBloco 1 - Titulo e Logo da Empresa Ё
	//юддддддддддддддддддддддддддддддддддды
	cTexto := cTexto := aEmpCab[ix,5]
  //	oPrn:say(LinI+30, ColI1+15, cTexto, oFt0214n)  // Descricao do Recimo
	//                                     H     V
  //	oPrn:SayBitmap(LinI+2,ColI1+1300,cBmp, 200,110 ) 
    oPrn:SayBitmap(LinI+2,ColI1 + 20,cBmp, 350,100 ) 
  	oPrn:say(LinI+50, ColI1+400, cTexto, oFt0214n)  // Descricao do Recimo
	
	//зддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 2 - Nome da Empresa e Referencia Ё
	//юддддддддддддддддддддддддддддддддддддддды
	cTexto := aEmpCab[ix,3]
	oPrn:say( LinI+115+40	, ColI1+20		, cTexto	, oFt0310n)		// 	ESCREVE NOME EMPRESA      
	
	//--------------------------------------------------------------------------------------------------
	cTexto := aEmpCab[ix,4]
	oPrn:say( LinI+115+40	, ColI1+900+40	, cTexto	, oFt0310n)		// 	ESCREVE CNPJ
	//--------------------------------------------------------------------------------------------------
	cTexto := aEmpCab[ix,6]
	oPrn:say( LinI+115+40	, ColI1+1300+20	, cTexto	, oFt0310n)		// 	ESCREVE referencia 
	
	//здддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 4 - Endereco, Cidade e Cep do Funcionario Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддды   
	//295
	cTexto := Alltrim(aFuncCab[ix,04]) + '  -  '+Alltrim(aFuncCab[ix,05])
	oPrn:say( LinI+205+40	, ColI1+20		, cTexto	, oFt0310n)		// ESCREVE ENDEREгO
	//--------------------------------------------------------------------------------------------------
	cTexto := Alltrim(aFuncCab[ix,06])
	oPrn:say( LinI+205+40	, ColI1+900+40	, cTexto	, oFt0310n)		// 	ESCREVE CIDADE
	//--------------------------------------------------------------------------------------------------
	cTexto := Alltrim(aFuncCab[ix,07])
	oPrn:say( LinI+205+40	, ColI1+1300+20	, cTexto	, oFt0310n)		// 	ESCREVE CEP 
	
	
	//здддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 3 - Matricula e Nome do funcionario Ё
	//юдддддддддддддддддддддддддддддддддддддддддды 
	//205
	cTexto := aFuncCab[ix,02]
	oPrn:say(LinI+295+40	, ColI1+20		, cTexto	, oFt0310n)					// ESCREVE matricula
	//--------------------------------------------------------------------------------------------------
	cTexto := aFuncCab[ix,03]
	oPrn:say(LinI+295+40	, ColI1+205+20	, cTexto	, oFt0310n)				// ESCREVE nome
	

	
	//здддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 5 - Admissao, Funcao, CC, CTPS      Ё
	//юдддддддддддддддддддддддддддддддддддддддддды
	cTexto := DtoC(aFuncCab[ix,08])
	oPrn:say(LinI+385+40	, ColI1+20		, cTexto	, oFt0310n)		// 	ESCREVE DTA ADMISSAO
	//--------------------------------------------------------------------------------------------------
	cTexto := Alltrim(aFuncCab[ix,10])
	if len(cTexto) <= 30
	oPrn:say(LinI+385+40	, ColI1+205+25		, cTexto	, oFt0310n)		// ESCREVE CARGO
	else
	oPrn:say(LinI+385+40	, ColI1+205+25		, cTexto	, oFt0310n)		// ESCREVE CARGO
	endif
	//--------------------------------------------------------------------------------------------------
	cTexto := Alltrim(aFuncCab[ix,12])
	if len(cTexto) <= 30
	oPrn:say(LinI+385+40	, ColI1+750+25		, cTexto	, oFt0310n)		// ESCREVE C. CUSTO
	else
	oPrn:say(LinI+385+40	, ColI1+750+25		, cTexto	, oFt0310n)		// ESCREVE C. CUSTO
	endif
	//--------------------------------------------------------------------------------------------------
	//cTexto := Alltrim(aFuncCab[ix,13])
	//oPrn:say(LinI+385+40	, ColI1+1300+20		, cTexto	, oFt0310n)		// ESCREVE CTPS
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 6 - Verba,Descricao,Referencia,Provento e Desconto Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For ij := 1 to len(aFuncMov[ix])
		
		If ij > 1
			nIncL := LnI1
			nIncl := nIncl * (ij-1)
		Else
			nIncL := 0
		EndIf
		
		
		cTexto := aFuncMov[ix,ij,1]
		oPrn:say( LinI+530+nIncL	, ColI1+20 		, cTexto		, oFt0109n)	// ESCREVE COD VERBA
		//--------------------------------------------------------------------------------------
		cTexto := aFuncMov[ix,ij,2]
		oPrn:say( LinI+530+nIncL	, ColI1+100+20	, cTexto	, oFt0109n)	// ESCREVE VERBA
		//--------------------------------------------------------------------------------------
		cTexto := Transform(aFuncMov[ix,ij,4],'@E 999.99')
		oPrn:say( LinI+530+nIncL	, ColI1+725+20	, cTexto	, oFt0109n)	// ESCREVE REFERENTE
		//--------------------------------------------------------------------------------------
		cTexto := Transform(aFuncMov[ix,ij,5],'@E 999,999.99')
		If aFuncMov[ix,ij,3] == '1'
			oPrn:say( LinI+530+nIncL	, ColI1+900+50	, cTexto	, oFt0109n)	// ESCREVE Provento
		Else
			oPrn:say( LinI+530+nIncL	, ColI1+1250+50	, cTexto	, oFt0109n)	// ESCREVE desconto
		EndIf
		
	Next
	
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 7 - Mensagem                                         Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For ij := 1 to len(aFuncMen[ix])
		If ij > 1
			nIncL := LnI1
			nIncl := nIncl * (ij-1)
		Else
			nIncL := 0
		EndIf
		cTexto := aFuncMen[ix,ij]
		oPrn:say( LinI+1800  + nIncL	, ColI1+20 		, cTexto		, oFt0109n)	// ESCREVE mensagem
	Next
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 7 - Total de Proventos e Total de Descontos          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	//--------------------------------------------------------------------------------------------------
	cTexto := transform(aFuncTot[ix,1],"@E 999,999.99")
	oPrn:say(LinI+1800+50	, ColI1+870+40		, cTexto	, oFt0214n)		// ESCREVE Provento
	//--------------------------------------------------------------------------------------------------
	cTexto := transform(aFuncTot[ix,2],"@E 999,999.99")
	oPrn:say(LinI+1800+50	, ColI1+1200+40		, cTexto	, oFt0214n)		// ESCREVE desconto
	//--------------------------------------------------------------------------------------------------
	cTexto := transform(aFuncTot[ix,3],"@E 999,999.99")
	oPrn:say(LinI+1900+50	, ColI1+870+40		, cTexto	, oFt0214n )	// ESCREVE LIQUIDO
	
	
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁBloco 9 - SALARIO BASE,SAL. CONTR. INSS, BASE CALC. FGTS,FGTS DO MйS,BASE CALC. IRRF,FAIXA IRRF Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	cTexto := Transform(aFuncRod[ix,1],'@E 999,999.99')
	oPrn:say(LinI+2160+50	, ColI1+60 		    ,  cTexto	, oFt0310n)		// SALARIO BASE
	//--------------------------------------------------------------------------------------------------
	cTexto := Transform(aFuncRod[ix,2],'@E 999,999.99')
	oPrn:say(LinI+2160+50	, ColI1+255+60 		, cTexto, oFt0310n)			// SAL. CNTR. INSS
	//--------------------------------------------------------------------------------------------------
	cTexto := Transform(aFuncRod[ix,3],'@E 999,999.99')
	oPrn:say(LinI+2160+50	, ColI1+510+60 		, cTexto	, oFt0310n)	// BASE CALC. FGTS
	//--------------------------------------------------------------------------------------------------
	cTexto := Transform(aFuncRod[ix,4],'@E 999,999.99')
	oPrn:say(LinI+2160+50	, ColI1+765+60		, cTexto, oFt0310n)	// FGTS DO MйS
	//--------------------------------------------------------------------------------------------------
	cTexto := Transform(aFuncRod[ix,5],'@E 999,999.99')
	oPrn:say(LinI+2160+50	, ColI1+1020+60 	, cTexto, oFt0310n)	// BASE CALC. IRRF
	//--------------------------------------------------------------------------------------------------
	cTexto := Transform(aFuncRod[ix,6],'@E 999,999.99')
	oPrn:say(LinI+2160+50	, ColI1+1275+60		, cTexto, oFt0310n)	// FAIXA IRRF
	
	//здддддддддддддддддддддддддддддддд©
	//ЁBloco 10- Banco Agencia e Conta Ё
	//юдддддддддддддддддддддддддддддддды
	
	cTexto := "BANCO: " + SUBSTR(aFuncCab[ix,14],1,3) + " " + alltrim(posicione("SA6", 1, xFilial("SA6") + SUBSTR(aFuncCab[ix,14],1,3), "A6_NOME" ) ) +  SPACE(2)+  "AGENCIA: " + SUBSTR(aFuncCab[ix,14],4,5) +SPACE(2)+ "CONTA: " + aFuncCab[ix,15]
	oPrn:say(LinI+2265		, ColI1+20 , cTexto, oFt0110)	// BANCO/AGENICA/CONTA
	
Next

Return(.t.)


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁbuscaMen  ╨Autor  ЁMicrosiga           ╨ Data Ё  07/07/10   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Busca Mensagen                                             ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function buscaMen()
Local aRet  := {}
Local aTemp := {}
Local ix

If FPHIST82(TRBRA->RA_FILIAL,"06","  " + cMsg1p) .and. (!Empty(cMsg1p))
	AADD(aTemp,Left(SRX->RX_TXT,30))
EndIf
If FPHIST82(TRBRA->RA_FILIAL,"06","  " + cMsg2p) .and. (!Empty(cMsg2p))
	AADD(aTemp,Left(SRX->RX_TXT,30))
EndIf
If !Empty(cMsg1)
	AADD(aTemp,cMsg1)
EndIf
If !Empty(cMsg2)
	AADD(aTemp,cMsg2)
EndIF
If !Empty(cMsg3)
	AADD(aTemp,cMsg3)
EndIf
If SubStr(dtos(TRBRA->RA_NASC),5,2) = SUBSTR(cMesCor,5,2)
	AADD(aTemp," ..:: FELIZ ANIVERSаRIO !! ::..")
End
ix := len(aTemp)
While ix < 6
	AADD(aTemp,"")
	ix++
End

//aadd(aRet,aTemp)

Return(aTemp)




/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁbuscaMov  ╨Autor  ЁMicrosiga           ╨ Data Ё  07/07/10   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Busca movimento do Funcionario                             ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function buscaMov(pTmpMov,pTmpTot,pTmpRop)
Local aRet  := .t.
Local aTempM := {}
Local aTempT := {}
Local aTempR := {}
Local nTProv := 0
Local nTDesc := 0
Local nTLqdo := 0

//иммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╩
//╨зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©╨
//╨ЁTipo == 1 DEMOSTRATIVO DE FOLHA DE PAGAMENTO                       Ё╨
//╨юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╨
//хммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪

If nTipo == 1
	
	//зддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё  Movimento Mensal                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддды
	
	If SUBSTR(cMesCor,1,6) == Right(GetMv("MV_FOLMES"),6)
		cQuery := " SELECT RC_MAT,RC_PD,RV_DESC,RC_HORAS,RC_VALOR, RV_TIPOCOD,RV_CODFOL "
		cQuery += " FROM "+RetSqlName("SRC")+" SRC "
		If Empty(xFilial("SRV"))
			cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_COD = RC_PD "
		Else
			cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_FILIAL = RC_FILIAL AND RV_COD = RC_PD "
		Endif
		cQuery += " WHERE SRC.D_E_L_E_T_ = ' ' "
		cQuery += " AND SRV.D_E_L_E_T_ = ' ' "
		cQuery += " AND RC_FILIAL = '"+ TRBRA->RA_FILIAL +"' "
		cQuery += " AND RC_MAT = '"+TRBRA->RA_MAT+"'"  
		cQuery += " AND ( RC_ROTEIR = 'FOL' OR RC_ROTEIR = 'AUT'   )  "
		//cQuery += " RC_DATA <> ' '"+ sDester
		cQuery += " ORDER BY RC_MAT,RV_TIPOCOD,RC_PD "
		
		if !empty(Select("TRBMV"))
			dbSelectArea("TRBMV")
			dbCloseArea()
		endif
		TCQuery cQuery NEW ALIAS "TRBMV"
		
		//TCSETFIELD("TRBRA","RA_ADMISSA","D")
		//TCSETFIELD("TRBRA","RA_NASC","D")
		
		TRBMV->(dbGotop())
		nTProv := 0
		nTDesc := 0
		nTLqdo := 0
		
		nRSALBASE := 0
		nRINSS    := 0
		nRBSFGTS  := 0
		nRFGTSMES := 0
		nRBSIRRF  := 0
		nRFXIRRF  := 0
		
		
		While TRBMV->(!Eof())
			
			
			//зддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Movimento                                     Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддды
			If TRBMV->RV_TIPOCOD $ '1_2'
				aTemp := {}
				aadd(aTemp,TRBMV->RC_PD)
				aadd(aTemp,TRBMV->RV_DESC)
				aadd(aTemp,TRBMV->RV_TIPOCOD)
				aadd(aTemp,TRBMV->RC_HORAS)
				aadd(aTemp,TRBMV->RC_VALOR)
				aadd(pTmpMov,aTemp)
			Endif
			//зддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё  Totais                                       Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддды
			If TRBMV->RV_TIPOCOD == '1' // Provento
				nTProv += TRBMV->RC_VALOR
			ElseIf TRBMV->RV_TIPOCOD == '2' // Desconto
				nTDesc += TRBMV->RC_VALOR
			endif
			
			//зддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё  Rodape                                       Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддды
			IF TRBMV->RV_CODFOL $ '0318_'  // Salario Base
				//nRSALBASE += TRBMV->RC_VALOR
			ElseIf 	TRBMV->RV_CODFOL $ '0013_'  // Salario Cont INSS
				nRINSS    += TRBMV->RC_VALOR
			ElseIf 	TRBMV->RV_CODFOL $ '0017_0293_0022'  // Base FGTS
				nRBSFGTS  += TRBMV->RC_VALOR
			ElseIf 	TRBMV->RV_CODFOL $ '0018_0119_'  // FGTS Mes
				nRFGTSMES += TRBMV->RC_VALOR
			ElseIf 	TRBMV->RV_CODFOL $ '0015_'  // Base IRRF
				nRBSIRRF  += TRBMV->RC_VALOR
			ElseIf 	TRBMV->RV_CODFOL $ '0066_'  // Faixa IRRF
				nRFXIRRF  := TRBMV->RC_HORAS
			Endif

			If TRBMV->RV_CODFOL $ '0109'
				nRFGTSMES := TRBMV->RC_VALOR
			EndIf
			
			TRBMV->(dbskip())
			
		Enddo
		
		IF nRSALBASE == 0
			nRSALBASE := TRBRA->RA_SALARIO
		Endif                          
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Monta Matriz de Totais                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		nTLqdo := nTProv - nTDesc
		
		pTmpTot := {}
		aadd(pTmpTot,nTProv)
		aadd(pTmpTot,nTDesc)
		aadd(pTmpTot,nTLqdo)
		
		
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Monta Matriz de Rodape                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		
		pTmpRop := {}
		AADD(pTmpRop,nRSALBASE)
		AADD(pTmpRop,nRINSS)
		AADD(pTmpRop,nRBSFGTS)
		AADD(pTmpRop,IIF(nRFGTSMES > (nRBSFGTS * (8 /100))ыы,nRFGTSMES,(nRBSFGTS * (8 /100))))
		AADD(pTmpRop,nRBSIRRF)
		AADD(pTmpRop,nRFXIRRF)
		
		
		
	Else
		
		
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Movimento Acumulado                          Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		cQuery := " SELECT RD_MAT,RD_PD,RV_DESC,RD_HORAS,RD_VALOR, RV_TIPOCOD,RV_CODFOL "
		cQuery += " FROM "+RetSqlName("SRD")+" SRD "
		If Empty(xFilial("SRV"))
			cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_COD = RD_PD "
		Else
			cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_FILIAL = RD_FILIAL AND RV_COD = RD_PD "
		Endif
		cQuery += " WHERE SRD.D_E_L_E_T_ = ' ' "
		cQuery += " AND SRV.D_E_L_E_T_ = ' ' "
		cQuery += " AND RD_FILIAL = '"+ TRBRA->RA_FILIAL +"' "
		cQuery += " AND RD_MAT = '"+TRBRA->RA_MAT+"'"
		cQuery += " AND RD_DATARQ = '"+ SUBSTR(cMesCor,1,6)+"' "
		cQuery += " AND ( RD_ROTEIR = 'FOL' OR  RD_ROTEIR = 'AUT') "
		cQuery += " ORDER BY RD_MAT,RV_TIPOCOD,RD_PD "
		
		if !empty(Select("TRBMV"))
			dbSelectArea("TRBMV")
			dbCloseArea()
		endif
		TCQuery cQuery NEW ALIAS "TRBMV"
		
		//TCSETFIELD("TRBRA","RA_ADMISSA","D")
		//TCSETFIELD("TRBRA","RA_NASC","D")
		
		TRBMV->(dbGotop())
		nTProv := 0
		nTDesc := 0
		nTLqdo := 0
		
		nRSALBASE := 0
		nRINSS    := 0
		nRBSFGTS  := 0
		nRFGTSMES := 0
		nRBSIRRF  := 0
		nRFXIRRF  := 0
		
		
		While TRBMV->(!Eof())
			
			
			//зддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Movimento                                     Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддды
			If TRBMV->RV_TIPOCOD $ '1_2'
				aTemp := {}
				aadd(aTemp,TRBMV->RD_PD)
				aadd(aTemp,TRBMV->RV_DESC)
				aadd(aTemp,TRBMV->RV_TIPOCOD)
				aadd(aTemp,TRBMV->RD_HORAS)
				aadd(aTemp,TRBMV->RD_VALOR)
				aadd(pTmpMov,aTemp)
			Endif
			//зддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё  Totais                                       Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддды
			If TRBMV->RV_TIPOCOD == '1' // Provento
				nTProv += TRBMV->RD_VALOR
			ElseIf TRBMV->RV_TIPOCOD == '2' // Desconto
				nTDesc += TRBMV->RD_VALOR
			endif
			
			//зддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё  Rodape                                       Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддды 
					
			IF TRBMV->RV_CODFOL $ '0318_'  // Salario Base
				nRSALBASE += TRBMV->RD_VALOR
			ElseIf 	TRBMV->RV_CODFOL $ '0013_'  // Salario Cont INSS
				nRINSS    += TRBMV->RD_VALOR
			ElseIf 	TRBMV->RV_CODFOL $ '0017_0293_0022'  // Base FGTS
				nRBSFGTS  += TRBMV->RD_VALOR
			ElseIf 	TRBMV->RV_CODFOL $ '0018_0119_'  // FGTS Mes
				nRFGTSMES += TRBMV->RD_VALOR
			ElseIf 	TRBMV->RV_CODFOL $ '0015_'  // Base IRRF
				nRBSIRRF  += TRBMV->RD_VALOR
			ElseIf 	TRBMV->RV_CODFOL $ '0066_'  // Faixa IRRF
				nRFXIRRF  := TRBMV->RD_HORAS
			Endif
	
			If TRBMV->RV_CODFOL $ '0109'
				nRFGTSMES := TRBMV->RD_VALOR
			EndIf
			
			
			TRBMV->(dbskip())
			
		Enddo
		
		IF nRSALBASE == 0
			nRSALBASE := TRBRA->RA_SALARIO
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Monta Matriz de Totais                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		nTLqdo := nTProv - nTDesc
		
		pTmpTot := {}
		aadd(pTmpTot,nTProv)
		aadd(pTmpTot,nTDesc)
		aadd(pTmpTot,nTLqdo)
		
		
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Monta Matriz de Rodape                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		
		pTmpRop := {}
		AADD(pTmpRop,nRSALBASE)
		AADD(pTmpRop,nRINSS)
		AADD(pTmpRop,nRBSFGTS)
		AADD(pTmpRop,IIF(nRFGTSMES > (nRBSFGTS * (8 /100)),nRFGTSMES,(nRBSFGTS * (8 /100))))
		AADD(pTmpRop,nRBSIRRF)
		AADD(pTmpRop,nRFXIRRF)
		
		
	Endif
	
	
	//иммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╩
	//╨зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©╨
	//╨ЁTipo == 2 DEMOSTRATIVO DE ADIANTAMENTO                             Ё╨
	//╨юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╨
	//хммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪
ElseIf nTipo == 2
	
	
	cQuery := " SELECT RC_MAT,RC_PD,RV_DESC,RC_HORAS,RC_VALOR, RV_TIPOCOD,RV_CODFOL, "
	
	cQuery += " (SELECT RV_COD FROM "+RetSqlName("SRV")+" SRV  WHERE SRV.D_E_L_E_T_ = ' ' AND "
	cQuery += If(Empty(xFilial("SRV"))," RV_FILIAL = '  ' "," RV_FILIAL = RC_FILIAL ")
	cQuery += "  AND RV_CODFOL = '0006' ) AS CODVB_ADM, "
	
	cQuery += " (SELECT RV_DESC FROM "+RetSqlName("SRV")+" SRV  WHERE SRV.D_E_L_E_T_ = ' ' AND "
	cQuery += If(Empty(xFilial("SRV"))," RV_FILIAL = '  ' "," RV_FILIAL = RC_FILIAL ")
	cQuery += "  AND RV_CODFOL = '0006' ) AS DSCVB_ADM, "
	
	cQuery += " (SELECT RV_TIPOCOD FROM "+RetSqlName("SRV")+" SRV  WHERE SRV.D_E_L_E_T_ = ' ' AND "
	cQuery += If(Empty(xFilial("SRV"))," RV_FILIAL = '  ' "," RV_FILIAL = RC_FILIAL ")
	cQuery += "  AND RV_CODFOL = '0006' ) AS TIPVB_ADM "
	
	cQuery += " FROM "+RetSqlName("SRC")+" SRC "
	If Empty(xFilial("SRV"))
		cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_COD = RC_PD "
	Else
		cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_FILIAL = RC_FILIAL AND RV_COD = RC_PD "
	Endif
	cQuery += " WHERE SRC.D_E_L_E_T_ = ' ' "
	cQuery += " AND SRV.D_E_L_E_T_ = ' ' "
	cQuery += " AND RC_FILIAL = '"+ TRBRA->RA_FILIAL +"' "
	cQuery += " AND RC_MAT = '"+TRBRA->RA_MAT+"'"
   	cQuery += " AND RV_ADIANTA = 'S' " 
   	cQuery += " AND RC_ROTEIR = 'ADI' " 
	
   //	memowrite("C:\folha01.txt", cQuery )
	
	if !empty(Select("TRBMV"))
		dbSelectArea("TRBMV")
		dbCloseArea()
	endif
	TCQuery cQuery NEW ALIAS "TRBMV"
	
	//TCSETFIELD("TRBRA","RA_ADMISSA","D")
	//TCSETFIELD("TRBRA","RA_NASC","D")
	
	TRBMV->(dbGotop())
	nTProv := 0
	nTDesc := 0
	nTLqdo := 0
	
	nRSALBASE := 0
	nRINSS    := 0
	nRBSFGTS  := 0
	nRFGTSMES := 0
	nRBSIRRF  := 0
	nRFXIRRF  := 0
	
	
	While TRBMV->(!Eof())
		
		
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Movimento                                     Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		If TRBMV->RV_TIPOCOD $ '1_2'
			aTemp := {}
			IF TRBMV->RV_CODFOL == '0007'
				aadd(aTemp,TRBMV->CODVB_ADM)
				aadd(aTemp,TRBMV->DSCVB_ADM)
				aadd(aTemp,TRBMV->TIPVB_ADM)
				aadd(aTemp,TRBMV->RC_HORAS)
				aadd(aTemp,TRBMV->RC_VALOR)
			ELSE
				aadd(aTemp,TRBMV->RC_PD)
				aadd(aTemp,TRBMV->RV_DESC)
				aadd(aTemp,TRBMV->RV_TIPOCOD)
				aadd(aTemp,TRBMV->RC_HORAS)
				aadd(aTemp,TRBMV->RC_VALOR)
			ENDIF
			aadd(pTmpMov,aTemp)
		Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Totais                                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		IF TRBMV->RV_CODFOL == '0007'
			If TRBMV->TIPVB_ADM == '1' // Provento
				nTProv += TRBMV->RC_VALOR
			ElseIf TRBMV->TIPVB_ADM == '2' // Desconto
				nTDesc += TRBMV->RC_VALOR
			endif
		ELSE
			If TRBMV->RV_TIPOCOD == '1' // Provento
				nTProv += TRBMV->RC_VALOR
			ElseIf TRBMV->RV_TIPOCOD == '2' // Desconto
				nTDesc += TRBMV->RC_VALOR
			Endif
		ENDIF
		
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Rodape                                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		
		TRBMV->(dbskip())
		
	Enddo
	
	nRSALBASE := TRBRA->RA_SALARIO
	
	//зддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё  Monta Matriz de Totais                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддды
	nTLqdo := nTProv - nTDesc
	
	pTmpTot := {}
	aadd(pTmpTot,nTProv)
	aadd(pTmpTot,nTDesc)
	aadd(pTmpTot,nTLqdo)
	
	
	//зддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё  Monta Matriz de Rodape                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддды
	
	pTmpRop := {}
	AADD(pTmpRop,nRSALBASE)
	AADD(pTmpRop,nRINSS)
	AADD(pTmpRop,nRBSFGTS)
	AADD(pTmpRop,nRFGTSMES)
	AADD(pTmpRop,nRBSIRRF)
	AADD(pTmpRop,nRFXIRRF)
	
	
	//иммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╩
	//╨зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©╨
	//╨ЁTipo == 3 DEMOSTRATIVO DE 13o 1a PARCELA                           Ё╨
	//╨юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╨
	//хммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪
ElseIf nTipo == 3
	
	cArqRefe := 'RC'+SM0->M0_CODIGO+SUBSTR(cMesCor,3,2)+SUBSTR(cMesCor,5,2)
	lAchouArq:= If( MSFile(cArqRefe), .T., .F.)
	
	cQuery := " SELECT RD_MAT,RD_PD,RV_DESC,RD_HORAS,RD_VALOR, RV_TIPOCOD,RV_CODFOL "
	if lAchouArq
		cQuery += " FROM "+cArqRefe+" SRD "
	else
		cQuery += " FROM "+RetSqlName("SRD")+" SRD "
	Endif

	If Empty(xFilial("SRV"))
		cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_COD = RD_PD "
	Else
		cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_FILIAL = RD_FILIAL AND RV_COD = RD_PD "
	Endif
	cQuery += " WHERE SRD.D_E_L_E_T_ = ' ' "
	cQuery += " AND SRV.D_E_L_E_T_ = ' ' "
	cQuery += " AND RD_FILIAL = '"+ TRBRA->RA_FILIAL +"' "
	cQuery += " AND RD_MAT = '"+TRBRA->RA_MAT+"'"
	cQuery += " AND RD_PD NOT IN ('513')
	cQuery += " AND ( RV_REF13 = 'S'  OR  RV_REF13 = 'N' ) "
	cQuery += " AND RD_ROTEIR IN ('131')  
    cQuery += " AND RD_PERIODO IN ('201811') "
	
	//memowrite("c:\folha1.txt", cQuery)
	
	//cQuery += " AND RV_CODFOL = '022' "
	
	if !empty(Select("TRBMV"))
		dbSelectArea("TRBMV")
		dbCloseArea()
	endif
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё DEBUG SQL      INICIO                                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aDest := FCREATE('ReciboSRC13.SQL', 0)
	FWRITE(aDest,cQuery)
	FClose(aDest)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё	DEBUG SQL      FINAL                                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	TCQuery cQuery NEW ALIAS "TRBMV"
	
	//TCSETFIELD("TRBRA","RA_ADMISSA","D")
	//TCSETFIELD("TRBRA","RA_NASC","D")
	
	TRBMV->(dbGotop())
	nTProv := 0
	nTDesc := 0
	nTLqdo := 0
	
	nRSALBASE := 0
	nRINSS    := 0
	nRBSFGTS  := 0
	nRFGTSMES := 0
	nRBSIRRF  := 0
	nRFXIRRF  := 0
	
	
	While TRBMV->(!Eof())
		
		
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Movimento                                     Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		If TRBMV->RV_TIPOCOD $ '1_2'
			aTemp := {}
			aadd(aTemp,TRBMV->RD_PD)
			aadd(aTemp,TRBMV->RV_DESC)
			aadd(aTemp,TRBMV->RV_TIPOCOD)
			aadd(aTemp,TRBMV->RD_HORAS)
			aadd(aTemp,TRBMV->RD_VALOR)
			aadd(pTmpMov,aTemp)
		Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Totais                                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		If TRBMV->RV_TIPOCOD == '1' // Provento
			nTProv += TRBMV->RD_VALOR
		ElseIf TRBMV->RV_TIPOCOD == '2' // Desconto
			nTDesc += TRBMV->RD_VALOR
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Rodape                                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		IF TRBMV->RV_CODFOL $ '0318_'  // Salario Base
			nRSALBASE += TRBMV->RD_VALOR
		ElseIf 	TRBMV->RV_CODFOL $ '0013_'  // Salario Cont INSS
			nRINSS    += TRBMV->RD_VALOR
		ElseIf 	TRBMV->RV_CODFOL $ '0017_0293_0108_0022'  // Base FGTS
			nRBSFGTS  += TRBMV->RD_VALOR
		ElseIf 	TRBMV->RV_CODFOL $ '0018_0119_0109_'  // FGTS Mes
			nRFGTSMES += TRBMV->RD_VALOR
		ElseIf 	TRBMV->RV_CODFOL $ '0015_'  // Base IRRF
			nRBSIRRF  += TRBMV->RD_VALOR
		ElseIf 	TRBMV->RV_CODFOL $ '0066_'  // Faixa IRRF
			nRFXIRRF  := TRBMV->RD_HORAS
		Endif
		
		
		TRBMV->(dbskip())
		
	Enddo
	
	nRSALBASE := TRBRA->RA_SALARIO
	
	//зддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё  Monta Matriz de Totais                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддды
	nTLqdo := nTProv - nTDesc
	
	pTmpTot := {}
	aadd(pTmpTot,nTProv)
	aadd(pTmpTot,nTDesc)
	aadd(pTmpTot,nTLqdo)
	
	
	//зддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё  Monta Matriz de Rodape                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддды
	
	pTmpRop := {}
	AADD(pTmpRop,nRSALBASE)
	AADD(pTmpRop,nRINSS)
	AADD(pTmpRop,nRBSFGTS)
	AADD(pTmpRop,IIF(nRFGTSMES > 0,nRFGTSMES,(nRBSFGTS * (8 /100))))
	AADD(pTmpRop,nRBSIRRF)
	AADD(pTmpRop,nRFXIRRF)
	
	
	//иммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╩
	//╨зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©╨
	//╨ЁTipo == 4 DEMOSTRATIVO DE 13o 2a PARCELA                           Ё╨
	//╨юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╨
	//хммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪
ElseIf nTipo == 4
	
	cArqRefe := 'RI'+SM0->M0_CODIGO+SUBSTR(cMesCor,3,2)+'13'
	lAchouArq:= If( MSFile(cArqRefe), .T., .F.)
	
	cQuery := "SELECT RD_MAT,RD_PD,RV_DESC,RD_HORAS,RD_VALOR, RV_TIPOCOD,RV_CODFOL "
	if lAchouArq
		cQuery += " FROM "+cArqRefe+" SRD "
	else
		cQuery += " FROM "+RetSqlName("SRD")+" SRD "
	Endif                                                

	If Empty(xFilial("SRV"))     
		cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_COD = RD_PD "
	Else
		cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_FILIAL = RD_FILIAL AND RV_COD = RD_PD "
	Endif
	cQuery += " WHERE SRD.D_E_L_E_T_ = ' ' "
	cQuery += " AND SRV.D_E_L_E_T_ = ' ' "
	cQuery += " AND RD_FILIAL = '"+ TRBRA->RA_FILIAL +"' "
	cQuery += " AND RD_MAT = '"+TRBRA->RA_MAT+"'"
	cQuery += " AND RD_PD NOT IN ('513')
	cQuery += " AND ( RV_REF13 = 'S'  OR  RV_REF13 = 'N' ) "
	cQuery += " AND RD_ROTEIR IN ('132') "  
    cQuery += " AND RD_PERIODO IN ('201812') "


//	if lAchouArq
//		cQuery += " FROM "+cArqRefe+" SRI "
//	else
 //		cQuery += " FROM "+RetSqlName("SRI")+" SRI "
//	Endif
//	If Empty(xFilial("SRV"))
//		cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_COD = RI_PD "
//	Else
//		cQuery += " JOIN "+RetSqlName("SRV")+" SRV ON RV_FILIAL = RI_FILIAL AND RV_COD = RI_PD "
//	Endif
//	cQuery += " WHERE SRI.D_E_L_E_T_ = ' ' "
//	cQuery += " AND SRV.D_E_L_E_T_ = ' ' "
//	cQuery += " AND RI_FILIAL = '"+ TRBRA->RA_FILIAL +"' "
//	cQuery += " AND RI_MAT = '"+TRBRA->RA_MAT+"'" 
//	cQuery += " AND RC_ROTEIR IN ('132')
	//cQuery += " RC_DATA <> ' '"+ sDester
//	cQuery += " ORDER BY RC_MAT,RV_TIPOCOD,RC_PD "
	
	if !empty(Select("TRBMV"))
		dbSelectArea("TRBMV")
		dbCloseArea()
	endif
	TCQuery cQuery NEW ALIAS "TRBMV"
	
	//TCSETFIELD("TRBRA","RA_ADMISSA","D")
	//TCSETFIELD("TRBRA","RA_NASC","D")
	
	TRBMV->(dbGotop())
	nTProv := 0
	nTDesc := 0
	nTLqdo := 0
	
	nRSALBASE := 0
	nRINSS    := 0
	nRBSFGTS  := 0
	nRFGTSMES := 0
	nRBSIRRF  := 0
	nRFXIRRF  := 0
	
	
	While TRBMV->(!Eof())
		
		
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Movimento                                     Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		If TRBMV->RV_TIPOCOD $ '1_2'
			aTemp := {}
			aadd(aTemp,TRBMV->RD_PD)
			aadd(aTemp,TRBMV->RV_DESC)
			aadd(aTemp,TRBMV->RV_TIPOCOD)
			aadd(aTemp,TRBMV->RD_HORAS)
			aadd(aTemp,TRBMV->RD_VALOR)
			aadd(pTmpMov,aTemp)
		Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Totais                                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		If TRBMV->RV_TIPOCOD == '1' // Provento
			nTProv += TRBMV->RD_VALOR
		ElseIf TRBMV->RV_TIPOCOD == '2' // Desconto
			nTDesc += TRBMV->RD_VALOR
		endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Rodape                                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддды
		IF TRBMV->RV_CODFOL $ '_'  // Salario Base
			nRSALBASE += TRBMV->RD_VALOR
		ElseIf 	TRBMV->RV_CODFOL $ '0019_'  // Salario Cont INSS
			nRINSS    += TRBMV->RD_VALOR
		ElseIf 	TRBMV->RV_CODFOL $ '0108_'  // Base FGTS
			nRBSFGTS  += TRBMV->RD_VALOR
		ElseIf 	TRBMV->RV_CODFOL $ '0109_'  // FGTS Mes
			nRFGTSMES += TRBMV->RD_VALOR
		ElseIf 	TRBMV->RV_CODFOL $ '0027_'  // Base IRRF
			nRBSIRRF  += TRBMV->RD_VALOR
		ElseIf 	TRBMV->RV_CODFOL $ '0071_'  // Faixa IRRF
			nRFXIRRF  := TRBMV->RD_HORAS
		Endif
		
		
		TRBMV->(dbskip())
		
	Enddo
	
	nRSALBASE := TRBRA->RA_SALARIO
	//зддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё  Monta Matriz de Totais                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддды
	nTLqdo := nTProv - nTDesc
	
	pTmpTot := {}
	aadd(pTmpTot,nTProv)
	aadd(pTmpTot,nTDesc)
	aadd(pTmpTot,nTLqdo)
	
	
	//зддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё  Monta Matriz de Rodape                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддды
	
	pTmpRop := {}
	AADD(pTmpRop,nRSALBASE)
	AADD(pTmpRop,nRINSS)
	AADD(pTmpRop,nRBSFGTS)
	AADD(pTmpRop,nRFGTSMES)
	AADD(pTmpRop,nRBSIRRF)
	AADD(pTmpRop,nRFXIRRF)

Endif


Return(aRet)

