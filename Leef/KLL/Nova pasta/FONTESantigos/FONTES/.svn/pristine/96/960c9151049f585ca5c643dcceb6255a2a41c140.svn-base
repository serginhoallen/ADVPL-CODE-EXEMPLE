#include 'protheus.ch'
#include 'parmtype.ch'

#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWCOMMAND.CH"
#Include "Totvs.ch"
#Include "RptDef.CH"

/*/{Protheus.doc} KLLNS03

@type function
@author Rafael Scheibler
@since 02/09/2021
@version P12.1.25

@return null
/*/

User Function KLLNS03()

Local nPosRecno := 0
Local aAreaSC6  := SC6->(GetArea())

IF TYPE("ALTERA") <> "U"
    
    IF ALTERA .AND. M->C5_TIPO == "N"

        nPosRecno := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_REC_WT" })
        nPosItem  := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_ITEM" })
        nPosQuant := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_QTDVEN" })
        nPosProd  := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_PRODUTO" })

        DBSelectArea("SC6")
        SC6->(DBGoTo(aCols[n,nPosRecno]))

        IF !EMPTY(SC6->C6_NOTA)
            MsgAlert("Este item não pode ser alterado. Nota já emitida.", "ATENÇÃO")
        ELSE
            //Rotina para associar Nro de Série ao Item da NF ...
            xGrvEixo(M->C5_NUM,aCols[n,nPosItem],aCols[n,nPosQuant],aCols[n,nPosProd])
        ENDIF
    ENDIF
ENDIF

RestArea(aAreaSC6)
Return


//Rotina para gravação de Nro de Série no Pedido
//Grava na ZZS o nro do pedido ..
Static Function xGrvEixo(cPedido,cItem,nQuant,cProduct)

    Local aTemp     := {}

    Private cAliasZZS := GetNextAlias() //Alias da query
    Private cTMP      := GetNextAlias() //Alias da temporária do MarkBrowser

	Private oTempTable

	//Variáveis para MarkBrowse
	Private cMark    := ""
	Private oMark

	Private lInverte := .F.

    Private nContMark := 0
    Private nLimite   := nQuant

    cMark := GetMark()

    //Estrutura da tabela temporária
    aAdd(aTemp,{"OK"        ,"C",002					    ,0}) //Campo Mark
    aAdd(aTemp,{"NROSER"    ,"C",TamSX3("ZZS_NUM")[1]		,0}) //Campo Mark
	aAdd(aTemp,{"DTNSER"    ,"D",008					    ,0}) //Data do Apontamento
	aAdd(aTemp,{"HORA"	    ,"C",005					    ,0}) //Hora do Apontamento
	aAdd(aTemp,{"CUSER"      ,"C",020	                    ,0}) //User do apontamento

	oTempTable := FWTemporaryTable():New( cTMP, aTemp ) //-> Objeto FWTemporaryTable
	oTempTable:Create()

    cQuery := "SELECT ZZS_NUM,ZZS_DATA,ZZS_HORA,ZZS_USER,ZZS_PEDIDO,ZZS.ZZS_OP,SC2.C2_PRODUTO  "
    cQuery += "FROM "+RetSqlName("ZZS")+" ZZS "
    cQuery += "INNER JOIN "+RetSqlName("SC2")+" SC2 ON SC2.C2_FILIAL = ZZS.ZZS_FILIAL AND SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN = ZZS.ZZS_OP "
    cQuery += "WHERE ZZS.D_E_L_E_T_ <> '*' AND SC2.D_E_L_E_T_ <> '*' "
    cQuery += "  AND ZZS.ZZS_FILIAL = '"+xFilial("ZZS")+"' "
    cQuery += "  AND (ZZS.ZZS_PEDIDO = ' ' "
    cQuery += "   OR ZZS.ZZS_PEDIDO = '"+cPedido+"' AND ZZS.ZZS_ITEMPV = '"+cItem+"') " //SEM PEDIDO
    cQuery += " AND SC2.C2_PRODUTO = '"+cProduct+"' "
    cQuery += "ORDER BY ZZS_NUM "
    cQuery := ChangeQuery( cQuery )
    dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasZZS,.F.,.T. )

    IF (cAliasZZS)->(!EOF())

        While (cAliasZZS)->(!EOF())

            (cTMP)->(DBAppend(.f.)) //DBAppend( .F. )
                (cTMP)->OK         := IIF((cAliasZZS)->ZZS_PEDIDO == cPedido,cMark,"  ")

                //Conta quantos estão marcados
                if !Empty((cTMP)->OK)
                    nContMark++
                endif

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

