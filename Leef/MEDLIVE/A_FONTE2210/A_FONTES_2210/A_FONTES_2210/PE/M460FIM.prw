//{IX} ================================================================================
//{IX} 000035 = User Function M460FIM()
//{IX} 000131 = Static function fTracker()
//{IX} 000148 = Static Function _DadosAdic()
//{IX} 000305 = Static Function _ComplProd()
//{IX} 000386 = Static Function fAtuSD2( cDoc, cSerie )
//{IX} 000421 = Static Function fFidelize()
//{IX} 000437 = Static Function fMargem()
//{IX} ================================================================================
//C:\Fontes\PE\M460FIM.prw
#Include 'Protheus.ch'
#Include 'rwmake.ch'
// MACHADO 27/05/2021
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³M460FIM   ³ Autor ³ Alisson R. Teles      ³ Data ³14.04.2015³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Tela de complemento após geracao de documento de saida      ³±±
//±±³          ³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³Nenhum                                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³Nenhum                                                      ³±±
//±±³          ³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³               ³                                            ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
User Function M460FIM()
   Local _aArea   := GetArea()
   local cPedido as string
   Local cOrdSep as string

   local cIDUsAc := RetCodUsr() // e11.katieli - usuario logado
   local cGrUsAc := GetMV("ML_LNUMSAC") // e11.katieli - parametro com usuarios que devem informar o numero SAC noitem do pedido
   
   private _lRet    := .T.
   private f2doc    := sf2->f2_doc
   private f2serie  := sf2->f2_serie
   private f2cliente:= sf2->f2_cliente
   private f2loja   := sf2->f2_loja
   Private filsd2   := xfilial("SD2")
   private filsf2   := xFilial("SF2")
   private filsc6   := xFilial("SC6")
   private filsc5   := xfilial("SC5")
   private FILSA1   :=XFILIAL("SA1")
   Private _cCRLF  := CHR(13) + CHR(10)

   
   If Upper(alltrim(GetEnvServer()))<>"WSREST_PRD"
      ////conout('Esta usando rotina  U_AGWMSA10')
      //conout('Esta usando Ambiente WSREST_PRD')
      if !IsBlind()
         _DadosAdic()
      endif
   Endif
   // Ajuste para ajustar lotes
   SD2->(dbSetOrder(3))
   SD2->( MsSeek(xFilial("SD2") +  SF2->(F2_DOC+F2_SERIE) ) )
   cPedido := SD2->D2_PEDIDO
   cOrdSep := SD2->D2_ORDSEP
   While !SD2->(EoF()) .AND. xFilial("SD2") + SF2->(F2_DOC+F2_SERIE) == SD2->(D2_FILIAL+D2_DOC+D2_SERIE)
      ///************************************************/
      //conout('#####################################################################################')
      //conout('VALIDA SE LOTE EXISTE ')
      //conout('#####################################################################################')
      dbSelectArea("SB8")
      // De acordo com o arquivo SIX, a chave de pesquisa é B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL
      dbSetOrder(3)
      //conout('CHAVE SB8: ' + xFilial("SB8")+SD2->D2_COD+SD2->D2_LOCAL+SD2->D2_LOTECTL)
      IF dbSeek(xFilial("SB8")+SD2->D2_COD+SD2->D2_LOCAL+SD2->D2_LOTECTL) // Filial: 01 / Código: 000001 / Loja: 02
         //conout('ENCONTRADA')
         dbSelectArea("ZZ2")
         // De acordo com o arquivo SIX, a chave de pesquisa é ZZ2_FILIAL+ZZ2_PRODUT+ZZ2_LOTECT+ZZ2_EMISSA
         dbSetOrder(1)
         IF dbSeek(xFilial("SD2")+SD2->D2_COD+SD2->D2_LOTECTL+DTOS(SF2->F2_EMISSAO)) // Filial: 01 / Código: 000001 / Loja: 02
            //conout('REGISTRO ENCONTRADO NA TABELA ZZ2 SOMADO MAI UM NA QUANTIDADE')
            Reclock("ZZ2",.F.)
            ZZ2->ZZ2_QUANT:=ZZ2->ZZ2_QUANT+1
            MsUnlock()
         ELSE
            //conout('REGISTRO NÃO ENCONTRADO NA TABELA ZZ2')
            Reclock("ZZ2",.T.)
            ZZ2-> ZZ2_FILIAL:=xFilial("SD2")
            ZZ2->ZZ2_PRODUT:=SD2->D2_COD
            ZZ2->ZZ2_LOTECT:=SD2->D2_LOTECTL
            ZZ2->ZZ2_EMISSA:=SF2->F2_EMISSAO
            ZZ2->ZZ2_QUANT:=1
            MsUnlock()
         ENDIF
         ZZ2->(DbCloseArea())
      ELSE
         //conout('NÃO ENCONTRADA')
      ENDIF
      SB8->(DbCloseArea())
      ///*************************************************/
      //conout('Produto:' + SD2->D2_COD)
      If Empty(SD2->D2_DFABRIC)
         //conout('Ajustado data de fabrição')
         //conout('Não esta usando rotina  U_AGWMSA10')
         Reclock("SD2",.F.)
         SD2->D2_DFABRIC:=DDataBase -365
         MsUnlock()
      else
         //conout('Data de fabrição ja preechida ')
      EndIf


      SD2->(dbSkip())
   EndDo
   // --  Complemento de medicamentos
   _ComplProd()
   //Integracao Fidelize
   u_FB910FAT(.t.)
   fFidelize()
   //----------------------------------
   fMargem()
   //Dados Tracker
   fTracker()
   if SuperGETMV("MV_SPARK",.F.) .and. (FwIsInCallStack("WSSPK3FAT") .OR. FwIsInCallStack("U_WSSPKFAT"))
      cStmt := "UPDATE " + RetSQLName("ZX4") + " SET ZX4_STATUS = '4' WHERE ZX4_FILIAL = '"+xFilial("ZX4")
      cStmt += "' AND ZX4_PEDIDO = '"+cPedido + "' AND ZX4_ORDSEP = '"+cOrdSep +"' AND D_E_L_E_T_ = ' ' "
      if cMsgAlert := TCSqlExec(cStmt) < 0
         u_GravaZX3("SC6","4",cMsgAlert,,ProcName(0),cPedido,cOrdSep)
      endif
   endif

   //Tratamento para atualiza controle IQVIA 
   u_ATUZX1()
   /*
   DbSelectArea("SUA")
   Dbgotop()
   DbSetorder(8)
   If DbSeek(xFilial("SUA")+cPedido)

      DbSelectArea("ZX1")
      Dbgotop()
      DbSetorder(2)
      If DbSeek(xFilial("ZX1")+SUA->UA_NUM)
         If RECLOCK("ZX1", .F.) 
            REPLACE ZX1_DOC   WITH f2doc
            REPLACE ZX1_SERIE WITH f2serie     
            REPLACE ZX1_DTFAT WITH Date()
         Endif
         u_FATIQVIA(f2doc,f2serie)
      Endif 

   Else

      DbSelectArea("ZX1")
      Dbgotop()
      DbSetorder(2)
      If DbSeek(xFilial("ZX1")+cPedido)
         If RECLOCK("ZX1", .F.) 
            REPLACE ZX1_DOC   WITH f2doc
            REPLACE ZX1_SERIE WITH f2serie     
            REPLACE ZX1_DTFAT WITH Date()
         Endif
         u_FATIQVIA(f2doc,f2serie)
      Endif 

   Endif
   */

   /*inicio bloco alteração e11.katieli DEMANDA KEEP: 32913
   incluida validação do campo C6_NUMSAC, o mesmo deve ser preenchido 
   dependendo do usuario que está incluindo o pedido
   */	
   SD2->(dbSetOrder(3))
   SD2->( MsSeek(xFilial("SD2") +  SF2->(F2_DOC+F2_SERIE) ) )
   While !SD2->(EoF()) .AND. xFilial("SD2") + SF2->F2_DOC+SF2->F2_SERIE == SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE
   
      dbSelectArea("SC6")
      SC6->(dbSetOrder(1))
      SC6->( MsSeek( xFilial( "SC6" ) + SD2->D2_PEDIDO + SD2->D2_ITEMPV ) )
      if alltrim(SC6->C6_NUMSAC)<>''
         Reclock("SD2",.F.)
         SD2->D2_NUMSAC:= SC6->C6_NUMSAC
         MsUnlock()
      endif
      SD2->(dbSkip())
   EndDo
   /*fim bloco alteração e11.katieli*/
   RestArea(_aArea)
