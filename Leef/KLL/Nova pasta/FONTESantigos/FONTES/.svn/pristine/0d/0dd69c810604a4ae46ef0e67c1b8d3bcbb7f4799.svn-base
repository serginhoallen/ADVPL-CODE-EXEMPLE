#INCLUDE "rwmake.ch"

/*/{Protheus.doc} KLLEVOL
Rotina para exclusão de registros DCS, DCT, DCU, DCV, D00 + limpeza serviço SC9
Estorno do Serviço quando possível

@type function
@author Rafael Scheibler
@since 15/09/2020
@version P12.1.25

@return null
/*/


User Function KLLEVOL()

Local cUser     := Alltrim(RetCodUsr())
Local aParamBox := {}
Local cPedido   := Space(TamSX3('C6_NUM')[01])

//Não permite que usuários não autorizados acessem a rotina.
if !cUser $ GETMV("ES_USREVOL")
    MsgAlert("Usuário não permitido","A T E N Ç Ã O")
    Return
endif

//Alimenta as perguntas
aAdd(aParamBox, {1, "Pedido: ",  cPedido,  "", ".T.", "SC5", ".T.", 80,  .F.})

If ParamBox(aParamBox, "Informe os parâmetros")
    DelDados(MV_PAR01)
EndIf
	
Return


//Rotina para execução da exclusão de dados
Static Function DelDados(cPedido)

Local aVolumes := {}
Local x
Local y

IF !MSGYESNO( "Deseja realmente excluir mov. de volumes do pedido " + cPedido + " e remover Bloq. WMS ?", "C O N F I R M A Ç Ã O" )
    Return
ENDIF

aVolumes := xVolExc(cPedido)
aCodMon  := {}

IF Len(aVolumes) > 0
    //Processa exclusão do restante
    For x:=1 to len(aVolumes)
        
        //DCU pelo número do volume em DCU_CODVOL (excluir)
        aCodMon := ExcluiDCU(aVolumes[x],cPedido)

        //DCV pelo número do volume em DCV_CODVOL (excluir)
        ExcluiDCV(aVolumes[x],cPedido)

        //DCT pelo código de montagem em DCT_CODMNT (excluir)
        //DCS pelo código de montagem em DCS_CODMNT (excluir)
        IF Len(aCodMon) > 0
            For y:=1 to len(aCodMon)
                ExcluiDCT(aCodMon[y])
                ExcluiDCS(aCodMon[y])
            Next y
        ENDIF

        //Pesquisar: SC9 pelo número do pedido em C9_PEDIDO, com C9_BLEST e C9_BLCRED diferente de 10
        //Apagar nesses registros os campos C9_SERVIC e C9_STSERV
        DBSelectArea("SC9")
        DBSetOrder(1)
        IF DBSeek(xFilial("SC9")+cPedido)
            While SC9->(!EOF()) .and. SC9->C9_PEDIDO == cPedido

                if SC9->C9_BLCRED <> "10" .AND. SC9->C9_BLEST <> "10"
                    RecLock("SC9",.f.)
                        SC9->C9_SERVIC := " "
                        SC9->C9_STSERV := " "
                    MsUnlock()
                endif

                SC9->(DBSkip())
            EndDo
        ENDIF

    Next x
ELSE
    MsgAlert("Não há registros para excluir. Verifique!","A T E N Ç Ã O")
ENDIF

Return


/*
D00 pelo número do pedido em D00_PEDIDO com D00_DATEMB vazio (excluir)
Recuperar destes registros da D00 o número dos volumes em D00_CODVOL
*/
Static Function xVolExc(cPedido)