RETURN


//=======================================================//
Static Function SelLista()

	Local aCpoBro := {}
	Local oDlgK
    Local nOpca := 0
    Local _cTitulo := "Seleção de Números de Série - Pedido " + M->C5_NUM

    Local nGravados  := 0
    Local nRemovidos := 0

    //Define quais colunas (campos da TRB) serao exibidas na MsSelect
	aCpoBro	:= 	{	{ "OK"	 	,, "" 			,"@!" },;
                    { "NROSER"	,, "" 			,"@!" },;
					{ "DTNSER"	,, "Dt. Fabric.","@!" },;
					{ "HORA"	,, "Hr. Fabric.","@!" },;
                    { "CUSER"	,, "Usuário" 	,"@!" }}

	DbSelectArea(cTMP)
	(cTMP)->(DbGotop())

	//TELA DE MARCAÇÃO PARA AS ETIQUETAS A IMPRIMIR
	DEFINE MSDIALOG oDlgK TITLE _cTitulo  From 9,0 To 315,800 PIXEL

	oMark := MsSelect():New(cTMP,"OK","",aCpoBro,@lInverte,@cMark,{30,1,150,400},,,,,)
	oMark:bMark := {| | Disp()}
	oMark:oBrowse:lCanAllmark := .T.
	oMark:oBrowse:bAllMark :={|| RdMarkAll(cTMP, oMark, cMark, "OK")}

	ACTIVATE MSDIALOG oDlgK ON INIT EnchoiceBar(oDlgK,{|| nOpca := 1,oDlgK:End()},{|| nOpca := 2,oDlgK:End()}) CENTERED

    IF nOpca == 1

        lValidaGrv := xValGRV(nLimite)

        DbSelectArea(cTMP)
        (cTMP)->(DBGotop())

        //Se quantidade inválida = sai do programa sem alterar nada
        IF !lValidaGrv
            MsgAlert("Você selecionou uma quantidade inválida de Números Seriados. O máximo é " + cvaltochar(nLimite), "ERRO")
            Return
        ENDIF

        While (cTMP)->(!eof())

            if !EMPTY((cTMP)->OK)
                nGravados++
                DbSelectArea("ZZS")
                DbSetOrder(1)
                IF DbSeek(xFilial("ZZS")+(cTmp)->NROSER) .and. EMPTY(ZZS->ZZS_PEDIDO) .AND. EMPTY(ZZS->ZZS_ITEMPV)
                    RecLock("ZZS", .f.)
                        ZZS->ZZS_PEDIDO := M->C5_NUM
                        ZZS->ZZS_ITEMPV := aCols[n,nPosItem]
                        ZZS->ZZS_DATAP  := DATE()
                        ZZS->ZZS_USRPV  := RetCodUsr()
                        ZZS->ZZS_HRPV   := SUBSTR(TIME(),1,5)
                    MsUnlock()
                ENDIF
            ELSE
                DbSelectArea("ZZS")
                DbSetOrder(1)
                IF DbSeek(xFilial("ZZS")+(cTmp)->NROSER) .AND. ZZS->ZZS_PEDIDO == M->C5_NUM .AND. ALLTRIM(ZZS->ZZS_ITEMPV) == ALLTRIM(aCols[n,nPosItem])
                    nRemovidos++
                    RecLock("ZZS", .f.)
                        ZZS->ZZS_PEDIDO := " "
                        ZZS->ZZS_ITEMPV := " "
                        ZZS->ZZS_DATAP  := ctod("")
                        ZZS->ZZS_USRPV  := " "
                        ZZS->ZZS_HRPV   := " "
                    MsUnlock()
                ENDIF
            ENDIF

            (cTMP)->(DBSkip())
        ENDDO

        cMsg := "Gravados:   "  + CValToChar(nGravados)  + CRLF
		cMsg += "Removidos:  "  + CValToChar(nRemovidos) + CRLF
        cMsg += "Limite Máx: "  + CValToChar(nLimite)  + CRLF
		aMsg := GetAutoGRLog()
		aEval(aMsg,{|x| cMsg += x + CRLF })
		Aviso( "Resumo Gravação Números de Série",cMsg, { "OK" } )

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


//Valida gravação dos Seriais
Static Function xValGRV(nLimite)

Local lRet := .f.
Local nCountM := 0

    DbSelectArea(cTMP)
    (cTMP)->(DBGotop())


    While (cTMP)->(!eof())

        if !empty((cTMP)->OK)
            nCountM ++
        ENDIF

        (cTMP)->(DBSkip())
    Enddo

    lRet := nCountM <= nLimite

Return lRet
