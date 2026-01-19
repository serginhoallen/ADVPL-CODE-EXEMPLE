 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"
 #include "TOPCONN.CH"
 #Include "AP5Mail.ch"
 #INCLUDE "TBICONN.CH"
 #define ENTER Chr(13)+Chr(10)


User Function MT103LDV()
Local ExpA1:= PARAMIXB[1]
Local ExpA2:= PARAMIXB[2]
//Local aArea := GetArea()
//Local nopcao := 1
//For nopcao := 1 to Len(ExpA1)
//    Alert('Parametro ' + strzero(nopcao,2) + ' Campo-> ' + ExpA1[nopcao,1] + ' Conteudo :' + ExpA1[nopcao,2])
//Next
//msgAlert("PE MT103LDV  - C6_PRIORI = " + M->C6_PRIORI + ".")
//msgAlert("PE MT103LDV  - C5_PRIORI = " + M->C5_PRIORI + ".")
//restarea(aArea)
Return(ExpA1)


User Function MT103FDV()
Local ExpA1:= PARAMIXB[1]
//Local aArea := GetArea()
//msgAlert("PE MT103FDV  - C6_PRIORI = " + M->C6_PRIORI + ".")
//msgAlert("PE MT103FDV  - C5_PRIORI = " + M->C5_PRIORI + ".")
//restarea(aArea)
Return(.T.)

User Function MT440GR()
// apos o botao de confirmação da liberação manual, anrtes da gravacao.
Return(.T.)

User Function MA440LEG()
Local nopcao := 1
Local aLegenda := ParamIXB
//Local aLegenda := {{'ENABLE','Pedido em aberto'},;
//              {'DISABLE','Pedido encerrado'},;
//              {'BR_AZUL','Pedido Lib.Parcial'},;
//              {'BR_AMARELO','Pedido Liberado'}}
//For nopcao := 1 to Len(aLegenda)
//    Alert('Parametro ' + strzero(nopcao,2) + ' ' + aLegenda[nopcao,1] + ' -> Cor :' + aLegenda[nopcao,2] )
//Next
AADD(ALegenda,{'BR_AZUL_CLARO','Pedido Liberado/NAO FATURADO '})
AADD(ALegenda,{'BR_VIOLETA','Pedido Faturado Parcial'})
AADD(ALegenda,{'BR_PRETO','Bloqueado Financeiro'})

Return(aLegenda)



User Function MA410LEG()
Local nopcao := 1
Local aLegenda := ParamIXB
Local nCor2    := RGB(152,251,152)

//Local aLegenda := {{'ENABLE','Pedido em aberto'},;
//              {'DISABLE','Pedido encerrado'},;
//              {'BR_AZUL','Pedido Lib.Parcial'},;
//              {'BR_AMARELO','Pedido Liberado'}}
AADD(aLegenda,{'BR_AZUL_CLARO','Pedido Lib.Parc. ALOCADO !!!'})
AADD(aLegenda,{'BR_VIOLETA','Pedido Faturado Parcial'})
AADD(ALegenda,{'BR_PRETO','Bloqueado no Financeiro!'})
AADD(ALegenda,{'BR_MARROM','Gerado pelo Contratos'})
//For nopcao := 1 to Len(aLegenda)
//    Alert('MA410LEG Parametro=' + strzero(nopcao,2) + ' ' + aLegenda[nopcao,1] + ' -> Cor :' + aLegenda[nopcao,2] )
//Next
Return(aLegenda)


//User Function M440ACOL()
// PE acionado na liberacao manual antes da montagem da grade, monta com a qtd a liberar preenchida.
//Local nPosQtdLib := GDFieldPos("C6_QTDLIB")
//aCols[1][nPosQtdLib]:= 8   //(cArqQry)->C6_QTDLIB
//Alert(" Passou pelo Ponto de Entrada - M440ACOL() ")
//Return

user Function M410AGRV
//    alert ('M410AGRV, SC6 Prod:' + SC6->C6_PRODUTO )
return

