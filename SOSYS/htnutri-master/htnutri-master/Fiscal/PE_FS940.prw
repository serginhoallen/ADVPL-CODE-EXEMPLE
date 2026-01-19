//{HT} ================================================================================
//{HT} 000007 = User Function MT940FIL
//{HT} 000032 = User Function SPDF1001()
//{HT} ================================================================================
#include "rwmake.ch"
#include "TbiConn.ch"
User Function MT940FIL
   //=====================================================//
   //NOMEAR: PE_FS940.PRW
   //NOMEFU: MT940FIL
   //INICIO:
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local lRet := .T.
   Local aAreaSF2 := SF2->(GetArea())
   Local cAliasSF3 := "SF3_SINTEGRA"
   u_ponto("MT940FIL")
   If (cAliasSF3)->F3_FILIAL == "01" .and. (cAliasSF3)->F3_ESPECIE == "CTRC "
      SF2->( dbSetOrder(1) )
      If SF2->( MsSeek(F3Filial("SF2",cAliasSF3)+(cAliasSF3)->F3_NFISCAL+(cAliasSF3)->F3_SERIE+(cAliasSF3)->F3_CLIEFOR+(cAliasSF3)->F3_LOJA))
         lRet := .F.
      Endif
   Endif
   RestArea(aAreaSF2)
Return(lRet)
//=========================================================================================
User Function SPDF1001()
   //=====================================================//
   //NOMEAR: PE_FS940.PRW
   //NOMEFU: SPEDF1001
   //INICIO: 23/09/2014
   //APL001: RETORNA Nome do campo de data que deseja enviar no BLOCO F100 do SPED PIS COFINS.
   //CHM001: Geração do bloco F100 do SPED PIS/COFINS (rotina MATXATU.PRX).
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cNomeDt:=""
   u_ponto("SPDF1001")
   cNomeDt :="E2_EMIS1"   //(= DATA DE DIGITAÇÃO DO DOCUMENTO NO SISTEMA)
Return(cNomeDt)
//=========================================================================================
