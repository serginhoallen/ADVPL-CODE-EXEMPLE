#INCLUDE "rwmake.ch"

User Function VED082()
/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦PROGRAMA  ¦ VEDA101  ¦ Autor ¦ Carlos Guedes         ¦ Data ¦ 25/06/09 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Relatorio de Custo de Estoque                              ¦¦¦
¦¦¦          ¦                                                            ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/



cTest := "VED082"
ValidPerg(cTest)
pergunte(cTest,.F.)
//	Return
//endif
aSays	:= {}
aButtons	:= {}
nOpca	:= 0
AADD(aSays,OemToAnsi( "Este Programa tem como  objetivo atualizar  o   Custo  Standard" ) )
AADD(aSays,OemToAnsi( "baseado nos parametros a serem informados. Execute a rotina com" ) )
AADD(aSays,OemToAnsi( "a opção de simulação primeiramente, para validar a opção de custo" ) )
AADD(aSays,OemToAnsi( "escolhida." ) )
AADD(aButtons, { 5,.T.,{|| Pergunte(cTest,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End() }} )
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
FormBatch( "Atualiza Custo Standard-Vedamotors", aSays, aButtons ,,220,480)

If nOpca <> 1
	Return()
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aOrd := {}
CbTxt        := ""
cDesc1         := "Este programa tem como objetivo imprimir uma Relação  "
cDesc2         := "de Faturamento de acordo com os parametros informados."
cDesc3         := ""
cPict          := ""
lEnd         := .F.
lAbortPrint  := .F.
limite       := 220
tamanho      := "G"
nomeprog     := "VED082" // Coloque aqui o nome do programa para impressao no cabecalho
nTipo        := 15
aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
nLastKey     := 0
Cabec1       := "     CODIGO     |                DESCRICAO DO PRODUTO                | Custo Standart Atual | Ultimo Custo Entrada | Ultimo Preço Compra | Custo Atual |  Ultimo Fechamento  |   Percentual  ||  Frete no Vlr   |   Perc   |"
DO CASE
	CASE MV_PAR11 == 1
    	titulo         := "RELATORIO DE PRE-CALCULO DO CUSTO STANDART - PELO CUSTO ENTRADA "
		Cabec2       := "                |                                                    |   Valor       Data   |   Valor      Data    |   Valor      Data   |    Valor    |   Valor      Data   |   Reajuste    ||  Custo Entrada  |          |"
    CASE MV_PAR11 == 2                                                                    
	    titulo         := "RELATORIO DE PRE-CALCULO DO CUSTO STANDART - PELO PREÇO COMPRA"    
		Cabec2       := "                |                                                    |   Valor       Data   |   Valor      Data    |   Valor      Data   |    Valor    |   Valor      Data   |   Reajuste    ||  Custo Compra   |          |"
    CASE MV_PAR11 == 3
    	titulo         := "RELATORIO DE PRE-CALCULO DO CUSTO STANDART - PELO CUSTO MEDIO "
		Cabec1       := "     CODIGO     |                DESCRICAO DO PRODUTO                | Custo Standart Atual | Ultimo Custo Entrada | Ultimo Preço Compra | Custo Atual |  Ultimo Fechamento  |   Percentual  ||                            |"
		Cabec2       := "                |                                                    |   Valor       Data   |   Valor      Data    |   Valor      Data   |    Valor    |   Valor      Data   |   Reajuste    ||                            |"		
    CASE MV_PAR11 == 4
    	titulo         := "RELATORIO DE PRE-CALCULO DO CUSTO STANDART - PELO FECHAMENTO "
		Cabec1       := "     CODIGO     |                DESCRICAO DO PRODUTO                | Custo Standart Atual | Ultimo Custo Entrada | Ultimo Preço Compra | Custo Atual |  Ultimo Fechamento  |   Percentual  ||                            |"
		Cabec2       := "                |                                                    |   Valor       Data   |   Valor      Data    |   Valor      Data   |    Valor    |   Valor      Data   |   Reajuste    ||                            |"
END


nLin		:= 80
nMax        := 66

cbtxt      := Space(10)
cbcont     := 00
CONTFL     := 01
m_pag      := 01
wnrel      := "VED082" // Coloque aqui o nome do arquivo usado para impressao em disco

cString := "SB1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cTest,@titulo,cDesc1,cDesc2,cDesc3,.T.,,.T.,Tamanho,,.T.)



If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif
nTipo := If(aReturn[4]==1,15,18)
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
Local nOrdem
cAliasTop	:= "QRY"

cQry := ""
cQry += "SELECT B1.B1_FILIAL, D1.D1_COD, B1.B1_DESC,B1.B1_CUSTD AS CUSTO_STANDART, D1.D1_QUANT AS QTDE, D1.D1_DOC, D1.D1_SERIE, D1.D1_FORNECE, D1.D1_LOJA,  "
cQry += "(CASE WHEN D1.D1_QUANT > 0 THEN D1.D1_CUSTO / D1.D1_QUANT ELSE D1.D1_CUSTO END) AS CUSTO_ENTRADA , "
cQry += "D1.D1_VUNIT AS CUSTO_COMPRA, "
cQry += "B1.B1_DATREF, D1.D1_DTDIGIT, D1.D1_EMISSAO "
cQry += "FROM "+RetSqlName("SD1")+" D1, "+RetSqlName("SF4")+" F4, "+RetSqlName("SB1")+" B1 "
cQry += "WHERE D1.D1_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND "
//cQry += "F4.F4_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND "
cQry += "B1.B1_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND "
cQry += "D1.D_E_L_E_T_<>'*' AND F4.D_E_L_E_T_<>'*' AND B1.D_E_L_E_T_<>'*' AND "
cQry += "D1.D1_TES=F4.F4_CODIGO AND D1.D1_COD=B1.B1_COD AND "
cQry += "F4.F4_DUPLIC='S' AND D1.D1_TIPO='N' AND F4.F4_ESTOQUE='S' AND "
cQry += "D1.D1_COD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' AND B1.B1_GRUPO BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' AND "
cQry += "B1.B1_TIPO BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' AND "
cQry += "B1.B1_LOCPAD = '"+MV_PAR13+"' AND "
cQry += "B1.B1_GRUPO BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' AND "
cQry += "D1.D1_DTDIGIT BETWEEN '"+DTOS(MV_PAR05)+"' AND '"+DTOS(MV_PAR06)+"' AND "
cQry += "D1.R_E_C_N_O_ =   ( SELECT MAX(D1A.R_E_C_N_O_) "
cQry += "                 FROM "+RetSqlName("SD1")+" D1A, "+RetSqlName("SF4")+" F4A, "+RetSqlName("SB1")+" B1A "
cQry += "                 WHERE D1A.D1_COD=D1.D1_COD AND D1A.D1_FILIAL=D1A.D1_FILIAL AND "
cQry += "                 D1A.D1_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND "
//cQry += "				  F4A.F4_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND "
cQry += "				  B1A.B1_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND "
cQry += "                 D1A.D_E_L_E_T_<>'*' AND F4A.D_E_L_E_T_<>'*' AND B1A.D_E_L_E_T_<>'*' AND "
cQry += "                 D1A.D1_TES=F4A.F4_CODIGO AND D1A.D1_COD=B1A.B1_COD AND "
cQry += "                 F4A.F4_DUPLIC='S' AND D1A.D1_TIPO='N' AND F4A.F4_ESTOQUE='S' AND "
cQry += "                 D1A.D1_COD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' AND 
cQry += "                 B1A.B1_GRUPO BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' AND "
cQry += "				  B1A.B1_TIPO BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' AND "                                          
cQry += "				  D1A.D1_LOCAL = '"+MV_PAR13+"' AND "
cQry += "                 D1A.D1_DTDIGIT BETWEEN '"+DTOS(MV_PAR05)+"' AND '"+DTOS(MV_PAR06)+"' ) "
cQry += "ORDER BY D1_FILIAL, D1_COD "
//ApMsgAlert(cQry)
//conout(cQry)
If (Select("QRY") <> 0)
	dbSelectArea("QRY")
	dbCloseArea()
Endif
           
dbClosearea()
cQuery:=ChangeQuery(cQry)
MsAguarde({|| dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasTOP,.F.,.T.)},"Separando Registros")
dbSelectArea(cAliasTop)	
dbGoTop()
//ProcRegua(RecCount())
setregua(reccount())
nPagina := 0
//@ nlin, 001 psay cqry
nCont := 0
While QRY->(!Eof())
	IncRegua()    
	nCont ++               
	                          
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	If nLin > nMax // Salto de Página.
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	//Busca NFs de frete
	nCusto_entrada	:= QRY->CUSTO_ENTRADA
	nCusto_Compra	:= QRY->CUSTO_COMPRA
	nFrete_entrada := 0
	nFrete_Compra  := 0
	DbSelectArea("SF8");DbSetORdeR(2)
	If DbSeek(xFilial("SF8")+QRY->D1_DOC+QRY->D1_SERIE+QRY->D1_FORNECE+QRY->D1_LOJA)
		DbSelectArea("SD1");DbSetORdeR(1)
		IF DbSeek(xFilial("SD1")+SF8->F8_NFDIFRE+SF8->F8_SEDIFRE+SF8->F8_TRANSP+SF8->F8_LOJTRAN+QRY->D1_COD)
			nCusto_Entrada	+= (SD1->D1_CUSTO/QRY->QTDE)