User Function MT410ALT
 // alert ('PE MT410ALT - C5  Pedido:' + SC5->C5_NUM + 'C5_OK = ' + SC5->C5_OK)
 RECLOCK("SC5",.F.)
 C5_OK := "  "
 if C5_LIBEROK == "P"
    C5_LIBEROK := " "
 endif
 MSUNLOCK()

return

User Function M410ALOK
// É Executado no botao de alteração de Pedido
// alert ('entrou no PE M410ALOK , SC5 PEDIDO ' + SC5->C5_NUM)
// RECLOCK("SC5",.F.)
// C5_OK := "  "
// MSUNLOCK()

 return(.T.)

User Function M440SC9I

 //   RecLock("SC9",.F.)
 //      SC9->C9_BLEST := "2"
 //   MsUnlock("SC9")

// alert ('entrou no PE M440SC9I , Prod:' + SC9->C9_PRODUTO + ' Pedido:' + SC9->C9_PEDIDO + 'C9_BLEST = ' + SC9->C9_BLEST )

return

User Function MA410MNU()
// MENU NO BROWSER DO PEDIDO MATA410
// aadd(aRotina,{'Legenda Linha','U_LEGPV' , 0 , 3,0,NIL})
SetKey(VK_F10, {|| U_ENDEPRD('SB1->B1_COD')})
SetKey(VK_F7, {|| U_MATR777N()}) //Samuel Schneider - 16/09/19
aadd(aRotina,{'Importa Xcl-SLB','U_UPLD_PV' , 0 , 3,0,NIL})

/*
ONDE:Parametros do array aRotina:
1. Nome a aparecer no cabecalho
2. Nome da Rotina associada
3. Reservado
4. Tipo de Transação a ser efetuada:
   1 - Pesquisa e Posiciona em um Banco de Dados
   2 - Simplesmente Mostra os Campos
   3 - Inclui registros no Bancos de Dados
   4 - Altera o registro corrente
   5 - Remove o registro corrente do Banco de Dados
5. Nivel de acesso
6. Habilita Menu Funcional
*/
return

user function M410INIC()
// alert ('PE M410INIC ')
return

User Function A410GRDW()
// alert ('PE A410GRDW - ')
return

User Function MA410VLD
//MA410VLD - Tratamento de não confirmação de inclusão ou alteração ( < nOpcao> ) --> lRet
//lRet(logico) .T. encerra a operação (inclusão / alteração)
//             .F. não permite encerrar a operação.
//MsgInfo('MA410VLD - Teste gravação / Alteração ' , "MA410VLD")

lRetorno:=.T.
Return(lRetorno)


User Function A410BLCO()
Local nPQtdVen := aScan(PARAMIXB[1],{|x| AllTrim(x[2])=='C6_QTDV EN' })
Local nPPrcVen := aScan(PARAMIXB[1],{|x| AllTrim(x[2])=='C6_PRCVEN' })
Local nPPrUnit := aScan(PARAMIXB[1],{|x| AllTrim(x[2])=='C6_PRUNIT' })
Local nPValor  := aScan(PARAMIXB[1],{|x| AllTrim(x[2])=='C6_VALOR' })
//alert ('PE A410BLCO - ')
u_zArrToTxt(PARAMIXB[2], .T., "E:\PARAMIXB2_A410BLCO.txt")

//PARAMIXB[2][nPPrcVen] := 10
//PARAMIXB[2][nPPrUnit] := 10
//PARAMIXB[2][nPValor ] := A410Arred(PARAMIXB[2][nPQtdVen]*PARAMIXB[2][nPPrcVen],'C6_VALOR')
Return PARAMIXB[2]


User Function A440VCOL()
////
// ExpA1   Array of Record   Contém o aHeader do Pedido de Vendas
// ExpA2   Array of Record   Contém o aCols do Pedido de Vendas
////
Local ExpA1 := PARAMIXB[1]
Local ExpA2 := PARAMIXB[2]  //Validações do usuário.Return ExpA2
//alert ('PE A440VCOL  - ')
return(ExpA2)


USer Function A410GRDW
// alert ('PE A410GRDW - ')
return