Return(_lRet)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao fTracker()                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static function fTracker()
   Local aDados := {}
   if GetMV("FB_ATTRACK") == "S"
      SD2->(dbSetOrder(3))
      SD2->( MsSeek(xFilial("SD2") +  SF2->(F2_DOC+F2_SERIE) ) )
      While !SD2->(EoF()) .AND. xFilial("SD2") + SF2->(F2_DOC+F2_SERIE) == SD2->(D2_FILIAL+D2_DOC+D2_SERIE)
         aadd(aDados,{SD2->D2_PEDIDO, SD2->D2_ITEMPV, SD2->D2_COD, "", "", "", SF2->F2_DOC,SF2->F2_SERIE, SD2->D2_QUANT, "Faturamento de Item", CUSERNAME, dDatabase, time() })
         SD2->(dbSkip())
      EndDo
      if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
         u_FB212FAT(aDados)
      endif
   endif
return
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao _DadosAdic()               ³?
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _DadosAdic()
   Local _cNota  := SF2->F2_DOC
   Local _cSerie := SF2->F2_SERIE
   Local nPesoTot := 0
   Local nPesoLiq := 0
   Local nValor   := 0
   Local cCidade  := ""
   Local lSair    := .F.
   Local cPedido  := ""
   // Dados adicionais das notas de saída
   Private _cTransp  := Space(6)
   Private _nValFrete  := 0
   Private _nQuant1  := 0
   Private _nQuant2  := 0
   Private _cEspecie1  := Space(10)
   Private _cEspecie2  := Space(10)
   Private _cPlaca  := Space(8)
   Private _cUfPlaca   := Space(2)
   Private _nPesoBrt   := 0
   Private _nPesoLiq   := 0
   Private _cUfEmb  := Space(2)
   Private _cLocEmb := Space(60)
   SC9->(DbSetOrder(6))
   IF SC9->(MsSeek(xFilial("SC9") + SF2->F2_SERIE + SF2->F2_DOC ))
      IF SC9->C9_MQTDVOL > 0
         _nQuant1 := SC9->C9_MQTDVOL
         nPesoTot := SC9->C9_MPESBRT
      else
         _nQuant1 := SF2->F2_VOLUME1
         nPesoTot := SF2->F2_PBRUTO
      endif
      cPedido := SC9->C9_PEDIDO
   endif
   _cTransp    := SF2->F2_TRANSP
   _nQuant2    := SF2->F2_VOLUME2
   _cEspecie1  := Iif(!Empty(SF2->F2_ESPECI1),SF2->F2_ESPECI1,"VOLUMES")
   _cEspecie2  := SF2->F2_ESPECI2
   nPesoLiq   := SF2->F2_PLIQUI
   nValor  := SF2->F2_VALBRUT
   IF SF2->F2_TIPO $ "DB"
      SA2->(DbSetOrder(1))
      IF SA2->(MsSeek(xFilial("SA2") + SF2->F2_CLIENTE + SF2->F2_LOJA))
         cCidade := Alltrim(SA2->A2_MUN) + " - " + SA2->A2_EST
      endif
   else
      SA1->(DbSetOrder(1))
      IF SA1->(MsSeek(xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA))
         cCidade := Alltrim(SA1->A1_MUN) + " - " + SA1->A1_EST
      endif
   endif
   While .T.
      lSair := .F.
      @ 200, 300 TO 550, 600 DIALOG oDlg1 TITLE "Dados Complementares - NF " + SF2->F2_DOC
      @ 005, 005 SAY "Transportadora"
      @ 029, 005 SAY "Qtde Volumes 1 "
      @ 041, 005 SAY "Especie 1 "
      //@ 053, 005 SAY "Qtde Volumes 2 "
      //@ 065, 005 SAY "Especie 2 "
      @ 077, 005 SAY "Peso Bruto "
      @ 089, 005 SAY "Peso Liquido "
      @ 099, 005 SAY "Placa Veiculo "
      @ 111, 005 SAY "UF Placa "
      @ 123, 005 SAY "Valor NF: " + Transform(nValor,"@e 999,999,999.99")
      @ 135, 005 SAY "Cidade: " + cCidade
      If SF2->F2_EST == "EX"
         @ 159, 005 SAY "- Dados para Exportacao -"
         @ 171, 005 SAY "UF Embarque"
         @ 183, 005 SAY "Local Embarque"
      Endif
      @ 005, 065 GET _cTransp    PICTURE "@!" VALID ExistCpo("SA4") F3("SA4")   SIZE  53, 11
      @ 029, 065 GET _nQuant1    PICTURE "@E 999999"        SIZE  53, 11
      @ 041, 065 GET _cEspecie1   PICTURE "@!"          SIZE  53, 11
      //@ 053, 065 GET _nQuant2     PICTURE "@E 999999"        SIZE  53, 11
      //@ 065, 065 GET _cEspecie2   PICTURE "@!"          SIZE  53, 11
      @ 077, 065 GET nPesoTot     PICTURE "@E 9999.999"        SIZE  53, 11
      @ 089, 065 GET nPesoLiq     PICTURE "@E 9999.999"        SIZE  53, 11
      @ 099, 065 GET _cPlaca      PICTURE "@R !!!-9999"       SIZE  53, 11
      @ 111, 065 GET _cUfPlaca    PICTURE "@!"          SIZE  53, 11
      //@ 135, 065 GET nValor    PICTURE "@e 999,999,999.99"      SIZE  53, 11 WHEN .F.
      //@ 147, 065 GET cCidade    PICTURE "@!"          SIZE  53, 11 WHEN .F.
      If SF2->F2_EST == "EX"
         @ 171, 065 GET _cUfEmb     PICTURE "@!"    SIZE  15, 11
         @ 183, 065 GET _cLocEmb    PICTURE "@!"    SIZE  53, 11
      Endif
      @ 157, 065 BMPBUTTON TYPE 1 ACTION ( lSair:=.T. , oDlg1:End() )
      ACTIVATE DIALOG oDlg1 CENTERED
      IF _nQuant1 == 0
         IF !MsgNoYes("Deseja emitir esta NF sem informar o número de Volumes ?")
            Loop
         endif
      endif
      IF lSair
         Exit
      endif
   End
   dbSelectArea("SF2")
   RecLock("SF2",.F.)
   SF2->F2_TRANSP  := _cTransp
   SF2->F2_VOLUME1 := _nQuant1
   SF2->F2_ESPECI1 := _cEspecie1
   SF2->F2_VOLUME2 := _nQuant2
   SF2->F2_ESPECI2 := _cEspecie2
   SF2->F2_PBRUTO  := nPesoTot
   SF2->F2_PLIQUI  := nPesoLiq
   SF2->F2_PLACA := _cPlaca
   SF2->F2_UFPLACA := _cUfPlaca
   MsUnlock()
