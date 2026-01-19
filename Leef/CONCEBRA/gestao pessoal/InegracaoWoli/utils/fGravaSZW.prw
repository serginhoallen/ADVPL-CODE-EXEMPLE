#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fGravaSZW  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/29  	  ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Fonte que grava o log tabela(SZW)						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


User Function fGravaSZW( cMetodo, cEnvio ,cResposta, lOk, cCodEmp, cCodFil, cCargo, cMat, cCurso, cOrigem ) 
Local cEol        := chr(13)+chr(10)
Local nPosRet     := 0
Local nCodHttp    := 0
Default cMetodo   := ''
Default cResposta := '' 
Default cEnvio    := ''
Default cCodEmp   := ''
Default cCodFil   := ''
Default cCargo    := ''
Default cMat      := ''
Default lOk  	  := .F.
Default cCurso    := ''
Default cOrigem   := ''

nPosRet := At('codigoRetorno',cResposta)
if nPosRet > 0 
	nPosDoisPontos := At(':',SubStr(cResposta,nPosRet,25) ) + nPosRet
	nPosVirgula    := At(',',SubStr(cResposta,nPosRet,25) ) + nPosRet	
	if nPosDoisPontos > 0 .And. nPosVirgula > 0	
		nCodHttp := Val( SubStr(cResposta,nPosDoisPontos, nPosVirgula - nPosDoisPontos - 1) )
		If ValType(nCodHttp) == 'N' .And. nCodHttp <> 200
			lOk  	  := .F.
		endif
	endif
Endif

DbSelectArea("SZW")
Reclock("SZW",.T.)
SZW->ZW_FILIAL  := xFilial("SZW")
SZW->ZW_DATA    := Date()
SZW->ZW_HORA    := time()
SZW->ZW_USUARIO := cUserName
SZW->ZW_METODO  := cMetodo
SZW->ZW_ENVIO   := cEnvio
SZW->ZW_RETORNO := cResposta
SZW->ZW_STATUS  := lOk
SZW->ZW_CODEMP  := cCodEmp
SZW->ZW_CODFIL  := cCodFil
SZW->ZW_CARGO   := cCargo
SZW->ZW_MAT     := cMat
SZW->ZW_CURSO   := cCurso 
SZW->(MsUnlock())

if cOrigem == "GPEA010"
	if lOk
		MsgInfo("Registro integrado com sucesso!","Integracao WOLI")
	else	
		MsgStop("Ocorreram erros na integraçao com sistema WOLI!","Integraçao WOLI")
	endif
endif

Return