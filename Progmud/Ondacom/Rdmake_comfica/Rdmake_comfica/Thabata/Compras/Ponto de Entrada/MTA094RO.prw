#Include "Totvs.ch"
#Include "FwmvcDef.ch"

/*/{Protheus.doc} MTA094RO
ponto de Entrada na aprovação para Consulta Log Alteração CondPagto e Adiantamento
@author Thabata Castilho
@since 02/08/2023
@version 1.0
/*/
User Function MTA094RO()

Local aRotina := PARAMIXB[1]                 		
  
AADD( aRotina, {"VIS. ALTERACOES"	,"U_COMCOHLG"	,0,6} )

Return (aRotina)
                                                  	
