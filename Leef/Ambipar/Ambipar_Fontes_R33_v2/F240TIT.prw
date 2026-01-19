#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} F240TIT
Ponto de Entrada para validar a seleção do título para incluir no borderô
@author Fabio S. Assarice	
@since 25/04/2017
@version P11.8
@return Boolean, Se o título pode ser incluido no borderô
@description - Verificar se o desconto incluido no lançamento da multa no MNT está válido (antes do vencimento) durante a geração do borderô e grava como decrescimo
/*/

user function F240TIT()
	Local	aArea		:=	GetArea()
	Local	cAliasQry 	:= 	""
	Local	nDescont	:=	0
	Local	lRet		:=	.T.

	If AllTrim(SE2->E2_ORIGEM) == "MNTA765" // Integrado coma manutenção de ativos / Multas
		cAliasQry 	:= 	GetNextAlias()
		BeginSQL Alias cAliasQry
			SELECT 
				TRX_ZDESCO
			FROM 
				%TABLE:TRX% AS TRX
			WHERE 
				TRX.TRX_NUMSE2 = %EXP:SE2->E2_NUM%
				AND	TRX.%NOTDEL%
		EndSQL
		
		nDescont := ( cAliasQRY )->TRX_ZDESCO
		
		( cAliasQRY )->(dbCloseArea())
		
		If nDescont > 0 
			If SE2->E2_VENCREA >= dDatabase .and. MsgYesNo("Este Título tem um desconto se pago até o vencimento, deseja utilizar?")  
				
			Else				
				MsgInfo("O Desconto de R$ " + Str(nDescont) + " não poderá ser usado pois a database é maior que o vencimento da Multa!")
				nDescont := 0 
			EndIf
			RecLock("SE2",.F.)
				E2_SDDECRE := nDescont
				E2_DECRESC := nDescont
			MsUnLock()
		EndIf 
	EndIf
	
	RestArea(aArea)
return(lRet)

/*PONTO DE ENTRADA NOVO 11.8 de 2017

user function F240SUMD()

	Alert('F240SUMD')
Return(55.69)
*/