User Function M410PCDV()
Local _InfProd := ""
Local crLF := chr(13)+ chr(10)
Local _Retorno
local oNewDialog
Local QTD_DEV := 0
Local _cLote := ""
Local _cArmazem := ""
Local nopcao := 0
// alert ('PE M410PCDV - ')
//  PONTO EXECUTADO NO RETORNO DO PEDIDO - VERIFICA ITEM A ITEM PARA O PEDIDO.
M->C6_PRIORI := M->C5_PRIORI
// u_zArrToTxt(aCols, .T., "E:\aCols_M410PCDV.txt")
// u_zArrToTxt(aHeader, .T., "E:\aHeader_M410PCDV.txt")
// 23/03/17 - FAZER ROTINA QUE PARE E PERGUNTE SE ESTE ITEM SERÁ RETORNADO.
// [0002][Type:C] 259.789
// [0003][Type:C] BACT/ALERT SA (AEROBICO) CX C/100 FRASCOS
// [0004][Type:N] 6
 _cLote  := aCols[Len(aCols),20]
 _cArmazem:= aCols[Len(aCols),15]
_InfProd := "Deseja Retornar Codigo :" + aCols[Len(aCols),2] + crLF +;
                                         aCols[Len(aCols),3] + crLF +;
                                         " Qtd : " + str(aCols[Len(aCols),4],6) + crLF +;
                                         " Lote: " + _cLote  + crLF +;
                                         " Arm : " + _cArmazem + crLF
if !MSGYESNO(_InfProd ,"Retorno / Devolução de Compras")
   aCols[Len(aCols),len(aHeader)+1] := .T.  // Se a Linha Não Estiver Deletada Prossegue
   aDel(aCols,len(aCols))
   aSize(aCols,len(aCols)-1)
else
   /// Perguntar a A qtd.
 QTD_DEV := aCols[Len(aCols),4]
 DEFINE MSDIALOG oNewDialog TITLE 'QUANTIDADE A DEVOLVER -> ' + aCols[Len(aCols),2]  FROM 000, 000  TO 260, 600 COLORS 0, 16777215 PIXEL
 @ 010,010 SAY aCols[Len(aCols),3] OF oNewDialog PIXEL SIZE 100,009
 @ 020,010 SAY 'Qtd Nota      : ' + str(aCols[Len(aCols),4],6) + " / Lote: " + _cLote + " / Arm:" + _cArmazem OF oNewDialog PIXEL SIZE 060,009
 @ 030,010 SAY 'Qtd Devolução : ' OF oNewDialog PIXEL SIZE 060,009
 @ 030,070 MSGET QTD_DEV PICTURE PesqPict('SC6','C6_QTDVEN') OF oNewDialog PIXEL SIZE 040,009
 @ 040,010 BUTTON '&Cancela' SIZE 55 ,15 ACTION  oNewDialog:End() Of oNewDialog PIXEL
 @ 040,070 BUTTON '&Grava' SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL
 ACTIVATE MSDIALOG oNewDialog CENTERED
 if nopcao =1
   aCols[Len(aCols),4] := QTD_DEV
   aCols[Len(aCols),6] := (QTD_DEV * aCols[Len(aCols),5])
 endif
endif
// FINAL DA ROTINA 23/03/17
return(nil)





User Function M410STTS()
Local x := 0
For x := 1 to Len(ProcName())
//    alert ('PE M410STTS - PROCNAME( ' + str(x) + ') = ' + ProcName(x))
Next
Return

User Function MTA410I
//alert ('PE MTA410I - ')
return

User Function MT410EAI()
Local aCab := aClone(PARAMIXB[1])
Local aItens := aClone(PARAMIXB[2])
Local aRet := {} //Customizações do usuário
//alert ('PE MT410EAI  - ')
aRet := {aCab,aItens}
Return aRet




////////////////////
//                                                    LIBERACAO CREDITO
////////////////////
/* Campo: C9_BLCRED :'  ' Liberado
                      01 – Bloqueado p/ crédito
                      02 MV_BLQCRED = t
                      04 - Limite de Crédito Vencido
                      05 - Bloqueio Crédito por Estorno
                      06 – por risco
                      09 -  Rejeitado
                      10 - Já Faturado.

// Campo: C9_BLEST: '  ' Liberado
                     02 - Bloqueio de Estoque
                     03 - Bloqueio Manual
                     10 - Já Faturado.
*/



