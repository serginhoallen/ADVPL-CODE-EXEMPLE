#include 'protheus.ch'
#Include "Rwmake.ch"
#Include "Totvs.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "RptDef.ch"
#INCLUDE "sigawin.ch"


/*/{Protheus.doc} KWMSA002
//Rotina para estornar itens do volume - selecao por pedido de venda e volume - DCU x DCT x DCV
@author Celso Rene
@since 31/07/2019
@version 1.0
@type function
/*/
User Function KWMSA002()

	Local   _cQuery     := ""
	Local   _aVetor     := {}

	Private oChk       	:= Nil
	Private _cQuery	   	:= ""
	Private lMark      	:= .F.
	Private lChk	   	:= .F.
	Private oOk        	:= LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
	Private oNo        	:= LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
	Private oLbx 		:= Nil
	Private oDlg
	Private oComboBox1
	Private nComboBox1 	:= 1

	Private cPerg       := "KWMSA002"+SPACE(2)

    if !Pergunte(cPerg,.T.)
		Return()
    endif

    _cQuery := " SELECT DCV.* , SB1.B1_DESC " + chr(13)
    _cQuery += " FROM " + RetSqlName("DCV") + " DCV " + chr(13)
    _cQuery += " INNER JOIN " + RetSqlName("DCU") + " DCU ON DCU.DCU_PEDIDO = DCV.DCV_PEDIDO AND DCU.DCU_CODVOL = DCV.DCV_CODVOL AND DCU.DCU_CODMNT = DCV.DCV_CODMNT AND DCU.D_E_L_E_T_ <> '*' " + chr(13)
    _cQuery += " INNER JOIN " + RetSqlName("DCT") + " DCT ON DCT.DCT_PEDIDO = DCV.DCV_PEDIDO AND DCT.DCT_CODMNT = DCV.DCV_CODMNT AND DCT.DCT_CODPRO = DCV.DCV_CODPRO AND DCT.DCT_LOTE = DCV.DCV_LOTE AND DCT.D_E_L_E_T_ <> '*' " + chr(13)
    _cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON SB1.B1_COD = DCV.DCV_CODPRO AND SB1.D_E_L_E_T_ <> '*' " + chr(13)
    _cQuery += " INNER JOIN " + RetSqlName("D00") + " D00 ON D00.D00_CODVOL = DCU.DCU_CODVOL AND D00.D00_PEDIDO = DCV.DCV_PEDIDO AND D00.D_E_L_E_T_ <> '*' AND D00.D00_DATEMB = ' ' " + chr(13)
    _cQuery += " WHERE DCV.D_E_L_E_T_ <> '*' AND DCV.DCV_PEDIDO = '" + MV_PAR01 + "' AND DCV.DCV_CODVOL = '" + MV_PAR02 + "' " + chr(13)
    _cQuery += " ORDER BY DCV.DCV_CODVOL , DCV.DCV_CODMNT , DCV.DCV_CODPRO, DCV.DCV_ITEM , DCV.DCV_SEQUEN "

    if (SELECT("TMP") <> 0)
		TMP->(dbCloseArea())
    endif

	TcQuery _cQuery New Alias "TMP"

    DbSelectArea("TMP")
	TMP->(DbGoTop())

    if !TMP->( EOF() )

        do while !TMP->(EOF())

            Aadd( _aVetor , { ;
            .F.,;
            TMP->DCV_CODPRO,;
            Left(TMP->B1_DESC,30),;
            TMP->DCV_QUANT,;
            TMP->DCV_LOTE,;
            TMP->DCV_ITEM,;
            TMP->DCV_SEQUEN,;
            TMP->DCV_PEDIDO,;
            TMP->DCV_CODVOL,;
            TMP->DCV_CODMNT,;
            DtoC(StoD(TMP->DCV_DATFIM)),;
            TMP->DCV_HORFIM } )

        TMP->(dbSkip())
        enddo

        //montando a tela para selecao dos itens DCV - itens volume
        DEFINE MSDIALOG oDlg TITLE "Cargas itens para o Pedido de Venda: " + MV_PAR01 + " e Volume: " + MV_PAR02  FROM 0,0 TO 530,900 PIXEL

        @ 014,010 LISTBOX oLbx VAR cVar FIELDS HEADER ;
        "","Produto","Desc. Prod.","Qtd.","Lote","Item","Seq.","Pedido","Volume","Cod. M.N.T.","Data fim","Hora fim";
		SIZE 435,215 OF oDlg PIXEL ON dblClick(_aVetor[oLbx:nAt,1] := !_aVetor[oLbx:nAt,1],oLbx:Refresh())
		oLbx:SetArray( _aVetor )
		oLbx:bLine := {|| {Iif(_aVetor[oLbx:nAt,1],oOk,oNo),_aVetor[oLbx:nAt,2],_aVetor[oLbx:nAt,3],_aVetor[oLbx:nAt,4],_aVetor[oLbx:nAt,5],_aVetor[oLbx:nAt,6],_aVetor[oLbx:nAt,7],;
		_aVetor[oLbx:nAt,8],_aVetor[oLbx:nAt,9],_aVetor[oLbx:nAt,10],_aVetor[oLbx:nAt,11],_aVetor[oLbx:nAt,12]  } }
		@ 234,010 CHECKBOX oChk VAR lChk PROMPT "Marca / Desmarca - Todos" SIZE 90,007 PIXEL OF oDlg ON CLICK( aEval( _aVetor, { |x| x[1] := lChk } ), oLbx:Refresh() )
		@ 247,020 Button "Estornar" Size 046,014 PIXEL OF oDlg ACTION( oDlg:End() , Process(_aVetor) )
		@ 247,100 Button "Sair" Size 045,014 PIXEL OF oDlg ACTION(oDlg:End())

        ACTIVATE MSDIALOG oDlg CENTERED

    else
        MsgInfo("Conforme parâmetros informados não foi encontrado nenhum registro!")
    endif

    dbCloseArea("TMP")

