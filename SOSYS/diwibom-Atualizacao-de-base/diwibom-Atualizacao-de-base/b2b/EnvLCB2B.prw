#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"


User Function EnvLCB2B()
   Local _sQry := ""

   
   _lMenu := .F.
   If Select("SX2") <> 0
   _lMenu := .t.
   Endif

   If !_lMenu
      PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00"	
   Endif

 _sQry := "SELECT A1_COD, A1_LOJA, A1_LC          "
 _sQry += "   FROM PA1010 PA1           "
 _sQry += "      , SA1010 SA1           "
 _sQry += "   WHERE PA1.D_E_L_E_T_ = '' "
 _sQry += "    AND SA1.D_E_L_E_T_ = ''  "
 _sQry += "    AND PA1_COD = A1_COD     "
 _sQry += "    AND A1_MSBLQL <> '1'     "
 _sQry += "    AND PA1_STATOK = 'APV'   "
 _sQry += "  ORDER By A1_COD "

DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQry),'TRB1',.F.,.F.)

   while TRB1->(!EOF())

      U_DWPB2B06(TRB1->A1_COD, TRB1->A1_LOJA,TRB1->A1_LC)

      TRB1->(dbSkip())
   end
   
   TRB1->(DbCloseArea())

   If !_lMenu
	   RESET ENVIRONMENT
   Endif


   Return
