/*/{Protheus.doc} CRMA980
    (Ponto de entrada MVC da rotina cadastro de clientes (CRMA980))
    @type  Function
    @author Willian Wamser
    @since 22/06/2023
    @version 1.0.0
    @see (
        https://tdn.totvs.com/display/public/PROT/DT+Novo+Fonte+de+Cadastro+de+Clientes+em+MVC
        https://tdn.totvs.com/display/public/framework/Pontos+de+Entrada+para+fontes+Advpl+desenvolvidos+utilizando+o+conceito+MVC
        )
    /*/

User Function CRMA980()
	Local aParam     := PARAMIXB
	Local xRet       := .T.
	Local oObj       := ''
	Local cIdPonto   := ''
	Local cIdModel   := ''
	Local lIsGrid    := .F.
	//Local CRMA980CCV:=AllTrim(SuperGetMV("CRMA980CCV",.F.,""))

	If (aParam <> NIL)

		oObj       := aParam[1]
		cIdPonto   := aParam[2]
		cIdModel   := aParam[3]
		lIsGrid    := ( Len( aParam ) > 3 )
		nOperation := oObj:GetOperation()

		If cIdPonto == 'FORMPOS'

			If(M->A1_TIPO <>'X')

				If(M->A1_CGC == '' .or. empty(M->A1_CGC))

					Help('',1,'CGC',,"O campo CNPJ/CPF está vazio em 'Principal>Cadastrais'.",1,0,.F.,,,,.T.,{"Preencha o campo com um CNPJ/CPF válido."})
					xRet:=.F.

				ElseIf(M->A1_CEP == '' .or. empty(M->A1_CEP))

					Help('',1,'CEP',,"O campo CEP está vazio em 'Principal>Cadastrais'.",1,0,.F.,,,,.T.,{"Preencha o campo com um CEP válido."})
					xRet:=.F.

				ElseIf(M->A1_BAIRRO == '' .or. empty(M->A1_BAIRRO))

					Help('',1,'CEP',,"O campo bairro está vazio em 'Principal>Cadastrais'.",1,0,.F.,,,,.T.,{"Preencha o campo."})
					xRet:=.F.

				EndIf

				If(!isBlind()) //Se estiver rodando em tela (fora de execauto)

					/*Falta a Fernanda do Marketing liberar para colocar essa validação
					If(CRMA980CCV<>"" .and. (M->A1_CTAREC<>'' .and. !empty(M->A1_CTAREC)) .and. VParametro())

						If(M->A1_MODVEND == '' .or. empty(M->A1_MODVEND))
							Help('',1,'MODVEND',,"O campo 'Mod. Venda' está vazio em 'Principal>Vendas'.",1,0,.F.,,,,.T.,{"Preencha o campo."})
							xRet:=.F.

							ElseIf(M->A1_ABRANGE == '' .or. empty(M->A1_ABRANGE))
								Help('',1,'ABRANGE',,"O campo 'Abrangencia' está vazio em 'Principal>Vendas'.",1,0,.F.,,,,.T.,{"Preencha o campo."})
								xRet:=.F.

							ElseIf(M->A1_ATUACAO == '' .or. empty(M->A1_ATUACAO))
								Help('',1,'ATUACAO',,"O campo 'Atuacao' está vazio em 'Principal>Vendas'.",1,0,.F.,,,,.T.,{"Preencha o campo."})
								xRet:=.F.
						
							ElseIf((M->A1_SEGESPE == '' .or. empty(M->A1_SEGESPE)) .and. M->A1_ATUACAO == '2')
								Help('',1,'SEGESPE',,"O campo 'Seg.Especial' está vazio em 'Principal>Vendas'.",1,0,.F.,,,,.T.,{"Preencha o campo."})
								xRet:=.F.
						EndIf

					EndIf*/

					if (!fwIsInCallStack("A030WizFac")) // se não for o facilitador
						If(M->A1_ESPECIA=="S" .AND. (empty(M->A1_EMBESPE) .or. M->A1_EMBESPE==''))
							Help('',1,'EMBESPE',,"O campo 'Emb.Especial' está vazio na aba 'Cadastrais>Dados Cadastrais'.",1,0,.F.,,,,.T.,{"Preencha o campo com as informações especiais referente a embalagem."})
							xRet:=.F.
						EndIf

						If(M->AI0_RECBOL == '' .or. empty(M->AI0_RECBOL))
				
							Help('',1,'RECEBBOLET',,"O campo 'Recebe Bol.' está vazio na aba 'Informações Complementares>Dados Financeiros'.",1,0,.F.,,,,.T.,{"Preencha o campo com a opção '1 - Sim'."})
							xRet:=.F.
						ElseIf(M->AI0_RECBOL == '2')
				
							Help('',1,'RECEBBOLET',,"Este cliente não é do exterior e o campo 'Recebe Bol.' está preenchido com a opção '2 - Não' na aba 'Informações Complementares>Dados Financeiros'.",1,0,.F.,,,,.T.,{"Preencha o campo com a opção '1 - Sim'."})
							xRet:=.F.
						ElseIf(M->AI0_EMABOL == '' .or. empty(M->AI0_EMABOL))
				
							Help('',1,'EMAILBOLET',,"O campo 'E-mail Bol.' está vazio na aba 'Informações Complementares>Dados Financeiros'.",1,0,.F.,,,,.T.,{"Preencha o campo com um e-mail válido."})
							xRet:=.F.
						EndIf

					EndIf

				EndIf

			EndIf

			MsgRun("Aguarde, validando dados do registro..","Cadastro de Clientes",{||U_VED467()})

		ElseIf cIDPonto == 'BUTTONBAR'
			If(nOperation<>3 .or. nOperation<>4)
				If(SuperGetMV("VD475ATIVO",.F.,"/C/D/")=.T.)
					xRet:= {{'Consulta Receita Federal',;    //Titulo para o botão
							 '',;                            //Nome do Bitmap para exibição
							 {|| U_VED475(1,M->A1_CGC)},;    //CodeBlock a ser executado
							 'Este botão executa a rotina de atualização de dados da receita federal.'}}      //ToolTip (Opcional)
				Else
					xRet:= {}
				EndIf
			Else
				xRet:= {}
			EndIf
		EndIf

	EndIf

Return xRet


/*/{Protheus.doc} VParametro
	(Função para validar o parâmetro CRMA980CCV e ver se o campo A1_CTAREC está igual a alguma das contas contabeis de venda do parâmetro CRMA980CCV.)
	@type  Static Function
	@author Willian Wamser
	@since 03/04/2024
	@version 1.0.0
	@return lRetorno, Lógico, .T. quando encontra uma conta contabil do parâmetro de venda no campo A1_CTAREC, .F. para quando não encontra.
/*/
Static Function VParametro()
	Local CRMA980CCV:=AllTrim(SuperGetMV("CRMA980CCV",.F.,"/C/D/"))
	Local lRetorno:=.F.
	Local aCCV:={}
	Local i:=1

	If(At(";",CRMA980CCV,1)<>0)
		aCCV:=StrTokArr(CRMA980CCV,";")
	Else
		aadd(aCCV,CRMA980CCV)
	EndIf	

	While i<=Len(aCCV)
		If(AllTrim(M->A1_CTAREC)==AllTrim(aCCV[i]))
			lRetorno:=.T.
			Exit
		EndIf
		i+=1
	EndDo

Return lRetorno