/*   CB7->(DbSetOrder(2))
   IF CB7->(MsSeek(xFilial("CB7") + cPedido))
      RecLock("CB7",.F.)
      CB7->CB7_NOTA  := SF2->F2_DOC
      CB7->CB7_SERIE  := SF2->F2_SERIE
      MsUnLock()
   Endif*/
   // Grava o Empenho do Contrato.
   IF !Empty(SC5->C5_EMPENH)
      DbSelectArea("SE1")
      SE1->(DbSetOrder(1))
      SE1->(MsSeek(xFilial("SE1") + SF2->F2_SERIE + SF2->F2_DOC))
      While !SE1->(Eof()) .and. xFilial("SE1") + SF2->F2_SERIE + SF2->F2_DOC == SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM)
         RecLock("SE1",.f.)
         SE1->E1_EMPENH := SC5->C5_EMPENH
         MsUnLock()
         SE1->(DbSkip())
      End
   Endif
   If SF2->F2_EST == "EX"
      // Atualizo a tabela CDL para nao precisar customizar a parte de Exportação no fonte NFESEFAZ
      dbSelectArea("CDL")
      CDL->(dbSetOrder(1))
      // Procura algum registro na CDL referente a nota, caso não exista, crio o registro
      SB1->(dbsetorder(1))
      SD2->(dbSetOrder(3))
      SD2->( MsSeek(xFilial("SD2") + _cNota + _cSerie ) ) //SF2->F2_DOC + SF2->F2_SERIE
      While !SD2->(EoF()) .AND. xFilial("SD2") + SF2->(F2_DOC+F2_SERIE) == SD2->(D2_FILIAL+D2_DOC+D2_SERIE)
         SB1->(MsSeek(xFilial("SB1") + SD2->D2_COD))
         RecLock("CDL",.T.)
         CDL->CDL_FILIAL := xFilial("CDL")
         CDL->CDL_DOC := SF2->F2_DOC
         CDL->CDL_SERIE := SF2->F2_SERIE
         CDL->CDL_CLIENT := SF2->F2_CLIENTE
         CDL->CDL_LOJA := SF2->F2_LOJA
         CDL->CDL_UFEMB  := _cUfEmb
         CDL->CDL_LOCEMB := _cLocEmb
         CDL->CDL_PRODNF := SD2->D2_COD
         CDL->CDL_ITEMNF := SD2->D2_ITEM
         MsUnlock()
         SD2->(dbSkip())
      EndDo
   Endif
