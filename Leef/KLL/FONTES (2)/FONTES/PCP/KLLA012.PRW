#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} KLLA012
Efetua a reimpressão de etiquetas Mercedes Benz - 

@type function
@author Rafael Scheibler
@since 27/05/2021
@version P12.1.25

@return nil
/*/

user function KLLA012

	Local aTemp := {}

    Local cPerg     := PADR("KLLA012",10)
    Private cAliasZZM := GetNextAlias() //Alias da query
    Private cTMP      := GetNextAlias() //Alias da temporária do MarkBrowser

    Private cTituloOP := ""
    Private cProdOP   := ""

	Private oTempTable

	//Variáveis para MarkBrowse
	Private cMark    := ""
	Private oMark

	Private lInverte := .F.

    cMark := GetMark()

    //Estrutura da tabela temporária
    aAdd(aTemp,{"OK"        ,"C",002					    ,0}) //Campo Mark
    aAdd(aTemp,{"OP"        ,"C",014					    ,0}) //Campo Mark
    aAdd(aTemp,{"SEQ"       ,"C",003					    ,0}) //Campo Mark
    aAdd(aTemp,{"PRODUTO"   ,"C",015					    ,0}) //Campo Mark
    aAdd(aTemp,{"BLANK"     ,"C",001					    ,0}) //Campo Mark
	aAdd(aTemp,{"DTAPO"     ,"D",008					    ,0}) //Data do Apontamento
	aAdd(aTemp,{"HORA"	    ,"C",005					    ,0}) //Hora do Apontamento
	aAdd(aTemp,{"USRAPO"    ,"C",020	                    ,0}) //User do apontamento
    aAdd(aTemp,{"ETIQ"      ,"C",010	                    ,0})
	aAdd(aTemp,{"SERDAY"    ,"C",TamSX3("ZZM_SERDAY")[1]     ,0}) //Serial do Dia

	oTempTable := FWTemporaryTable():New( cTMP, aTemp ) //-> Objeto FWTemporaryTable
	oTempTable:Create()

    DbSelectArea("ZZL")
    DbSetOrder(1)
    DBGotop()

    If !Pergunte(cPerg,.T.)
        Return()
    ENDIF

    cTituloOP := MV_PAR01

    cQuery := "SELECT ZZM_BLANK,ZZM_OP,ZZM_SEQ,SC2.C2_PRODUTO,ZZM_DATA,ZZM_HRAPO,ZZM_SERDAY,ZZM_USER,ZZM_CODCB0  "
    cQuery += "FROM ZZM010 ZZM INNER JOIN SC2010 SC2 ON ZZM.ZZM_FILIAL = SC2.C2_FILIAL AND ZZM.ZZM_OP = SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN "
    cQuery += "WHERE ZZM.D_E_L_E_T_ <> '*' AND SC2.D_E_L_E_T_ <> '*' "
    cQuery += "  AND ZZM.ZZM_FILIAL = '"+xFilial("ZZM")+"' "
    cQuery += "  AND ZZM.ZZM_OP = '"+MV_PAR01+"' "
    cQuery += "  AND ZZM.ZZM_DATA >= '"+DTOS(MV_PAR02)+"' AND ZZM.ZZM_DATA <= '"+DTOS(MV_PAR03)+"' "
    cQuery += "  AND ZZM.ZZM_PRINT = 'S' "
    cQuery += "ORDER BY ZZM_OP,ZZM_DATA,ZZM_HRAPO,ZZM_SERDAY"
    cQuery := ChangeQuery( cQuery )
    dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasZZM,.F.,.T. )

    IF (cAliasZZM)->(!EOF())

        While (cAliasZZM)->(!EOF())

            IF empty(cProdOP)
                cProdOP := Posicione("SC2",1,xFilial("SC2")+(cAliasZZM)->ZZM_OP,"SC2->C2_PRODUTO") + " Tipo: " + (cAliasZZM)->ZZM_BLANK
            ENDIF

            (cTMP)->(DBAppend(.f.)) //DBAppend( .F. )
                (cTMP)->OP      := (cAliasZZM)->ZZM_OP
                (cTMP)->SEQ     := (cAliasZZM)->ZZM_SEQ
                (cTMP)->PRODUTO := (cAliasZZM)->C2_PRODUTO
                (cTMP)->BLANK   := (cAliasZZM)->ZZM_BLANK
                (cTMP)->DTAPO	:= STOD((cAliasZZM)->ZZM_DATA)
                (cTMP)->HORA	:= (cAliasZZM)->ZZM_HRAPO
                (cTMP)->USRAPO	:= alltrim(FwGetUserName((cAliasZZM)->ZZM_USER))
                (cTMP)->SERDAY	:= (cAliasZZM)->ZZM_SERDAY       
                (cTMP)->ETIQ    := (cAliasZZM)->ZZM_CODCB0      
            (cTMP)->(DBCommit())

            (cAliasZZM)->(DBSkip())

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
	aCpoBro	:= 	{	{ "OK"	 	    ,, "" 			,"@!" },;
                    { "SEQ"	 	    ,, "Seq."	    ,"@!" },;
                    { "PRODUTO"	 	,, "Produto"	,"@!" },;
					{ "DTAPO"	,, "Dt. Apont." 	,"@!" },;
					{ "HORA"	,, "Hr. Apont." 	,"@!" },;
					{ "SERDAY"	,, "Serial Diario" 	,"@!" },;
                    { "USRAPO"	,, "Usuário" 		,"@!" },;
                    { "ETIQ"    ,, "Etiqueta"       ,"@!" }}

	DbSelectArea(cTMP)
	(cTMP)->(DbGotop())

	//TELA DE MARCAÇÃO PARA AS ETIQUETAS A IMPRIMIR
	DEFINE MSDIALOG oDlgK TITLE "Seleção de Etiquetas Mercedes-Benz" From 9,0 To 315,800 PIXEL

	oMark := MsSelect():New(cTMP,"OK","",aCpoBro,@lInverte,@cMark,{30,1,150,400},,,,,)
	oMark:bMark := {| | Disp()}
	oMark:oBrowse:lCanAllmark := .T.
	oMark:oBrowse:bAllMark :={|| RdMarkAll(cTMP, oMark, cMark, "OK")}

	ACTIVATE MSDIALOG oDlgK ON INIT EnchoiceBar(oDlgK,{|| nOpca := 1,oDlgK:End()},{|| nOpca := 2,oDlgK:End()}) CENTERED

    IF nOpca == 1
        U_PRNMBB()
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
User Function PRNMBB()

    DbSelectArea(cTMP)
	(cTMP)->(DbGotop())

    While (cTMP)->(!eof())

        if !empty((cTMP)->OK)

            _cCodigoDMC := ""

            //Alimenta dados para chamar KLLE013A
            DBSelectArea("SC2")
            DbSetOrder(1)
            DBSeek(xFilial("SC2")+ (cTMP)->OP)

                DBSelectArea("SB1")
                DBSetOrder(1)
                DBSeek(xFilial("SB1")+SC2->C2_PRODUTO)

                if (! Empty(SC2->C2_PEDIDO) )
                    _cPrdCli := ALLTRIM(U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO))
                else
                    _cPrdCli := ALLTRIM(U_xPrdCli2(SC2->C2_PRODUTO,SB1->B1_XPCPCLI))
                endif

                IF LEN(_cPrdCli) > 10
                    _cPrdCli := U_xCod10Cli(_cPrdCli)
                ENDIF

                _cLogo      := U_xLogoC()
                _cDataOrig  := DTOS((cTMP)->DTAPO)
                _cSequencia := (cTMP)->SEQ

                //Campo 1 - Blank(0), Finished Part (1), Prototype Part(2) - 1 digito
                _cCodigoDMC := SB1->B1_MBBTIPO //A"

                //Campo 2 = PartNumber Mercedes - 10 digitos
                _cCodigoDMC += _cPrdCli

                //Campo 3 = Ano - 2 digitos
                _cCodigoDMC += SUBSTR(_cDataOrig,3,2)

                //Campo 4 = Dia de Producao = Dia do ano 1 - 365 - 3 digitos
                _d1 := (STOD(Year2Str((cTMP)->DTAPO) + '0101')) -1
                _d2 := (cTMP)->DTAPO
                _cCodigoDMC += STRZERO(DateDiffDay( _d1 , _d2 ),3)

                //Campo 5 = Serial do dia - 5 digitos
                _cCodigoDMC += AllTrim((cTMP)->SERDAY)

                //Campo 6 - Production Line no. - 1 digito
                _cCodigoDMC += "1"

                //Campo 7 - Nro identificacao da planta - 2 digitos
                _cCodigoDMC += "01"

                //Campo 8 - Drawing Geometry Status - 3 digitos
                DbSelectArea("SA7")
                DbSetOrder(1) //A7_FILIAL+A7_CLIENTE+A7_LOJA+A7_PRODUTO
                IF DBSeek(xFilial("SA7")+"000309"+"01"+SC2->C2_PRODUTO)
                    _cCodigoDMC += SA7->A7_CODZGS
                ELSE
                    _cCodigoDMC += "000"
                ENDIF

                //Campo 9 - Adicional free digits - 9 digitos
                _cCodigoDMC += PADR("",09,"0")

                //Adiciona a sequencia do registro
                _cCodigoDMC := _cCodigoDMC + _cSequencia

                U_KLLE013B( _cCodigoDMC , _cLogo, _cPrdCli, SC2->C2_PRODUTO, SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN, (cTMP)->ETIQ)

        endif
        (cTMP)->(DBSkip())
    Enddo



Return

//Rotina que usa apenas os ultimos 10 caracteres de produtos Mercedes Benz
//Definição interna KLL
User Function xCod10Cli(cCodClie)

Local cRet      := ""
Local nLenMax   := 10
Local nLen      := Len(cCodClie)

While Len(cRet) < nLenMax

    cRet := Substr(cCodClie,nLen,1) + cRet
    nLen := nLen - 1

EndDo

Return(cRet)
