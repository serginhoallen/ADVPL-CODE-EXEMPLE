#INCLUDE "rwmake.ch"
#INCLUDE "PROTHEUS.CH"

// Punto de Entrada para agregar botón de base de conocimiento
User Function MT462MNU()

	Local cRutina := FunName()
	IF cRutina == "MATA101N"    // Sólo para facturas de entrada
		if (cEmpAnt == '05' .or.  cEmpAnt == '01' .or.  cEmpAnt == '02')
			aAdd(aRotina,{ "(e)Importar Json", "U_P3gaJ5on(.T.)", 0 , 3, 0, .F.})
			//Aadd(aRotina,{"Base Conocimiento","MsDocument", 0 , 4,0,NIL}) // Opción Conocimiento
		endif
	EndIf

Return NiL
