#include "protheus.ch"

User function janela()

//private _cCliente := "000004"
//private _cLojaCli := "01"
//private _cCodProd := "000002"
//private _cNomProd := "CAIXA DE COCO 2 LITROS ETC ETC ETC"
//Private cEdit1    := SPACE(30)

//private _oDlg
//private oEdit1

//DEFINE MSDIALOG _oDlg TITLE "Motivo de Bonificação" FROM 266,433 TO 421,907 PIXEL

// Cria Componentes Padroes do Sistema
//@ 007,005 Say "Informe o motivo da bonificação para ser gravada no pedido de venda e posteriormente na nota" Size 228,008 COLOR CLR_BLACK PIXEL OF _oDlg
//@ 015,006 Say "fiscal a ser enviada para o cliente. Máximo 30 caracteres."         Size 137,008 COLOR CLR_BLACK PIXEL OF _oDlg
//@ 024,008 Say "Cliente:"+ALLTRIM(_cCliente)+"/"+_cLojaCli+" - "+ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+_cCliente+_cLojaCli, "A1_NOME"))+CHR(10)+CHR(13)+;
//              "Produto:"+ALLTRIM(_cCodProd)+" - "+ALLTRIM(_cNomProd) Size 228,013 COLOR CLR_BLACK PIXEL OF _oDlg
//@ 043,007 MsGet oEdit1 Var cEdit1 Size 203,009 Valid naoVazio(cEdit1) COLOR CLR_BLACK PIXEL OF _oDlg
//@ 058,008 Say "Importante: não esqueça de cadastrar e informar no pedido o número" Size 165,008 COLOR CLR_BLACK PIXEL OF _oDlg
//@ 066,008 Say "do contrato de bonificação do cliente."                             Size 091,008 COLOR CLR_BLACK PIXEL OF _oDlg
//@ 061,194 Button "Ok" Size 037,012 PIXEL OF _oDlg Action(_oDlg:End())

//ACTIVATE MSDIALOG _oDlg CENTERED

_TotLit := 0
_aAreaSB1 := {}
_aAreaSF4 := {}