Return()


/*/{Protheus.doc} Process
//Processamento estorno item DCV do voulme
@author Celso Rene
@since 31/07/2019
@version 1.0
@type function
/*/
Static Function Process(_aItens)

Local _lRet := .T.
Local _lEst := .F.
Local _x

	//processamento de impressao, caso exista etiquetas a imprirmir
	if (Len(_aItens) > 0)
		For _x:= 1 to Len(_aItens)
			If _aItens[_x][1] == .T. //verifica itens selecionados
                _lEst := .T.
                xEstCarga(_aItens[_x])
			EndIf
		Next _x
	endif

    if (_lEst == .T.)
        MsgInfo("Estornado registros conforme seleção - Itens volume: " + mv_par02 + " - Pedido: " + mv_par01 +".","Estorno itens Volume")
    endif


Return(_lRet)


/*/{Protheus.doc} xEstCarga
//Estorno carga - DCU - DCS - DCT - DCV
@author Celso Rene
@since 31/07/2019
@version 1.0
@type function
/*/
Static Function xEstCarga(_aEst)

Local _lRet := .T.

//posiciona DCU - volume
dbSelectArea("DCU")
dbSetOrder(2)  //DCU_FILIAL+DCU_CARGA+DCU_PEDIDO+DCU_CODMNT+DCU_CODVOL
dbSeek(xFilial("DCU") +  Padr ( "" , TAMSX3("DCU_CARGA")[1] ) + _aEst[8] + _aEst[10] + _aEst[9] )
if ( Found() )
    dbSelectArea("DCU")
	Reclock("DCU", .F.)
    DCU->DCU_DATFIM := CtoD("")
    DCU->DCU_HORFIM := ""
    DCU->DCU_STCONF := '1'
    DCU->(MsUnlock())
endif

//posiciona DCS - Doc. montagem volume
dbSelectArea("DCS")
dbSetOrder(1) //DCS_FILIAL+DCS_CODMNT+DCS_CARGA+DCS_PEDIDO
dbSeek(xFilial("DCS") + _aEst[10] + Padr ( "" , TAMSX3("DCS_CARGA")[1] ) + _aEst[8] )
if (Found())
    dbSelectArea("DCS")
	Reclock("DCS", .F.)
    DCS->DCS_STATUS := "2"
    DCS->DCS_QTEMBA := DCS->DCS_QTEMBA - _aEst[4]
    DCS->(MsUnlock())
endif

//posicione DCT - Itens documento na montagem do volume
dbSelectArea("DCT")
dbSetOrder(1) //DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT
dbSeek(xFilial("DCT") + _aEst[10] + Padr ( "" , TAMSX3("DCT_CARGA")[1] ) + _aEst[8] + _aEst[2] + _aEst[2] + _aEst[5] )
if (Found())
    dbSelectArea("DCT")
    Reclock("DCT", .F.)
    DCT->DCT_STATUS := "2"
    DCT->DCT_QTEMBA := DCT->DCT_QTEMBA - _aEst[4]
    DCT->(MsUnlock())
endif

//posicione DCV - Itens do volume
dbSelectArea("DCV")
dbSetOrder(1) //DCV_FILIAL+DCV_CODMNT+DCV_CODVOL+DCV_PRDORI+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_ITEM+DCV_SEQUEN
dbSeek(xFilial("DCV") + _aEst[10] + _aEst[9] + _aEst[2] + _aEst[2] + _aEst[5] + Padr ( "" , TAMSX3("DCV_SUBLOT")[1] ) + _aEst[6] + _aEst[7] )
if (Found())
    dbSelectArea("DCV")
    Reclock("DCV", .F.)
    DCV->(dbDelete())
    DCV->(MsUnlock())
endif

Return(_lRet )
