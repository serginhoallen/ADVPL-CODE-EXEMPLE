//{HT} ================================================================================
//{HT} 000006 = USER FUNCTION HTFUNVL()
//{HT} 000035 = USER FUNCTION HTFUNNF(pOper)
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
USER FUNCTION HTFUNVL()
   //=====================================================//
   //NOMEAR: SF1.PRW
   //NOMEFU: HTFUNVL()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   // CAMPO VIRTUAL F1_VLRCONH
   Local aAreaIni     := GetArea()
   Local aAreaSF1     := SF1->(GetArea())
   Local cNOTA        := " "
   Local cSERIE       := " "
   Local nRetorno     := 0
   dbselectarea("SF8")
   dbsetorder(2)  // filial+nforig+serorig+fornece
   dbseek(sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)
   DbSelectArea("SF1")
   DbSetOrder(1)
   If DbSeek( xFilial("SF1") + sf8->f8_nfdifre+sf8->f8_sedifre+sf8->f8_transp)
      nRetorno := SF1->F1_VALBRUT
   EndIf
   RestArea(aAreaSF1)
   RestArea(aAreaIni)
Return(nRetorno)
USER FUNCTION HTFUNNF(pOper)
   //=====================================================//
   //NOMEAR: SF1.PRW
   //NOMEFU: HTFUNNF()
   //INICIO:
   //APL001: o que a funcao faz
   //CHM001: CAMPO VIRTUAL F1_CONHFRT E F2_NUMCTR {{{ USA INDICE PERSONALIZADO = NICKNAME SD101 (ORDEM 22 EM 18/01/18) }}}
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cRetorno := " "       
   if pOper="E"
      cRetorno:= Posicione("SF8",2, xFilial("SF8")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,"F8_NFDIFRE")
   elseif pOper="S"
      cRetorno:= Posicione("SD1",23,xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE,"D1_DOC")  // D1_FILIAL+D1_NFORIGI+D1_SERINFV+D1_EMINFTR  = NICKNAME SD101
   endif
Return(cRetorno)
