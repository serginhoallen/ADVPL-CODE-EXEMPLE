#include "protheus.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ GPEM040  ¦ Autor ¦ 			     ¦ Data ¦ 2018/08/02      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Ponto de entrada para a rotina de recisao GPEM040, foi 	  ¦¦¦ 
¦¦¦ reescrita em MVC. 													  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function GPEM040
	local aParam := PARAMIXB
	local xRet := .T.
	local oObj := ''
	local cIdPonto := ''
	local cIdModel := ''
	local lIsGrid := .F.
	local nLinha := 0
	local nQtdLinhas := 0
	local aArea := GetArea()
	//FORMPOS
	local aAreaRC1 := RC1->(GetArea())
	local aAreaSE2 := SE2->(GetArea())
	//--------
	local lWLAtivo := getmv("MV_XWLATI",,.F.)

	if aParam <> Nil
		oObj:= aParam[1]
		cIdPonto:= aParam[2]
		cIdModel:= aParam[3]
		lIsGrid := (Len(aParam) > 3)

		//		if lIsGrid
		//			nQtdLinhas := oObj:GetQtdLine()
		//			nLinha := oObj:=nLine
		//		endif

		//Validacao total do formulario, requer retorno logico
		if cIdPonto == 'FORMPOS'
			//Exclusao
			if(oObj:GetOperation() == 5)
				if ! RC1->(DBOrderNickname("RC1_MAT")) // RC1_FILIAL+RC1_MAT+RC1_TIPO+RC1_COMPET                                                                                                                           
					MsgStop("ERRO: Indíce RC1_MAT não encontrada na tabela de Titulos da Folha (RC1). Reportar ao T.I.","Encerra Medição") 
					xRet := .F.
				endif

				if RC1->(DbSeek( SRA->( RA_FILIAL + RA_MAT  + "RES" ),.F.))

					While ! RC1->(EOF()) .And. RC1->(RC1_FILIAL+RC1_MAT+RC1_TIPO) == SRA->( RA_FILIAL + RA_MAT  + "RES" )	

						DbSelectArea("SE2")
						SE2->(DbSetOrder(1))
						if SE2->(DbSeek( xFilial("SE2") + RC1->RC1_PREFIX + RC1->RC1_NUMTIT + SPACE(TamSx3("E2_PARCELA")[1]) + RC1->RC1_TIPO ))

							MsgInfo("Título já gerado no Contas à Pagar com Prefixo " + AllTrim(RC1->RC1_PREFIX) + " e Numero "+AllTrim(RC1->RC1_NUMTIT)+" por este cálculo de Rescisao! Solicitar ao Departamento Financeiro a exclusão.","TITULO GERADO") 
							xRet := .F. 
							exit

						endif

						RC1->(DbSkip())
					enddo

				endif

				RestArea(aAreaRC1)
				RestArea(aAreaSE2)
			endif

			//Após a gravação total do modelo e fora da transação.
		elseif cIdPonto == 'MODELCOMMITNTTS'

			if(oObj:NOPERATION == 3)//Inclusao
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Busca parametros                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cMailConta	:= GETMV("MV_EMCONTA") //Conta utilizada p/envio do email
				cMailServer	:= GETMV("MV_RELSERV")    //Server 
				cMailSenha	:= GETMV("MV_EMSENHA")

				conout('GRM040GR - Verificando função para solicitar bloqueio de acesso aos sistemas...')

				DbSelectArea("SRJ")
				SRJ->(DbSetOrder(1))
				if SRJ->(DbSeek(xFilial('SRJ')+SRA->RA_CODFUNC)) .And. SRJ->RJ_ACESSOS == '1'

					conout('GRM040GR - Enviado e-mail para bloqueio de acesso aos sistemas para qualitor@triunfoconcebra.com.br')	                    

					cHtml := "O Funcionário " + SRA->RA_NOME + " sob a matrícula de Número  " + SRA->RA_MAT + " foi desligado da organização, e por isso solicitamos o bloqueio dos respectivos usuários nos sistemas de gestão, monitoramento e operacional."
					//lEnvioOK := GPEMail("**BLOQUEIO DE USUÁRIO**",cHtml,)  

				endif
				if lWLAtivo
					if MsgYesNo("Deseja atualizar informações no sistema WOLI?","Integrações WOLI")
						u_fWLDAluno(2)
					endif
				endif
			endif
		endif
	endif

return xRet