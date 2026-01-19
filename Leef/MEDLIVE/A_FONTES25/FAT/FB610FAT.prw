#Include 'Protheus.ch'
#Include 'Topconn.ch'

/*/{Protheus.doc} FB610FAT
Relatorio de Conferencia Mercado x Faturamento

@type "function"
 
@author Claudio Henrique Ferreira
@since 06/03/2017
@version P11 
 
/*/
User Function FB610FAT()

	Local cCadastro := "Conferencia Mercado x Faturamento"
	Local aSays     := {}
	Local aButtons  := {}
	Local nOpca     := 0
	Local lPerg     := .F.
	Private cPerg	:= PADL("FB610FAT", Len(SX1->X1_GRUPO), " ")
	Private aDados  := {}
	Private cEnter := CHR(13) + CHR(10)
	
	ValidPerg()
	Pergunte(cPerg,.F.)      // Pergunta no SX1

	AADD(aSays,"   Este programa tem como objetivo realizar a impressao do	 		 ")
	AADD(aSays,"   Relatorio de Conferencia Mercado x Faturamento		             ")
	AADD(aSays,"                                                                     ")
	
	AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca := If( lPerg .Or. Pergunte(cPerg,.T.), 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )

	If nOpca == 1
		Processa( { |lEnd| _Continua() }, "Filtrando dados. Aguarde!" )
	Endif

Return

/*/{Protheus.doc} _Continua
Impressao de Relatorio Mestre MTA. Auxiliar.
@author Cláudio Henrique Ferreira
@since 18/08/2016
@version P11 
/*/
Static  Function _Continua()
Local cQuery := _cWhere  := ""

cQuery := " SELECT D2_COD, " + cEnter
cQuery += "       Sum(D2_QUANT)                    D2_QUANT, " + cEnter
cQuery += "       D2_PEDIDO, " + cEnter
cQuery += "       D2_ITEMPV, " + cEnter
cQuery += "       (SELECT Sum(CB8_QTDORI) " + cEnter
cQuery += "        FROM   "+RetSqlName("CB8")+" CB8 " + cEnter
cQuery += "        WHERE  CB8_PEDIDO = D2_PEDIDO " + cEnter
cQuery += "               AND CB8_ITEM = D2_ITEMPV " + cEnter
cQuery += "               AND CB8.D_E_L_E_T_ = '') CB8_QTDORI " + cEnter
cQuery += "FROM   "+RetSqlName("SD2")+" SD2 " + cEnter
cQuery += "WHERE  SD2.D_E_L_E_T_ = '' AND " + cEnter
cQuery += " D2_PEDIDO BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'  " + cEnter
cQuery += "GROUP  BY D2_COD, " + cEnter
cQuery += "          D2_PEDIDO, " + cEnter
cQuery += "          D2_ITEMPV " + cEnter
cQuery += "ORDER  BY D2_PEDIDO, " + cEnter
cQuery += "          D2_ITEMPV, " + cEnter
cQuery += "          D2_COD " + cEnter
          
TCQuery cQuery New Alias cAli

ProcRegua(cAli->(RecCount()))

cAli->(DBGoTop())
while !cAli->(EOF())
	INCPROC()
	aadd(aDados,{cAli->D2_PEDIDO, cAli->D2_ITEMPV,cAli->D2_COD,FBUSCACPO( "SB1", 1, XFILIAL( "SB1" ) + cAli->D2_COD, "B1_DESC") ,cAli->D2_QUANT, cAli->CB8_QTDORI })
	cAli->(DbSkip())
enddo
cAli->(dbCloseArea())

ProcArq(adados)

return

/*/{Protheus.doc} ValidPerg
Perguntas do Relatorio

@type "Method"
 
@author Claudio Henrique Ferreira
@since 18/08/2016
@version P11 
 
/*/
Static Function ValidPerg()
	Local _aArea   := GetArea()
	Local _aRegs   := {}
	Local _aHelps  := {}
	Local _i       := 0
	Local _j       := 0

	_aRegs = {}
