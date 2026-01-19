#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"

/*/{Protheus.doc} DWTCOLAUTREAD

    Saida contorno para a rotina do importador XML devido a um error.log na função padrão COLAUTOREAD
    variable does not exist CFILANT on SUPERGETMV(MATXFUNA.PRX) 02/08/2022 09:19:06 line : 5181

    Essa rotina está sendo executada no SCHEDULE
    
@type function
@version  
@author LSSOUZA
@since 21/10/2022
@return variant, return_description
/*/
User Function DWTCOLAUTREAD()
 
    PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00" TABLES "SDS,SDT,COL" MODULO "COM"
  
    COLAUTOREAD()
    Sleep( 5000 )
    SCHEDCOMCOL()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SchedDef
Retorna as perguntas definidas no schedule.

@return aReturn			Array com os parametros

@author  DWT Luciano Souza
@since   28/09/2022
@version 12
/*/
//-------------------------------------------------------------------
Static Function SchedDef()

Local aParam  := {}

aParam := { "P",;			//Tipo R para relatorio P para processo
            "PARAMDEF",;		//Pergunte do relatorio, caso nao use passar ParamDef
            ,;				//Alias
            ,;				//Array de ordens
            }				//Titulo

Return aParam

