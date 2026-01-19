#INCLUDE 'TOTVS.CH'

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fEmail  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para enviar notificacao por email para os eventos de ¦¦¦
¦¦¦erro																	  ¦¦¦
¦¦¦994-Indice não encontrado;											  ¦¦¦
¦¦¦993-Cadastro Incorreto;												  ¦¦¦
¦¦¦992-Erro no ExecAuto;												  ¦¦¦
¦¦¦991-Nao foi possivel realizar o parser do JSON;						  ¦¦¦
¦¦¦990-Forma de Pagamento com Erro;										  ¦¦¦
¦¦¦989-Nao foi recebido informacoes do TRF                                ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function fEmail(cAssunto,cBody,cFile,cEvento)
	local cCC  := ""
	local cBcc := ""
	local cEoL := chr(13)+chr(10)
	
	local cEmails := {}
	local xCount := 1
	
	local cDescEvent := ""
	
	Default cFile := ""
	
	if !Empty(cFile)
		cBody += cEoL
		cBody += "Arquivo:" +cFile
	endif
	
	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))//X5_FILIAL, X5_TABELA, X5_CHAVE, R_E_C_N_O_, D_E_L_E_T_
	
	if SX5->(DbSeek(xFilial("SX5") + 'E3' + cEvento))
		cDescEvent := SX5->X5_DESCRI
	endif
	
	cAssunto := "ENVENTO:" + cEvento+ '-' + cDescEvent
	
	DbSelectArea("SAN")
	SAN->(DbSetOrder(3))//AN_FILIAL, AN_EVENTO, AN_USER, AN_GRUSER, AN_EMAIL, R_E_C_N_O_, D_E_L_E_T_

	if SAN->(DbSeek(xFilial("SAN") + cEvento ))  


		while ! SAN->(EOF()) .And. SAN->(AN_FILIAL + AN_EVENTO) == xFilial("SAN") + cEvento
			aAdd(cEmails,AllTrim(UsrRetMail(SAN->AN_USER)))
			SAN->(DbSkip())
		enddo


	endif
	
	lPrimeiro := .T.
	for xCount := 1 to len (cEmails)
		if !lPrimeiro
			cCC += ';'
		endif
		cCC += cEmails[xCount] 
		lPrimeiro := .F.
	next xCount 
	
	u_sendMail(cCC,cBcc,cAssunto,cBody,cFile)

return