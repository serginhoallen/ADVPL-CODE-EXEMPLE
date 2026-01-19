#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"


User Function EnvStatB2B()
   Local _sQry := ""

   
   _lMenu := .F.
   If Select("SX2") <> 0
   _lMenu := .t.
   Endif

   If !_lMenu
      PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00"	
   Endif

_sQry := "SELECT A1_COD, A1_LOJA"
_sQry += "    FROM SA1010 SA1                             "
_sQry += "       , TBCOMPRAAGORA TCA                      "
_sQry += "    WHERE SA1.D_E_L_E_T_ = ''                   "
_sQry += "	AND A1_CGC LIKE '%'+CNPJ                      "
_sQry += "	AND A1_MSBLQL <> '1'                          "
_sQry += "	AND TCA.STATUS_DISTRIBUIDOR = 'PREAPV'        "
_sQry += "	AND NOT EXISTS (SELECT 1                      "
_sQry += "	                 FROM PA1010 PA1              "
_sQry += "	                   WHERE PA1.D_E_L_E_T_ = ''  "
_sQry += "	                    AND PA1_COD = A1_COD)     "
_sQry += "  ORDER BY A1_COD "

DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQry),'TRB1',.F.,.F.)

   while TRB1->(!EOF())

      DbSelectArea("PA1")
      DbSetOrder(1)      
      Reclock("PA1",.T.)
         PA1->PA1_COD := TRB1->A1_COD
         PA1->PA1_LOJA := TRB1->A1_LOJA 
         PA1->PA1_STATOK := 'PEN' 
         PA1->PA1_CADOK := 'S'
         PA1->PA1_FINOK := 'S'
      MsUnlock()

      PA1->(dbclosearea())
      TRB1->(dbSkip())
   end
   
   TRB1->(DbCloseArea())

   If !_lMenu
	   RESET ENVIRONMENT
   Endif


   Return