//			nCusto_Compra	+= (SD1->D1_TOTAL/QRY->QTDE)
			nFrete_Entrada  += (SD1->D1_CUSTO/QRY->QTDE)
			nFrete_Compra	+= (SD1->D1_TOTAL/QRY->QTDE)
		EndIf
	EndIf
	
    @nLin,000 PSAY QRY->D1_COD 
    @nLin,016 PSAY "|"
    @nLin,018 PSAY SUBSTR(QRY->B1_DESC,01,50)
    @nLin,069 PSAY "|"
    
    @nLin,071 PSAY Transform(QRY->CUSTO_STANDART,"@E 9,999.9999")
    @nLin,083 PSAY STOD(QRY->B1_DATREF)
    @nLin,092 PSAY "|"

    @nLin,094 PSAY Transform(nCUSTO_ENTRADA,"@E 9,999.9999")
    @nLin,105 PSAY STOD(QRY->D1_DTDIGIT)
    @nLin,115 PSAY "|"

    @nLin,117 PSAY Transform(nCUSTO_COMPRA,"@E 9,999.9999")
    @nLin,128 PSAY STOD(QRY->D1_DTDIGIT)
    @nLin,137 PSAY "|"
    
    nCusto_Atu	:= 0
	DbSelectARea("SB2");DbSetORder(1)
	If DbSeek(xFilial("SB2")+QRY->D1_COD+MV_PAR13)
		nCusto_atu	:= SB2->B2_CM1
	EndIf
	
	@nLin,139 PSAY Transform(nCusto_Atu,"@E 9,999.9999")
	@nLin,151 PSAY "|"
	
	cData	:= "  /  /  "
	nUlt_Custo	:= 0
	
	DbSelectArea("SB9");DbSetORdeR(1)
	DbSeek(xFilial("SB9")+QRY->D1_COD+MV_PAR13+DTOS(DDATABASE),.T.)
	DbSkip(-1)
	If !Eof()
		If SB9->B9_COD==QRY->D1_COD .AND. B9_QINI > 0
			nUlt_custo	:= SB9->B9_VINI1 / SB9->B9_QINI
			cData	:= DTOC(SB9->B9_DATA)
		EndIf
	EndIf

    @nLin,153 PSAY Transform(nUlt_custo,"@E 9,999.9999")
    @nLin,164 PSAY cData
    @nLin,173 PSAY "|"
	    
    IF MV_PAR12 == 1
    	dbSelectArea("SB1")
    	dbSetOrder(1)
    	dbseek(QRY->B1_FILIAL+QRY->D1_COD)
    	Reclock("SB1",.F.)
    	DO CASE
    		CASE MV_PAR11 == 1
    			SB1->B1_CUSTD := nCusto_entrada
    		CASE MV_PAR11 == 2
    			SB1->B1_CUSTD := nCusto_compra
    		CASE MV_PAR11 == 3
    			SB1->B1_CUSTD := nCusto_atu
    		CASE MV_PAR11 == 4
    			SB1->B1_CUSTD := nUlt_custo
    	END
    	SB1->B1_DATREF	:= dDatabase
    	Msunlock()
    ENDIF

	nPercStd := 0
	if QRY->CUSTO_STANDART > 0
	   	DO CASE
	   		CASE MV_PAR11 == 1
	   			nPercStd := (( nCusto_entrada * 100 ) / QRY->CUSTO_STANDART ) - 100
	   		CASE MV_PAR11 == 2                                            
				nPercStd := (( nCusto_compra * 100 ) / QRY->CUSTO_STANDART  ) - 100		
	   		CASE MV_PAR11 == 3
				nPercStd := (( nCusto_atu * 100 ) / QRY->CUSTO_STANDART     ) - 100
	   		CASE MV_PAR11 == 4
				nPercStd := (( nUlt_custo * 100 ) / QRY->CUSTO_STANDART     ) - 100
	   	END                                
	ENDIF        
	IF nPercStd >= 0
	    @nLin,175 PSAY Transform(round(nPercStd,4),"@E 99,999.9999")+" %"
	else
		@nLin,174 PSAY Transform(round(nPercStd,4),"@E -99,999.9999")+" %"
	endif
    @nLin,189 PSAY "||"

	if MV_PAR11 == 2      
		nPerFret := ((nFrete_Compra * 100) / nCusto_compra) 
	    @nLin,197 PSAY Transform(nFrete_COMPRA,"@E 999.9999")
	    @nLin,208 PSAY "|"	    
	    @nLin,210 PSay Transform(nPerFret,"@E 999.99")+"%"
		
	ELSEif MV_PAR11 == 1                                                     
		nPerFret := ((nFrete_Entrada * 100) / (nCusto_entrada - nFrete_Entrada))
	    @nLin,197 PSAY Transform(nFrete_Entrada,"@E 999.9999")
	    @nLin,208 PSAY "|"
	    @nLin,210 PSay Transform(nPerFret,"@E 999.99")+"%"
	ENDIF
    @nLin,219 PSAY "|"

	nLin++
	QRY->(DBSKIP())