DbSelectArea("SD2")  // Venda de Mercadorias
DbSetOrder(5)
ProcRegua(LastRec())
DbSeek(xFilial("SD2")+Dtos(ddatabase))
Do While !Eof() .And. SD2->D2_FILIAL == xFilial("SD2") .And. Dtos(SD2->D2_EMISSAO) <= Dtos(ddatabase)     
   IncProc("Vendas do Produto - " + SD2->D2_COD) 

   If SD2->D2_TIPO <> "N"            // somente tipo de nota normal
      DbSelectArea("SD2")  
      //MsgAlert("Vou dar skip no TIPO " + SD2->D2_TIPO + "NOTA FISCAL " + SD2->D2_DOC + "PRODUTO " + SD2->D2_COD)
      DbSkip()
      Loop
   Endif               

   If Alltrim(SD2->D2_LOCAL) <> "01"  // somente almoxarifado 01
      DbSelectArea("SD2")  
      //MsgAlert("Vou dar skip no LOCAL " + SD2->D2_LOCAL + "NOTA FISCAL " + SD2->D2_DOC + "PRODUTO " + SD2->D2_COD)
      DbSkip()
      Loop
   Endif      

   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(xFilial("SB1") + SD2->D2_COD)
   If SB1->B1_ENVDMIS == "N"         // somente o que tiver envia Dmis = Ss  
      DbSelectArea("SD2")
      //MsgAlert("Vou dar skip no PRODUTO " + SD2->D2_COD + "NOTA FISCAL " + SD2->D2_DOC)
      DbSkip()
      Loop
   Endif

   if sb1 -> b1_grupo < '0001' .or. sb1 -> b1_grupo > '0007'
      DbSelectArea("SD2")
      //MsgAlert("Vou dar skip no GRUPO " + SB1->B1_GRUPO + "NOTA FISCAL " + SD2->D2_DOC + "PRODUTO " + SD2->D2_COD)
      DbSkip()
      Loop
   endif

   If SD2->D2_QTDEDEV <> 0           // somente o que foi realmente vendido
      DbSelectArea("SD2")
      DbSkip()
      Loop
   EndIf

   dbselectarea("SF4")               // somente se o tes calcula litragem
   dbsetorder(1)
   if dbseek(xFilial("SF4") + sd2 -> d2_tes )
      if sf4 -> f4_calclit <> "S"
         DbSelectarea("SD2")
         //MsgAlert("Vou dar skip no TES " + SD2->D2_TES + "NOTA FISCAL " + SD2->D2_DOC + "PRODUTO " + SD2->D2_COD)
         dbskip()
         Loop
      Endif
   endif       
          
   DbSelectarea("SD2")
   _cTipoReg := "04"                                    //  S Tipo do Registro
   _cCodPais := "BR"+Space(13)                          //  S Código do país
   _cCompOpe := "ICBR"+Space(11)                        //  S Companhia operativa
   _cCodDist := "0010008550     "                       //  S Codigo do distribuidor
   _cLojDist := "000000000000000"                       //  N Loja do distribuidor
   _cCodClie := Left(SD2->D2_CLIENTE+Space(15),15)      //  S Codigo clie. no sist. distribr.   
   _cPromoc  := "N"                                     //  N Promoção Yes-No   
   _cCodZona := Space(15)                            //  S Codigo da zona de venda

   DbSelectArea("SA1")
   Dbsetorder(1)
   if DbSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA)
      _cCodZona := Left(SA1->A1_VEND+Space(15),15)      //  S Codigo da zona de venda
   Endif
   DbSelectarea("SD2")

   _cProdSku := strzero(val(SD2->D2_COD),15)            //  S Codigo Produto SKU   
   _cProdEan := Left(SB1->B1_CODBAR+Space(15),15)       //  S Codigo Produto EAN   
   _cQtdUnid := StrZero(SD2->D2_QUANT*SB1->B1_QE*100,20,0)  //  S Quantidade Produto Vendido UN
   _cQtdCaix := StrZero(SD2->D2_QUANT*100,20,0)             //  S Quantidade Produto Vendido CXS
   _cQtdTone := StrZero(0,20,0)                         //  N Quantidade Produto Vendido TON
   _cValMerc := StrZero(SD2->D2_TOTAL*1000000,24,0)          //  S Valor Produtos já com o desconto
   _cDataIni := Dtos(ddatabase)                         //  S Data Inicial Informações
   _cDataFin := Dtos(ddatabase)                         //  S Data Final Informações
   _cValIpi  := StrZero(SD2->D2_VALIPI*100,20,0)        //  S Valor Ipi sobre venda produto
   _cValCof  := StrZero(SD2->D2_VALIMP5*100,20,0)       //  S Valor Cofins sobre venda produto
   _cValPis  := StrZero(SD2->D2_VALIMP6*100,20,0)       //  S Valor Pis sobre venda produto
   _cValIcm  := StrZero(SD2->D2_VALICM*100,20,0)        //  S Valor Icms sobre venda produto
   _cValSubs := StrZero(SD2->D2_ICMSRET*100,20,0)       //  S Valor Icms substituição (nao tem)
   _cValDesc := StrZero(SD2->D2_DESCON*100,20,0)        //  S Valor desconto sobre vendas
   _cVolLitr := StrZero(SD2->D2_QTSEGUM*1000,20,0)      //  S Volume vendido em Litros
   _cValInde := StrZero(SD2->D2_DESIND*100,20,0)        //  N Valor indenização paga cliente
   _cValBoni := StrZero(0,20,0)                         //  N Valor mercadoria produto bonificado
   _cVolBoni := StrZero(0,20,0)                         //  N Volume bonificado em litros
   _cQtdCaix := StrZero(0,20,0)                         //  N Qtde bonificado em litros
   // Se for Bonificacao 
   if sd2 -> d2_tes $ "504/508/529"
      _cValBoni := StrZero(sd2->d2_total*100,20,0)      //  N Valor mercadoria produto bonificado
    //_cVolBoni := StrZero(sd2->d2_qtsegum*100,20,0)    //  N Volume bonificado em litros (antes)
      _cVolBoni := StrZero(sd2->d2_qtsegum*1000,20,0)   //  N Volume bonificado em litros CORRIGIDO
      _cQtdCaix := StrZero(sd2->d2_quant*100,20,0)      //  N Qtde bonificado em litros
   endif
   _cQtdInde := StrZero(0,20,0)                         //  N Qtde produto indenizada em caixas
   _cVolInde := StrZero(0,20,0)                         //  N Volume produto indenizado em Litros
   // Se for Indenizacao
   if sd2 -> d2_desind > 0
      _cQtdInde := StrZero(sd2->d2_quant*100,20,0)      //  N Qtde produto indenizada em caixas
      _cVolInde := StrZero(sd2->d2_qtsegum*1000,20,0)   //  N Volume produto indenizado em Litros
   endif 
   _cMotInde := Space(03)                               //  N Código origem indenização
   _cDesInde := Space(30)                               //  N Descricao origem indenização
   // Se houver indenizacao
   if sd2 -> d2_desind > 0
      // indenizacoes pagas 
      _wCodSZD := ""
      dbselectarea("SZD")
      dbsetorder(3)
      if dbseek(xFilial("SZD")+sd2->d2_serie+sd2->d2_doc)
         _wCodSZD := szd -> zd_codigo
         _wCodMOT := "" 
         // cabecalho da indenizacao       
         dbselectarea("SZB")
         dbsetorder(1)
         if dbseek(xFilial("SZB") + _wCodSZD)
            _wCodMOT := szb -> zb_motind
         endif
         dbselectarea("SZ4")
         dbsetorder(1)
         if dbSeek(xFilial("SZ4")+_wCodMOT)
            _cMotInde := left(_wCodMOT+SPACE(03),3)  
            _cDesInde := LEFT(sz4 -> z4_descri + Space(30) , 30)  
         endif
      endif   
   endif
   
   If _cMotInde >= "005" .And. _cMotInde <= "999"       // Conforme Solicitado pelo Giovani
      _cMotInde := "004"
      _cDesInde := LEFT("OUTROS" + Space(30) , 30)
   Endif

   dbselectarea("SD2")
   _cIndiRet := "N"                                     //  S Linha que se refere às devolucao periodo
   _cMotiRet := "N/A"                                   //  S Codigo motivo devolucao ao distribuidor
   _cDescRet := Left("N/A"+Space(30),30)                //  S Descricao motivo devolucao ao distribuidor
   
   _TotLit := _TotLit + SD2->D2_QTSEGUM

   DbSelectArea("SD2")
   DbSkip()

