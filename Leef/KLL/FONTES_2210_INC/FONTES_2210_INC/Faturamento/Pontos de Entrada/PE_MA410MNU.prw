#INCLUDE "TOTVS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*/{Protheus.doc} MA410MNU
//Ponto de entrada disparado antes da abertura do Browse, caso Browse inicial da rotina esteja habilitado,
//ou antes da apresentação do Menu de opções (caso Browse inicial esteja desabilitado).

//Adicionada opção para Lib Estoque x WMS com controle de usuário por parâmetro - Rafael Scheibler

@author Celso Rene
@since 24/09/2019
@version 1.0
@type function
/*/
User Function MA410MNU()

	Local cUser	:= Alltrim( RetCodUsr() )

    aAdd( aRotina, { OemToAnsi("Peso e Especie.")  ,"U_xAjuSC5()" 	,0,6,0 ,NIL }	)

	If cUser $ GetMV("ES_USRLESP")
     //   aAdd( aRotina, { OemToAnsi("Lib. Estoque x WMS")  ,"U_KLLLibE(SC5->C5_NUM)" 	,0,6,0 ,NIL}	)
    EndIf

	IF cUser $ GetMV("ES_USRCNH")
		aAdd( aRotina, { OemToAnsi("Altera Ped. CNH")  ,"U_KLLPCNH(SC5->C5_NUM)" 	,0,6,0 ,NIL}	)
	Endif

	IF cUser $ GetMV("ES_USRCLI")
		aAdd( aRotina, { OemToAnsi("Altera Cliente") ,"U_KLLA98()",0,6,0 ,NIL}	)
	Endif

Return()

/*/{Protheus.doc} xAjuSC5
//Rotina para gravaca dos pesos e especie do documento.
@author Celso Rene
@since 24/09/2019
@version 1.0
@type function
/*/
User Function xAjuSC5()

	Local cCGC     := ""
	Local cIe      := ""
	Local cAlias   := ""
	Local _cQuery  := ""
    Local nValNot  := 0
	Local cTipo    := Iif( SC5->C5_TIPO $ "NCIP", "C", "F" )
    Local cCliForn := SC5->C5_CLIENTE + SC5->C5_LOJACLI
    Local cPedido  := SC5->C5_NUM
    Local dEmissao := SC5->C5_EMISSAO

    Private nPbruto  := SC5->C5_PBRUTO
    Private nPliq    := SC5->C5_PESOL
    Private cEspecie := SC5->C5_ESPECI1
    Private cVolume  := SC5->C5_VOLUME1
    Private cTransp  := SC5->C5_TRANSP
    Private cCondic  := SC5->C5_CONDPAG
    Private cMennota := If( !Empty( SC5->C5_MENNOTA ), AllTrim( SC5->C5_MENNOTA ), Space( Len( SC5->C5_MENNOTA ) ) )
    Private cMenEixo := If( !Empty( SC5->C5_MENSEXO ), AllTrim( SC5->C5_MENSEXO ), Space( Len( SC5->C5_MENSEXO ) ) )
	Private cMeMeixo := SC5->C5_HISTEIX
	Private cNfRem   := Space(9)
	Private cSerRem  := Space(3)
	Private cFilRem  := Space(4)
	Private cChave   := Space(44)

	// Jean Rehermann - Solutio IT - 22/09/2020
	// Faz a validação do status do pedido antes de continuar com a rotina
	If !Empty( SC5->C5_NOTA ) .Or. ( SC5->C5_LIBEROK=='E' .And. Empty( SC5->C5_BLQ ) )
		MsgAlert("Pedido já faturado e encerrado, não pode ser alterado!","Atenção")

		Return
	EndIf

    _cQuery := "SELECT SUM(C6_VALOR) AS VALPED "
	_cQuery += " FROM " + RETSQLNAME("SC6")
	_cQuery += " WHERE C6_NUM     = '" + SC5->C5_NUM +"' "
	_cQuery += "   AND D_E_L_E_T_ <> '*' "
	_cQuery += "   AND C6_FILIAL  = '" + xFilial("SC6") + "' "

	TCQuery _cQuery New Alias ( cAlias := GetNextAlias() )
	nValNot := (cAlias)->VALPED
	(cAlias)->( DbCloseArea() )

    If cTipo == "C"
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek( xFilial("SA1") + cCliForn )
	ElseIf cTipo == "F"
		DbSelectArea("SA2")
		DbSetOrder(1)
		DbSeek( xFilial("SA2") + cCliForn )
	EndIf

	If !Eof()
        cCliForn := cCliForn +" - "+ AllTrim( Iif( cTipo == "C", SA1->A1_NOME, SA2->A2_NOME ) )
        cCGC     := Iif( cTipo == "C", SA1->A1_CGC, SA2->A2_CGC )
        cIE      := AllTrim( Iif( cTipo == "C", SA1->A1_INSCR, SA2->A2_INSCR ) )
    Endif

	oDlg1  := MSDialog():New( 168,539,704,1180,"Alteração dos dados de Emabrque do P.V.: ",,,.F.,,,,,,.T.,,,.T. )
	oSay01 := TSay():New( 005,004,{||"Pedido" },oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,008)
	oSay02 := TSay():New( 005,053,{|| cPedido },oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
	oSay03 := TSay():New( 005,085,{||"emitido em"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,028,008)
	oSay04 := TSay():New( 005,120,{|| DtoC( dEmissao ) },oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,008)
	oSay05 := TSay():New( 015,004,{|| Iif( cTipo == "C", "Cliente", "Fornecedor") },oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,008)
	oSay06 := TSay():New( 015,056,{|| cCliForn },oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,240,008)
	oSay07 := TSay():New( 025,004,{||"CNPJ/IE" },oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,008)
	oSay08 := TSay():New( 025,056,{|| cCGC+" / "+cIE },oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,240,008)
	oSay09 := TSay():New( 035,004,{||"Valor da Nota" },oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,008)
	oSay10 := TSay():New( 035,056,{|| Transform( nValNot, "@E 9,999,999.99") },oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,240,008)
	oSay11 := TSay():New( 124,128,{|| Space(1) /*TRANSP*/},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,180,008)
	oSay12 := TSay():New( 140,128,{|| Space(1) /*CONDIC*/},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,180,008)
	oSay13 := TSay():New( 052,128,{||"Histórico das mensagens do Eixo"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,092,008)

	oGet1  := TGet():New( 060,005,{|u| If(Pcount()>0,nPbruto:=u,nPbruto)}  ,oDlg1,060,008,'@E 99999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,,"nPbruto" ,,,,.F.,.F.,,PADR("Peso Bruto",20),2)
	oGet2  := TGet():New( 076,005,{|u| If(Pcount()>0,nPliq:=u  ,nPliq  )}  ,oDlg1,060,008,'@E 99999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,,"nPliq"   ,,,,.F.,.F.,,PADR("Peso Líquido",20),2)
	oGet3  := TGet():New( 092,005,{|u| If(Pcount()>0,cEspecie:=u,cEspecie)},oDlg1,060,008,'@!'         ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,,"cEspecie",,,,.F.,.F.,,PADR("Espécie",20),2)
	oGet4  := TGet():New( 108,005,{|u| If(Pcount()>0,cVolume:=u,cVolume)}  ,oDlg1,060,008,'@E 9999'    ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,,"cVolume" ,,,,.F.,.F.,,PADR("Volume",20),2)
	oGet5  := TGet():New( 124,005,{|u| If(Pcount()>0,cTransp:=u,cTransp)}  ,oDlg1,060,008,'@!'         ,{|| Vazio().Or.ExistCpo("SA4",cTransp) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA4","cTransp" ,,,,.F.,.F.,,PADR("Transportadora",20),2)
	oGet6  := TGet():New( 140,005,{|u| If(Pcount()>0,cCondic:=u,cCondic)}  ,oDlg1,060,008,'@!'         ,{|| Vazio().Or.ExistCpo("SE4",cCondic) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SE4","cCondic" ,,,,.F.,.F.,,PADR("Condição",20),2)
	oGet7  := TGet():New( 156,005,{|u| If(Pcount()>0,cMennota:=u,cMennota)},oDlg1,250,008,'@!'         ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,,"cMennota",,,,.F.,.F.,,PADR("Mensagem Nota",20),2)
	oGet8  := TGet():New( 172,005,{|u| If(Pcount()>0,cMenEixo:=u,cMenEixo)},oDlg1,250,008,'@!'         ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,,"cMenEixo",,,,.F.,.F.,,PADR("Mensagem Eixo",20),2)
	oMGet1 := TMultiGet():New( 064,128,{|u| If(PCount()>0,cMeMeixo:=u,cMeMeixo)},oDlg1,176,048,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
	
	oGrp1  := TGroup():New( 204,008,236,320,"[ Exclusivo para Remessas ]",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oSayR  := TSay():New( 222,015,{||"Selecionar a Nota de faturamento referente à remessa"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,132,008)
	oGetR1 := TGet():New( 215,160,{|u| If(Pcount()>0,cFilRem:=u,cFilRem)},oGrp1,020,008,'@!',{|| .T. },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cFilRem",,,,.F.,.F.,,"Filial",1)
	oGetR1 := TGet():New( 215,200,{|u| If(Pcount()>0,cSerRem:=u,cSerRem)},oGrp1,020,008,'@!',{|| .T. },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cSerRem",,,,.F.,.F.,,"Série",1)
	oGetR1 := TGet():New( 215,240,{|u| If(Pcount()>0,cNfRem:=u,cNfRem)  },oGrp1,060,008,'@!',{|| Vazio().Or.ValNfRem(cFilRem,cNfRem,cSerRem) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNfRem",,,,.F.,.F.,,"Nr NF Saída",1)

	oBtn1  := TButton():New( 240,224,"GRAVAR",oDlg1,{|| FGrava(), oDlg1:End() },077,012,,,,.T.,,"",,,,.F. )

	oMGet1:Disable()
	oDlg1:Activate(,,,.T.)

Return()


/*/{Protheus.doc} FGrava
//Atualizando SC5 - peso
@author Celso Rene
@since 31/07/2019
@version 1.0
@type function
/*/
Static Function FGrava()

	Local aAreaSC6 := SC6->( GetArea() )

    SC5->( RecLock("SC5",.F.) )
		SC5->C5_PBRUTO   := nPbruto
		SC5->C5_PESOL    := nPliq
		SC5->C5_ESPECI1  := cEspecie
		SC5->C5_VOLUME1  := cVolume
		SC5->C5_TRANSP   := cTransp
		SC5->C5_MENNOTA  := AllTrim( cMennota )
		SC5->C5_MENSEXO  := AllTrim( cMenEixo )
		
		If !Empty( cMenEixo ) .And. !( AllTrim( cMenEixo ) $ cMeMeixo )
			If !Empty( SC5->C5_HISTEIX )
				SC5->C5_HISTEIX := AllTrim( cMeMeixo ) + CHR(13) + CHR(10) + AllTrim( cMenEixo )
			Else
				SC5->C5_HISTEIX := AllTrim( cMenEixo )
			EndIf
		EndIf

		SC5->C5_CONDPAG := cCondic

    SC5->( MsUnlock() )

	If( !Empty( cFilRem ) .And. !Empty( cChave ) .And. !Empty( cNfRem ) )

		dbSelectArea("SC6")
		dbSetOrder(1)
		dbSeek( xFilial("SC6") + SC5->C5_NUM )

		While !SC6->( Eof() ) .And. SC6->C6_NUM = SC5->C5_NUM

			If AllTrim( SC6->C6_CF ) $ "5902/5903/6902/6903"

				MSMM(,Len(SYP->YP_TEXTO),,"NF: " + cNfRem + " Item: " + SC6->C6_ITEMORI,1,,,"SC6","C6_CODINF")

			ElseIf AllTrim( SC6->C6_CF ) $ "5925/6925"

				MSMM(,Len(SYP->YP_TEXTO),,cChave,1,,,"SC6","C6_CODINF")
			
			EndIf

			SC6->( dbSkip() )
		End
	
	EndIf

	RestArea( aAreaSC6 )

Return()


//Rotina para alteração Pedido CNH
User Function KLLPCNH(_cPedido)

	Local cCodCNH := "003855"
	Local cLojCNH := "01"

	Local aAreaSC5	:= SC5->( GetArea() )
	Local aAreaSC6	:= SC6->( GetArea() )

	IF MSGYESNO("Tem certeza que deseja alterar o Pedido " + _cPedido + " para o cliente CNH?", "A T E N Ç Ã O" )

		DBSelectArea("SC5")
		DBSetOrder(1)
		SC5->(DBGOTOP())
		IF DBSeek(xFilial("SC5")+_cPedido)

			RecLock("SC5",.f.)
				SC5->C5_CLIENTE := cCodCNH
				SC5->C5_LOJACLI := cLojCNH
				SC5->C5_CLIENT  := cCodCNH
				SC5->C5_LOJAENT := cLojCNH
			MsUnlock()

			DBSelectArea("SC6")
			DBSetOrder(1)
			SC6->(DBGOTOP())
			DBSeek(xFilial("SC6")+_cPedido)

			While SC6->(!EOF()) .AND. SC6->C6_FILIAL == xFilial("SC6") .AND. SC6->C6_NUM == _cPedido
			
				Reclock("SC6",.F.)
					SC6->C6_CLI := cCodCNH
					SC6->C6_LOJA := cLojCNH
				MSUnlock()

				SC6->(DBSkip())

			Enddo	

			MsgInfo("Pedido " + _cPedido + " alterado com sucesso!","Atenção")

		ENDIF
	ENDIF

	RestArea( aAreaSC5 )
	RestArea( aAreaSC6 )

Return

// Jean Rehermann - Soutio IT- 16/08/2021 - Valida a nota de venda referente à remessa
Static Function ValNfRem( cFilRem, cNota, cSerie )

	Local nQtRec := 0
	Local cAlias := ""
	Local cQuery := ""
	Local lRet   := .T.
	Local aArea  := GetArea()

	dbSelectArea("SF2")
	dbSetOrder(1)
	If( !Empty( cFilRem ) .And. !Empty( cSerie ) .And. !Empty( cNota ) )

		If !dbSeek( cFilRem + cNota + cSerie )
			MsgAlert("Nota fiscal "+ cNota +" / "+ cSerie +" não existe na Filial " + cFilRem,"Atenção" )
			lRet := .F.
		Else
			cChave := SF2->F2_CHVNFE

			If Empty( cChave )
				MsgAlert("Nota fiscal "+ cNota +"/"+ cSerie +" ainda não transmitida para o Sefaz (sem chave)","Atenção")
				lRet := .F.
			EndIf
		EndIf

		If lRet

			cQuery := "SELECT COUNT(*) TOTAL "
			cQuery += "FROM "+ RetSqlName("SC6")
			cQuery += " WHERE D_E_L_E_T_ = ' ' "
			// A consulta deverá ser feita em qualquer Filial
			//cQuery += " AND C6_FILIAL = '"+ xFilial("SC6") +"' "
			cQuery += " AND C6_NUM <> '" + SC5->C5_NUM + "'"
			cQuery += " AND C6_CODINF IN( "
			cQuery += "    SELECT YP_CHAVE "
			cQuery += "    FROM "+ RetSqlName("SYP")
			cQuery += "    WHERE YP_CAMPO = 'C6_CODINF' "
			cQuery += "      AND D_E_L_E_T_ = ' ' "
			cQuery += "      AND ( YP_TEXTO LIKE '%"+ cChave +"%' "
			cQuery += "       OR  YP_TEXTO LIKE '%"+ cNota +"%' ) ) "

			TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
			nQtRec := (cAlias)->TOTAL
			(cAlias)->( DbCloseArea() )

			If nQtRec > 0
				MsgAlert("Já existe amarração em PV com a chave desta nota: "+ cChave ,"Atenção")
				lRet := .F.
			Else
				MsgInfo("Nota Fiscal é válida !", "Operação Triangular KLL")
			EndIf
		
		EndIf
	EndIf

	RestArea( aArea )

Return( lRet )
