#Include 'Protheus.ch'

Static aNewPar := {}

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ OM010VLD ³ Autor ³ Diego Peruzzo               ³ Data ³ 20/06/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ felipe.raota@totvs.com.br             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de Entrada executado na Validação do Reajuste da Tabela     ³±±
±±³          ³ de Preços                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


User Function OM010VLD()
Local aArea	:= GetArea()
Local cPerg := PadR("OMS011",Len(SX1->X1_GRUPO))
Local lRet  := .T.

Pergunte(cPerg,.F.)

IF ValidPerg(cPerg)
	lRet := .F.
	MsgStop("Parametros de filtro foram atualizados. Execute a rotina de Reajuste de Preços novamente.","OM010VLD")
endif

RestArea(aArea)
Return lRet



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ OM010REJ ³ Autor ³ Diego Peruzzo               ³ Data ³ 20/06/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ felipe.raota@totvs.com.br             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de Entrada executado no Reajuste da Tabela de Preços        ³±±
±±³          ³ para modificar a Queyr e incluir o relacionamento da B1 e seus    ³±±
±±³          ³ Parametros                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function OM010REJ()
Local aArea	 := GetArea()
Local cQuery := UPPER(ParamIXB[01])
Local nLoc	 := 0

nLoc := AT(RetSQLName("DA1"),cQuery) + 09
cQuery := Left(cQuery,nLoc) + ", " + RetSQLTAB("SB1") + SubStr(cQuery,nLoc+1)

nLoc := AT("ORDER BY",cQuery)
cQuery := Left(cQuery,nLoc-1)
cQuery += " AND " + RetSQLCOND("SB1") + " AND DA1.DA1_CODPRO = SB1.B1_COD "
cQuery += " AND SB1.B1_MCODF   BETWEEN '" + &(aNewPar[01]) + "' AND '" + &(aNewPar[02]) + "'"
cQuery += " AND SB1.B1_MCLASSE BETWEEN '" + &(aNewPar[03]) + "' AND '" + &(aNewPar[04]) + "'"
cQuery += " ORDER BY "+SqlOrder(DA1->(IndexKey()))

RestArea(aArea)
Return cQuery


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ ValidPerg ³ Autor ³ Lucas A. Maffazioli        ³ Data ³ 26/02/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Função auxiliar para tratamento de perguntas	com cópia de SX1     ³±±
±±³          ³                                                                   ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg(cPerg)

	local _cAlias 	:= Alias ()
	local _aRegs 	:= {}
	Local cPerg   	:= PadR(cPerg,Len(SX1->X1_GRUPO))
	Local cOrPerg	:= Padr("FIN940",Len(SX1->X1_GRUPO))
	Local aHelp		:= {}
	Local cHelp		:= ""
	Local aPrgs		:= {}
	Local aArea		:= SX1->(GetArea())
	Local lAtu		:= .T.