Return
Static Function _ComplProd()
   Local aTRB    := GetArea()
   Local cZFranca:= ''
   Local cParIcm := GetMV("MV_ESTICM")
   Local nIcms   := Val(SubStr(cParIcm,AT(SF2->F2_EST,cParIcm)+2,2))
   Local nVlrBase:= 0
   //
   if AllTrim(SF2->F2_EST) $"RO"
      nIcms := 17.5  //  (machado/renata 04/01/21 - chumbado cfe intrução Eduardo pro Skype)
   else
      nIcms := Val(SubStr(cParIcm,AT(SF2->F2_EST,cParIcm)+2,2))
   endif
   //
   DbSelectArea('SA1')
   dbSetOrder(1)
   DbSelectArea('SZA')
   dbSetOrder(1)
   dbSelectArea('CD7')
   dbSetOrder(1)   // -- CD7_FILIAL+CD7_TPMOV+CD7_SERIE+CD7_DOC+CD7_CLIFOR+CD7_LOJA+CD7_ITEM+CD7_COD
   SD2->(dbSetorder(3)) // -- D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
   dbGoTop()
   SD2->(MsSeek( xFilial('SD2') + SF2->(F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA) ))
   While SD2->( !EOF() .and. D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA == SF2->(F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA) )
      // -- se encontra registro em complemento de medicamentos
      if CD7->( MsSeek( xFilial('CD7') + 'S' + SF2->(F2_SERIE + F2_DOC + F2_CLIENTE + F2_LOJA + SD2->D2_ITEM)))
         if  SD2->D2_COD == CD7->CD7_COD
            SB1->(MsSeek( xFilial('SB1') + SD2->(D2_COD + D2_LOCAL)))
            SA1->(msSeek( xFilial('SA1') + SF2->(F2_CLIENTE + F2_LOJA)))
            // -- zona franca s/n
            cZFranca := IIF(Empty(SA1->A1_SUFRAMA),"N","S")
            if SZA->(MsSeek( xFilial("SZA") + SB1->B1_CODBAR + cZFranca + Alltrim(Str(nIcms)) ))
               nVlrBase := SZA->ZA_VALOR
               if nVlrBase>0
                  RecLock('CD7',.F.)
                  If Empty(CD7->CD7_CODANV)
                     CD7->CD7_CODANV := SB1->B1_REGMS
                  EndIf
                  CD7->CD7_PRECO := nVlrBase
                  MsUnlock()
               endif
            endif
            RecLock('CD7',.F.)
            If Empty(CD7->CD7_FABRIC)
               //conout('Ajustado data de fabrição CD7')
               CD7->CD7_FABRIC:=DDataBase -365
            ELSE
               //conout('Data de Fab ja preechida')
            EndIf
            MsUnlock()
         endif
      endif
      SD2->(dbSkip())
   EndDo
   RestArea(aTRB)
