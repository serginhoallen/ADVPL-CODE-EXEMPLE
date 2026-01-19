#include "Protheus.ch"
#Include "topconn.ch"
#INCLUDE "ap5mail.ch"
#INCLUDE "Fileio.ch"
#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"

#define cENTER CHR(13)+CHR(10)

// -------------------------------------------------------------------------------- //
// Fonte: MS520DEL.PRW                                                              //
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada  	                  //
// -------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                          					      //
// Data......: 18/03/2021                                                           //
// Objetivo..: Ponto de entrada disparado no programa MS521A.PRW (Exclusão Doc. de  //
//             Saída.                                                               //
//             Objetivo desse é antes da exclsuão/cancelamento da nota Fiscal, gra- //
//             var a data de exclusão/Cancelamento do documento. Essa data será  u- //
//             tilizada para gerar os registros F100 do Sped Fiscal.                //
// -------------------------------------------------------------------------------- //

User Function MS520DEL()

   Local lChumba := .F.

   Private pNota	  := SF2->F2_DOC
   Private pSerie   := SF2->F2_SERIE
   Private pCliente := SF2->F2_CLIENTE + "." + SF2->F2_LOJA + " - " + ;
                       Posicione("SA1",1,xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA,"A1_NOME")
   Private pData	  := Date()
   Private pUsuario := cUserName
   Private pMotivo  := ""
   PRIVATE nComboBo1 := 7
   Private aOpcComb := {"Substituição - ","Cancelamento XML TV - ","Cancelamento por desconto - ",;
                        "Cancelamento emissão indevida - ","Cancelamento por tarifa e trafego - ",;
                        "Cancelamento nota fora de competência - ","Outros - "}
   
   Private oGet1
   Private oGet2
   Private oGet3
   Private oGet4
   Private oGet5
   Private oMemo1
   PRIVATE oComboBo1

   Private oDlg


   If !(isBlind())//!Type("cMotivo") == 'C'//.and. FUNNAME() <> 'SUPLOGPRT' // Valida se tem interface com o usuário 
      DEFINE MSDIALOG oDlg TITLE "Exclusão/Cancelamento de Notas Fiscais" FROM C(178),C(181) TO C(481),C(550) PIXEL STYLE DS_MODALFRAME

      oDlg:lEscClose := .F. //desabilita fechar a janela ao pressinar esc.

      @ C(005),C(005) Say "N.Fiscal"                     Size C(026),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(005),C(051) Say "Série"                        Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(005),C(102) Say "Motivo Inicial"               Size C(026),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(028),C(005) Say "Cliente"                      Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(050),C(005) Say "Data Exc/Canc."               Size C(041),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(050),C(051) Say "Usuário"                      Size C(020),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(073),C(005) Say "Motivo Exclusão/Cancelamento" Size C(079),C(008) COLOR CLR_BLACK PIXEL OF oDlg

      @ C(015),C(102) MSCOMBOBOX oComboBo1 Var nComboBo1 ITEMS aOpcComb SIZE C(081), C(010) OF oDlg COLORS 0, 16777215 PIXEL

      @ C(015),C(005) MsGet oGet1  Var pNota         Size C(040),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba
      @ C(015),C(051) MsGet oGet2  Var pSerie        Size C(020),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba
      @ C(037),C(005) MsGet oGet3  Var pCliente      Size C(174),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba
      @ C(060),C(005) MsGet oGet4  Var pData         Size C(038),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba
      @ C(060),C(051) MsGet oGet5  Var pUsuario      Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba
      @ C(083),C(005) GET   oMemo1 Var pMotivo  MEMO Size C(174),C(044) PIXEL OF oDlg

      @ C(132),C(142) Button "Confirmar" Size C(037),C(012) PIXEL OF oDlg ACTION( FechaMTV() )

      ACTIVATE MSDIALOG oDlg CENTERED 
   Else // Processa o cancelamento de forma automática
      // Pesquisa o RECNO do documento
      If Select("T_SF2") > 0
         T_SF2->( dbCloseArea() )
      EndIf

      cSql := ""
      cSql := "SELECT F2_FILIAL ,"
      cSql += "       F2_DOC    ,"
      cSql += "       F2_SERIE  ,"
      cSql += "       F2_CLIENTE,"
      cSql += "       F2_LOJA   ,"
      cSql += "       R_E_C_N_O_ AS REGSF2"
      cSql += " FROM " + RetSqlName("SF2")
      cSql += "WHERE F2_FILIAL  = '" + Alltrim(SF2->F2_FILIAL)  + "'"
      cSql += "  AND F2_DOC     = '" + Alltrim(SF2->F2_DOC)     + "'"
      cSql += "  AND F2_SERIE   = '" + Alltrim(SF2->F2_SERIE)   + "'"
      cSql += "  AND F2_CLIENTE = '" + Alltrim(SF2->F2_CLIENTE) + "'"
      cSql += "  AND F2_LOJA    = '" + Alltrim(SF2->F2_LOJA)    + "'"
      cSql += "  AND D_E_L_E_T_ = ''"

      cSql := ChangeQuery( cSql )
      dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SF2", .T., .T. )

      If !T_SF2->( EOF() )

         // Grava a data em que o documento está sendo excluído/cancelado
         dbselectarea("SF2" )
 	      dbsetorder(1)
         dbGoto(T_SF2->REGSF2)
	      Reclock("SF2", .F.)
         SF2->F2_DTEXCL := Date()
         SF2->F2_USEXCL := pUsuario
         SF2->F2_MTEXCL := aOpcComb[2] + 'Cancelmento de XML'
         MsUnlock()
      Endif
   EndIf