Enddo

MsgAlert("Total de Venda Litragem " + Str(_TotLit,10))


DbSelectArea("SD1")  // Retorno de Mercadorias  
dbsetorder(6)
ProcRegua(LastRec())
DbSeek(xFilial("SD1")+Dtos(ddatabase) )
Do While !Eof() .And. SD1->D1_FILIAL == xFilial("SD1") .And. Dtos(SD1->D1_DTDIGIT) <= Dtos(ddatabase)     
   IncProc("Devolucoes do produto - " + SD1->D1_COD) 

   If SD1->D1_TIPO <> "D"   
      DbSelectArea("SD1")
      DbSkip()
      Loop
   Endif   

   If SD1->D1_LOCAL <> "01"
      DbSelectArea("SD1")
      DbSkip()
      Loop
   Endif   

   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(xFilial("SB1")+SD1->D1_COD)
   If SB1->B1_ENVDMIS == "N"
      DbSelectArea("SD1")
      DbSkip()
      Loop
   Endif

   If SD1->D1_CF <> "1411"        
      DbSelectArea("SD1")
      DbSkip()
      Loop
   Endif


   DbSelectarea("SD1")
   _cTipoReg := "04"                                    //  S Tipo do Registro
   _cCodPais := "BR"+Space(13)                          //  S Código do país
   _cCompOpe := "ICBR"+Space(11)                        //  S Companhia operativa
   _cCodDist := "0010008550     "                       //  S Codigo do distribuidor
   _cLojDist := "000000000000000"                       //  N Loja do distribuidor
   _cCodClie := Left(SD1->D1_FORNECE+Space(15),15)      //  S Codigo clie. no sist. distribr.   
   _cPromoc  := "N"                                     //  N Promoção Yes-No

   DbSelectArea("SA1")
   DbSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
   If Found()
      _cCodZona := Left(SA1->A1_VEND+Space(15),15)      //  S Codigo da zona de venda
   Else
      _cCodZona := Space(15)                            //  S Codigo da zona de venda
   Endif
   
   DbSelectarea("SD1")
   _cProdSku := strzero(val(SD1->D1_COD),15)            //  S Codigo Produto SKU
   _cProdEan := left(SB1->B1_CODBAR+Space(15),15)       //  S Codigo Produto EAN
   _cQtdUnid := "-"+StrZero(SD1->D1_QUANT*SB1->B1_QE*100,19,0)  //  S Quantidade Produto Vendido UN
   _cQtdCaix := "-"+StrZero(SD1->D1_QUANT*100,19,0)     //  S Quantidade Produto Vendido CXS
   _cQtdTone := "-"+StrZero(0,19,0)                     //  N Quantidade Produto Vendido TON
   _cValMerc := "-"+StrZero(0,23,0)                     //  N Valor Produtos já com o desconto
   _cDataIni := Dtos(ddatabase)                         //  S Data Inicial Informações
   _cDataFin := Dtos(ddatabase)                         //  S Data Final Informações
   _cValIpi  := "-"+StrZero(SD1->D1_VALIPI*100,19,0)    //  S Valor Ipi sobre venda produto
   _cValCof  := "-"+StrZero(SD1->D1_VALIMP5*100,19,0)   //  S Valor Cofins sobre venda produto
   _cValPis  := "-"+StrZero(SD1->D1_VALIMP6*100,19,0)   //  S Valor Pis sobre venda produto
   _cValIcm  := "-"+StrZero(SD1->D1_VALICM*100,19,0)    //  S Valor Icms sobre venda produto
   _cValSubs := "-"+StrZero(SD1->D1_ICMSRET*100,19,0)   //  S Valor Icms substituição (nao tem)
   _cValDesc := "-"+StrZero(SD1->D1_VALDESC*100,19,0)   //  S Valor desconto sobre vendas
   _cVolLitr := "-"+StrZero(SD1->D1_QTSEGUM*1000,19,0)  //  S Volume vendido em Litros
   _cValInde := "-"+StrZero(0,19,0)                     //  N Valor indenização paga cliente
   _cValBoni := "-"+StrZero(0,19,0)                     //  N Valor mercadoria bonificado
   _cVolBoni := "-"+StrZero(0,19,0)                     //  N Volume em litros bonificado 
   _cQtdCaix := "-"+StrZero(0,19,0)                     //  N Qtde em caixas bonificado 
   _cQtdInde := "-"+StrZero(0,19,0)                     //  N Qtde indenizada em caixas
   _cVolInde := "-"+StrZero(0,19,0)                     //  N Volume indenizado em Litros
   _cMotInde := "N/A"                                   //  N Código origem indenização
   _cDesInde := Left("N/A"+Space(30),30)                //  N Descricao origem indenização
   _cIndiRet := "Y"                                     //  S Linha que se refere às devolucao periodo
   _cMotiRet := SD1->D1_MOTIND                          //  N Motivo retorno   
   _cDescRet := Left(SD1->D1_DESCIND,30)                //  N Descricao retorno

   cLin :=        _cTipoReg + _cCodPais + _cCompOpe + _cCodDist + _cLojDist + _cCodClie
   cLin := cLin + _cPromoc  + _cCodZona + _cProdSku + _cProdEan + _cQtdUnid + _cQtdCaix
   cLin := cLin + _cQtdTone + _cValMerc + _cDataIni + _cDataFin + _cValIpi  + _cValCof 
   cLin := cLin + _cValPis  + _cValIcm  + _cValSubs + _cValDesc + _cVolLitr + _cValInde
   cLin := cLin + _cValBoni + _cVolBoni + _cQtdCaix + _cQtdInde + _cVolInde + _cMotInde
   cLin := cLin + _cDesInde + _cIndiRet + _cMotiRet + _cDescRet + xFim

   If fWrite(nHdl3,cLin,Len(cLin)) != Len(cLin)
      If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
         Exit
      Endif
   Endif

   DbSelectArea("SD1")
   DbSkip()
Enddo

Return