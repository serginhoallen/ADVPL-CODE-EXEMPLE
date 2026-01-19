#Include 'Protheus.ch'

//Validação da informação de motivo de cancelamento no cadastro de  clientes. 
//Caso o cliente ainda tenha um contrato de exclusividade vigente, deve
// apresentar uma mesnagem alertando o usuário.

User Function DWGOMS01()

Local cMot     := Alltrim(M->A1_CODCANC)
Local cCtrExc  := M->A1_CTREXC
Local dDtFimCt := M->A1_VALATE
Local lRet := .T.

If cMot <> '01' //ativo
	If cCtrExc == 'S' .and. dDtFimCt > DDATABASE
		MsgAlert("Cliente possui contrato de exclusividade até "+DTOC(dDtFimCt) +".", "Contrato de Exclusividade")
	Endif

	//20170317 - Validar se o cliente tem conservadora vinculada a ele.
	DbSelectArea("ST9")
	DbOrderNickName("CLIENTE")
	If DbSeek(xFilial("ST9")+M->A1_COD+M->A1_LOJA)
		
		MsgAlert("Cliente está vinculado a conservador "+Alltrim(ST9->T9_CODBEM)+". Cliente não será inativado.", "Conservadora")
		
		lRet :=.F.
		
	Endif

Endif

Return lRet