Return(.T.)

// Função que grava dados na tabela SF2 e fecha a tela para dar continuidade no processo de Exclusão/Cancelamento da NF
Static Function FechaMTV()

   Local cSql    := ""

   If Empty(Alltrim(pMotivo))
      MsgAlert("Motivo da Exclusão/Cancelamento não foi informado. Verifique!", "Atenção!")
      Return(.T.)
   Endif

   If Alltrim(pMotivo) == '.'
      MsgAlert("Motivo informado é inválido. Verifique!", "Atenção!")
      Return(.T.)
   Endif

   If Len( Alltrim(pMotivo)) < 10
      MsgAlert("Melhore a descrição do motivo. Verifique!", "Atenção!")
      Return(.T.)
   Endif

   // Pesquisa o RECNO do documento
   If Select("T_SF2") > 0
      T_SF2->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT F2_FILIAL ,"
   cSql += "       F2_DOC    ,"
   cSql += "       F2_SERIE  ,"
   cSql += "       F2_CLIENTE,"
   cSql += "       F2_LOJA   ,"
   cSql += "       R_E_C_N_O_ AS REGSF2"
   cSql += " FROM " + RetSqlName("SF2")
   cSql += "WHERE F2_FILIAL  = '" + Alltrim(SF2->F2_FILIAL)  + "'"
   cSql += "  AND F2_DOC     = '" + Alltrim(SF2->F2_DOC)     + "'"
   cSql += "  AND F2_SERIE   = '" + Alltrim(SF2->F2_SERIE)   + "'"
   cSql += "  AND F2_CLIENTE = '" + Alltrim(SF2->F2_CLIENTE) + "'"
   cSql += "  AND F2_LOJA    = '" + Alltrim(SF2->F2_LOJA)    + "'"
   cSql += "  AND D_E_L_E_T_ = ''"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SF2", .T., .T. )

   If !T_SF2->( EOF() )

      // Grava a data em que o documento está sendo excluído/cancelado
      dbselectarea("SF2" )
 	   dbsetorder(1)
      dbGoto(T_SF2->REGSF2)
	   Reclock("SF2", .F.)
      SF2->F2_DTEXCL := Date()
      SF2->F2_USEXCL := pUsuario
      
      If ValType(nComboBo1) == 'N'
         SF2->F2_MTEXCL := aOpcComb[nComboBo1] + ' ' + pMotivo
      else
         SF2->F2_MTEXCL := nComboBo1 + ' ' + pMotivo
      EndIf 

      MsUnlock()
   Endif

   oDlg:End()

Return(.T.)
