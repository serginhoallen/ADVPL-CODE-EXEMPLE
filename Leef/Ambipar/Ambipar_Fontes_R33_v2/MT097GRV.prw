#INCLUDE "TOTVS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"


/*/{Protheus.doc} MT097GRV
PE executado antes da gravacao dos processos de liberacao para tratar envio de email de justificativa quando a libecao for bloqueada

@type		function
@author		Eurai Rapelli
@since 		2021.01.12

@obs		Atualização 2021.01.12. Eurai Rapelli - #64801 - E-mail de aprovacoes repetitivos (No 20201218556082)
@obs		Atualização 2021.03.31. Eurai Rapelli - #67217 - PEDIDO ELIMINADO
@obs		Atualização 2021.09.29. Eurai Rapelli - #73135 - wTMH Ambipar PEDIDOS ELIMINADOS
/*/
User Function MT097GRV()
Local lRet 			:= .T.
Local oUDLOGFONTE	:= UDLOGFONTE():New('MT097GRV')

Private aDocto 	:= ParamIxb[01]
Private cCRNUM 	:= AllTrim(aDocto[01])
Private nOper 	:= ParamIxb[03]




Begin Sequence


oUDLOGFONTE:Create()
oUDLOGFONTE:Write( '[cFilAnt]' + cFilAnt + ' [cCRNUM]' + cCRNUM + ' [nOper]' + cValtoChar(nOper) + ' [__cUserID]' + __cUserID  + ' [cUserName]' + cUserName  + ' [FwIsAdmin(cCodUsr)]' + cValtoChar(FwIsAdmin(__cUserID)) )


If FwIsInCallStack('U_AMBA003') .AND. nOper == 01 //INCLUSAO
	lRet	:= .F. ; Break
Endif
// If FwIsInCallStack('U_AMBA003') .AND. nOper == 03 .AND. Empty( SCR->CR_DATALIB ) //EXCLUSAO
// 	lRet	:= .T. ; Break
// Endif
// If FwIsInCallStack('U_AMBA003') .AND. nOper == 03 //EXCLUSAO
// 	lRet	:= .F. ; Break
// Endif
// If FwIsInCallStack('U_AMBA003') .AND. nOper == 05 //ESTORNO
// 	lRet	:= .F. ; Break
// Endif



End Sequence

oUDLOGFONTE:Close()

Return(lRet)

