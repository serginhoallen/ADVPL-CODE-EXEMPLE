#Include "TOTVS.ch"
#Include "TopConn.ch"
#Include "FWMVCDef.ch"
//-------------------------------------------------------------------
/*/{Protheus.doc} VEDWAGSR
Aglutina DCF de Guarda (origem SC2) para geração de serviços 
@author  author
@since   date
@version version
/*/
//-------------------------------------------------------------------
User Function VEDWAGSR()
************************
Local cFilBrw := ""
Local cPerg := "VEDWAGSR"

Private oBrowse
Private cMarca := ""

fAjustaSX1(cPerg)

If !Pergunte(cPerg,.T.)
    Return 
End

cFilBrw += "DTOS(DCF_DATA) >= '"+DTOS(mv_par01)+"' .and. DTOS(DCF_DATA) <= '"+DTOS(mv_par02)+"' .and. "
cFilBrw += "DCF_CODPRO >= '"+mv_par03+"' .and. DCF_CODPRO <= '"+mv_par04+"' .and. "
cFilBrw += "DCF_DOCTO >= '"+mv_par05+"' .and. DCF_CODPRO <= '"+mv_par06+"' .and. "
cFilBrw += "DCF_SERVIC == '003' .and. "
cFilBrw += "DCF_ORIGEM == 'SC2' .and. "
cFilBrw += "DCF_ENDER == 'BOXENTRADAPA' .and. "
If mv_par07 == 1
    cFilBrw += "( DCF_STSERV == '1' .OR. DCF_STSERV == '2')  .And. Empty(DCF_VD)"  // Não executadas , Interrompidas
Elseif mv_par07 == 2
    cFilBrw += "!Empty(DCF_VD)"
Else
    cFilBrw += "((DCF_STSERV == '1' .OR. DCF_STSERV == '2' .or. DCF_STSERV == 'Z') .or. (!Empty(DCF_VD)))"
End

oBrowse:=FWMarkBrowse():New()
oBrowse:SetAlias("DCF")
oBrowse:SetOnlyFields( { 'DCF_DESSER', 'DCF_CODPRO', 'DCF_DOCTO','DCF_DATA','DCF_QUANT','DCF_QTSEUM','DCF_DESCR' } ) 
oBrowse:SetDescription("Aglutinação de Apontamentos")
oBrowse:SetFieldMark( 'DCF_OK' )
oBrowse:SetAllMark({|| VDAGRMkBTud(oBrowse)})
oBrowse:SetValid({|| VDAGRVldMrk(oBrowse)})
oBrowse:SetFilterDefault( cFilBrw )

oBrowse:AddLegend("DCF_STSERV = '1' .and. Empty(DCF_VD)","GREEN","A Aglutinar (Não Executada)")
oBrowse:AddLegend("DCF_STSERV = '2' .and. Empty(DCF_VD)","YELLOW","A Aglutinar (Interrompida)")
oBrowse:AddLegend("DCF_STSERV <> 'Z' .AND. !Empty(DCF_VD)","BLUE","Aglutinadora")
oBrowse:AddLegend("DCF_STSERV = 'Z' .AND. !Empty(DCF_VD)","RED","Aglutinadas")

oBrowse:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu da Rotina
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
**************************
Local aRotina := {}

ADD OPTION aRotina Title 'Visualizar' Action 'VIEWDEF.VEDWAGSR' OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Aglutinar' Action 'U_VWAGSRAg()' OPERATION 4 ACCESS 0
//ADD OPTION aRotina Title 'Imprimir' Action 'VIEWDEF.BUD291' OPERATION 8 ACCESS 0

Return aRotina

Static Function ModelDef()
***************************
Local oModel
Local oStruSD7 := FWFormStruct(1,"DCF")

oModel := MPFormModel():New("MD_VEDWAGSR",{|oMdl| VDAGRVlAlt( oMdl ) })
oModel:addFields('DCFMASTER',,oStruSD7)
oModel:SetPrimaryKey({'DCF_FILIAL', 'DCF_SERVIC','DCF_CODPRO'})
Return oModel

Static Function ViewDef()
**************************
Local oModel := ModelDef()
Local oView := Nil
Local oStrSD7:= FWFormStruct(2,"DCF",{ |x| ALLTRIM(x) $ 'DCF_CODPRO,DCF_QUANT, DCF_DOCTO, DCF_QTSEUM, DCF_DATA' },.T.)

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_VEDWAGSR' , oStrSD7,'DCFMASTER' )
oView:CreateHorizontalBox( 'TELA_VEDWAGSR', 70)
oView:SetOwnerView('VIEW_VEDWAGSR','TELA_VEDWAGSR')

Return oView


Static Function VDAGRMkBTud(oBrowse)
**************************************

Local cAlias		:= oBrowse:Alias()
Local aAreaDCF   	:= DCF->(GetArea())

