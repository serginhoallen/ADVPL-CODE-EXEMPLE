//{IX} ================================================================================
//{IX} 000022 = User Function FB903FAT(cCodigo, _lAuto)
//{IX} ================================================================================
#Include 'Protheus.ch'

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// PROGRAMA: FB903FAT
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//DESCRIÇÃO: Rotina para validação dos Códigos do Produtos
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//    AUTOR: Nícolas Vartha Chinellato     DATA:  19/06/2015
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  CONTATO: nicolas.chinellato@totvs.com.br
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
//  Programador  | Data   | Motivo da Alteracao
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
// Nicolas V.C.  |21/12/15| Atualizado para casos de Schedule
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------

User Function FB903FAT(cCodigo, _lAuto)
   Local _aArea := GetArea()
   Local _aAreaSB1 := SB1->(GetArea())
   Local cCodProd  := ""
   Local lRet:= .T.
   Local cMsg := ""

   Default _lAuto := .F.

   If FWIsInCallStack( "U_FB501TMK" ) .or. FWIsInCallStack( "U_T5" )  // U_T5 incluido por Machado 27/03/19

      Return .T.

   Endif

   // Se a rotina for automatica pega o codigo informado
   If _lAuto
      If Empty(cCodigo)
         aAdd(_aErro, "Validação Produtos- Produto não informado no arquivo.")
      Else
         cCodProd:= cCodigo
      EndIf
   Else
      If Empty(cCodigo)
         cCodProd:= &(READVAR())
      Else
         cCodProd:= cCodigo
      EndIf
   EndIf

   dbselectArea("SB1")
   SB1->(dbsetorder(1))

   SB1->(msSeek(xFilial("SB1")+ cCodProd ))

   If !_lAuto

      cMsg := AllTrim( SB1->B1_MAVISO )

      If !Empty( cMsg )
         MsgInfo( cMsg, "Atenção!!" )
      Endif

   Endif

   //Se o campo não estiver vazio
   If ! Empty(SB1->B1_MVALIDA)
      //Se o campo não estiver vazio
      If ! Empty(SB1->B1_REGMS)
         //Se a data da validação for menor que a do servidor
         If msDate() > SB1->B1_MVALIDA
            lRet:= .F.
         EndIf
      Else
         lRet:= .F.
      EndIf
   Else
      lRet:= .F.
   EndIf

   If ! lRet
      If _lAuto
         aAdd(_aErro, "Validação Produtos- Produto com problema no Registro!")
      Else
         Alert("Produto com problema no Registro!"+;
         " Vld no Prod: "+dtoc(SB1->B1_MVALIDA)+;
         " Data Atual: "+dtoc(msDate()))
      EndIf
   EndIf

   RestArea(_aAreaSB1)
   RestArea(_aArea)
Return lRet
