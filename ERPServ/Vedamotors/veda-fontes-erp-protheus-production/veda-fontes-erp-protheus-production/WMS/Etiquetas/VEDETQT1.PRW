#Include "Protheus.ch"
 
/*/{Protheus.doc} VEDETQT1
Fonte para criação da etiqueta .
@author Guilherme Augusto - ERPSERV
@version Protheus 12
@since 04/07/2024
/*/
User Function VEDETQT1()

Local nI        := 0
Local aParambox := {}
Local aPar      := {}

Default cEtiq:=""
Default nPeso:=0


    aadd(aParamBox,{1,"Num. Etiquetas"  ,03,"","","","", 050, .T.}) //aPar[1]
    aAdd(aParambox,{1,"Cod. Caixa"      ,Space(TamSX3("B1_COD")[1]),"","","SB1","", 050, .T.}) //aPar[2]

    If ParamBox(aParamBox, "Etiqueta Volume",@aPar,,,,,,,,.T.,.T.)

        cCodCaixa   := aPar[2]
        cNumEtqt    := aPar[1]
        cPedido     := DCU->DCU_PEDIDO
        cEtiq       := DCU->DCU_CODVOL

        DCV->(DbsetOrder(4))
        
        If DCV->(DbSeek(xFilial("DCV")+cEtiq))
            While DCV->(!EOF())

                SB1->(DbsetOrder(1))
                SB1->(DbSeek(xFilial("SB1")+DCV->DCV_CODPRO))

                nPeso += SB1->B1_PESO * DCV->DCV_QUANT

                DCV->(dbSkip())
            EndDo

            SB1->( dbCloseArea() )

            SB1->(DbsetOrder(1))
            If SB1->(DbSeek(xFilial("SB1")+cCodCaixa))
                nPeso += SB1->B1_PESO
            EndIf

        EndIf   

	    FwMsgRun(, {|| ETQT1A(cEtiq,nPeso,cPedido,cCodCaixa,cNumEtqt )}, "Aguarde","Gerando Etiqueta Volume.")
	EndIf



Return

/*/{Protheus.doc} ETQT1A
	Gera e imprime etiqueta
@type function
@author Guilherme Augusto 
@since 05/02/2021
@version P12
/*/