Local aRet    := {}
Local aDelD00 := {}
Local a

    DBSelectArea("D00")
    DBSetOrder(3)//D00_FILIAL+D00_PEDIDO+D00_CODEND
    IF DbSeek(xFilial("D00")+cPedido)

        While D00->(!eof()) .and. D00->D00_PEDIDO == cPedido
            IF EMPTY(D00->D00_DATEMB)
                aadd(aRet,D00_CODVOL)
                aadd(aDelD00,Recno())
            ENDIF
            D00->(DBSkip())
        EndDo

        //Apaga Registros
        For a:=1 to len(aDelD00)
            D00->(DBGoto(aDelD00[a]))
            D00->( RecLock( "D00", .F. ) )
                D00->( dbDelete() )
            D00->( MsUnLock() )
        Next a

    ENDIF

Return aRet


//Rotina Exclusão DCU + carga códigos para apagar na DCT e DCS
Static Function ExcluiDCU(cVolume,cPedido)

Local aRet    := {}
Local aDelDCU := {}
Local b

    DBSelectArea("DCU")
    DBSetOrder(1)//DCU_FILIAL+DCU_CODVOL+DCU_CODMNT
    IF DBSeek(xFilial("DCU")+cVolume)
        While DCU->(!eof()) .and. DCU->DCU_CODVOL == cVolume
            aadd(aRet,DCU->DCU_CODMNT)
            aadd(aDelDCU,Recno())
            DCU->(DBSkip())
        Enddo
    ENDIF

    //Apaga os registros
    For b:=1 to len(aDelDCU)
        DCU->(DBGoto(aDelDCU[b]))
        DCU->( RecLock( "DCU", .F. ) )
            DCU->( dbDelete() )
        DCU->( MsUnLock() )
    Next b

Return aRet

//Rotina Exclusão DCV
Static Function ExcluiDCV(cVolume,cPedido)

Local aDelDCV := {}
Local c

    DBSelectArea("DCV")
    DBSetOrder(4)//DCV_FILIAL+DCV_CODVOL
    IF DBSeek(xFilial("DCV")+cVolume)
        While DCV->(!eof()) .and. DCV->DCV_CODVOL == cVolume
            aadd(aDelDCV,Recno())
            DCV->(DBSkip())
        Enddo
    ENDIF

    //Apaga os registros
    For c:=1 to len(aDelDCV)
        DCV->(DBGoto(aDelDCV[c]))
        DCV->( RecLock( "DCV", .F. ) )
            DCV->( dbDelete() )
        DCV->( MsUnLock() )
    Next c

Return

//DCT pelo código de montagem em DCT_CODMNT (excluir)
Static Function ExcluiDCT(cCodMon)

Local aDelDCT := {}
Local d

    DBSelectArea("DCT")
    DBSetOrder(1) //DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT
    IF DBSeek(xFilial("DCT")+cCodMon)
        While DCT->(!eof()) .and. DCT->DCT_CODMNT == cCodMon
            aadd(aDelDCT,Recno())
            DCT->(DBSkip())
        EndDo            
    ENDIF

    //Apaga os registros
    For d:=1 to len(aDelDCT)
        DCT->(DBGoto(aDelDCT[d]))
        DCT->( RecLock( "DCT", .F. ) )
            DCT->( dbDelete() )
        DCT->( MsUnLock() )
    Next d

Return

//DCS pelo código de montagem em DCS_CODMNT (excluir)
Static Function ExcluiDCS(cCodMon)

Local aDelDCS := {}
Local e 

    DBSelectArea("DCS")
    DBSetOrder(1) //DCS_FILIAL+DCS_CODMNT+DCS_CARGA+DCS_PEDIDO
    IF DBSeek(xFilial("DCS")+cCodMon)
        While DCS->(!eof()) .and. DCS->DCS_CODMNT == cCodMon
            aadd(aDelDCS,Recno())
            DCS->(DBSkip())
        EndDo            
    ENDIF

    //Apaga os registros
    For e:=1 to len(aDelDCS)
        DCS->(DBGoto(aDelDCS[e]))
        DCS->( RecLock( "DCS", .F. ) )
            DCS->( dbDelete() )
        DCS->( MsUnLock() )
    Next e

Return
