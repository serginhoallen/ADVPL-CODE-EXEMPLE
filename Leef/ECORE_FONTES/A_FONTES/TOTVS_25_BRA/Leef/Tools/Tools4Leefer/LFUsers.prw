#Include 'TOTVS.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include 'topconn.ch'
#include 'parmtype.ch'
#INCLUDE "DBTREE.CH"

/*/{Protheus.doc} LFUsrInf
REtornar informações dos usuarios 
@type function
@version 1.0
@author Daniel Assis
@since 12/17/2024
@param aServers, array, param_description
@param cEnv, character, param_description
@return variant, return_description
/*/
User Function LFUsrInf(aServers,cEnv)
	local oSrv     := nil
	local aUsers        := {}
	local nIdx          := 0
	local aTmp          := {}
	Default aServers    := {"127.0.0.1", 1234}
	Default cEnv        := GetEnvServer()
// neste caso, quero apenas o balance, que me retorna todos os slaves conectados.
// aadd(aServers, {"192.100.100.5", 1234})
// voce pode também adicionar outros servers fora do balance, como servers de web ou workflows.
//aadd(aServers, {"127.0.0.1", 7001})
//aadd(aServers, {"127.0.0.1", 7002})
// etc [...]
	if aServers[1,1] == "127.0.0.1" .and.  aServers[1,2]  == 1234
		aUsers:= GetUserInfoArray()
	else
		For nIdx       := 1 to len(aServers)
			// conecta no slave via rpc
			oSrv           := rpcconnect(aServers[nIdx,1], aServers[nIdx,2], cEnv, "01", "01")
			if valtype(oSrv) == "O"
				oSrv:callproc("RPCSetType", 3)
				// chama a funcao remotamente no server, retornando a lista de usuarios conectados
				aTmp           := oSrv:callproc("GetUserInfoArray")
				aadd(aUsers  , aclone(aTmp))
				aTmp           := nil
				// limpa o ambiente
				oSrv:callproc("RpcClearEnv")
				// fecha a conexao
				rpcdisconnect(oSrv)
			else
				return "Falha ao obter a lista de usuarios."
			endif
		Next nIdx
	endif
// varinfo("usr",aUsers)
Return(aUsers)


Static function UsrInf()
	Local aVetor:= {}
	Local oDlgMnt,oLbx
	Local aCabLB := {}
	aVetor:=GetUserInfoArray()
	oDlgMnt := MSDialog():New( 0,0,600,900,"Fontes do RPO Custom",,,.F.,,,,,,.T.,,,.T. )
	oDlgMnt:cToolTip := "Tela da conexões do ambiente atual "+ GetEnvServer()
	oDlgMnt:cTitle   := "Monitor de usuários no Protheus."
	aHeader:={'usuário','Computer ID','ID da Thread','Balance','Rotina/Função','Ambiente','Data/hora','Ativo (Thread)','# Instruções','instruções/sec','Observações','Memory(Bytes)','ID DBAccess','Id CTree','Thread Type','Inactive time'}
	oLbx:= TCBrowse():New(10,10,700,750,,,aTamCmp,oDlgMnt,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
	oLbx:aHeaders:=aHeader
	oLbx:SetArray( aVetor )
	oLbx:bLine := {|| { aVetor[oLbx:nAt, 1], aVetor[oLbx:nAt, 2], aVetor[oLbx:nAt, 3], aVetor[oLbx:nAt, 4],aVetor[oLbx:nAt, 5],aVetor[oLbx:nAt, 6],aVetor[oLbx:nAt, 7],aVetor[oLbx:nAt, 8],aVetor[oLbx:nAt, 9],aVetor[oLbx:nAt, 10],aVetor[oLbx:nAt, 11], aVetor[oLbx:nAt, 12], aVetor[oLbx:nAt, 13], aVetor[oLbx:nAt, 14],aVetor[oLbx:nAt, 15],aVetor[oLbx:nAt, 16]}}
	oLbx:bHeaderClick 	:= {|oObj,nCol| LFHeadOrd(@oLbx, @aFontes, nCol), oLbx:Refresh()}
	oLbx:lHScroll   := .T. // NoScroll
	oLbx:bRClicked 		:= { |o,x,y| MenuPop(o,x,y) }
	oLbx:refresh()
	@ 128, 157  Button oButCanc Prompt "Cancelar"   Size 32, 12 Pixel Action  oDlgMnt:End()  Message "Cancela o processamento" + CRLF + "e abandona a aplicação" Of oDlgMnt
	Activate MSDialog  oDlgMnt Center
return



