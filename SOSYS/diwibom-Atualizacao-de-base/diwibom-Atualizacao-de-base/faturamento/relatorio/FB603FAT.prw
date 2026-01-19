#include "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB603FAT  ºAutor  ³Ezequiel Pianegonda º Data ³  21/12/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao pedidos funcionarios                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB603FAT()
	Local cDesc1		:= "Este programa tem como objetivo imprimir relatorio "
	Local cDesc2		:= "de acordo com os parametros informados pelo usuario."
	Local cDesc3		:= "Pedido Sorvete"
	Local cPict			:= ""
	Local titulo		:= "Pedido Sorvete"
	Local Cabec1		:= ""
	Local Cabec2		:= ""
	Local imprime		:= .T.
	Local aOrd			:= {}
	Local Li			:= 80
	Private lEnd		:= .F.
	Private lAbortPrint	:= .F.
	Private CbTxt		:= ""
	Private limite		:= 80
	Private tamanho		:= "P"
	Private nomeprog	:= "FB603FAT"
	Private nTipo		:= 18
	Private aReturn		:= { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
	Private nLastKey	:= 0
	Private cPerg		:= PADR("FB603FAT", Len(SX1->X1_GRUPO), " ")
	Private cbcont		:= 00
	Private CONTFL		:= 01
	Private m_pag		:= 01
	Private wnrel		:= "FB603FAT"
	Private cString		:= "SCJ"
	
	dbSelectArea("SF1")
	dbSetOrder(1)
	
	ValidPerg()
	
	Pergunte(cPerg, .F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a interface padrao com o usuario...                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	wnrel:= SetPrint(cString, NomeProg, cPerg, @titulo, cDesc1, cDesc2, cDesc3, .T., aOrd, .T., Tamanho, , .T.)
	
	If nLastKey == 27
		Return
	Endif
	
	SetDefault(aReturn, cString)
	
	If nLastKey == 27
		Return
	Endif
	
	nTipo:= If(aReturn[4] == 1, 15, 18)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	RptStatus({|| RunReport(Cabec1, Cabec2, Titulo, Li)}, Titulo)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RunReport ºAutor  ³Ezequiel Pianegonda º Data ³  21/12/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao de processamento do relatorio.                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FB603FAT                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RunReport(Cabec1, Cabec2, Titulo, Li)
	Local cQuery:= ""
	Local cAli:= GetNextAlias()
	Local nTot:= 0
	
	cQuery:= " SELECT * "
	cQuery+= " FROM  "+RetSqlTab("SCJ,SA1")
	cQuery+= " WHERE "+RetSqlFil("SCJ,SA1")+" AND "
	cQuery+= "       CJ_CLIENTE = A1_COD AND "
	cQuery+= "       CJ_LOJA = A1_LOJA AND "
	cQuery+= "       CJ_NUM BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND "
	cQuery+= "       CJ_CLIENTE BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' AND "
	cQuery+= "       CJ_EMISSAO BETWEEN '"+DtoS(MV_PAR05)+"' AND '"+DtoS(MV_PAR06)+"' AND "
	cQuery+= "       "+REtSqlDel("SCJ,SA1")
	
	TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	_lPrim := .t.
	Do While !&(cAli)->(EOF())
	
		If mv_par07 == 2
		
			If Li > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
				Cabec(Titulo, Cabec1, Cabec2, NomeProg, Tamanho, nTipo)'
				Li:= 8
			Endif
		Else
			if _lPrim 
				Cabec(Titulo, Cabec1, Cabec2, NomeProg, Tamanho, nTipo)
			Li:= 8
			Else
				Li:= 23
			Endif
		Endif
		
		nTot:= 0
		if !_lPrim
			Li++
			@Li, 000 PSAY Replic("-", 80)
			Li++
			Li++
		Endif
		
		@Li, 030 PSAY "PEDIDO DE SORVETE"
		Li++
		Li++
		@Li, 000 PSAY "FUNCIONARIO: "+&(cAli)->(A1_COD)+"/"+&(cAli)->(A1_LOJA)+"-"+&(cAli)->(A1_NOME)
		Li++
		@Li, 000 PSAY IIF(&(cAli)->(CJ_CONDPAG) = "000", "A VISTA", "DESCONTO EM FOLHA")+Space(5)+"NUMERO: "+&(cAli)->(CJ_NUM)+Space(31)+"DATA: "+DtoC(StoD(&(cAli)->(CJ_EMISSAO)))
		//                      1         2         3         4         5         6         7         8
		//             012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		Li++
		Li++
		@Li, 000 PSAY "PRODUTO                            CODIGO                 QTDE    VALOR    TOTAL"
		Li++
		_aSemEst := {}
		dbSelectArea("SCK")
		dbSetOrder(1)
		dbSeek(xFilial("SCK")+&(cAli)->(CJ_NUM))
		Do While !SCK->(EOF()) .AND. xFilial("SCK")+&(cAli)->(CJ_NUM) == SCK->CK_FILIAL+SCK->CK_NUM
			if SCK->CK_ELIPED == 'S' //Alltrim(SCK->CK_OBS) == "Sld Dis.: 0" //SCK->CK_ELIPED == 'S'
				AADD(_aSemEst,{Left(SCK->CK_DESCRI, 30),Left(SCK->CK_PRODUTO, 6),Left(SCK->CK_OBS, 12)})
			Else
				//@Li, 000 PSAY Left(SCK->CK_DESCRI, 35)
				//@Li, 041 PSAY Left(SCK->CK_PRODUTO, 6)
				@Li, 000 PSAY Left(SCK->CK_DESCRI, 30)
				@Li, 035 PSAY Left(SCK->CK_PRODUTO, 9)
				@Li, 043 PSAY Left(SCK->CK_OBS, 12)
				@Li, 054 PSAY Transform(SCK->CK_QTDVEN, "@e 9,999.99")
				@Li, 063 PSAY Transform(SCK->CK_PRCVEN, "@e 9,999.99")
				@Li, 072 PSAY Transform(SCK->CK_VALOR, "@e 9,999.99")
				nTot+= SCK->CK_VALOR
				Li++
			Endif
			SCK->(dbSkip())
		EndDo
		
		//20130919 - lista produtos que foram removidos por falta de estoque
		Li++
		If Len(_aSemEst)>0
			@Li, 000 PSAY "PRODUTOS SEM ESTOQUE"
			Li++
		Endif
		
		For nx:=1 to len(_aSemEst)
			@Li, 000 PSAY _aSemEst[nx][1]
			@Li, 035 PSAY _aSemEst[nx][2]
			@Li, 043 PSAY _aSemEst[nx][3]
			Li++
		Next
		
		if mv_par07 == 2
			Li:= 23
		Endif
		
		
		if mv_par07 == 2
			@Li, 000 PSAY "1a. VIA NF/RETIRADA "
		Else
			@Li, 020 PSAY "Valor Total "
		Endif
		@Li, 072 PSAY Transform(nTot, "@e 9,999.99")
		Li++
		Li++
		Li++
		@Li, 000 PSAY "OBS.:"+&(cAli)->(CJ_DOBS)
		Li++
		Li++
		
		
		
		If mv_par07 == 2
			Li++
			@Li, 000 PSAY Replic("-", 80)
			Li++
			Li++
			@Li, 030 PSAY "PEDIDO DE SORVETE"
			Li++
			Li++
			@Li, 000 PSAY "FUNCIONARIO: "+&(cAli)->(A1_COD)+"/"+&(cAli)->(A1_LOJA)+"-"+&(cAli)->(A1_NOME)
			Li++
			Li++
			@Li, 000 PSAY IIF(&(cAli)->(CJ_CONDPAG) = "000", "A VISTA", "DESCONTO EM FOLHA")+Space(5)+"NUMERO: "+&(cAli)->(CJ_NUM)+Space(31)+"DATA: "+DtoC(StoD(&(cAli)->(CJ_EMISSAO)))
			//                      1         2         3         4         5         6         7         8
			//             012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
			Li++
			Li++
			@Li, 000 PSAY "PRODUTO                            CODIGO                 QTDE    VALOR    TOTAL"
			Li++
			dbSelectArea("SCK")
			dbSetOrder(1)
			dbSeek(xFilial("SCK")+&(cAli)->(CJ_NUM))
			Do While !SCK->(EOF()) .AND. xFilial("SCK")+&(cAli)->(CJ_NUM) == SCK->CK_FILIAL+SCK->CK_NUM
				if SCK->CK_ELIPED == 'S' // Alltrim(SCK->CK_OBS) == "Sld Dis.: 0" //SCK->CK_ELIPED == 'S'
					
				Else
					@Li, 000 PSAY Left(SCK->CK_DESCRI, 30)
					@Li, 035 PSAY Left(SCK->CK_PRODUTO, 9)
					@Li, 043 PSAY Left(SCK->CK_OBS, 12)
					@Li, 054 PSAY Transform(SCK->CK_QTDVEN, "@e 9,999.99")
					@Li, 063 PSAY Transform(SCK->CK_PRCVEN, "@e 9,999.99")
					@Li, 072 PSAY Transform(SCK->CK_VALOR, "@e 9,999.99")
					Li++
				Endif
				SCK->(dbSkip())
			EndDo
			
			//20130919 - lista produtos que foram removidos por falta de estoque
			Li++
			If Len(_aSemEst)>0
				@Li, 000 PSAY "PRODUTOS SEM ESTOQUE"
			Else
				Li++
			Endif
			Li++
			For nx:=1 to len(_aSemEst)
				@Li, 000 PSAY _aSemEst[nx][1]
				@Li, 035 PSAY _aSemEst[nx][2]
				@Li, 043 PSAY _aSemEst[nx][3]
				Li++
			Next
			
			Li:= 55
			Li++
			@Li, 000 PSAY "2a. VIA RH/FINANCEIRO"
			@Li, 030 PSAY Replic("_", 30)
			@Li, 072 PSAY Transform(nTot, "@e 9,999.99")
			Li++
			@Li, 040 PSAY "ASSINATURA"
			Li++
			Li++
			@Li, 000 PSAY "OBS.:"+&(cAli)->(CJ_DOBS)
		Endif
		&(cAli)->(dbSkip())
		_lPrim := IIF(_lPrim == .T. , .F., .T.) 
	EndDo
	
	/*
	If Li > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo, Cabec1, Cabec2, NomeProg, Tamanho, nTipo)
		Li:= 8
	Endif
	*/
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza a execucao do relatorio...                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	SET DEVICE TO SCREEN
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se impressao em disco, chama o gerenciador de impressao...          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If aReturn[5]==1
		dbCommitAll()
		SET PRINTER TO
		OurSpool(wnrel)
	Endif
	
	MS_FLUSH()
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ValidPerg ³ Autor ³ Ezequiel Pianegonda   ³ Data ³21/12/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg()
	Local _aArea  := GetArea()
	Local _aRegs  := {}
	Local _aHelps := {}
	Local _i      := 0
	Local _j      := 0
	
	_aRegs = {}
	//             GRUPO  ORDEM PERGUNT                       PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID           VAR01       DEF01         DEFSPA1 DEFENG1 CNT01 VAR02 DEF02        DEFSPA2 DEFENG2 CNT02 VAR03 DEF03    DEFSPA3 DEFENG3 CNT03 VAR04 DEF04 DEFSPA4 DEFENG4 CNT04 VAR05 DEF05 DEFSPA5 DEFENG5 CNT05 F3     GRPSXG
	AADD (_aRegs, {cPerg, "01", "Pedido de                ?", "",    "",    "mv_ch1", "C", 09, 0,  0,     "G", "",             "mv_par01", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
	AADD (_aRegs, {cPerg, "02", "Pedido até               ?", "",    "",    "mv_ch2", "C", 09, 0,  0,     "G", "",             "mv_par02", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
	AADD (_aRegs, {cPerg, "03", "Cliente de               ?", "",    "",    "mv_ch3", "C", 06, 0,  0,     "G", "",             "mv_par03", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SA1"   , ""})
	AADD (_aRegs, {cPerg, "04", "Cliente até              ?", "",    "",    "mv_ch4", "C", 06, 0,  0,     "G", "",             "mv_par04", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SA1"   , ""})
	AADD (_aRegs, {cPerg, "05", "Emissão de               ?", "",    "",    "mv_ch5", "D", 08, 0,  0,     "G", "",             "mv_par05", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
	AADD (_aRegs, {cPerg, "06", "Emissão até              ?", "",    "",    "mv_ch6", "D", 08, 0,  0,     "G", "",             "mv_par06", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
	AADD (_aRegs, {cPerg, "07", "Apenas 1 Via             ?", "",    "",    "mv_ch7", "N", 01, 0,  0,     "C", "",             "mv_par07", "Sim",        "",     "",     "",   "",   "Não",       "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelps = {}
	//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD (_aHelps, {"01", {"Informe o pedido inicial a ser considera", "do                                      ", "                                        "}})
	AADD (_aHelps, {"02", {"Informe o pedido final a ser considerado", "                                        ", "                                        "}})
	AADD (_aHelps, {"03", {"Informe o cliente inicial a ser consider", "ado                                     ", "                                        "}})
	AADD (_aHelps, {"04", {"Informe o cliente final a ser considerad", "o                                       ", "                                        "}})
	AADD (_aHelps, {"05", {"Informe a data inicial a ser considerada", "considerado                             ", "                                        "}})
	AADD (_aHelps, {"06", {"Informe a data final a ser considerada  ", "considerado                             ", "                                        "}})
	
	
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