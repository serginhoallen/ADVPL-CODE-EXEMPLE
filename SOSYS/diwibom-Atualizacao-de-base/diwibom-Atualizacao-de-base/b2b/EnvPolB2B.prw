#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

//Rotina utilizada para atualizar no B2B as políticas de preços dos clientes que já possuíam cadastro na Diwibom
User Function EnvPolB2B()
   Local _sQry := ""

   
   _lMenu := .F.
   If Select("SX2") <> 0
   _lMenu := .t.
   Endif

   If !_lMenu
      PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00"	
   Endif

   /*
   _sQry := "SELECT SA1.A1_COD AS 'A1_COD'          "
   _sQry += "  FROM SA1010 SA1           "
   _sQry += "     , PA1010 PA1           "
   _sQry += "  WHERE SA1.D_E_L_E_T_ = '' "
   _sQry += "   AND PA1.D_E_L_E_T_ = ''  "
   _sQry += "   AND PA1_COD = A1_COD     "
   _sQry += "   AND PA1_LOJA = A1_LOJA   "
   _sQry += "   AND A1_MSBLQL <> '1'     "
   //_sQry += "   AND PA1.R_E_C_N_O_  >= '11560'      "
   _sQry += "   AND PA1_COD = '020722'     "
   */

   _sQry := "SELECT A1_COD          " 
   _sQry += "  FROM SA1010          " 
   _sQry += " WHERE D_E_L_E_T_ = '' " 
 //  _sQry += "  AND A1_TABELA = '470'" 
   _sQry += "  AND A1_B2B = '1'     " 
   _sQry += "  AND A1_COD IN ('005276','020661','013918','020523','008145','018279')     " 
   _sQry += "  ORDER BY A1_CGC     " 

   DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQry),'TRB1',.F.,.F.)

   while TRB1->(!EOF())

      U_DWPB2B10(TRB1->A1_COD, .F.)   

      TRB1->(dbSkip())
   end
   
   TRB1->(DbCloseArea())

   If !_lMenu
	   RESET ENVIRONMENT
   Endif


Return