User Function MTA450I()
// **** PONTO DE ENTRADA DA LIBERACAO DE CREDITO
// **** CHAMADO APOS O BOTAO E APOS A GRAVACAO NO C9(itens deliberados do pedido)
//   Local _PrgChm := FunName()
//   Alert ('PE MTA450I - C5  Pedido:' + SC5->C5_NUM + 'C5_OK = ' + SC5->C5_OK + ' Chamado por ' + _PrgChm )
//   Alert ('PE MTA450I - C5_OK = ' + SC5->C5_OK + ' C9_BLEST= ' +SC9->C9_BLEST + ' e C9_BLCRED= ' + SC9->C9_BLCRED + ' e C9_PEDIDO= ' + SC9->C9_PEDIDO)
//Local _PrgChm := FunName()
//Local x:= 0
Local _UsrFin:=U_UsuDtHr()
Local _ListPrcnm := ""
//  For x := 1 to Len(ProcName())
//        _ListPrcnm+="procname "+ str(x,2) + ProcName(x) + chr(13)+chr(10)
//  Next x
//MsgInfo("PONTO ENTRADA MTA450I - CHAMADO POR " + _PrgChm + chr(13)+chr(10) + "Rotinas : " + chr(13)+chr(10)+ _ListPrcnm ,"MTA450I")
   if (!Empty(SC9->C9_BLCRED))
     RECLOCK("SC5",.F.)
     C5_OK := "F "
     MSUNLOCK()
   elseif SC9->C9_BLCRED ='  '
     RECLOCK("SC5",.F.)
     C5_OK := "  "
     MSUNLOCK()
     RECLOCK("SC9",.F.)
     C9_USRFIN:= _UsrFin
     MSUNLOCK()
     RECLOCK("SC6",.F.)
     C6_USRFIN:=_UsrFin
     MSUNLOCK()
   endif

   // #24389. Acerta data de entrega do cabeçalho do pedido, quando a data for menor que a databse. Mauro - Solutio. 12/09/2019.
   If SC5->C5_FECENT < date()
   	RECLOCK("SC5",.F.)
   	  C5_FECENT := date()+1
    MSUNLOCK()

       //ATUALIZA SC6 - Samuel Schneider - 16/09/19 -Alterado variavel DDATABASE para Date() pois financeiro acessa com data
       //retroativa e funcao tem que validar o dia.
      dbSelectArea('SC6')
      dbSetOrder(1)
      if dbSeek(xFilial('SC6')+SC5->C5_NUM)
      do while SC6->(!Eof()) .and. SC5->C5_FILIAL+SC5->C5_NUM = SC6->C6_FILIAL+SC6->C6_NUM
          if SC6->C6_ENTREG  < date()
              SC6->(RecLock('SC6',.F.))
                   SC6->C6_ENTREG  := date()+1
              SC6->(MsUnlock())
          endIf
      SC6->(dbSkip())
      endDo
      endIf
    //

   EndIf

Return

User Function MTA450T()
 Local _PrgChm := FunName()
 //  Alert ('PE MTA450T - C5  Pedido:' + SC5->C5_NUM + 'C5_OK = ' + SC5->C5_OK + ' Chamado por ' + _PrgChm )
//   Alert ('PE MTA450T - C5_OK = ' + SC5->C5_OK + ' C9_BLEST= ' +SC9->C9_BLEST + ' e C9_BLCRED= ' + SC9->C9_BLCRED  )
   if (!Empty(SC9->C9_BLCRED))
     RECLOCK("SC5",.F.)
     C5_OK := "F "
     MSUNLOCK()
   endif
Return


User Function MTA455E()
//Alert("Executando ponto de entrada MTA455E que veio do " + FunName() +chr(13)+chr(10) + " Ped:" + SC9->C9_PEDIDO)

nOpca:= 1                 //  1= Libera    2=Mantêm o bloqueio