Static Function ETQT1A(cEtiq,nPeso,cPedido,cCodCaixa,cNumEtqt)

    Local cCliente   := Space(6)
    Local cLoja      := Space(2)
    Local cTransp    := Space(6)
    Local cNome      := Space(60)
    Local cEnd       := Space(37)
    Local cBairro    := Space(30)
    Local cMun       := Space(30)
    Local cEst       := Space(2)
    Local cCep       := Space(8)
    Local cTel       := Space(15)
    Local cNomeTrans := Space(50)
    Local cNomeRedes := Space(50)
    Local cInvoice   := Space(10)
    Local cPo        := Space(10)
    Local _x

    Local aEmpresa   := FWSM0Util():GetSM0Data()

    //mv_par05         := 1
    //mv_par04         := 1
    //mv_par02         := 1

    //***********************************************************************************************************************
    _cPorta          := "LPT1:9600,n,8,1"
    //_cPorta := "USB001:001,n,8,1"
   
    MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora	
   
    MSCBCHKSTATUS(.F.)

    /* alterar para imprimir 1 a 1 */

    for _x           := 1 to cNumEtqt
        MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta

        dbSelectArea("SC5")
        dbSetOrder(1)
        dbGoTop()

        If dbSeek(xFilial("SC5")+cPedido,.T.)
            cCliente         := SC5->C5_CLIENTE
            cLoja            := SC5->C5_LOJACLI
            If Empty(mv_par09)
                cTransp          := SC5->C5_TRANSP
                cRedesp          := SC5->C5_REDESP
            Endif
            cInvoice         := SC5->C5_INVOICE
            cPo              := SC5->C5_PO
        Endif
        

        dbSelectArea("SA1")
        dbSetOrder(1)
        dbGoTop()
        If dbSeek(xFilial("SA1")+cCliente+cLoja,.T.)
            cNome            := SubStr(SA1->A1_NOME,1,60)
            cEnd             := SubStr(SA1->A1_ENDENT,1,37)
                        
            If SA1->A1_EST == 'EX' //INTERNACIONAL
            cMun             := SubStr(SA1->A1_MUN,1,30)
            cBairro          := SubStr(SA1->A1_BAIRRO,1,30)
            Else
            cMun             := SubStr(SA1->A1_MUNE,1,30)
            cBairro          := SubStr(SA1->A1_BAIRROE,1,30)
            EndIf
            
            cEst             := SubStr(SA1->A1_ESTE,1,2)
            cCep             := SubStr(SA1->A1_CEPE,1,8)
            cTel             := SubStr(SA1->A1_TEL,1,15)
        Endif
        dbSelectArea("SA4")
        dbSetOrder(1)
        If dbSeek(xFilial("SA4")+cTransp,.T.)
            cNomeTrans       := SubStr(SA4->A4_NOME,1,50)
        Endif
        If dbSeek(xFilial("SA4")+cRedesp,.T.)
            cNomeRedes       := SubStr(SA4->A4_NOME,1,50)
        Endif

        cNome            := ALLTRIM(cNome)+space (60-len(alltrim(cNome)))+"."
        cEnd             := ALLTRIM(cEnd)+space (37-len(alltrim(cEnd)))+"."
        cBairro          := ALLTRIM(cBairro)+space (30-len(alltrim(cBairro)))+"."
        cMun             := ALLTRIM(cMun)
        cEst             := ALLTRIM(cEst)
        cCep             := ALLTRIM(cCep)
        cTel             := ALLTRIM(cTel)
        cNomeTrans       := ALLTRIM(cNomeTrans)+space(50-len(alltrim(cNomeTrans)))+"."
                    
        If(aEmpresa[1][2]=="02")
            MSCBSAY(085,193,AllTrim(aEmpresa[5][2])/*"VEDAMOTORS COMPONENTES TECNICOS LTDA"*/, "R","5","001,002")
        Else
            MSCBSAY(085,193,AllTrim(aEmpresa[5][2])/*"VEDAMOTORS COMPONENTES TECNICOS LTDA"*/, "R","6","001,002")
        EndIf
                        
        MSCBSAY(080,193,"Destinatario:", "R","2","001,002")
        MSCBSAY(070,193,cNome, "R","4","001,002")
        MSCBSAY(062,193,"Endereco: "+" "+cEnd, "R","2","001,002")
        MSCBSAY(062,070,"Bairro: "+" "+cBairro, "R","2","001,002")
        
        If (SA1->A1_EST == 'EX' ) //internacional
            MSCBSAY(047,193,"Cidade: "+" "+cMun, "R","4","001,002")
        Else
            MSCBSAY(047,193,"Cidade/UF: "+" "+cMun+" / "+cEst, "R","4","001,002")
        EndIf
        
        MSCBSAY(054,070,"CEP: "+" "+cCep, "R","2","001,002")
        MSCBSAY(054,040,"Fone: "+" "+cTel, "R","2","001,002")
        MSCBSAYBAR(07,193,AllTrim(cPedido), "R","E", 12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa     			
        If !Empty(cNomeTrans)
            MSCBSAY(038,193,"Transp.: "+" "+cNomeTrans, "R","2","001,002")
        Endif
        
        If(cInvoice<>"" .and. !Empty(cInvoice))
            MSCBSAY(14,165,"INVOICE: "+cInvoice, "R","3","001,002")
        EndIf

        If(cPo<>"" .and. !Empty(cPo))
            MSCBSAY(07,165,"PO: "+cPo, "R","3","001,002")
        EndIF

        If !Empty(cNomeRedes)
            MSCBSAY(038,103,"Redesp.: "+" "+cNomeRedes, "R","2","001,002")
        Endif
        If !Empty(cEtiq)
            MSCBSAY(25,193,"Caixa: "+alltrim(cEtiq), "R","4","001,002")
            MSCBSAY(25,133,"Peso : "+alltrim(Transf(nPeso,"@E 9,999.99")), "R","4","001,002")
        Else
            MSCBSAY(25,090,alltrim(str(_x,5))+ '/' +alltrim(str(mv_par03,5)), "R","6","001,002")
        Endif
        MSCBSAY(07,090,(cPedido), "R","6","001,002")
        MSCBSAY(07,030,Dtoc(dDatabase), "R","3","001,002")
        
        cResult          := MSCBEND()
        MemoWrit( 'VED50D' ,cResult)

        //If(aEmpresa[1][2]=="02")
            //MSCBSAY(085,193,AllTrim(aEmpresa[5][2])/*"VEDAMOTORS COMPONENTES TECNICOS LTDA"*/, "R","5","001,002")
       //Else
            //MSCBSAY(085,193,AllTrim(aEmpresa[5][2])/*"VEDAMOTORS COMPONENTES TECNICOS LTDA"*/, "R","6","001,002")
        //EndIf

        /*/
        MSCBSAY(080,193,"Addressee:", "R","2","001,002")
        MSCBSAY(070,193,cNome, "R","4","001,002")
        MSCBSAY(065,193,"Address: "+" "+cEnd, "R","2","001,002")
        MSCBSAY(065,080,"Neighborhood: "+" "+cBairro, "R","2","001,002")
        MSCBSAY(060,193,"City: "+" "+cMun, "R","2","001,002")
        MSCBSAY(060,080,"ZIP Code: "+" "+cCep, "R","2","001,002")
        MSCBSAY(055,193,"Phone: "+" "+cTel, "R","2","001,002")
        MSCBSAYBAR(07,193,AllTrim(cPedido), "R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa     			

        If(cInvoice<>"" .and. !Empty(cInvoice))
            MSCBSAY(14,165,"INVOICE: "+cInvoice, "R","3","001,002")
        EndIf

        If(cPo<>"" .and. !Empty(cPo))
            MSCBSAY(07,165,"PO: "+cPo, "R","3","001,002")
        EndIf

        If !Empty(cEtiq)
            MSCBSAY(25,193,"Box : "+alltrim(cEtiq), "R","4","001,002")
            MSCBSAY(25,133,"Weight : "+alltrim(Transf(nPeso,"@E 9,999.99")), "R","4","001,002")
            MSCBSAY(25,080,"Seq. : "+alltrim(cAgreg), "R","4","001,002")
        Else
            MSCBSAY(25,090,alltrim(str(_x,5))+ '/' +alltrim(str(mv_par03,5)), "R","6","001,002")
        Endif

        MSCBSAY(07,090,(cPedido), "R","6","001,002")
        MSCBSAY(07,030,Dtoc(dDatabase), "R","3","001,002")


        /*/
    Next

    DCU->(RecLock("DCU",.F.))
        DCU->DCU_CODCX := cCodCaixa
    DCU->(MsUnLock())

Return

