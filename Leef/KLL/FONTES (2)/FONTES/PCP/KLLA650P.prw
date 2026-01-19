#INCLUDE "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "PARMTYPE.CH"

/*/{Protheus.doc} KLLA650P
Rotina para impressão de OPs - jogará info para a KLLR040A

@type function
@author Rafael Scheibler
@since 05/04/2021
@version P12.1.25

@return null
/*/
User Function KLLA650P()

	Local cPerg := PadR("KLLA650P",10)
	
	//Pergunta
	 If Pergunte(cPerg,.T.)
        Processa({|| ProcOPs()}, "Selecionando OPs ... " )
    ENDIF

Return


//Rotina que busca dados + alimenta a tabela temporária do MarkBrowse
Static Function ProcOPs()

	Local aTemp   := {}
	Local cQuery  := ""

	Private oTempTable

	//Variáveis para MarkBrowse
	Private cMark    := ""
	Private oMark

	Private lInverte := .F.

	Private cTMP	:= GetNextAlias() //Alias Tabela Temporária
	Private cTRB 	:= GetNextAlias() //Alias Tabela Temporária

	cMark := GetMark()

	aAdd(aTemp,{"OK"    	,"C",002					,0}) //Campo Mark
	aAdd(aTemp,{"NUMERO"	,"C",TamSX3("ZZD_NUM")[1]	,0}) //Nest Gerado
	aAdd(aTemp,{"OP"		,"C",TamSX3("D4_OP")[1]     ,0}) //OP Gerada
	aAdd(aTemp,{"PRODUTO"	,"C",TamSX3("ZZD_CHAPA")[1]	,0}) //Produto da OP
	aAdd(aTemp,{"ENTREGA" 	,"D",008					,0}) //Entrega da OP
	aAdd(aTemp,{"QTDE"  	,"N",012	                ,0}) //Quantidade do Componente

	oTempTable := FWTemporaryTable():New( cTMP, aTemp ) //-> Objeto FWTemporaryTable
	oTempTable:Create()

	cQuery := "SELECT ZZE_NUM,SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN AS OP,SC2.C2_PRODUTO,SC2.C2_DATPRF,SC2.C2_QUANT "
	cQuery += "FROM "+RetSqlName("ZZE")+" ZZE "
    cQuery += "		INNER JOIN "+RetSqlName("ZZD")+" ZZD ON ZZE.ZZE_FILIAL = ZZD.ZZD_FILIAL AND ZZE.ZZE_NUM = ZZD.ZZD_NUM "
    cQuery += "		INNER JOIN "+RetSqlName("SC2")+" SC2 ON ZZE.ZZE_FILIAL = SC2.C2_FILIAL AND ZZE.ZZE_OP = SC2.C2_NUM "
	cQuery += "WHERE ZZE.D_E_L_E_T_ <> '*' AND SC2.D_E_L_E_T_ <> '*' AND ZZD.D_E_L_E_T_ <> '*' "
	cQuery += "AND ZZE.ZZE_NUM >= '"+MV_PAR01+"' AND ZZE.ZZE_NUM <= '"+MV_PAR02+"' "
	cQuery += "AND ZZD.ZZD_DATA >= '"+DTOS(MV_PAR03)+"' AND ZZD.ZZD_DATA <= '"+DTOS(MV_PAR04)+"' "

	cQuery := ChangeQuery(cquery)

	DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cTRB , .F., .F. )

	DBSelectArea(cTRB)
	(cTRB)->(DBGotop())

	While (cTRB)->(!eof())

		(cTMP)->(DBAppend(.f.))
			(cTMP)->NUMERO 	:= (cTRB)->ZZE_NUM
			(cTMP)->OP		:= (cTRB)->OP
			(cTMP)->PRODUTO	:= (cTRB)->C2_PRODUTO
			(cTMP)->ENTREGA	:= STOD((cTRB)->C2_DATPRF)
			(cTMP)->QTDE	:= (cTRB)->C2_QUANT
		(cTMP)->(DBCommit())

		(cTRB)->(DBSkip())
	EndDo

	(cTRB)->(DbCloseArea()) //Fecha a consulta que originou o Markbrowse

	//Chama função que exibe a janela com MarkBrowse
	SelLista()