Return(nOpca)



User Function MTA455NL()
Local aArea := GetArea()
Local _nPed := SC9->C9_PEDIDO
Local nTotPed := 0
/////////////////////////////////////////
// MsgInfo("MTA455NL - APOS BT OK NOVA LIB Chamada por :" + FunName() + chr(13) + chr(10) + " USADO APOS ATUALIZAOÇÂO DAS TABELAS " + chr(13) + chr(10) + " Pedido:" + SC9->C9_PEDIDO + " C9_BLEST = " + SC9->C9_BLEST , "MTA455NL")
////////////////////////////
DbGoTop()
dbSetOrder(1)
dbSeek(xFilial("SC9")+_nPed)
While (SC9->(!Eof())) .and.  (SC9->C9_PEDIDO = _nPed)
      if (SC9->C9_NFISCAL = '         ')
          nTotPed ++
      endif
      SC9->(dBskip())
EndDo
if nTotPed =0
   DbSelectArea("SC5")
   DbSetOrder(1)
   If DbSeek(xFilial("SC5")  + _nPed)
     RECLOCK("SC5",.F.)
     C5_OK := "  "
     MSUNLOCK()
   endif
endif
DbGoTop()
dbSetOrder(1)
dbSeek(xFilial("SC9")+_nPed)
RestArea( aArea )
Return



User Function MTA455VL()
Local aArea 	:= GetArea()
Local cAlias 	:= ParamIxb[1]
Local lRet		:= .T.
//u_zArrToTxt(PARAMIXB, .T., "G:\MTA455VL_PARAMIXB.txt")
dbSelectArea(cAlias)  // Alias TRB do MarkBrowse
//MsgInfo("MTA455VL - LIB Lote/VAlid Chamada por :" + FunName() + chr(13) + chr(10) + " USADO APOS ATUALIZAOÇÂO DAS TABELAS " + chr(13) + chr(10) + " Pedido:" + SC9->C9_PEDIDO + " C9_BLEST = " + SC9->C9_BLEST , "MTA455VL")
//If CONDICAO
//	lRet := .T.
//Else
//	lRet:=.F.
//EndIf
RestArea(aArea)
Return(lRet)



User Function MTA455I()
//MsgInfo("**** MTA455I ***** - VALIDA LIB.ESTOQUE Chamada por :" + FunName() + chr(13) + chr(10) + " USADO APOS ATUALIZAOÇÂO DAS TABELAS " , "MTA455I")
Return

User Function MTA455P()
Local _lLibera := .T.
//MsgInfo("MTA455P - APOS OK NOVA LIBERACAO Chamada por :" + FunName() + chr(13) + chr(10) + " POS OK  " + chr(13) + chr(10) + " Ambiente = "  + GetEnvServer() , "MTA455P")
// u_zArrToTxt(aCols[n], .T., "G:\MTA455P_aCols.txt")
DTVL_VENC()
Return(_lLibera)


Static Function DTVL_VENC()
Local _oObj  := GetObjBrow()
Local nLinha := _oObj:nAt
// local aData := {}
//aData := ClassMethArr(_oObj,.T.)
//u_zArrToTxt(aData, .T., "G:\MTA455P__oOBJ.txt")
_oObj:SetClrAlterRow( RGB( 228, 228, 228 ) )

// Cor de Fundo da Linha
bColor:={|| GETDCLR(_oObj:nAt)}
_oObj:SetBlkBackColor(bColor)

// Cor do Fonte
//  bColor:={|| GETDCLRF(_oObj:nAt)}
//  _oObj:SetBlkColor(bColor)

// _oObj:Refresh()
return

