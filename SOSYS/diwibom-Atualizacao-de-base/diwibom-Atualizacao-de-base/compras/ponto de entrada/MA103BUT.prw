#INCLUDE 'Rwmake.ch'
#INCLUDE 'Colors.ch'
#INCLUDE 'Topconn.ch'
#INCLUDE 'Protheus.ch'
#INCLUDE 'Totvs.ch'

#DEFINE _CRLF  CHR(13)+CHR(10)
#DEFINE TAB  Chr(09)

//-------------------------------------------------------------------
/*/{Protheus.doc} MA103BUT.
Inclusão de opções na EnchoiceBar
Ponto de entrada utilizado com objetivo de criar o campo Nome do fornecedor no  cabeçalho do
documento de entrada 
@Author   Davdison Carvalho 
@Since 	   26/04/2022
@Version 	12.1.27
@param   	n/t
@return  	n/t
@obs.......
Especifico Perfil Computacional

Link TDN:
https://tdn.totvs.com/pages/releaseview.action?pageId=102269141
/*/
//--------------------------------------------------------------------
User Function MA103BUT()

	Local aSaveArea := GetArea()
	Local cNomeFor  := ""
	Local aRotinas  := {}

	//-----------------------------------------------------------------------------------
	// Rotina só funcionará no documento de entrada.
	//-----------------------------------------------------------------------------------


	If Funname() == "MATA103"  .And. CTIPO == 'D' .And. INCLUI

		IF CTIPO = 'D'

			aDanfe[14] := "R-Por Conta Remetente"

			aInfAdic[16] := "0 - Não Aplica"
			aInfAdic[17] := ""

		ENDIF
				
	EndIf	

	RestArea(aSaveArea) 

Return (aRotinas)
