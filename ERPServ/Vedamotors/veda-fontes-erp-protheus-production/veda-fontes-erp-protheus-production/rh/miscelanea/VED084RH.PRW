#INCLUDE "rwmake.ch"

User Function VED084RH()
/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦PROGRAMA  ¦ VED084RH  ¦ Autor ¦ Toni E. Degenhardt   ¦ Data ¦ 25/10/09 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Relatório Registros de Ponto                               ¦¦¦
¦¦¦          ¦                                                            ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/



cTest := "VED084RH"
ValidPerg(cTest)
pergunte(cTest,.F.)
aSays		:= {}
aButtons	:= {}
nOpca		:= 0
AADD(aSays,OemToAnsi( "Este Programa tem como  objetivo imprimir os dados de Ponto Eletrônico" ) )
AADD(aSays,OemToAnsi( "baseado nos parametros a serem informados. " ) )
AADD(aButtons, { 5,.T.,{|| Pergunte(cTest,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End() }} )
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
FormBatch( "Relatorio Registros de Ponto", aSays, aButtons ,,220,480)

If nOpca <> 1
	Return()
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aOrd 			:= {}
CbTxt 			:= ""
cDesc1			:= "Este programa tem como objetivo imprimir uma Relação  "
cDesc2			:= "de registros de Ponto conforme os parâmetros."
cDesc3			:= ""
cPict			:= ""
lEnd         	:= .F.
lAbortPrint  	:= .F.
limite       	:= 220
tamanho      	:= "G"
nomeprog     	:= "VED084RH" // Coloque aqui o nome do programa para impressao no cabecalho
nTipo        	:= 15
aReturn      	:= { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
nLastKey     	:= 0
//---------------         10        20        30        40        50        60        70        80        90        100       110       120       130       140       150       160       170       180       190       200       210       220
//---------------123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 1234567890-
titulo       := "RELATORIO REGISTROS DE PONTO ELETRÔNICO "
Cabec1       := "    DATA   |    MAT    |                    NOME                       |        SETOR         |  1E  |  1S  |  2E  |  2S  |  E1  |  E2  |  E3  |  E4  |"
Cabec2       := ""

nLin		:= 80
nMax        := 66
cbtxt      := Space(10)
cbcont     := 00
CONTFL     := 01
m_pag      := 01
wnrel      := "VED084RH" // Coloque aqui o nome do arquivo usado para impressao em disco

cString := "SP8"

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

//------------------- ARQUIVO DE TRABALHO --------------
aStru:={}
Aadd(aStru,{ "DATAA    	", "C", 08, 0 } )
Aadd(aStru,{ "MATR    	", "C", 06, 0 } )
Aadd(aStru,{ "CCUSTO    ", "C", 09, 0 } )
Aadd(aStru,{ "H01     	", "N", 02, 2 } )
Aadd(aStru,{ "H02     	", "N", 02, 2 } )
Aadd(aStru,{ "H03     	", "N", 02, 2 } )
Aadd(aStru,{ "H04     	", "N", 02, 2 } )
Aadd(aStru,{ "H05     	", "N", 02, 2 } )
Aadd(aStru,{ "H06     	", "N", 02, 2 } )
Aadd(aStru,{ "H07     	", "N", 02, 2 } )
Aadd(aStru,{ "H08     	", "N", 02, 2 } )

If (SELECT ("TRB") # 0)
	dbSelectArea("TRB")
	dbCloseArea()
Endif
CARQ := CRIATRAB(aSTRU,.T.)
dbUseArea(.T.,,cARQ,"TRB",NIL,.F.)

cChave := "DATA"
cInd   := CriaTrab(Nil,.F.) 
//---------------------- FIM ---------------------

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

//-----------------------------
//ApMsgAlert(cQry)
//conout(cQry)
cAliasTop	:= "QRY"
cQry := ""
cQry += "SELECT P8.P8_DATA, P8.P8_MAT, P8.P8_CC,  "
cQry += "FROM "+RetSqlName("SP8")+" P8 "
cQry += "WHERE P8.P8_DATA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' AND "
cQry += "P8.P8_MAT BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' AND "
cQry += "P8.P8_CC BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"'"
cQry += "ORDER BY P8.P8_DATA, P8.P8_MAT "

If (Select("QRY") <> 0)
	dbSelectArea("QRY")
	dbCloseArea()
Endif


Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
Local nOrdem
          
dbClosearea()
//cQuery:=ChangeQuery(cQry)
//MsAguarde({|| dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasTOP,.F.,.T.)},"Separando Registros")
dbSelectArea(cAliasTop)	
dbGoTop()
//ProcRegua(RecCount())
setregua(reccount())
nPagina := 0
nCont := 0
While QRY->(!Eof())
                         
//------------------- PRIMEIRA HORA EXTRA ------------------------
	cAliasTop	:= "QRA"
	cQra := ""
	cQra += "SELECT P8.P8_HORA FROM "+RetSqlName("SP8")+" P8 "
	cQra += "WHERE P8.P8_DATA = '"+DTOS(QRY->P8_DATA)+"' AND "
	cQra += "P8.P8_MAT = '"+QRY->P8_MAT+"' AND "
	cQra += "P8.P8_CC = '"+QRY->P8_CC+"' "
	If (Select("QRA") <> 0)
		dbGoTop()
   		dbSelectArea("QRA")
   		EXT01 := QRA->P8_HORA
		dbCloseArea()
	Endif  
	QRA->(DBSKIP())
//------------------ FIM ------------------------ 

   	dbSelectArea("TRB")
	RecLock("TRB",.T.)
	TRB->DATAA 		:= QRY->P8_DATA
	TRB->MATR 		:= QRY->P8_MAT
	TRB->CCUSTO    	:= QRY->P8_CC
/*	TRB->H01	  	:= N01ENT
	TRB->H02	  	:= N01SAI
	TRB->H03	  	:= N02ENT
	TRB->H04	  	:= N02SAI  */
	TRB->H05	  	:= NEXT01
/*	TRB->H06	  	:= NEXT02
	TRB->H07	  	:= NEXT03
	TRB->H08	  	:= NEXT04   */

	MsUnLock("TRB")
	IndRegua("TRB",cInd,cChave,,,"Criando Arquivo de Trabalho...")
	QRY->(DBSKIP())

	IncRegua()    
	nCont ++    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
    //-------------------------------------------
	If nLin > nMax // Salto de Página.
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	//-------------------------------------------

	DbSelectArea("SRA");DbSetORdeR(1)
	If DbSeek(xFilial("SRA")+QRY->P8_MAT,.T.)
		nNome  		:= (SRA->RA_NOME)
	EndIf
	 
	DbSelectArea("CTT");DbSetORdeR(1)
	If DbSeek(xFilial("CTT")+QRY->P8_CC,.T.)
		nCCusto  	:= (CTT->CTT_DESC01)
	EndIf 	   

    //-------------------------------------------
    @nLin,000 PSAY TRB->DATAA
    @nLin,012 PSAY "|"
    @nLin,014 PSAY TRB->MATR
    @nLin,024 PSAY "|"
    @nLin,026 PSAY SUBSTR(nNome,01,45)
    @nLin,072 PSAY "|"
    @nLin,074 PSAY SUBSTR(nCCusto,01,20)
    @nLin,095 PSAY "|"
    @nLin,096 PSAY REPLACE(TRB->H01,'.',':')
    @nLin,092 PSAY "|"
	MsgBox("data de: "+DTOC(mv_par01)+" - data ate: "+DTOC(mv_par02)+" TESTE: "+TRB->DATAA)
    //-------------------------------------------
    @nLin,219 PSAY "."
	nLin++
ENDDO
if nCont > 0
	If nLin > nMax // Salto de Página.
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	@nLin,000 PSAY ""+REPLICATE("_",219)+"."
	nLin++
	nLin++
	@nLin,020 PSAY "PERIODO DE : "+DTOC(MV_PAR01)+" ATÉ: "+DTOC(MV_PAR02)
ENDIF

//SET DEVICE TO SCREEN	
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
	
	PutSx1(cTest,"01"	  ,"Data De ?    		","","" ,"mv_ch1","D"  ,08,0,0		   ,"G" ,""			,""		,""	 ,""	,"mv_par01"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"02"	  ,"Data Ate ?   		","","" ,"mv_ch2","D"  ,08,0,0		   ,"G" ,"naovazio"	,""		,""	 ,""	,"mv_par02"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"03"	  ,"Matricula de ? 		","","" ,"mv_ch3","C"  ,06,0,0		   ,"G" ,""			,""		,""	 ,""	,"mv_par03"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"04"	  ,"Matricula ate ?  	","","" ,"mv_ch4","C"  ,06,0,0		   ,"G" ,"naovazio"	,""		,""	 ,""	,"mv_par04"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"05"	  ,"CCusto de ? 		","","" ,"mv_ch5","C"  ,09,0,0		   ,"G" ,""			,"CTT"	,""	 ,""	,"mv_par05"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
	PutSx1(cTest,"06"	  ,"CCusto ate ?   		","","" ,"mv_ch6","C"  ,09,0,0		   ,"G" ,"naovazio"	,"CTT"	,""	 ,""	,"mv_par06"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
//	PutSx1(cTest,"07"	  ,"Grupo de ?      	","","" ,"mv_ch7","C"  ,04,0,0		   ,"G" ,""			,"SBM"	,""	 ,""	,"mv_par07"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
//	PutSx1(cTest,"08"	  ,"Grupo ate ?         ","","" ,"mv_ch8","C"  ,04,0,0		   ,"G" ,"naovazio"	,"SBM"	,""	 ,""	,"mv_par08"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
//	PutSx1(cTest,"09"	  ,"Tipo de ?       	","","" ,"mv_ch9","C"  ,02,0,0		   ,"G" ,""			,"02"	,""	 ,""	,"mv_par09"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
//	PutSx1(cTest,"10"	  ,"Tipo ate ?      	","","" ,"mv_cha","C"  ,02,0,0		   ,"G" ,"naovazio"	,"02"	,""	 ,""	,"mv_par10"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})
//    PutSx1(cTest,"11"	  ,"Ajustar Pelo : ","",""      ,"mv_chb","N"  ,01,0,0	       ,"C" ,""			,""		,""	 ,""	,"mv_par11"	,"Ult.Custo Entrada(+frete)",""		 ,""	  ,""	 ,"Ult.Preço Compra(+frete)" ,""	  ,""  	   ,"Custo medio atual" ,""			,""			,"Ultimo Custo Fechamento")		
//	PutSx1(cTest,"12"	  ,"Efetivo/Simulacao   ","","" ,"mv_chc","N"  ,01,0,0		   ,"C" ,""			,""		,""	 ,""	,"mv_par12"	,"Efetivo",""	,""		 ,""	,"Simulacao"		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})	
//	PutSx1(cTest,"13"	  ,"Armazem Custo Atual ","","" ,"mv_chd","C"  ,02,0,0		   ,"G" ,"naovazio"	,""		,""	 ,""	,"mv_par13"	,""	   ,""		,""		 ,""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,{""},{""},{""})	
endif

Return