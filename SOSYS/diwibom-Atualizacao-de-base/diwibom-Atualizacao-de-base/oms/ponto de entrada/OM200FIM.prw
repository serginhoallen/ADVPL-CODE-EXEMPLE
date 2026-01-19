#INCLUDE "PARMTYPE.CH"
#INCLUDE "RWMAKE.CH"                                    
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"

#DEFINE _sEnter  CHR(13)+CHR(10)

/*-------------------------------------------------------------------------------------------------*
| Func:  OM200FIM()                                                      							      |
| Autor: Valmor Marchi                                              								         |
| Data:  12/11/2021                                                   								      |
| Desc:  Ponto de Entrada é executado após a geração da carga e antes da atualização da tela na    |
|        rotina OMSA200 (Montagem de Carga).					                                          |
| Alterações .:  /                                                            					   	|
*-------------------------------------------------------------------------------------------------*/
User Function OM200FIM()

Local  aArea := GetArea()
/*
Local _sCarga := DAK->DAK_COD
Local _sQuery := ""
Local _nVolTotal := 0
   
   MsgAlert("Entrou OM200FIM")
   _sQuery := " SELECT DAK_COD 															 " + _sEnter
   _sQuery += "     , SUM(CASE WHEN B1_GRUPO = '0001' THEN D2_QUANT END) AS 'IMPULSE'		 " + _sEnter
   _sQuery += " 	, SUM(CASE WHEN B1_GRUPO = '0002' THEN D2_QUANT END) AS 'TAKE_HOME'		 " + _sEnter 
   _sQuery += " 	, SUM(CASE WHEN B1_GRUPO = '0003' THEN D2_QUANT END) AS 'SCOOPING'		 " + _sEnter 
   _sQuery += " 	, SUM(CASE WHEN B1_GRUPO = '0004' THEN D2_QUANT END) AS 'SECA'			    " + _sEnter 
   _sQuery += " 	, SUM(CASE WHEN B1_GRUPO = '0005' THEN D2_QUANT END) AS 'COBERTURA_KARO' " + _sEnter 
   _sQuery += " 	, SUM(CASE WHEN B1_GRUPO = '0006' THEN D2_QUANT END) AS 'CARTE_DOR'		 " + _sEnter 
   _sQuery += " 	, SUM(CASE WHEN B1_GRUPO = '0007' THEN D2_QUANT END) AS 'MULTIPACK'		 " + _sEnter
   _sQuery += "   FROM DAK010 DAK				  " + _sEnter
   _sQuery += "      , DAI010 DAI				  " + _sEnter
   _sQuery += " 	 , SD2010 SD2				     " + _sEnter
   _sQuery += " 	 , SB1010 SB1				     " + _sEnter
   _sQuery += "  WHERE DAK.D_E_L_E_T_ = ''	  " + _sEnter
   _sQuery += "    AND DAI.D_E_L_E_T_ = ''	  " + _sEnter
   _sQuery += "    AND SD2.D_E_L_E_T_ = ''	  " + _sEnter
   _sQuery += "    AND SB1.D_E_L_E_T_ = ''	  " + _sEnter
   _sQuery += "    AND DAK_COD = DAI_COD		  " + _sEnter
   _sQuery += "    AND D2_DOC = DAI_NFISCA	  " + _sEnter
   _sQuery += "    AND D2_SERIE = DAI_SERIE	  " + _sEnter
   _sQuery += "    AND B1_COD = D2_COD			  " + _sEnter
   _sQuery += "    AND DAK_COD = '"+_sCarga+"' " + _sEnter
 //  _sQuery += "  AND DAI_PEDIDO IN ('99FULC', '99FUNV') " + _sEnter
   _sQuery += "    GROUP BY DAK_COD  " + _sEnter
   
   MsgAlert("_sQuery = "+_sQuery)

   DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),'SQL_CARGA',.F.,.F.)

      MsgAlert("Após DBUSEAREA")

   IF !SQL_CARGA->(EOF())   
   MsgAlert("Entrou IF")
         _nVolTotal := SQL_CARGA->IMPULSE + ;
                       SQL_CARGA->TAKE_HOME + ;
                       SQL_CARGA->SCOOPING + ;
                       SQL_CARGA->COBERTURA_KARO +;
                       SQL_CARGA->CARTE_DOR + ;
                       SQL_CARGA->MULTIPACK

            MsgAlert("Antes RecLock ")
           RecLock('DAK',.F.)
               DAK_VOLIMP   :=  SQL_CARGA->IMPULSE
               DAK_VOLTKH   :=  SQL_CARGA->TAKE_HOME
               DAK_VOLSCP   :=  SQL_CARGA->SCOOPING
               DAK_VOLSEC   :=  SQL_CARGA->SECA
               DAK_VOLKAR   :=  SQL_CARGA->COBERTURA_KARO
               DAK_COLCTD   :=  SQL_CARGA->CARTE_DOR
               DAK_VOLMPK   :=  SQL_CARGA->MULTIPACK
               DAK_VOLTOT   :=  _nVolTotal

               DAK->(MsUnlock())
         MsgAlert("Depois Reclock")
   EndIf
      MsgAlert("FIM OMS200FIM")
*/
   RestArea(aArea)
Return .T.