(cAlias)->(DbSeek(xFilial((cAlias))))
While (cAlias)->(!Eof()) .And. (cAlias)->DCF_FILIAL == xFilial(cAlias)
        If (!oBrowse:IsMark())
            RecLock((cAlias),.F.)
            (cAlias)->DCF_OK  := oBrowse:Mark()
            (cAlias)->(MsUnLock())
        Else
            RecLock(cAlias,.F.)
            (cAlias)->DCF_OK  := ""
            (cAlias)->(MsUnLock())
        EndIf
    (cAlias)->(DbSkip())
End
DCF->(DbGoTop())
oBrowse:Refresh()
RestArea(aAreaDCF)

Return( .T. )


Static Function VDAGRVldMrk(oBrowse)
************************************
Local lRet			:= .T.

If !Empty(DCF->DCF_VD) 
    lRet := .F.
    Help(NIL, NIL, "NOREGSEL", NIL, "Registro não pode ser selecionado", 1, 0, NIL, NIL, NIL, NIL, NIL,;
        {"Selecione outro registro."})
End 

cMarca := oBrowse:cMark

Return lRet

Static Function VDAGRVlAlt()
***************************

Return .t.

/*/{Protheus.doc} BUD294Lib
Liberação do saldo pendente no CQ
/*/
User Function VWAGSRAg()
**************************
Local cMsg := ""

Local cAlias		:= oBrowse:Alias()
Local aAreaDCF   	:= DCF->(GetArea())

cMsg += "Os movimentos serão aglutinados por Documento"+Chr(10)+Chr(13)+Chr(10)+Chr(13)
cMsg += "Aglutinar os movimentos selecionados?"

If WmsQuestion(cMsg)
    Processa({|| fAglDCF()},"Aguarde... Aglutinando Movimentos...")
End 

(cAlias)->(DbSeek(xFilial((cAlias))))
While (cAlias)->(!Eof()) .And. (cAlias)->DCF_FILIAL == xFilial(cAlias)
        If (oBrowse:IsMark())
            RecLock(cAlias,.F.)
            (cAlias)->DCF_OK  := ""
            (cAlias)->(MsUnLock())
        EndIf
    (cAlias)->(DbSkip())
End

DCF->(DbGoTop())
oBrowse:Refresh()
RestArea(aAreaDCF)

oBrowse:Refresh(.T.)

Return .t.

/*Gatilhos*/
/*
Static Function fExecGat(nQtdLib)
**********************************

nQtdRjt := SD7->D7_ZSALDO - nQtdLib

oDlgLib:Refresh()
Return
*/

//-------------------------------------------------------------------
/*/{Protheus.doc} fAglDCF
Aglutina Movimentos marcados
/*/
//-------------------------------------------------------------------

Static Function fAglDCF(oBrowse)
***************************
Local cQuery := ""
Local aRecnoDCF := {}
Local i 
Local nQtdTot := 0
Local nQtdTot2 := 0
Local nQtdOri := 0
Local lRegUnic := .F.

Local cDocIni := ""

cQuery := "SELECT D3_OP, DCF_DOCTO, DCF_QUANT, DCF_QTSEUM, DCF_QTDORI,  DCF.R_E_C_N_O_ AS NREG FROM "+RetSQLName("DCF")+" DCF "
cQuery += "INNER JOIN "+RetSQLName("SD3")+" SD3 ON D3_FILIAL = '"+xFilial("SD3")+"' AND D3_NUMSEQ = DCF_NUMSEQ AND D3_COD = DCF_CODPRO AND D3_ESTORNO = '' AND SD3.D_E_L_E_T_<>'*' "
cQuery += "WHERE DCF_FILIAL = '"+xFilial("DCF")+"' AND DCF_OK ='"+cMarca+" ' AND DCF.D_E_L_E_T_<>'*' "
cQuery += "AND DCF_DATA >= '"+DTOS(mv_par01)+"' AND DCF_DATA <= '"+DTOS(mv_par02)+"' "
cQuery += "AND DCF_CODPRO >= '"+mv_par03+"' AND DCF_CODPRO <= '"+mv_par04+"'  "
cQuery += "AND DCF_DOCTO >= '"+mv_par05+"' AND DCF_CODPRO <= '"+mv_par06+"'  "
cQuery += "AND DCF_SERVIC = '003' "
cQuery += "AND DCF_ORIGEM = 'SC2' "
cQuery += "AND DCF_ENDER = 'BOXENTRADAPA' "
cQuery += "AND (DCF_STSERV = '1' OR DCF_STSERV = '2') "
cQuery += "AND DCF.D_E_L_E_T_<>'*' "
cQuery += "ORDER BY D3_OP "

if Select("QRY") <> 0
    QRY->(dbCloseArea())
Endif

TCQuery cQuery Alias "QRY" New

if QRY->(EOF())
    Help(NIL, NIL, "NOREGSEL", NIL, "Não existem registros selecionados para aglutinação.", 1, 0, NIL, NIL, NIL, NIL, NIL,;
        {"Selecione os registro."})
    Return
Endif

QRY->(DbGoTop())

cDocIni := Alltrim(QRY->D3_OP)
aRecnoDCF := {}

