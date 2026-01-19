#Include 'Protheus.ch'
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fMailEvent  ¦ Autor ¦ Joao Elso  ¦ Data ¦ 2018/10/30   	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Funcao para pegar os emails do evento no M-Messeger		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fMailEvent(gwEvent)
	local gwEmails := ""
	local aArea := GetArea()
	default gwEvent := ""

	if Empty(gwEvent)
		restArea(aArea)
		return ""
	endif

	DbSelectArea("SAN")
	SAN->(DbSetOrder(3))//AN_FILIAL, AN_EVENTO, AN_USER, AN_GRUSER, AN_EMAIL, R_E_C_N_O_, D_E_L_E_T_

	if SAN->(DbSeek(xFilial("SAN") + alltrim(gwEvent) ))
		lPrimeiro := .T.
		while ! SAN->(EOF()) .And. SAN->(AN_FILIAL + AN_EVENTO) == xFilial("SAN") + alltrim(gwEvent)
			
			if !lPrimeiro
				gwEmails += ";"
			endif
			
			gwEmails += AllTrim(UsrRetMail(SAN->AN_USER))
			
			lPrimeiro := .F.
			SAN->(DbSkip())
		enddo 
		else
			restArea(aArea)
			return ""
	endif
	
	restArea(aArea)
return gwEmails