Static Function GETDCLR(nLinha)
Local _C_VERME 	:= RGB(172,11,11)
Local _C_LARAN 	:= RGB(255,192,0)
Local _C_AMARA 	:= RGB(255,255,0)
Local _C_VERDE 	:= RGB(15,146,15)
Local nRet 		:= RGB(255,255,255)
if dtoc(SC9->C9_DTVALID) <> '  /  /    ' .and.  (SC9->C9_NFISCAL = '         ')
  if SC9->C9_DTVALID <= (date()+30)
     nRet := _C_VERME
  elseif SC9->C9_DTVALID > (date()+30) .and. SC9->C9_DTVALID <= (date()+45)
     nRet := _C_LARAN
  elseif  SC9->C9_DTVALID > (date()+45) .and. SC9->C9_DTVALID <= (date()+60)
     nRet := _C_AMARA
  elseif  SC9->C9_DTVALID > (date()+60) .and. SC9->C9_DTVALID <= (date()+180)
     nRet := _C_VERDE
  endif
endif
return nRet

// Static Function GETDCLRF(nLinha)
// Local _C_VERME 	:= RGB(172,11,11)
// Local _C_LARAN 	:= RGB(255,192,0)
// Local _C_AMARA 	:= RGB(255,255,0)
// Local _C_VERDE 	:= RGB(15,146,15)
// Local nRet 		:= RGB(255,255,255)
// if dtoc(SC9->C9_DTVALID) <> '  /  /    ' .and.  (SC9->C9_NFISCAL = '         ')
//   if SC9->C9_DTVALID <= (date()+30)
//      nRet := _C_VERME
//   elseif SC9->C9_DTVALID > (date()+30) .and. SC9->C9_DTVALID <= (date()+45)
//      nRet := _C_LARAN
//   elseif  SC9->C9_DTVALID > (date()+45) .and. SC9->C9_DTVALID <= (date()+60)
//      nRet := _C_AMARA
//   elseif  SC9->C9_DTVALID > (date()+60) .and. SC9->C9_DTVALID <= (date()+180)
//      nRet := _C_VERDE
//   endif
// endif
// return nRet



USER FUNCTION SC9_NRED()
Local cAreaAnt:=alias(),;
aAreaSA1:=SA1->(Getarea()),;
aAreaSA2:=SA2->(Getarea())
Local nNome
nNome:=POSICIONE("SA1",1,XFILIAL("SA1")+SC9->C9_CLIENTE,"A1_NREDUZ")
if len(alltrim(nNome))<=0
   	nNome:=POSICIONE("SA2",1,XFILIAL("SA2")+SC9->C9_CLIENTE,"A2_NREDUZ")
Endif
// Restaura o ambiente
Restarea(aAreaSA1)
Restarea(aAreaSA2)
dbSelectArea(cAreaAnt)
return (nNome)




User Function A650VLALT
return(.T.)

// cor nos browsers da SC9
user function MA455COR()
Local x_aCores := PARAMIXB
aCores :=  PARAMIXB
// u_zArrToTxt(x_aCores, .T., "G:\MA455COR_x_aCores.txt")
//{'C9_BLEST=='  '.And.C9_BLCRED=='  '.And.(C9_BLWMS>='05'.OR.C9_BLWMS='  ').And.Iif(SC9->((FieldPos('C9_BLTMS') > 0)), Empty(C9_BLTMS), .T.)','ENABLE'}
//{'(C9_BLCRED=='10'.And.C9_BLEST=='10').Or.(C9_BLCRED=='ZZ'.And.C9_BLEST=='ZZ')','DISABLE'}
//{'!C9_BLCRED=='  '.And.C9_BLCRED<>'10'.And.C9_BLCRED<>'ZZ'','BR_AZUL'}
//{'!C9_BLEST=='  '.And.C9_BLEST<>'10'.And.C9_BLEST<>'ZZ'','BR_PRETO'}
//{'C9_BLWMS<='05'.And.!C9_BLWMS=='  '','BR_AMARELO'}
//{'Iif(SC9->((FieldPos('C9_BLTMS') > 0)), !Empty(C9_BLTMS), .F.)','BR_LARANJA'}
Return(aCores)