While !QRY->(EOF())
    If cDocIni <> Alltrim(QRY->D3_OP)
        If Len(aRecnoDCF) > 1
            For i:= 1 to Len(aRecnoDCF)
                DCF->(DbGoTo(aRecnoDCF[i][1]))
                nQtdTot += aRecnoDCF[i][2]
                nQtdTot2 += aRecnoDCF[i][3]
                
                RecLock("DCF",.F.)
                DCF->DCF_OK := "  "
                DCF->DCF_STSERV := "Z"
                DCF->DCF_VD := "A"
                DCF->(MsUnlock())
            Next i
                DCF->(DbGoTo(aRecnoDCF[Len(aRecnoDCF)][1]))

                nQtdOri := DCF->DCF_QUANT
                RecLock("DCF",.F.)
                DCF->DCF_OK := "  "
                DCF->DCF_STSERV := "1"
                DCF->DCF_QUANT := nQtdTot
                DCF->DCF_QTSEUM := nQtdTot2
                DCF->DCF_QTDORI := nQtdTot
                DCF->DCF_VDQORI := nQtdOri
                DCF->DCF_VD := "T"
                DCF->(MsUnlock())

                aRecnoDCF := {}
                nQtdTot := 0
                nQtdTot2 := 0
                nQtdOri := 0
        Else 
            DCF->(DbGoTo(aRecnoDCF[Len(aRecnoDCF)][1]))

            RecLock("DCF",.F.)
            DCF->DCF_OK := "  "
            DCF->(MsUnlock())

            aRecnoDCF := {}
            lRegUnic := .T.
            nQtdTot := 0
            nQtdTot2 := 0
            nQtdOri := 0
        End 
    End 
    aAdd(aRecnoDCF,{QRY->NREG,QRY->DCF_QUANT,QRY->DCF_QTSEUM})
    cDocIni := Alltrim(QRY->D3_OP)

    QRY->(DbSkip())
Enddo

If Len(aRecnoDCF) > 1
    For i:= 1 to Len(aRecnoDCF)
        DCF->(DbGoTo(aRecnoDCF[i][1]))
        nQtdTot += aRecnoDCF[i][2]
        nQtdTot2 += aRecnoDCF[i][3]
        
        RecLock("DCF",.F.)
        DCF->DCF_STSERV := "Z"
        DCF->DCF_VD := "A"
        DCF->(MsUnlock())
    Next i
        DCF->(DbGoTo(aRecnoDCF[Len(aRecnoDCF)][1]))

        nQtdOri := DCF->DCF_QUANT
        RecLock("DCF",.F.)
        DCF->DCF_STSERV := "1"
        DCF->DCF_QUANT := nQtdTot
        DCF->DCF_QTSEUM := nQtdTot2
        DCF->DCF_QTDORI := nQtdTot
        DCF->DCF_VDQORI := nQtdOri
        DCF->DCF_VD := "T"
        DCF->(MsUnlock())

        aRecnoDCF := {}
        nQtdTot := 0
        nQtdTot2 := 0
        nQtdOri := 0
Else 
    aRecnoDCF := {}
    lRegUnic := .T.
    nQtdTot := 0
    nQtdTot2 := 0
    nQtdOri := 0
End 

If lRegUnic
    Aviso("Movimentos Únicos","Houveram movimentos que não foram aglutinados pois continham apenas um registro para o Documento.",{"OK"})
End 

Return 


Static Function fAjustaSX1(cPerg)
**********************************
Local aTam     := {}
Local aHelpPor := {}

aTam := TamSX3("DCF_DATA")
aHelpPor := {}
u_xPutSX1(cPerg,"01",OemToAnsi("Data de?"),"","","mv_ch1",aTam[3],aTam[1],aTam[2],0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
u_xPutSX1(cPerg,"02",OemToAnsi("Data ate?"),"","","mv_ch2",aTam[3],aTam[1],aTam[2],0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aTam := TamSX3("DCF_CODPRO")
aHelpPor := {}
u_xPutSX1(cPerg,"03",OemToAnsi("Produto de?"),"","","mv_ch3",aTam[3],aTam[1],aTam[2],0,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
u_xPutSX1(cPerg,"04",OemToAnsi("Produto ate?"),"","","mv_ch4",aTam[3],aTam[1],aTam[2],0,"G","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aTam := TamSX3("DCF_DOCTO")
aHelpPor := {}
u_xPutSX1(cPerg,"05",OemToAnsi("Doc/OP de?"),"","","mv_ch5",aTam[3],aTam[1],aTam[2],0,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
u_xPutSX1(cPerg,"06",OemToAnsi("Doc/OP ate?"),"","","mv_ch6",aTam[3],aTam[1],aTam[2],0,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
u_xPutSX1(cPerg,"07",OemToAnsi("Listar?"),"","","mv_ch7","N",01,0,0,"C","","","","","mv_par07","a Aglutinar","","","","Aglutinadas","","","Todas","","","","","","","","",aHelpPor,{},{})
Return 
