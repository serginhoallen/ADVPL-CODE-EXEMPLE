#INCLUDE "Protheus.ch"
#INCLUDE "FWMVCDEF.CH"

/*{Protheus.doc} CNTA121()
    Possibilitar ao desenvolvedor realizar a mesma operação anteriormente feita no ponto de entrada CN120ENVL
*/
User Function CNTA121()
	Local aParam := PARAMIXB
	Local xRet := .T.
	Local oModel := ''
	Local cIdPonto := ''
	Local cIdModel := ''
	If aParam <> NIL
		oModel  := aParam[1]
		cIdPonto:= aParam[2]
		cIdModel:= aParam[3]
        /*O evento de id <MODELVLDACTIVE> será sempre chamado ao iniciar uma operação com o modelo de dados via método Activate do MPFormModel,
        então para nos certificarmos que a validação só será executada no encerramento tal qual o p.e CN120ENVL, é necessário verificar se a chamada está sendo realizada
        através da função CN121MedEnc, pra isso utilizamos a função FwIsInCallStack
         */
		If cIdPonto == 'MODELVLDACTIVE' .And. FwIsInCallStack("CN121MedEnc")
            /*Como o modelo ainda não foi ativado, devemos utilizar as tabelas p/ validação, a única informação que constara em oModel
            será a operação(obtida pelo método GetOperation), que nesse exemplo sempre será MODEL_OPERATION_UPDATE.                
            */
			if !Empty(cCronog:=POSICIONE("CNA",1,xFilial("CNA")+CND->(CND_CONTRA+CND_REVISA+CND_NUMERO),"CNA_CRONOG"))
				cTxtApro:=POSICIONE("CNF",3,xFilial("CNF")+CND->(CND_CONTRA+CND_REVISA+cCronog+CND_PARCEL),"CNF_TXTAPR")
				xRet:=u_fTxtApr(cTxtApro)
			endif
		EndIf
	EndIf
Return xRet