//User Function A455SLT1
//// Parâmetro 1 Array com a estrutura da tabela que manterá as informações.
//// Exemplo:
//aadd(aStruTrb,{"TRB_OK","C",2,0})
//aadd(aStruTrb,{"TRB_LOTECT","C",TamSx3("C6_LOTECTL")[1],TamSx3("C6_LOTECTL")[2]})
//aadd(aStruTrb,{"TRB_NUMLOT","C",TamSx3("C6_NUMLOTE")[1],TamSx3("C6_NUMLOTE")[2]})
//aadd(aStruTrb,{"TRB_LOCALI","C",TamSx3("C6_LOCALIZ")[1],TamSx3("C6_LOCALIZ")[2]})
//aadd(aStruTrb,{"TRB_POTENC","N",TamSx3("C6_POTENCI")[1],TamSx3("C6_POTENCI")[2]})
//aadd(aStruTrb,{"TRB_NUMSER","C",TamSx3("C6_NUMSERI")[1],TamSx3("C6_NUMSERI")[2]})
//aadd(aStruTrb,{"TRB_QTDLIB","N",TamSx3("C6_QTDLIB")[1] ,TamSx3("C6_QTDLIB")[2]})
//aadd(aStruTrb,{"TRB_DTVALI","D",TamSx3("C6_DTVALID")[1],TamSx3("C6_DTVALID")[2]})
//// Parâmetro 2Array com a descrição dos campos do browse, conforme exemplo abaixo:
//aadd(aBrowse,{"TRB_OK",,""})
//aadd(aBrowse,{"TRB_LOTECT",,RetTitle("C6_LOTECTL")})
//aadd(aBrowse,{"TRB_NUMLOT",,RetTitle("C6_NUMLOTE")})
//aadd(aBrowse,{"TRB_LOCALI",,RetTitle("C6_LOCALIZ")})
//aadd(aBrowse,{"TRB_POTENC",,RetTitle("C6_POTENCI")})
//aadd(aBrowse,{"TRB_NUMSER",,RetTitle("C6_NUMSERI")})
//aadd(aBrowse,{"TRB_QTDLIB",,RetTitle("C6_QTDLIB")})
//aadd(aBrowse,{"TRB_DTVALI",,RetTitle("C6_DTVALID")})


//User Function MTA455ML()
//// RETORNA A QUANTIDADE
//Local aArea  := GetArea()
//Local cMarca := ''
//Local nQtdSel  := 0
//cMarca := ThisMark()
//dbSelectArea(ParamIxb[1])  // Alias TRB do MarkBrowse
//dbGoTop()
//While !Eof()
//	RecLock(ParamIxb[1],.f.)
//	(ParamIxb[1])->TRB_OK := cMarca  // Seleciona Item no MakBrowse
//	MsUnLock()
//	nQtdSel += (ParamIxb[1])->TRB_QTDLIB // Soma variavel que comtem o total da quantidade selecionada
//	dbSkip()
//EndDo
//RestArea(aArea)
//Return(nQtdSel)


//##################################################################################################################################
/*Essa são as cores do include Colors.ch:
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//
//                        Low Intensity colors
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//
#define CLR_BLACK             0               // RGB(   0,   0,   0 )
#define CLR_BLUE        8388608               // RGB(   0,   0, 128 )
#define CLR_GREEN        32768               // RGB(   0, 128,   0 )
#define CLR_CYAN        8421376               // RGB(   0, 128, 128 )
#define CLR_RED             128               // RGB( 128,   0,   0 )
#define CLR_MAGENTA     8388736               // RGB( 128,   0, 128 )
#define CLR_BROWN        32896               // RGB( 128, 128,   0 )
#define CLR_HGRAY      12632256               // RGB( 192, 192, 192 )
#define CLR_LIGHTGRAY CLR_HGRAY
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//
//                      High Intensity Colors
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//
#define CLR_GRAY        8421504               // RGB( 128, 128, 128 )
#define CLR_HBLUE      16711680               // RGB(   0,   0, 255 )
#define CLR_HGREEN        65280               // RGB(   0, 255,   0 )
#define CLR_HCYAN      16776960               // RGB(   0, 255, 255 )
#define CLR_HRED            255               // RGB( 255,   0,   0 )
#define CLR_HMAGENTA   16711935               // RGB( 255,   0, 255 )
#define CLR_YELLOW        65535               // RGB( 255, 255,   0 )
#define CLR_WHITE      16777215               // RGB( 255, 255, 255 )
*/