return


//=======================================================//
Static Function SelLista(lExecucaoPosterior)

	Local _stru:={}
	Local aCpoBro := {}
	Local oDlg1
	Local lRet := .T.
	lExecucaoPosterior := If( lExecucaoPosterior == Nil, .F., lExecucaoPosterior )

//Define quais colunas (campos da TRB) serao exibidas na MsSelect
	aCpoBro	:= 	{	{ "OK"	 	,, "" 						,"@!" },;
					{ "NUMERO"	,, "Nro. Nest" 				,"@!" },;
					{ "OP"		,, "Ordem Prod." 			,"@!" },;
					{ "PRODUTO"	,, "Produto" 				,"@!" },;
					{ "ENTREGA"	,, "Entrega" 				,"@!" },;
					{ "QTDE"	,, "Quantidade" 			,"@E 999999999999" }}

	DbSelectArea(cTMP)
	(cTMP)->(DbGotop())

	//TELA DE MARCAÇÃO PARA AS ETIQUETAS A IMPRIMIR
	DEFINE MSDIALOG oDlg1 TITLE "Seleção de OPs - IMPRESSAO" From 9,0 To 315,800 PIXEL
	oMark := MsSelect():New(cTMP,"OK","",aCpoBro,@lInverte,@cMark,{30,1,150,400},,,,,)
	oMark:bMark := {| | Disp()}
	oMark:oBrowse:lCanAllmark := .T.
	oMark:oBrowse:bAllMark :={|| RdMarkAll(cTMP, oMark, cMark, "OK")}

	ACTIVATE MSDIALOG oDlg1 CENTERED ON INIT EnchoiceBar(oDlg1,{|| (oDlg1:End(), U_K650Imp() )},{|| (oDlg1:End(),CloseTMP())})

Return



//FUNÇÃO PARA MARCAR E DESMARCAR ITENS NO GRID
Static Function Disp()

	RecLock(cTMP,.F.)
	If Marked("OK")
		(cTMP)->OK := cMark
	Else
		(cTMP)->OK := ""
	Endif
	MSUNLOCK()
	oMark:oBrowse:Refresh()

Return()


//Função para marcar todos os itens no GRID
Static Function RDMarkAll( cAlias, oMark, cMarca, cCpoMark )
	Local nRecno
	DbSelectArea( cAlias )
	nRecno:=Recno()
	DbGoTop()

	Do While !Eof()
		RecLock(cAlias,.F.)

		If Empty(&(cCpoMark))
			Replace &(cCpoMark) With cMarca
		Else
			Replace &(cCpoMark) With "  "
		EndIf
		MsUnlock()
		DbSkip()
	End
	DbGoTo(nRecno)
	oMark:oBrowse:Refresh()
Return( .T. )


//Fecha tabela temporaria TMP
Static Function CloseTMP()

	oTempTable:Delete()

Return()


//Rotina que vai fazer a impressao das OPs
User Function K650Imp()

Private cOpsPrn := "("

	//Verifico se tem itens marcados ... 
	DBSelectArea(cTMP)
	(cTMP)->(DBGotop())

	While (cTMP)->(!eof())

		if !empty((cTMP)->OK)
			cOpsPrn += "'" + (cTMP)->OP + "',"
		endif

		(cTMP)->(DBSkip())

	EndDo

	if !empty(cOpsPrn) .and. len(cOpsPrn) > 1
		cOpsPrn := SUBSTR(cOpsPrn,1,len(cOpsPrn)-1) + ")" //Tira a ultima virgula
	endif

	u_KLLR040A()


Return