ENDDO

if nCont > 0
	If nLin > nMax // Salto de Página.
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	@nLin,000 PSAY ""+REPLICATE("_",219)+"|"
	nLin++
	nLin++
	If nLin > nMax // Salto de Página.
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif

	@nLin,020 PSAY "PERIODO DE : "+DTOC(MV_PAR05)+" ATÉ: "+DTOC(MV_PAR06)
	@nLin,080 PSAY "RELATORIO TIPO : "+IIF(MV_PAR12 == 1,"EFETIVO","SIMULAÇÃO")
	@nLin,120 PSAY "POR : "+IIF(MV_PAR11 == 1,"Ult.Custo Entrada(+frete)",IIF(MV_PAR11 == 2,"Ult.Preço Compra(+frete)",;
							IIF(MV_PAR11 == 3,"Custo medio atual","Ultimo Custo Fechamento")))
	@nLin,160 PSAY "ARMAZEM : "+MV_PAR13
	

endif

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()
Return




/*
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ MONTAGEM DAS PERGUNTAS DO RECIBO                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidPerg()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±*/
Static Function ValidPerg()

dbSelectArea("SX1")
dbSetOrder(1)
if !dbseek(cTest)
	//PutSx1(cGrupo,cOrdem,cTestunt,cPerSpa,cPerEng  	,cVar    ,cTipo,nTam,nDec,nPres,cGSC,cValid		,cF3	, cGrpSxg,cPyme	,cVar01		,cDef01						,cDefSpa1,cDefEng1,cCnt01, cDef02					 ,cDefSpa2,cDefEng2,cDef03				,cDefSpa3	,cDefEng3 	, cDef04					,cDefSpa4	,cDefEng4, cDef05		,cDefSpa5,cDefEng5, aHelpPor,aHelpEng,aHelpSpa,cHelp)   
	
	PutSx1(cTest,"01"	  ,"Filial De ?    		","","" ,"mv_ch1","C"  ,02,0,0		   ,"G" ,""			,"XM0"	,""	 ,""	,"mv_par01"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"02"	  ,"Filial Ate ?   		","","" ,"mv_ch2","C"  ,02,0,0		   ,"G" ,"naovazio"	,"XM0"	,""	 ,""	,"mv_par02"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"03"	  ,"Produto de ?   		","","" ,"mv_ch3","C"  ,15,0,0		   ,"G" ,""			,"SB1"	,""	 ,""	,"mv_par03"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"04"	  ,"Produto ate ?  		","","" ,"mv_ch4","C"  ,15,0,0		   ,"G" ,"naovazio"	,"SB1"	,""	 ,""	,"mv_par04"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"05"	  ,"Periodo NF de ? 	","","" ,"mv_ch5","D"  ,08,0,0		   ,"G" ,""			,""		,""	 ,""	,"mv_par05"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"06"	  ,"Periodo NF ate ?	","","" ,"mv_ch6","D"  ,08,0,0		   ,"G" ,"naovazio"	,""		,""	 ,""	,"mv_par06"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"07"	  ,"Grupo de ?      	","","" ,"mv_ch7","C"  ,04,0,0		   ,"G" ,""			,"SBM"	,""	 ,""	,"mv_par07"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"08"	  ,"Grupo ate ?         ","","" ,"mv_ch8","C"  ,04,0,0		   ,"G" ,"naovazio"	,"SBM"	,""	 ,""	,"mv_par08"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"09"	  ,"Tipo de ?       	","","" ,"mv_ch9","C"  ,02,0,0		   ,"G" ,""			,"02"	,""	 ,""	,"mv_par09"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"10"	  ,"Tipo ate ?      	","","" ,"mv_cha","C"  ,02,0,0		   ,"G" ,"naovazio"	,"02"	,""	 ,""	,"mv_par10"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
    PutSx1(cTest,"11"	  ,"Ajustar Pelo : ","",""      ,"mv_chb","N"  ,01,0,0	       ,"C" ,""			,""		,""	     ,""	,"mv_par11"	,"Ult.Custo Entrada(+frete)",""		 ,""	  ,""	 ,"Ult.Preço Compra(+frete)" ,""	  ,""  	   ,"Custo medio atual" ,""			,""			,"Ultimo Custo Fechamento")		
	PutSx1(cTest,"12"	  ,"Efetivo/Simulacao   ","","" ,"mv_chc","N"  ,01,0,0		   ,"C" ,""			,""		,""	 ,""	,"mv_par12"	,"Efetivo",""	,""		 ,""	,"Simulacao"		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})	
	PutSx1(cTest,"13"	  ,"Armazem Custo Atual ","","" ,"mv_chd","C"  ,02,0,0		   ,"G" ,"naovazio"	,""		,""	 ,""	,"mv_par13"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})	
endif

Return