//             GRUPO  ORDEM PERGUNT                       PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID           VAR01       DEF01           DEFSPA1 DEFENG1 CNT01 VAR02 DEF02        DEFSPA2 DEFENG2 CNT02 VAR03 DEF03    DEFSPA3 DEFENG3 CNT03 VAR04 DEF04 DEFSPA4 DEFENG4 CNT04 VAR05 DEF05 DEFSPA5 DEFENG5 CNT05 F3     GRPSXG
	AADD (_aRegs, {cPerg, "01", "Pedido de                    ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",             "mv_par01", "",             "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SC5", ""})
	AADD (_aRegs, {cPerg, "02", "Pedido até                   ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",             "mv_par02", "",             "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SC5", ""})
	
// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD (_aHelps, {"01", {"Informe o numero do pedido inicial a   ", "ser considerada no filtro.              ", "                                        "}})
	AADD (_aHelps, {"02", {"Informe o numero do pedido final a ser ", "considerada no filtro.                  ", "                                        "}})
		
	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg + _aRegs [_i, 2])
			RecLock("SX1", .T.)
		Else
			RecLock("SX1", .F.)
		Endif
		For _j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
				FieldPut(_j, _aRegs [_i, _j])
			Endif
		Next
		MsUnlock()
	Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
	DbSeek (cPerg, .T.)
	Do While !Eof() .And. x1_grupo == cPerg
		If Ascan(_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			Reclock("SX1", .F.)
			Dbdelete()
			Msunlock()
		Endif
		Dbskip()
	enddo

// Gera helps das perguntas
	For _i := 1 to Len(_aHelps)
		PutSX1Help ("P." + alltrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
	Next

	Restarea(_aArea)
Return

//Rotinas para Exportação do Relatório para Excel

//*************************************
//**Gera arquivo Excel.
//*************************************  
Static function ProcArq(_aCabec)
	Local oExcel 	:= FWMSEXCEL():New()
	Local _cSheet 	:= "Dados"
	Local _cTable 	:= "Relatório Conferencia Mercado x Faturamento"
	Local aDados 	:= {}
	
	FERASE("C:\Temp\conferencia_fat_mer.xls")

	oExcel:AddworkSheet(_cSheet)
	oExcel:AddTable (_cSheet,_cTable)
	oExcel:AddColumn(_cSheet,_cTable,"Pedido",1,1)
	oExcel:AddColumn(_cSheet,_cTable,"Item Pedido",1,1)
	oExcel:AddColumn(_cSheet,_cTable,"Produto",1,1)
	oExcel:AddColumn(_cSheet,_cTable,"Descricao",1,1)
	oExcel:AddColumn(_cSheet,_cTable,"Qtd. Faturada",3,2)
	oExcel:AddColumn(_cSheet,_cTable,"Qtd. Separada",3,2)
	oExcel:AddColumn(_cSheet,_cTable,"Diferenca",3,2)

	for _i:= 1 to len(_aCabec)
	
		aDados:= {	_aCabec[_i,1],;
			_aCabec[_i,2],;
			_aCabec[_i,3],;
			_aCabec[_i,4],;
			_aCabec[_i,5],;
			_aCabec[_i,6],;
			_aCabec[_i,5] - _aCabec[_i,6]}

		oExcel:AddRow(_cSheet,_cTable,aDados)
		
	next _i
	
	aDados:= {}
	
	lOk := fCriaPasta("C:\Temp")
	
	If !lOk
		MsgInfo("Não foi possível criar pastas de destino (C:\Temp). Entre em contato com o Administrador.")
		Return
	Endif
	
	oExcel:Activate()
	oExcel:GetXMLFile("C:\Temp\conferencia_fat_mer.xls" )
	oExcelApp := MsExcel():New()
	
	winexec ("cmd /c start C:\Temp\conferencia_fat_mer.xls")
return

//*************************************
//**Verifica existência e cria a pasta.
//*************************************

Static Function fcriaPasta(cDir)
	Local lRet := .F.

	If !ExistDir(cDir)
		If MakeDir(cDir) == 0
			lRet := .T.
		Else
			lRet := .F.
		Endif
	Else
		lRet := .T.
	Endif

Return lRet