Return nil
// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : SIGAFAT
// Fonte    : M460FIM
// Função   : fAtuSD2
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 11/01/2016
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| NAO UTILIZAR!!!
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     |
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fAtuSD2( cDoc, cSerie )
   Local aArea := GetArea()
   dbSelectArea( "SD2" )
   SD2->( dbSetOrder( 3 ) )
   dbSelectArea( "SC5" )
   SC5->( dbSetOrder( 1 ) )
   dbSelectArea( "SC6" )
   SC6->( dbSetOrder( 1 ) )
   dbSelectArea( "CNE" )
   CNE->( dbSetOrder( 4 ) )
   SD2->( MsSeek( xFilial( "SD2" ) + cDoc + cSerie ) )
   SC5->( MsSeek( xFilial( "SC5" ) + SD2->D2_PEDIDO ) )
   SC6->( MsSeek( xFilial( "SC6" ) + SD2->( D2_PEDIDO + D2_ITEM ) ) )
   If CNE->( MsSeek( xFilial( "CNE" ) + SC5->C5_MDNUMED ) )  // se o pedido foi gerado por uma medição, e somente assim deve executar a rotina abaixo
      RecLock( "SD2", .F. )
      SD2->D2_DESCON := SC6->C6_VALDESC
      SD2->( MsUnlock() )
   Endif
   RestArea( aArea )