//          GRUPO  ORDEM PERGUNT                 PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01 DEFSPA1 DEFENG1 CNT01 VAR02 DEF02  DEFSPA2 DEFENG2 CNT02 VAR03 DEF03     DEFSPA3   DEFENG3   CNT03 VAR04 DEF04 DEFSPA4 DEFENG4 CNT04 VAR05 DEF05 DEFSPA5 DEFENG5 CNT05    F3     GRPSXG PYME   HELP   PICTURE
	SX1->( dbSetOrder(1) )
	If SX1->(MsSeek( cPerg ))
		
		While SX1->X1_GRUPO == cPerg
				
			IF !("Fabricante" $ SX1->X1_PERGUNT) .and. !("Classe" $ SX1->X1_PERGUNT)
				AADD(_aRegs, { cPerg,SX1->X1_ORDEM,SX1->X1_PERGUNT,SX1->X1_PERSPA,SX1->X1_PERENG,SX1->X1_VARIAVL,;
				SX1->X1_TIPO,SX1->X1_TAMANHO,SX1->X1_DECIMAL,SX1->X1_PRESEL,SX1->X1_GSC,SX1->X1_VALID,SX1->X1_VAR01,;
				SX1->X1_DEF01,SX1->X1_DEFSPA1,SX1->X1_DEFENG1,SX1->X1_CNT01,SX1->X1_VAR02,SX1->X1_DEF02,;
				SX1->X1_DEFSPA2,SX1->X1_DEFENG2,SX1->X1_CNT02,SX1->X1_VAR03,SX1->X1_DEF03,SX1->X1_DEFSPA3,;
				SX1->X1_DEFENG3,SX1->X1_CNT03,SX1->X1_VAR04,SX1->X1_DEF04,SX1->X1_DEFSPA4,SX1->X1_DEFENG4,SX1->X1_CNT04,;
				SX1->X1_VAR05,SX1->X1_DEF05,SX1->X1_DEFSPA5,SX1->X1_DEFENG5,SX1->X1_CNT05,;
				SX1->X1_F3,SX1->X1_PYME,SX1->X1_GRPSXG,SX1->X1_HELP,SX1->X1_PICTURE,SX1->X1_IDFIL })
			else
				lAtu := .F.
			EndIf
			
			SX1->(dbSkip())
		EndDo
	EndIf
	
	
	AADD( _aRegs ,  {cPerg,cValtoChar(Len(_aRegs)+1),"Fabricante Inicial ?"		,"",    "",    "MV_"+Soma1(Right(_aRegs[Len(_aRegs),06],3)),"C" ,06     ,0      ,0     ,"G",""    ,"MV_PAR"+StrZero(Val(Right(Alltrim(_aRegs[Len(_aRegs),13]),2))+1,2),"","","","","","","","","","","","","","","","","","","","","","","","","SA2" , "" })
	aADD(aNewPar,_aRegs[Len(_aRegs),13])
	AADD( _aRegs ,  {cPerg,cValtoChar(Len(_aRegs)+1),"Fabricante Final ?"      	,"",    "",    "MV_"+Soma1(Right(_aRegs[Len(_aRegs),06],3)),"C" ,06     ,0      ,0     ,"G",""    ,"MV_PAR"+StrZero(Val(Right(Alltrim(_aRegs[Len(_aRegs),13]),2))+1,2),"","","","","","","","","","","","","","","","","","","","","","","","","SA2" , "" })
	aADD(aNewPar,_aRegs[Len(_aRegs),13])
	AADD( _aRegs ,  {cPerg,cValtoChar(Len(_aRegs)+1),"Classe Inicial ?"       	,"",    "",    "MV_"+Soma1(Right(_aRegs[Len(_aRegs),06],3)),"C" ,06     ,0      ,0     ,"G",""    ,"MV_PAR"+StrZero(Val(Right(Alltrim(_aRegs[Len(_aRegs),13]),2))+1,2),"","","","","","","","","","","","","","","","","","","","","","","","","SZ4" , "" })
	aADD(aNewPar,_aRegs[Len(_aRegs),13])
	AADD( _aRegs ,  {cPerg,cValtoChar(Len(_aRegs)+1),"Classe Final ?"         	,"",    "",    "MV_"+Soma1(Right(_aRegs[Len(_aRegs),06],3)),"C" ,06     ,0      ,0     ,"G",""    ,"MV_PAR"+StrZero(Val(Right(Alltrim(_aRegs[Len(_aRegs),13]),2))+1,2),"","","","","","","","","","","","","","","","","","","","","","","","","SZ4" , "" })
	aADD(aNewPar,_aRegs[Len(_aRegs),13])
	
	IF !lAtu
		Return lAtu
	endif
	
	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg + _aRegs [_i, 2])
			RecLock ("SX1", .T.)
		else
			RecLock ("SX1", .F.)
		endif
		For _j := 1 to FCount ()
		
		// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
				FieldPut (_j, _aRegs [_i, _j])
			Endif
		Next
		MsUnlock ()
	Next

// Deleta perguntas excedentes (se existirem no SX1)
	DbSeek (cPerg + soma1 (_aRegs [len (_aRegs), 2]), .T.)
	do while ! eof () .and. x1_grupo == cPerg
		reclock ("SX1", .F.)
		dbdelete ()
		msunlock ()
		dbskip ()
	enddo
	DbSelectArea (_cAlias)

Return lAtu

