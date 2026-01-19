#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWCOMMAND.CH"

#Include "FwPrintSetup.ch"

#Include "Totvs.ch"
#Include "RptDef.CH"

/*/{Protheus.doc} KLLNS02
Efetua a reimpressão de etiquetas de números de série

@type function
@author Rafael Scheibler
@since 26/08/2021
@version P12.1.25

@return nil
/*/

user function KLLNS02

	Local aPergs    := {}
    Local cOP       := SPACE(TamSX3("ZZS_OP")[1])
    Local aTemp     := {}
    Local cTituloOP := ""

    Private cAliasZZS := GetNextAlias() //Alias da query
    Private cTMP      := GetNextAlias() //Alias da temporária do MarkBrowser

	Private oTempTable

	//Variáveis para MarkBrowse
	Private cMark    := ""
	Private oMark

	Private lInverte := .F.

    cMark := GetMark()

    //Estrutura da tabela temporária
    aAdd(aTemp,{"OK"        ,"C",002					    ,0}) //Campo Mark
    aAdd(aTemp,{"NROSER"    ,"C",TamSX3("ZZS_NUM")[1]		,0}) //Campo Mark
	aAdd(aTemp,{"DTNSER"    ,"D",008					    ,0}) //Data do Apontamento
	aAdd(aTemp,{"HORA"	    ,"C",005					    ,0}) //Hora do Apontamento
	aAdd(aTemp,{"CUSER"      ,"C",020	                    ,0}) //User do apontamento

	oTempTable := FWTemporaryTable():New( cTMP, aTemp ) //-> Objeto FWTemporaryTable
	oTempTable:Create()

    aAdd(aPergs, {1, "Digite a OP:"     , cOP   , ""        , ".T."       , "SC2KLL", ".T.", 80, .T.})

    If !ParamBox(aPergs, "Informe os parâmetros", , , , , , , , , .F., .F.) //Sem Salvamento
        Return()
    ENDIF

    cTituloOP := MV_PAR01

    cQuery := "SELECT ZZS_NUM,ZZS_DATA,ZZS_HORA,ZZS_USER  "
    cQuery += "FROM "+RetSqlName("ZZS")+" ZZS "
    cQuery += "WHERE ZZS.D_E_L_E_T_ <> '*' "
    cQuery += "  AND ZZS.ZZS_FILIAL = '"+xFilial("ZZS")+"' "
    cQuery += "  AND ZZS.ZZS_OP = '"+MV_PAR01+"' "
    cQuery += "ORDER BY ZZS_NUM "
    cQuery := ChangeQuery( cQuery )
    dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasZZS,.F.,.T. )

    IF (cAliasZZS)->(!EOF())

        While (cAliasZZS)->(!EOF())

            (cTMP)->(DBAppend(.f.)) //DBAppend( .F. )
                (cTMP)->NROSER     := (cAliasZZS)->ZZS_NUM
                (cTMP)->DTNSER	   := STOD((cAliasZZS)->ZZS_DATA)
                (cTMP)->HORA	   := (cAliasZZS)->ZZS_HORA
                (cTMP)->CUSER	   := alltrim(FwGetUserName((cAliasZZS)->ZZS_USER)) 
            (cTMP)->(DBCommit())

            (cAliasZZS)->(DBSkip())

        EndDo

    ELSE
        MsgAlert("Não há dados para apresentar!","I N F O")
    ENDIF

    //Chama função que exibe a janela com MarkBrowse
	SelLista()

return


//=======================================================//
Static Function SelLista(lExecucaoPosterior)

	Local aCpoBro := {}
	Local oDlgK
    Local nOpca := 0

	lExecucaoPosterior := If( lExecucaoPosterior == Nil, .F., lExecucaoPosterior )

    //Define quais colunas (campos da TRB) serao exibidas na MsSelect
	aCpoBro	:= 	{	{ "OK"	 	,, "" 			,"@!" },;
                    { "NROSER"	,, "" 			,"@!" },;
					{ "DTNSER"	,, "Dt. Fabric.","@!" },;
					{ "HORA"	,, "Hr. Fabric.","@!" },;
                    { "CUSER"	,, "Usuário" 	,"@!" }}

	DbSelectArea(cTMP)
	(cTMP)->(DbGotop())

	//TELA DE MARCAÇÃO PARA AS ETIQUETAS A IMPRIMIR
	DEFINE MSDIALOG oDlgK TITLE "Seleção de Etiquetas Números de Série" From 9,0 To 315,800 PIXEL

	oMark := MsSelect():New(cTMP,"OK","",aCpoBro,@lInverte,@cMark,{30,1,150,400},,,,,)
	oMark:bMark := {| | Disp()}
	oMark:oBrowse:lCanAllmark := .T.
	oMark:oBrowse:bAllMark :={|| RdMarkAll(cTMP, oMark, cMark, "OK")}

	ACTIVATE MSDIALOG oDlgK ON INIT EnchoiceBar(oDlgK,{|| nOpca := 1,oDlgK:End()},{|| nOpca := 2,oDlgK:End()}) CENTERED

    IF nOpca == 1
        xReimpNS()
        CloseTMP()
    ELSE
        CloseTMP()
    endif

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


//Rotina que faz a impressão das etiquetas da MBB
Static Function xReimpNS()

Local lContinua := .f.

    DbSelectArea(cTMP)
	(cTMP)->(DbGotop())

    While (cTMP)->(!eof())

        if !empty((cTMP)->OK)

            DbSelectArea("ZZS")
            DBSetOrder(1)
            DBSeek(xFilial("ZZS")+(cTMP)->NROSER)

            DBSelectArea("SC2")
            DbSetOrder(1)
            IF DBSeek(xFilial("SC2")+ ZZS->ZZS_OP)

                lContinua := .T.

                DBSelectArea("SB1")
                DBSetOrder(1)
                DBSeek(xFilial("SB1")+SC2->C2_PRODUTO)

                cProduto := SB1->B1_COD

                //Verifica se os dados básicos estão preenchidos
                IF EMPTY(SB1->B1_ECATEG)
                    MsgAlert("Inconsistência de Cadastro do Produto. Verifique!", "ATENÇÃO")
                    lContinua := .f.
                ELSE
                    cCategoria := SB1->B1_ECATEG
                ENDIF

                if lContinua
                    lContinua := U_xPrnNS(MV_PAR01,1,cProduto,cCategoria,.T.) //PREVER OUTROS DADOS
                endif

            ENDIF
            
        endif
        (cTMP)->(DBSkip())
    Enddo



Return