Return
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: fFidelize
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Atualiza numero do pedido Fidelize para o item da nota
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato     DATA:  25/02/2016
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador  |   Data   | Motivo da Alteracao
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|              |     |
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
Static Function fFidelize()
   Local aArea := GetArea()
   dbSelectArea( "SD2" )
   SD2->( dbSetOrder( 3 ) )
   dbSelectArea( "SC5" )
   SC5->( dbSetOrder( 1 ) )
   SD2->(MsSeek( xFilial("SD2") + SF2->(F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA) ))
   While SD2->( !EOF() .and. D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA == SF2->(F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA) )
      SC5->( MsSeek( xFilial( "SC5" ) + SD2->D2_PEDIDO ) )
      RecLock( "SD2", .F. )
      SD2->D2_MFIDELI := SC5->C5_MFIDELI
      SD2->( MsUnlock() )
      SD2->(dbSkip())
   EndDo
   RestArea( aArea )
Return
Static Function fMargem()
   Local aArea := GetArea()
   Local nLucro := 0
   Local nSocial := 0
   SUB->( dbSetOrder( 3 ) )
   CNE->( dbOrderNickName( "TRSCNE001" ) )
   CND->( dbSetOrder( 4 ) )
   CNB->( dbSetOrder( 1 ) )
   SCK->( dbOrderNickName( "TRS001SCK" ) )
   SZ8->( dbSetOrder( 1 ) )
   //---------------------------------------
   //Leef - Machado - 05/07/19
   //chamado 41622 - Renata
   //atualizar margens dos itens faturados
   //---------------------------------------
   dbselectarea("SD2")
   dbsetorder(3)  // filial+doc+serie+cliente+loja
   alvod2:=filsd2+f2doc+f2serie+f2cliente+f2loja
   dbseek(alvod2)
   dData:=date()
   do while !eof() .and. alvod2==sd2->d2_filial+sd2->d2_doc+sd2->d2_serie+sd2->d2_cliente+sd2->d2_loja
      dbselectarea("SC6")
      dbsetorder(1)  // filial+num+item+produto
      dbseek(filsc6+sd2->d2_pedido+sd2->d2_itempv+sd2->d2_cod)
      nLucro   := U_FB904TMK( "FB906TMK", "1", 1, sc6->C6_PRODUTO, sc6->C6_PRCVEN, sc6->C6_QTDVEN, sc6->C6_TES, dData, sc6->C6_CLI, sc6->C6_LOJA, sc6->c6_local, sc6->c6_num )
      nSocial  := U_FB904TMK( "FB906TMK", "2", 1, sc6->C6_PRODUTO, sc6->C6_PRCVEN, sc6->C6_QTDVEN, sc6->C6_TES, dData, sc6->C6_CLI, sc6->C6_LOJA, sc6->c6_local, sc6->c6_num )
      nSocial2 := U_FB904TMK( "FB906TMK", "3", 1, sc6->C6_PRODUTO, sc6->C6_PRCVEN, sc6->C6_QTDVEN, sc6->C6_TES, dData, sc6->C6_CLI, sc6->C6_LOJA, sc6->c6_local, sc6->c6_num )
      nJeferso := U_FB904TMK( "FB906TMK", "4", 1, sc6->C6_PRODUTO, sc6->C6_PRCVEN, sc6->C6_QTDVEN, sc6->C6_TES, dData, sc6->C6_CLI, sc6->C6_LOJA, sc6->c6_local, sc6->c6_num )
      U_FB210FAT( nLucro, nSocial, nSocial2, nJeferso )
      // ----------------------------------
      // Machado - chamado 46715 - 03/02/19
      // gravar ultimo calculo tambem em sd2.
      dbselectarea("SD2")
      reclock("SD2",.f.)
      SD2->D2_MPLUCRO  := nLucro
      SD2->D2_MPERCS   := nSocial
      SD2->D2_MPERCS2  := nSocial2
      SD2->D2_MPERCS3  := nJeferso
      msunlock()
      // ----------------------------------
      dbskip()
   enddo
   // fim 41622
   //---------------------------------------
   RestArea( aArea )
Return
