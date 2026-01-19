#INCLUDE "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "PARMTYPE.CH"


/*/{Protheus.doc} MT103FIM
Ponto de Entrada executado logo após a gravação do documento de Entrada
- Envia para o programa que gera o apontamento das OPs caso o campo D1_OP tenha sido informado
na linha dos produtos do Documento de Entrada.  

@type function
@author Harald Hans Löschenkohl 
@since 29/10/2018 
@version P12.1.25

@return null
/*/
User Function MT103FIM()

Local nOption  := PARAMIXB[1] // Opção do aRotina escolhida [1=Pesquisar/2=Visualiza/3=Inclui/4=Altera/5=Exclui]
Local nAcao    := PARAMIXB[2] // 0 = Não confirmou a tela / 1 = Confirmou a tela
Local lIntegra := SuperGetMV('MV_INTWMS',.F.,.F.) .And. SuperGetMv("MV_INTDL",.F.,"N") == "S"
Local lRadioF  := SuperGetMV('MV_RADIOF',.F.,"N")=="S"

If nOption == 3 .And. nAcao == 1 

	IF lIntegra .And. lRadioF
		U_SOLTAPON()
	ENDIF

	//ENVIA E-MAIL PARA SOLICITANTE DA COMPRA
	IF FindFunction( "U_AvisaSol" ) 
		U_AvisaSol()
	ENDIF

EndIf

Return .T.
