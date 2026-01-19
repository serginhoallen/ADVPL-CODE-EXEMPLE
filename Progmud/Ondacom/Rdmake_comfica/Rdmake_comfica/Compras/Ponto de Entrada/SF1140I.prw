#INCLUDE "TOTVS.CH"
/*/{Protheus.doc} SF1140I
Utilizado na atualização do cabeçalho do Pré-Documento de Entrada 
@type     function
@author      Henrique Martins
@since       2025.01.13
/*/
user function SF1140I()
	Local lInclui           := PARAMIXB[01]
	Local lAltera           := PARAMIXB[02]
	Local aArea             := GetArea()
	Local aAreaSF1          := SF1->( GetArea() )
	Local aAreaSD1          := SD1->( GetArea() )
	Local aAreaSB1          := SB1->( GetArea() )
	Local aAreaSF4          := SF4->( GetArea() )
	If lInclui

		While !RecLock("SF1",.f.)
		Enddo
		SF1->F1_XDTINCL := DATE()
		MsUnLock()

	EndIf

	If lAltera
	EndIf

	RestArea(aAreaSF4)
	RestArea(aAreaSB1)
	RestArea(aAreaSD1)
	RestArea(aAreaSF1)
	RestArea(aArea)
Return( Nil )
