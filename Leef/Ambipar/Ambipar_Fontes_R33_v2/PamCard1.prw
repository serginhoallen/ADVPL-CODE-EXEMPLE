#include 'protheus.ch'
#include 'parmtype.ch'

Static nTipoCerti := 1 //Tipo do Certificado (1=.CRT;2=.PFX)

user function PamCard1(cFilOri,cViagem,nOpcx)
	Local	aArea		:=	GetArea()
	Local	aAreaDTY	:= 	DTY->(GetArea())
	Local	aAreaDTQ	:= 	DTQ->(GetArea())
	Local	aAreaDTR	:= 	DTR->(GetArea())
	Local	aAreaSA2	:= 	SA2->(GetArea())
	Local	aAreaDA3	:= 	DA3->(GetArea())
	Local	aAreaSDG	:= 	SDG->(GetArea())
	Local	aAreaDUP	:= 	DUP->(GetArea()) 
	Local	aAreaDA4	:= 	DA4->(GetArea())
	Local	aAreaDJL	:= 	DJL->(GetArea())
	Local	aAreaDEG	:= 	DEG->(GetArea())
	Local	aAreaDDQ	:= 	DDQ->(GetArea())
	Local	aAreaDEL	:= 	DEL->(GetArea())
	Local	aAreaDUY	:= 	DUY->(GetArea())
	Local	aAreaDU0	:= 	DU0->(GetArea())
	Local	aAreaDU2	:= 	DU2->(GetArea())
	Local	aAreaDUT	:= 	DUT->(GetArea())
	Local	aAreaDYP	:= 	DYP->(GetArea())
	
	Default	cFilOri		:=	DTY->DTY_FILORI // pega dados do contrato carreteiro
	Default	cViagem		:=	DTY->DTY_VIAGEM
	Default nOpcx		:=	3
	
	If nOpcx == 3
		cTextFun := "a INCLUSÃO"
	ElseIf nOpcx == 4
		cTextFun := "a QUITAÇÃO" 
	Else
		cTextFun := "o CANCELAMENTO"
	EndIf

	DTY->(DbSetOrder(2)) //Contrato de Carreteiro
	If DTY->(dbSeek(xFilial('DTY') + cFilOri + cViagem))
		If (nOpcx == 3 .and. Empty(DTY_PRCTRA)) .or. (nOpcx <> 3 .and. !Empty(DTY_PRCTRA))
			If MsgYesNo("Deseja Transmitir " + cTextFun + " do Contrato da Viagem: " + cViagem + " ?")
				Processa( { || fProcCtr(cFilOri,cViagem,nOpcx,lFechto) }, "*PAMCARD - Ambipar", "Carregando dados, aguarde....", .F. )
			Else
				Alert("Operação Cancelada!")
				Return()
			EndIf
		Else
			Alert("Contrato já transmitido! Operação Cancelada!")
			Return()
		EndIf
	EndIf
		
	RestArea(aAreaDTY)
	RestArea(aAreaDTQ)
	RestArea(aAreaDTR)
	RestArea(aAreaSA2)
	RestArea(aAreaDA3)
	RestArea(aAreaSDG)
	RestArea(aAreaDUP)
	RestArea(aAreaDA4)
	RestArea(aAreaDJL)
	RestArea(aAreaDEG)
	RestArea(aAreaDDQ)
	RestArea(aAreaDEL)
	RestArea(aAreaDUY)
	RestArea(aAreaDU0)
	RestArea(aAreaDU2)
	RestArea(aAreaDUT)
	RestArea(aAreaDYP)
	RestArea(aArea)	
return


Static function fProcCtr(cFilOri, cViagem, nOpcx)
    Local	aArea		:=	GetArea()
	//Validação REPOM replicada
	Local	nValFrete	:=	0
	Local	cCodVei		:=	""
	Local	cCodRb1		:=	""
	Local	cCodRb2		:=	""
	Local	cCodRb3		:=	""
	Local	cCodForn	:=	""
	Local	cLojForn	:=	""
	local   cIdOpe      :=  ""
	Local 	nTotEixo   	:= 	0 	// Qtde de Eixos total da composição
	Local	cAllowFro	:= 	"2|3"	
	Local	cFroVei		:=	""
	Local 	cDesPdg		:= 	SuperGetMV('MV_DESPDG',,'') //Código de Despesa de Pedágio
	Local   cCodOpe 	:= '02' // código da operadora de cartão (1=REPOM/2=PamCard)
	//PamCard
	local 	lViaVaz 	:= .F. 	//indentifica se é viagem vazia ou não
	Local 	lFrotaProp 	:= .T.
	Local 	aRetCNPJ   	:= {}  	//Retorna na Primeira posiÃ§Ã£o o CNPJ da Unidade da Empresa Contratante dos servicos do sistema Pamcard, Se a unidade
	                    		//da empresa que estÃ¡ utilizando o serviÃ§o for igual a unidade que contratou os servicos a Segunda e Terceira posicao
	                    		//retornam em branco, se for diferente; a Segunda posicao retornara a informacao que o tipo do documento sera CNPJ e a
	                    		//Terceira posiÃ§Ã£o sera o CNPJ da empresa solicitante dos servicos. 
	Local cCodMot    := ''
	Local lDTRQtdSaq := DTR->(ColumnPos("DTR_QTDSAQ")) > 0 //CAMPO INEXISTENTE NA X3. VER COM FABIO COMO TRATAR ESSE CASO.

    // *** variáveis transferidas da função lPamIncCont ***
	local lCIOTPerio := .F.
	Local aVeiculos  := {}                              
	Local lTabDLD    := TableInDic('DLD')
	Local lExpMot 	 := .F.
	Local lExistFav  := .F.
	Local cTpPessoa  := ''
	Local nY := 0
	//*****************************************************
	
	
	private  nRecDTR := ''
	private cRota 	 := ''
	private  nRecDTQ := ''
	
	DTQ->(dbSetOrder(2)) //Viagem
	If DTQ->(dbSeek(xFilial('DTQ')+cFilOri+cViagem))
	    // verifica se Status da viagem permite envio à PamCard
	    nRecDTQ := DTQ->(Recno())
	    If (DTQ->DTQ_STATUS == '1') .and. (nOpcx == 3) 
	    	Alert("Não é possível transmitir contrato para viagem com status Em Aberto! Operação Cancelada!")
			Return()
		elseif (DTQ->DTQ_STATUS == '9') .and. ((nOpcx == 3) .or. (nOpcx == 4))
	    	Alert("Não é possível transmitir contrato para viagem com status Cancelada! Operação Cancelada!")
			Return()
		EndIf					
	    
		//http://tdn.totvs.com/download/attachments/46075098/TMS_BT_Integracao_Pamcard_TEPSG8.pdf?version=1
		//Na inclusão do contrato no Sistema Pamcard® para viagem vazia ou viagem sem documentos as tags <viagem.carga.peso> 
		//e <viagem.documento.qtde> serão iguais a 1(um), < viagem.documentoN.tipo> igual a 5. 
		//As informações do remetente e destinatário serão originadas da tabela SM0, da filial em que estiver sendo 
		//realizada a operação, pois são informações obrigatórias. É importante que todos os campos da tabela SM0 
		//estejam preenchidos adequadamente: Nome, Endereço, Bairro, CEP, Código IBGE do Município.	    
	    
		// bloco não aplicável à PamCard conforme texto acima
		
		//If DTQ->DTQ_TIPVIA == StrZero( 2, Len( DTQ->DTQ_TIPVIA ) ) //Tipo Viagem 1=Normal;2=Vazia;3=Planejada;4=Socorro;5=Redespacho
		//	cOper := SuperGetMv('MV_OPREPOM',,"") //Código da Operação
		//EndIf

		If DTQ->DTQ_TIPVIA == StrZero( 2, Len( DTQ->DTQ_TIPVIA ) ) //Tipo Viagem 1=Normal;2=Vazia;3=Planejada;4=Socorro;5=Redespacho
			lViaVaz := .T.
		EndIf
			
		cRota := DTQ->DTQ_ROTA //variavel Private usada tbem na inclusao do contrato na pamcard (lPamIncCont)
		
		DTR->(dbSetOrder(1)) // Veículos da Viagem
		If DTR->(dbSeek(xFilial('DTR')+cFilOri+cViagem)) .and. !Empty(DTR->DTR_CODVEI) //localiza DTR e verifica se há veículo para a viagem
			nValFrete := U_CALVLFPG(cFilOri, cViagem) // calcula o valor do frete à pagar
			nRecDTR := DTR->(Recno())
			If nValFrete <> DTR->DTR_VALFRE
				If ! MsgYesNo("O Valor do Frete Agregado/Terceiro está com valor diferente: " + CRLF + "Antes: " + AllTrim(Str(DTR->DTR_VALFRE)) + CRLF + "Depois: " + AllTrim(Str(nValFrete)) + CRLF + "Altera para o Novo Valor?" )
					nValFrete := DTR->DTR_VALFRE	
				EndIf 
			Else
				nValFrete := DTR->DTR_VALFRE				
			EndIf
			 
			cCodVei := DTR->DTR_CODVEI
			cCodRb1	:= DTR->DTR_CODRB1
			cCodRb2	:= DTR->DTR_CODRB2
			If DTR->(ColumnPos("DTR_CODRB3")) > 0 .And. !Empty(DTR->DTR_CODRB3)
				cCodRb3	:= DTR->DTR_CODRB3
			EndIf
			cCodForn :=	DTR->DTR_CODFOR
			cLojForn :=	DTR->DTR_LOJFOR		
			SA2->(DbSetOrder(1)) // Cadastro de Fornecedores
			If SA2->(dbSeek(xFilial('SA2') + cCodForn + cLojForn))			
				If SA2->A2_MSBLQL == "1"
					Alert("Fornecedor (Veiculo) está bloqueado! Operação Cancelada!")
					Return()					
				EndIf
			Else
				Alert("Fornecedor (Veiculo) não encontrado! Operação Cancelada!")
				Return()
			EndIf			
			nTotEixo := DTR->DTR_QTDEIX
			If nTotEixo == 0 
				Alert("Quantidade de Eixos inválida! Operação Cancelada!")
				Return()
			ElseIf nTotEixo > 9
				Alert("A Quantidade Total de Eixos não pode ultrapassar 9! Operação Cancelada!")
				Return()
			EndIf
			DA3->(dbSetOrder(1)) //Veículos
			If DA3->(dbSeek(xFilial('DA3') + cCodVei)) 
				If DA3->DA3_ATIVO == "2" //1=Sim;2=Nao                                                                                                                     
					Alert("Cadastro de Veículo Bloqueado! Operação Cancelada!")
					Return()			
				EndIf	
				cFroVei := DA3->DA3_FROVEI	// 1=Propria;2=Terceiro;3=Agregado                                                                                                 	
				lFrotaProp := (DA3->DA3_FROVEI == '1') // testa se é frota própria
				If ! (cFroVei $ cAllowFro)
					Alert("Não é permitido gerar Contrato para este tipo de Frota! Operação Cancelada!")
					Return()
				EndIf				
			Else
				Alert("Cadastro do veículo/cavalo não encontrado! Operação Cancelada!")
				Return()
			EndIf
		Else
			Alert("Complemento de Viagem não localizada! Operação Cancelada!")
			Return()			 
		EndIf 
		
		//Validar se o trecho abaixo será realmente necessário (usado na REPOM) 
			SDG->(DbSetOrder(5))  //Movimento de Custo Transporte  -- se ja existe uma movimentacao de custo para ele, significa que ja foi gerado e baixado no SE2
			SDG->(DbSeek(xFilial("SDG") + cFilOri + cViagem + cCodVei))  
			While SDG->(!Eof()) .And. SDG->DG_FILIAL == xFilial('SDG') .And. SDG->DG_FILORI == cFilOri .And. SDG->DG_VIAGEM == cViagem .And.  SDG->DG_CODVEI == cCodVei
				If AllTrim(SDG->DG_CODDES) == AllTrim(cDesPdg) 
					lCalPdg := .F. 
					EXIT
				EndIF  
				SDG->(dbSkip()) 	
			Enddo 
		// até este ponto		

	Else
		Alert("Viagem não localizada! Operação Cancelada!")
		Return()
	Endif

	//Trecho de rotina extraída do TMSA310 - TMA310Oper
    //Posiciona na tabela de Complementos da viagem (Veiculo da viagem).    
	DTR->(DbSetOrder(1))
	If	DTR->(MsSeek(xFilial('DTR') + cFilOri + cViagem))  
		lRet := .T.                                                 				
		//Posiciona na tabela de veículos.    
	  	DA3->(DbSetOrder(1)) 
		DA3->(MsSeek(xFilial('DA3')+DTR->DTR_CODVEI))   
	   	lFrotaProp := (DA3->DA3_FROVEI == '1')
	    	
		aRetCNPJ   := PamCNPJEmp(cCodOpe, cFilOri) //Função para obter CNPJ da contrante e filial de origem 
	
	   If nOpcx == 3
	   		If !lFrotaProp

	   			DUP->(DbSetOrder(1)) //Motoristas da Viagem
				If DUP->(MsSeek(xFilial('DUP') + cFilOri + cViagem))
					//--Carrega as variaveis com o primeiro motorista informado, caso não existir o campo ou não existir um motorista principal será validado o primeiro motorista.
					cCodMot := DUP->DUP_CODMOT
					cIdOpe  := DUP->DUP_IDOPE
				EndIf

	   		/* PADRÃO SUBSTITUIDO PARA PEGAR SEMPRE O PRIMEIRO MOTORISTA, MESMO NÃO SENDO O PRINCIPAL 
				If FindFunction("PamCondut")
			   		lOk := PamCondut (cFilOri, cViagem)  //--Existindo o motorista principal carrega as variaveis com os dados deste. (Posiciona na DUP)
				EndIf

				If lOk
					cCodMot := DUP->DUP_CODMOT
					cIdOpe  := DUP->DUP_IDOPE
				Else
					DUP->(DbSetOrder(1))
					If DUP->(MsSeek(xFilial('DUP')+cFilOri + cViagem))
						//--Carrega as variaveis com o primeiro motorista informado, caso não existir o campo ou não existir um motorista principal será validado o primeiro motorista.
						cCodMot := DUP->DUP_CODMOT
						cIdOpe  := DUP->DUP_IDOPE
					EndIf
				EndIf	
			*/

				nQtdSaq:= DUP->DUP_QTDSAQ //Qtd. Saque
				nQtdTra:= DUP->DUP_QTDTRA //Qtd. Transferencia
									
				If lDTRQtdSaq 
					cIdOpe := TMSIDPAM(DTR->DTR_FILORI,DTR->DTR_VIAGEM,'2') //parcela de saldo - 3º parametro: 1=Adiantamento;2=Saldo Frete;3=Pedagio
					aForPag:= lTmsForPag(DTR->DTR_FILORI,DTR->DTR_VIAGEM)
					For nY:=1 to Len(aForPag) //Carrega array com todos os cartões da viagem
						If !Empty(aForPag[nY,4])
							If aForPag[nY,3] == '1' .And. Empty(aForPag[nY,5])
								cCodFor := DTR->DTR_CODFOR
								cLojFor := DTR->DTR_LOJFOR
							Else
								cCodFor := aForPag[nY,5]
								cLojFor := aForPag[nY,6]
							EndIf									
							If Ascan(aCartoes,{|x| x[1] == aForPag[nY,4]}) == 0
								Aadd(aCartoes,{aForPag[nY,4],cCodFor,cLojFor})
							EndIf
						EndIf
					Next nY
				EndIf
			EndIf

			//If lFechto //Se a rotina foi chamada no fechamento da viagem , faz a inclusão da viagem ou contrato no sistema Pamcard.					
				//If lFrotaProp //Se frota Propria faz a Inclusao da viagem no sistema Pamcard.
					//lRet:= PamIncViag(cFilOri, cViagem, aRetCNPJ)
				//Else //Se Terceiros ou Agregados faz a Inclusao do contrato no sistema Pamcard.                                     
					//Posiciona na tabela de veículos.    
					If Len(aCartoes)>0
						DA4->(DbSetOrder(1))
						If DA4->(MsSeek(xFilial('DA4')+cCodMot))
							For nY:= 1 to Len(aCartoes)
								aConsCard := {}
								AAdd(aConsCard,{'viagem.contratante.documento.numero',aRetCNPJ[1]})
								AAdd(aConsCard,{'viagem.unidade.documento.tipo'      ,aRetCNPJ[2]})
								AAdd(aConsCard,{'viagem.unidade.documento.numero'    ,aRetCNPJ[3]}) 
								AAdd(aConsCard,{'viagem.cartao.numero',AllTrim(aCartoes[nY,1]) } )
								lRet := PamFindCar(aConsCard, .T.,.T.,,,aCartoes[nY,2],aCartoes[nY,3])	
								If !lRet
									Exit
								Endif	
							Next nY
						EndIf

					ElseIf !Empty(cIdOpe) 
						//-- Montagem Array para Integração com PamCard
						AAdd(aConsCard,{'viagem.contratante.documento.numero',aRetCNPJ[1]})
						AAdd(aConsCard,{'viagem.unidade.documento.tipo'      ,aRetCNPJ[2]})
						AAdd(aConsCard,{'viagem.unidade.documento.numero'    ,aRetCNPJ[3]}) 
						AAdd(aConsCard,{'viagem.cartao.numero',AllTrim(cIdOpe) } )
						DA4->(DbSetOrder(1))
						If DA4->(MsSeek(xFilial('DA4')+cCodMot))
							lRet := PamFindCar(aConsCard, .T.)							
						EndIf	
						 
					EndIf
					If lRet 
						If AliasInDic("DJL") .And. DTR->(ColumnPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2" // DJL - CIOT por periodo x veiculo
							cQuery := " SELECT DJL_CIOT," 
							cQuery += "        DJL_CODVEI, "
							cQuery += "        DJL_DATINI, "
							cQuery += "        DJL_DATFIM, "
							cQuery += "        DJL_STATUS  "
							cQuery += " FROM " + RetSqlName("DJL") 
							cQuery += " WHERE  DJL_CODVEI = '"+DTR->DTR_CODVEI+"'" 
							cQuery += " AND    DJL_STATUS = '"+StrZero(1,Len(DJL->DJL_STATUS))+"'" 
							cQuery += " AND    DJL_DATINI <= '"+DtoS(dDataBase)+"'" 
							cQuery += " AND    DJL_DATFIM >= '"+DtoS(dDataBase)+"'" 
							cQuery += " AND    DJL_FILIAL = '" +xFilial("DJL") +"'"
							cQuery += " AND    D_E_L_E_T_ = ' '"

							cQuery := ChangeQuery(cQuery)
							
							cAliasQry := GetNextAlias()
							aAreaAux := GetArea()
							DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
							If (cAliasQry)->(!Eof() .And. !Empty(DJL_CIOT))
							    //TODO Revisar rotina abaixo para permitir CIOT por período 
								//lRet:= PamAltCont( (cAliasQry)->DJL_CIOT, cFilOri, cViagem, aRetCNPJ)
							Else
								lRet:= AmbIncCont( cFilOri, cViagem, aRetCNPJ)
							EndIf
							(cAliasQry)->(DbCloseArea())
							RestArea(aAreaAux)
						Else
							lRet:= AmbIncCont( cFilOri, cViagem, aRetCNPJ)
						EndIf
					EndIf	
				//EndIf
			//Else  //Se a rotina foi chamada no apontamento da operacao de saida da viagem, muda o Status da parcela do contrato ou da viagem no sistema Pamcard de pendente para liberada.
				If lFrotaProp //Se Frota Propria, verifica se existe parcela para a viagem no sistema Pamcard e muda o status para Liberada.
					//Modificar o status da parcela de pendente para liberada
					lRet := PamAltPaVg(cFilOri, cViagem, aRetCNPJ)
				Else //Apto da saida viagem terceiros/agregados.

					If lDTRQtdSaq 
						If DTR->DTR_QTDSAQ > 0 .And.  DTR->DTR_QTDTRA > 0  //Tratamento caso os campos criados recentemente estejam com conteudo vazio
							nQtdSaq:= DTR->DTR_QTDSAQ
							nQtdTra:= DTR->DTR_QTDTRA
						EndIf	
					EndIf
						
					cCodBan	:= PamCodBan(cCodMot, AllTrim(cIdOpe))
					nTxAdBan:= PamTaxTot(cCodBan, nQtdSaq, nQtdTra)
						
					nAdiFre := PamAdiFre(cFilOri, cViagem, DTR->DTR_CODVEI)
						
					If nAdiFre > 0  //Se existirem despesas que movimentam banco(Adiantamento).
						nAdiFre += nTxAdBan
						lRet:= PamLibPaAd(cFilOri, cViagem, aRetCNPJ, nAdiFre) //libera a parcela de adiantamento.
					EndIf
				EndIf
			//EndIf
		ElseIf nOpcx == 5 // -- Estorno do Fechamento da viagem ou Estorno do Apontamento da operação de saida no TMS
		/*	If lFechto  //Faz o Estorno da viagem ou do contrato no sistema Pamcard - Chamada no Fechamento da viagem no TMS
				If lFrotaProp //Faz o estorno da viagem no sistema Pamcard -- Fazer consulta para verificar se ja efetivou algum pagto de parcelas ou pedagio, nao estornar caso tenha efetivado.
					lRet := PamExcVge(cFilOri, cViagem, aRetCNPJ)
				Else //Faz o estorno do contrato no sistema Pamcard Fazer consulta para verificar se ja efetivou algum pagto de parcelas ou pedagio, nao estornar caso tenha efetivado.
					If DTR->(ColumnPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2" 
						lRet := PamAltCont( DTR->DTR_CIOT, cFilOri, cViagem, aRetCNPJ, .T.)
					Else
						lRet := PamExcCtr(cFilOri, cViagem, aRetCNPJ)
					EndIf
				EndIf
			Else
				If lFrotaProp //Faz o estorno da viagem no sistema Pamcard -- Fazer consulta para verificar se ja efetivou algum pagto de parcelas ou pedagio, nao estornar caso tenha efetivado.
					//Modifica o status da parcela de liberada para Pendente
					lRet := PamEstPaVg(cFilOri, cViagem, aRetCNPJ)
				ElseIf cFilAnt == cFilOri //indica estorno da primeira Saida da viagem
					//Faz o estorno do contrato no sistema Pamcard Fazer consulta para verificar se ja efetivou algum pagto de parcelas ou pedagio, nao estornar caso tenha efetivado.
					lRet := PamEstPaCt(cFilOri, cViagem, aRetCNPJ) //Modifica o status da parcela do adiantamento  de liberada para Bloqueada
				EndIf
			EndIf */
		EndIf
	Else 
		Aviso("Atenção", 'Nao existe complemento para a viagem.', {"Continuar"}  ) //Nao existe complemento para a viagem.
		lRet := .F.
	EndIf  

return


/*/-----------------------------------------------------------
{Protheus.doc} TmsForPag(cFilOri,cViagem,cTipPar)

Função para retornar as formas de pagamento da Viagem
@author Katia Bianchi

@since 19/06/2018
@version 1.0
-----------------------------------------------------------/*/
Static Function lTmsForPag(cFilOri,cViagem,cTipPar)

Local aArea     := GetArea()
Local cAliasQry := ""
Local cQuery    := ""
Local aRet		:= {}

Default cFilOri:= ""
Default cViagem:= ""
Default cTipPar:= ""

DTR->(DbSetOrder(1))
If DTR->(dbSeek(xFilial('DTR') + cFilOri + cViagem ))
    cAliasQry := GetNextAlias()
    cQuery      += " SELECT * " 
	cQuery      += " FROM " + RetSqlName ("DLD") + " DLD " 
	cQuery      +=  " WHERE DLD.DLD_FILIAL = '" + xFilial ("DLD") + "' " 
	cQuery      +=    " AND DLD.DLD_FILORI = '" + cFilOri + "' "
	cQuery      +=    " AND DLD.DLD_VIAGEM = '" + cViagem+ "' "
	If !Empty(cTipPar)
		cQuery  +=    " AND DLD.DLD_TIPPAR = '" + StrZero(cTipPar,Len(DLD->DLD_TIPPAR))  + "' "
    EndIf    
    cQuery      +=    " AND DLD.D_E_L_E_T_ = ' ' " 
    cQuery := ChangeQuery(cQuery)
    dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)
	While (cAliasQry)->( !Eof() )
	       
		Aadd(aRet,{(cAliasQry)->DLD_FORPAG,; // sempre será '1' - 1=Cartão;2=Deposito
	       	(cAliasQry)->DLD_TIPPAR,; // carregar como adiantamento ? (ver com fabio) 1=Adiantamento;2=Saldo Frete;3=Pedagio
	       	(cAliasQry)->DLD_RECEB,;  // Acredito que sempre motorista (ver com fabio) 1=Proprietario;2=Motorista
	       	(cAliasQry)->DLD_IDOPE,;  // trazer cIdOpe
	       	(cAliasQry)->DLD_CODFAV,; // Refere-se ao cadastro de fornecedores (SA2)
	       	(cAliasQry)->DLD_LOJFAV}) // 

	 	(cAliasQry)->( DbSkip() )
	EndDo
	(cAliasQry)->(DbCloseArea())
EndIf

RestArea(aArea)	
Return aRet 


/*
Funçã‡„o:    PamIncCont  Autor: Gilson da Silva         Data:16/01/2012
Descriçã‡„o: Inclusao do Contrato no Sistema Pamcard   	                 
Sintaxe:   PamIncCont
Uso:       No Fechamento da viagem.                                     
*/
static Function AmbIncCont(cFilOri, cViagem, aRetCNPJ)
Local cTipDoc    := Iif(DTQ->DTQ_SERTMS == "1", "11", "5") //Se a viagem for de coleta o tipo de docto sera 11-Ordem de Coleta, senão sera 5=Conhecimento.
Local cNatCarga  := ''
Local cQuery     := ''
Local cPlacaVei  := ''
Local cPlacaRb1  := ''
Local cPlacaRb2  := ''
Local cPlacaRb3  := ''
Local cAliasDUD  := ''
Local cAliasDT6  := ''
Local cAliasDOC  := ''
Local cTpPessoa  := ''
Local cPesoVge   := ''
Local cCodMun    := ''   
Local lCfUtSaldo := GetMv('MV_TMSCFUS',,'.F.') //Empresa configurada para Utilizar o Saldo do Cartão.
Local lUtilSaldo := GetMV('MV_TMSUTSL',,'.F.') // Utiliza o saldo do pedágio .
Local nFimCont   := GetMV('MV_FIMCONT',,0)    
Local lRet       := .T. 

Local nQtdDoc    := 0
Local nCont      := 0
Local nQtdVei    := 0
Local nAdiFre    := 0 
Local nValPdg	  := 0

Local aRet       := Array(3)
Local aFields    := {}
Local aAreaDTR   := DTR->(GetArea())
Local aAreaDUP   := DUP->(GetArea())
Local aAreaDA3   := DA3->(GetArea())
Local aAreaSA2   := SA2->(GetArea())
Local aAreaDTQ   := DTQ->(GetArea())
Local aAreaDA4   := DA4->(GetArea())
Local aAreaDEL   := DEL->(GetArea())
Local aAreaSA2_2

Local dFimContr  := dDataBase + nFimCont
Local lOk        := .F.                              
Local cCodOpe	 := '02'
Local aVeiculos  := {}                              
Local aPtoDca	 := {}                              

Local cParAdi    := '1'
Local cParTaxa   := '2'
Local aCodFav	 := {}
Local nQtdFav	 := 1
Local cCodFav	 := ''
Local cLojFav	 := ''
Local nX		 := 0                       
Local aFav		 := {} //Dados dos Favorecidos
Local lExistFav  := .F.
Local cIdCli	 := ""                                                                                  
Local lRespCart  := .F.	
Local nCount	 := 0
Local cCodBan	 := ""  
Local aTaxBan	 := {}                                                  
Local nTxAdBan	 := 0
Local lExpMot 	 := .F.
Local cCPFMot 	 := ''
Local aPrcPdgOP	 := {}
Local lCIOTPerio := .F.
Local lTabDLD    := TableInDic('DLD') //Formas de Pagamento
Local aForPag	 := {}	
Local cTipFav	 := ""
Local nPosFav	 := 0
Local nParcPedag := 0
Local cCartPedag := ''
Local lDTRTPSPDG := DTR->(ColumnPos("DTR_TPSPDG")) > 0 //em 04/02/2019 não consta este campo no SX3 da produção - Tipo Pagamento Pedagio = ExistCpo("SX5","MR"+M->DTR_TPSPDG)
																																		// tabela MR na SX5000 -> 1-DBTRANS/2-BRADESCO/3-REPOM/4-Sem Parar/Via Facil/5-PAMCARD
Local cTipPagPDG := ''
Local cIdOpe     := ""
Local nQtdSaq    := 0
Local nQtdTra    := 0
Local lDTRQtdSaq := DTR->(ColumnPos("DTR_QTDSAQ")) > 0 // em 04/02/2019 não consta este campo no SX3 da produção - Qtd. Saque
 
//Posiciona na tabela de Complementos da viagem (Veiculo da viagem).
DTR->(DbSetOrder(1))
If DTR->(!dbSeek(xFilial('DTR') + cFilOri + cViagem))
	Help( ' ', 1, 'TMSXFUNA24' ) //-- Complemento de viagem nao encontrado (DTR)
	Return .F.         
Else
	//cCodOpe := DTR->DTR_CODOPE               //Código da operadora chumbado em 02 - PamCard na definição da variável	
	lCIOTPerio := DTR->(ColumnPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2" // Campo não existe na SX3 em 04/02/2019
EndIf

//-- Quando utiliza CIOT por período, o id da parcela conterá o nro da viagem pois não pode ser duplicado na pamcard
If lCIOTPerio
    // TODO precisa revisar a função abaixo. Deixado para segundo momento por nao trabalhar CIOT por Período hoje.
	//cParAdi := PamIdAdto()
EndIf

nRecDTR := DTR->(Recno())	
//Posiciona na tabela de viagens
DTQ->(DbSetOrder(2))
If DTQ->(!dbSeek(xFilial('DTQ') + cFilOri + cViagem))
	Help(' ', 1, 'TMSXFUNA07') 	//-- Viagem nao encontrada (DTQ).
	Return .F.                        
Else
	cRotaVge := DTQ->DTQ_ROTA	
EndIf
nRecDTQ := DTQ->(Recno())	

//Posiciona na tabela de Motorista da viagem.
DUP->(DbSetOrder(1))
If DUP->(DbSeek(xFilial('DUP') + cFilOri + cViagem))
    lOk := .T.
	//lOk := PamCondut (cFilOri, cViagem)
EndIf

If lOk	
	//Posiciona na tabela de veículos.
	DA3->(DbSetOrder(1))
	DA3->(DbSeek(xFilial('DA3')+DTR->DTR_CODVEI))
	
	AAdd(aVeiculos,{ DTR->DTR_CODVEI, DTR->DTR_QTDEIX , DA3->DA3_ZEXSUS }) // CÓD.VEÍCULO, Quantidade de Eixos, Qt. Eixos na Volta
	
	//Posiciona na Tabela de Fornecedor do veículo
	SA2->(dbSetOrder(1))
	If !SA2->(DbSeek(xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR) )
		lRet := .F.
	EndIf

	If lRet
		cTpPessoa := Iif(SA2->A2_TIPO=="F", '2', '1') //F=Fisico;J=Juridico;X=Outros
		If lTabDLD .And. FindFunction('lTmsForPag')
			//Formas de Pagamento da viagem
			aForPag 	:= lTmsForPag(cFilOri,cViagem)
			lExpMot 	:= Ascan(aForPag, {|x|  x[3] == '2'}) > 0
			lExistFav 	:= Ascan(aForPag, {|x|  !Empty(x[5]) }) > 0
			
			If lExistFav
				nPosFav := Ascan(aForPag, {|x|  !Empty(x[5]) })
				cCodFav := aForPag[nPosFav][5]
				cLojFav := aForPag[nPosFav][6]
			Endif

				If lExpMot
					DA4->(DbSetOrder(1))
					If DA4->(MsSeek(xFilial("DA4")+DUP->DUP_CODMOT))
						cCPFMot := DA4->DA4_CGC
					EndIF
				EndIf

			aFav := PamQtdFav(lExistFav,lExpMot,aForPag,cCodOpe)
		Else
			/*	VERIFICA SE POSSUI FAVORECIDO NO VEICULO OU FORNECEDOR*/
			aCodFav := T250BSCFAV(DTR->DTR_CODVEI,DA3->DA3_CODFOR,DA3->DA3_LOJFOR)	// retorna o codigo do Favorecido 
					   //T250BscFav(DTR->DTR_CODVEI,DA3->DA3_CODFOR,DA3->DA3_LOJFOR)	// retorna o codigo do Favorecido 
			If !Empty(aCodFav)
				cCodFav := aCodFav[1][1]
				cLojFav := aCodFav[1][2]
				lExistFav := .T.
			EndIf
				DA4->(DbSetOrder(1))
				If DA4->(MsSeek(xFilial("DA4")+DUP->DUP_CODMOT))
					cCPFMot := DA4->DA4_CGC
				EndIF

			If cTpPessoa == '2'
				lExpMot := AllTrim(cCPFMot) <> AllTrim(SA2->A2_CGC) .AND. !Empty(cCPFMot)
			Else
					DDQ->(dbSetOrder(1)) //	Cartao Operadora de Frota
					If DDQ->(MsSeek(xFilial('DDQ')+DUP->DUP_IDOPE))
						lExpMot := AllTrim(cCPFMot) <> AllTrim(DDQ->DDQ_CGC) .AND. !Empty(cCPFMot)
					EndIf
				EndIf

			aFav := PamQtdFav(lExistFav,lExpMot,,cCodOpe) // não passa aForPag no terceiro parâmetro		
		EndIf	
		
		nQtdFav		:= Len(aFav)
		cPlacaVei  	:= StrTran(DA3->DA3_PLACA," ","")
		cPlacaVei   := StrTran(cPlacaVei,"-","")
		cNatCarga	:= PamVldCarg(cFilOri, cViagem)
		//TODO Validar tipo de carga (lotação/fracionada) antes de processar a rotina.
		
		AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
		AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
		AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )

		If cTpPessoa == '1'                                             
			AAdd (aFields,{'viagem.cartao.empresa.nome', AllTrim(SA2->A2_NOME)} )
			AAdd (aFields,{'viagem.cartao.empresa.cnpj', AllTrim(SA2->A2_CGC) } )				
		EndIf	
		
		AAdd (aFields,{'viagem.contrato.numero',cFilOri+cViagem})
		AAdd (aFields,{'viagem.favorecido.qtde',AllTrim(Str(nQtdFav))})
		
		For nX := 1 To Len(aFav)		
			If aFav[nX][1] == '2' //Se houver necessidade de enviar o Favorecido Posiciona no SA2 do mesmo.
				If !SA2->(dbSeek(xFilial('SA2')+cCodFav+cLojFav))
					Help(' ', 1, 'TMSA24071') //'Não foi encontrado o favorecido', 'no cadastro de fornecedor.'
					lRet := .F.
					Exit
				EndIf
			EndIf          
			If lRet          
				lRespCart := .F.
				If aFav[nX][1] <> '3' // se não for motorista 1=Proprietario;2=Favorecido;3=Motorista
					If !Empty(AllTrim(aFav[nX][3]))
						DDQ->(dbSetOrder(1))
						If DDQ->(dbSeek(xFilial('DDQ')+AllTrim(aFav[nX][3])))
							lRespCart := .T.
						EndIf
					EndIf	
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.tipo',AllTrim(Str(nX))})
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento.qtde', IIf(nx==1,'2','1')})  //Se for incluir o favorecido do veiculo ou fornecedor envia apenas um documento.
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento1.tipo', cTpPessoa})			
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento1.numero', Iif(lRespCart,AllTrim(DDQ->DDQ_CGC),AllTrim(SA2->A2_CGC))})
					If nX == 1 //Manda o RNTRC apenas do Proprietario do Veiculo
						AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento2.tipo', Iif(cTpPessoa== '1', '6', '5') })  //Se pessoa juridica o tipo de docto RNTRC eh igual a 6, senao o tipo de docto RNTRC eh igual a 5.
						AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento2.numero', AllTrim(SA2->A2_RNTRC)})
					EndIf
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.meio.pagamento', aFav[nX][2]})
					If aFav[nX][2] == '2'
						AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.banco'	 , AllTrim(SA2->A2_BANCO) 	})
						AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.agencia', AllTrim(SA2->A2_AGENCIA)})
						AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.numero' , AllTrim(SA2->A2_NUMCON)	})
						AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.tipo'	 , AllTrim(SA2->A2_TPCONTA)})
					Else
						AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.cartao.numero', AllTrim(aFav[nX][3])})
					EndIf			
				Else // se for motorista
						If Len(aFav) == 2
							cFavId := Alltrim(aFav[nX][1])
						Else
							cFavId := AllTrim(Str(nX))
						EndIf
						AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.tipo',cFavId})
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento.qtde','2'})
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento1.tipo','2'}) // CPF do motorista
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento1.numero', AllTrim(DA4->DA4_CGC)})
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento2.tipo','3'}) // RG do motorista
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento2.numero', AllTrim(DA4->DA4_RG)})
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento2.uf', AllTrim(DA4->DA4_RGEST)})
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.nome', AllTrim(DA4->DA4_NOME)})	  
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.data.nascimento', SubStr(DtoS(DA4->DA4_DATNAS),7,2) + '/' + SubStr(DtoS(DA4->DA4_DATNAS),5,2) + '/' + SubStr(DtoS(DA4->DA4_DATNAS),1,4) } )	  
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.endereco.logradouro', AllTrim(FisGetEnd(DA4->DA4_END)[1])})
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.endereco.numero', AllTrim(cValtoChar( FisGetEnd(DA4->DA4_END)[2]))})
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.endereco.bairro', AllTrim(DA4->DA4_BAIRRO)})
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.endereco.cidade.ibge', TMS120CDUF(DA4->DA4_EST, '1') + AllTrim(DA4->DA4_CODMUN) } )
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.endereco.cep', AllTrim(DA4->DA4_CEP)})
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.telefone.ddd', AllTrim(DA4->DA4_DDD)})
					AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.telefone.numero', AllTrim(StrTran(DA4->DA4_TEL,"-","")) } )
					
					If !Empty(aFav[nX][3])
						AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.meio.pagamento','1'})
						AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.cartao.numero', AllTrim(aFav[nX][3])})
					Else	
						aAreaSA2_2 := SA2->(GetArea())
						SA2->(dbSetOrder(1))
						If SA2->(DbSeek(xFilial("SA2")+DA4->DA4_FORNEC+DA4->DA4_LOJA) )
							AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.meio.pagamento','2'})	      
							AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.banco', AllTrim(SA2->A2_BANCO)+ Iif(SA2->(FieldPos('A2_DVCTA')>0),AllTrim(SA2->A2_DVCTA),"") })
							AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.agencia', AllTrim(SA2->A2_AGENCIA)})
							AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.numero', AllTrim(SA2->A2_NUMCON)	})
							AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.tipo', AllTrim(SA2->A2_TPCONTA)})
						Else
							Help(' ', 1, 'TMSA24072') //'Não foi encontrado o fornecedor do ', 'motorista no cadastro de fornecedor.'
							lRet := .F.
						EndIf
						RestArea(aAreaSA2_2)
					EndIf	  	
				EndIf
			EndIf	
		Next
	EndIf
	If lRet
		nQtdVei:= 1
		If !Empty(DTR->DTR_CODRB1)
			nQtdVei++
		EndIf
		
		If !Empty(DTR->DTR_CODRB2)
			nQtdVei++
		EndIf

		If !Empty(DTR->DTR_CODRB3)
			nQtdVei++
		EndIf

		AAdd (aFields,{'viagem.veiculo.qtde', cValToChar(nQtdVei)})
		AAdd (aFields,{'viagem.veiculo1.placa', AllTrim(cPlacaVei)})
		AAdd (aFields,{'viagem.veiculo1.rntrc', AllTrim(SA2->A2_RNTRC) })
		
		If !Empty(DTR->DTR_CODRB1)
				//Posiciona na tabela de veículos.
			DA3->(DbSetOrder(1))
			DA3->(DbSeek(xFilial('DA3')+DTR->DTR_CODRB1))
				
			AAdd(aVeiculos,{ DTR->DTR_CODRB1, 0 , DA3->DA3_ZEXSUS })
				
			//Posiciona na Tabela de Fornecedor do primeiro reboque
			SA2->(dbSetOrder(1))
			SA2->(DbSeek(xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR) )
				
			cPlacaRB1  := StrTran(DA3->DA3_PLACA," ","")
			cPlacaRB1  := StrTran(cPlacaRB1,"-","")
				
			AAdd (aFields,{'viagem.veiculo2.placa', AllTrim(cPlacaRB1)})
			AAdd (aFields,{'viagem.veiculo2.rntrc', AllTrim(SA2->A2_RNTRC)})
		EndIf
			
		If !Empty(DTR->DTR_CODRB2)
			//Posiciona na tabela de veículos.
			DA3->(DbSetOrder(1))
			DA3->(DbSeek(xFilial('DA3')+DTR->DTR_CODRB2))
			
			AAdd(aVeiculos,{ DTR->DTR_CODRB2, 0 , DA3->DA3_ZEXSUS })
				
			//Posiciona na Tabela de Fornecedor do segundo reboque
			SA2->(dbSetOrder(1))
			SA2->(DbSeek(xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR) )
				
			cPlacaRB2  := StrTran(DA3->DA3_PLACA," ","")
			cPlacaRB2  := StrTran(cPlacaRB2,"-","")
			
			AAdd (aFields,{'viagem.veiculo3.placa', AllTrim(cPlacaRB2)})
			AAdd (aFields,{'viagem.veiculo3.rntrc', AllTrim(SA2->A2_RNTRC) })
		EndIf
			
		If !Empty(DTR->DTR_CODRB3)
			//Posiciona na tabela de veículos.
			DA3->(DbSetOrder(1))
			DA3->(DbSeek(xFilial('DA3')+DTR->DTR_CODRB3))
			
			AAdd(aVeiculos,{ DTR->DTR_CODRB3, 0 , DA3->DA3_ZEXSUS })
				
			//Posiciona na Tabela de Fornecedor do terceiro reboque
			SA2->(dbSetOrder(1))
			SA2->(DbSeek(xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR) )
				
			cPlacaRB3  := StrTran(DA3->DA3_PLACA," ","")
			cPlacaRB3  := StrTran(cPlacaRB3,"-","")
			
			AAdd (aFields,{'viagem.veiculo4.placa', AllTrim(cPlacaRB3)})
			AAdd (aFields,{'viagem.veiculo4.rntrc', AllTrim(SA2->A2_RNTRC) })
		EndIf
		AAdd (aFields,{'viagem.veiculo.categoria', AllTrim(cValToChar( PamCatVeic(DTR->DTR_QTDEIX) ) ) })
		AAdd (aFields,{'viagem.data.partida', SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4) })
		If lCIOTPerio
			dFimContr := DTR->DTR_DTFMCI
		EndIf
		AAdd (aFields,{'viagem.data.termino', SubStr(DtoS(dFimContr),7,2) + '/' + SubStr(DtoS(dFimContr),5,2) + '/' + SubStr(DtoS(dFimContr),1,4) })
		
		nValPdg := DTR->DTR_VALPDG
			
		//-- Verifica se o cliente trabalha com rota ou com pontos de descarga para calculo de pedagio e envio do contrato
		If SuperGetMv("MV_PAMROTA",.F.,.T.)
			AAdd (aFields,{'viagem.rota.nome', AllTrim(DTQ->DTQ_ROTA) })  	
		Else                                                  
			PamPtoDca(@aFields, cFilOri, cViagem, @aPtoDca )
		If Posicione('DEG',1,xFilial('DEG')+cCodOpe,'DEG_CALPDG') == '1' //-- Calcula pela operadora
				//-- Retorna pontos de descarga da viagem                      
				nValPdg := TMSCalPdg(aVeiculos,cRotaVge,cCodOpe,,aPtoDca,,@aPrcPdgOP)
				If nValPdg > 0
					RecLock('DTR',.F.)
					DTR->DTR_VALPDG := nValPdg
					MsUnLock()
				EndIf
			EndIf	
		EndIf		
			
		If nValPdg > 0 .And. !lCIOTPerio
			If lDTRTPSPDG
				cTipPagPDG := DTR->DTR_TPSPDG
			Else
				cTipPagPDG := DUP->DUP_TPSPDG
			EndIf
			AAdd (aFields,{'viagem.pedagio.solucao.id', AllTrim(cTipPagPDG) })
			AAdd (aFields,{'viagem.pedagio.valor', StrTran( AllTrim(TransForm( nValPDG, '@E 999999999.99')), ',','.' ) })
				
			If cTipPagPDG == '5' //Pedagio pago pelo sistema Pamcard
				If Len(aForPag) > 0 // Se existir a tabela DLD
					If (nParcPedag := Ascan(aForPag, {|x|  x[2] == '3'})) > 0 //Se existir parcela de pedágio
						cCartPedag := Alltrim(aForPag[nParcPedag,4])
					ElseIf (nParcPedag := Ascan(aForPag, {|x|  x[2] == '2'})) > 0 //Se  não existir parcela de pedágio considera o cartão da parcela de saldo do frete
						cCartPedag := Alltrim(aForPag[ nParcPedag,4])
					Endif
					If Empty(cCartPedag) .And.  (nParcPedag := Ascan(aForPag, {|x|  x[2] == '1'})) > 0 //Se não encontrar cartão considera o cartão da parcela de adiantamento
							cCartPedag := Alltrim(aForPag[ nParcPedag,4])
					EndIf
				Else //Regra antiga
					cCartPedag := AllTrim(DUP->DUP_IDOPE)
				EndIf
			
			If Posicione('DEG',1,xFilial('DEG')+cCodOpe,'DEG_CALPDG') == '1' //-- Calcula pela operadora
					AAdd (aFields,{'viagem.pedagio.status.id', '1'})
					AAdd (aFields,{'viagem.pedagio.roteirizar', 'N'})
					AAdd (aFields,{'viagem.pedagio.obter.praca', 'N'})
					If lCfUtSaldo
						AAdd (aFields, {'viagem.pedagio.utiliza.saldo', Iif(lUtilSaldo == .T., 'S', 'N')} )
					EndIf
					AAdd (aFields,{'viagem.pedagio.cartao.numero', cCartPedag})
				Else
					AAdd (aFields,{'viagem.pedagio.status.id', '2'})
					AAdd (aFields,{'viagem.pedagio.roteirizar', 'N'})
					AAdd (aFields,{'viagem.pedagio.obter.praca', 'N'})
					If lCfUtSaldo
						AAdd (aFields, {'viagem.pedagio.utiliza.saldo', Iif(lUtilSaldo == .T., 'S', 'N')} )
					EndIf
					AAdd (aFields,{'viagem.pedagio.cartao.numero', cCartPedag})
		
					If !Empty(aPrcPdgOP)
						AAdd (aFields, {'viagem.pedagio.praca.qtde', cValToChar(Len(aPrcPdgOP))}) //CAMPO DE RETORNO. DEVIA SER ENVIADO????
						For nCount := 1 to Len(aPrcPdgOP)
							AAdd (aFields, {'viagem.pedagio.praca'+cValToChar(nCount)+'.id', cValToChar(aPrcPdgOP[nCount][1]) })
							AAdd (aFields, {'viagem.pedagio.praca'+cValToChar(nCount)+'.valor', cValToChar(aPrcPdgOP[nCount][2]) })
						Next nCount
					EndIf
				EndIf
			EndIf
		EndIf                                                                                                           
			
		AAdd(aFields,{'viagem.carga.natureza', AllTrim(cNatCarga)})
			
		If DTQ->DTQ_SERTMS == '1' //Viagem de coleta   
			//Somatoria do Peso da viagem  
			cQuery := " SELECT SUM(DT6_PESO) PESO "
			cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
			cQuery +=              RetSqlName("DT6") + " DT6, "
			cQuery +=              RetSqlName("DT5") + " DT5, "
			cQuery +=              RetSqlName("DUE") + " DUE, "
			cQuery +=              RetSqlName("SA1") + " SA1R, "
			cQuery +=              RetSqlName("SA1") + " SA1D "
			cQuery += " WHERE DUD.DUD_FILIAL = '" + xFilial("DUD")+"'"
			cQuery += " AND DUD.DUD_FILORI = '" + cFilOri+"'"
			cQuery += " AND DUD.DUD_VIAGEM = '" + cViagem + "'"
			cQuery += " AND DUD.DUD_STATUS <> '9' "
			cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
			cQuery += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
			cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
			cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
			cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
			cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
			cQuery += " AND DT5.DT5_FILIAL = '" + xFilial("DT5") + "'"
			cQuery += " AND DT5.DT5_FILDOC = DT6.DT6_FILDOC"
			cQuery += " AND DT5.DT5_DOC = DT6.DT6_DOC"
			cQuery += " AND DT5.DT5_SERIE = DT6.DT6_SERIE"
			cQuery += " AND DT5.D_E_L_E_T_ = ' ' "  
			cQuery += " AND DUE.DUE_FILIAL = '" + xFilial("DUE")+"'""
			cQuery += " AND DUE.DUE_CODSOL = DT5_CODSOL "
			cQuery += " AND DUE.D_E_L_E_T_ = ' ' "  
			cQuery += " AND SA1R.A1_FILIAL = '" + xFilial("SA1")+"'"
			cQuery += " AND SA1R.A1_COD    = DUE_CODCLI "
			cQuery += " AND SA1R.A1_LOJA   = DUE_LOJCLI "  
			cQuery += " AND SA1R.A1_TIPO <> 'X' "
			cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
			cQuery += " AND SA1D.A1_FILIAL = '" + xFilial("SA1")+"'"  
			cQuery += " AND SA1D.A1_COD    = DT5_CLIDES "
			cQuery += " AND SA1D.A1_LOJA   = DT5_LOJDES "  
			cQuery += " AND SA1D.A1_TIPO   <> 'X' "
			cQuery += " AND SA1D.D_E_L_E_T_ = ' '
			
			cQuery := ChangeQuery(cQuery)
			
			cAliasDT6 := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDT6,.F.,.T.)
				
			cPesoVge := Iif( (cAliasDT6)->PESO == 0, '1',  AllTrim(TransForm( (cAliasDT6)->PESO, PesqPict('DT6','DT6_VALFRE'))) )
			cPesoVge := StrTran(cPesoVge, '.','')
			cPesoVge := StrTran(cPesoVge, ',','.')
			(cAliasDT6)->(DbCloseArea())
				
			//Quantidade de documentos da viagem
			cQuery := " SELECT COUNT(DUD_DOC) QTDDOC "
			cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
			cQuery +=              RetSqlName("DT6") + " DT6, "
			cQuery +=              RetSqlName("DT5") + " DT5, "
			cQuery +=              RetSqlName("DUE") + " DUE, "
			cQuery +=              RetSqlName("SA1") + " SA1R, "
			cQuery +=              RetSqlName("SA1") + " SA1D "
			cQuery += " WHERE DUD.DUD_FILIAL = '"+xFilial("DUD")+"'"
			cQuery += " AND DUD.DUD_FILORI = '"+cFilOri+"'"
			cQuery += " AND DUD.DUD_VIAGEM = '"+cViagem+"'"
			cQuery += " AND DUD.DUD_STATUS <> '9' "
			cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
			cQuery += " AND DT6.DT6_FILIAL = '"+xFilial("DT6") + "'"
			cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
			cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
			cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
			cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
			cQuery += " AND DT5.DT5_FILIAL = '"+xFilial("DT5") + "'"
			cQuery += " AND DT5.DT5_FILDOC = DT6.DT6_FILDOC"
			cQuery += " AND DT5.DT5_DOC = DT6.DT6_DOC"
			cQuery += " AND DT5.DT5_SERIE = DT6.DT6_SERIE"
			cQuery += " AND DT5.D_E_L_E_T_ = ' ' "  
			cQuery += " AND DUE.DUE_FILIAL = '"+xFilial("DUE")+"'""
			cQuery += " AND DUE.DUE_CODSOL = DT5_CODSOL "
			cQuery += " AND DUE.D_E_L_E_T_ = ' ' "  
			cQuery += " AND SA1R.A1_FILIAL = '"+xFilial("SA1")+"'"
			cQuery += " AND SA1R.A1_COD    = DUE_CODCLI "
			cQuery += " AND SA1R.A1_LOJA   = DUE_LOJCLI "    
			cQuery += " AND SA1R.A1_TIPO <> 'X' "
			cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
			cQuery += " AND SA1D.A1_FILIAL = '"+xFilial("SA1")+"'"  
			cQuery += " AND SA1D.A1_COD    = DT5_CLIDES "
			cQuery += " AND SA1D.A1_LOJA   = DT5_LOJDES " 
			cQuery += " AND SA1D.A1_TIPO   <> 'X' " 
			cQuery += " AND SA1D.D_E_L_E_T_ = ' '
			
			cQuery := ChangeQuery(cQuery)
				
			cAliasDUD := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDUD,.F.,.T.) 
			nQtdDoc := (cAliasDUD)->QTDDOC
			(cAliasDUD)->(DbCloseArea()) 
				
			//Seleciona os documentos da viagem                                                                                          
			cQuery := " SELECT DUD_FILDOC, DUD_DOC, DUD_SERIE, DT6_QTDVOL, SA1R.A1_PESSOA PESSOAREM, SA1R.A1_EST ESTREM, SA1R.A1_COD_MUN COD_MUNREM, "
			cQuery += " SA1R.A1_CGC CGCREM, SA1R.A1_NOME NOMEREM, SA1R.A1_END ENDEREM, SA1R.A1_BAIRRO BAIRROREM , SA1R.A1_CEP CEPREM,"
			cQuery += " SA1D.A1_PESSOA PESSOADES, SA1D.A1_EST ESTDES, SA1D.A1_COD_MUN COD_MUNDES, SA1D.A1_CGC CGCDES, SA1D.A1_NOME NOMEDES, "
			cQuery += "  SA1D.A1_END ENDDES, SA1D.A1_BAIRRO BAIRRODES, SA1D.A1_CEP CEPDES "
			cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
			cQuery +=              RetSqlName("DT6") + " DT6, "
			cQuery +=              RetSqlName("DT5") + " DT5, "
			cQuery +=              RetSqlName("DUE") + " DUE, "
			cQuery +=              RetSqlName("SA1") + " SA1R, "
			cQuery +=              RetSqlName("SA1") + " SA1D "
			cQuery += " WHERE DUD.DUD_FILIAL = '"+xFilial("DUD")+"'"
			cQuery += " AND DUD.DUD_FILORI = '"+cFilOri+"'"
			cQuery += " AND DUD.DUD_VIAGEM = '"+cViagem+"'"
			cQuery += " AND DUD.DUD_STATUS <> '9' "
			cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
			cQuery += " AND DT6.DT6_FILIAL = '"+xFilial("DT6") + "'"
			cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
			cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
			cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
			cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
			cQuery += " AND DT5.DT5_FILIAL = '"+xFilial("DT5") + "'"
			cQuery += " AND DT5.DT5_FILDOC = DT6.DT6_FILDOC"
			cQuery += " AND DT5.DT5_DOC = DT6.DT6_DOC"
			cQuery += " AND DT5.DT5_SERIE = DT6.DT6_SERIE"
			cQuery += " AND DT5.D_E_L_E_T_ = ' ' "  
			cQuery += " AND DUE.DUE_FILIAL = '"+xFilial("DUE")+"'""
			cQuery += " AND DUE.DUE_CODSOL = DT5_CODSOL "
			cQuery += " AND DUE.D_E_L_E_T_ = ' ' "  
			cQuery += " AND SA1R.A1_FILIAL = '"+xFilial("SA1")+"'"
			cQuery += " AND SA1R.A1_COD    = DUE_CODCLI "
			cQuery += " AND SA1R.A1_LOJA   = DUE_LOJCLI "    
			cQuery += " AND SA1R.A1_TIPO <> 'X' "
			cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
			cQuery += " AND SA1D.A1_FILIAL = '"+xFilial("SA1")+"'"  
			cQuery += " AND SA1D.A1_COD    = DT5_CLIDES "
			cQuery += " AND SA1D.A1_LOJA   = DT5_LOJDES " 
			cQuery += " AND SA1D.A1_TIPO   <> 'X' " 
			cQuery += " AND SA1D.D_E_L_E_T_ = ' '    
			cQuery += " ORDER BY DUD_DOC, DUD_SERIE
			cQuery := ChangeQuery(cQuery)
			
			cAliasDOC := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDOC,.F.,.T.) 
			  
		Else//Viagens de Transferencia e Entrega
				
			//Somatoria do Peso da viagem      
			cQuery := " SELECT SUM(DT6_PESO) PESO "
			cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
			cQuery +=              RetSqlName("DT6") + " DT6, "
			cQuery +=              RetSqlName("SA1") + " SA1R, "
			cQuery +=              RetSqlName("SA1") + " SA1D, "
			cQuery += " WHERE DUD.DUD_FILIAL = '" + xFilial("DUD")+"'"
			cQuery += " AND DUD.DUD_FILORI = '" + cFilOri+"'"
			cQuery += " AND DUD.DUD_VIAGEM = '" + cViagem+"'"
			cQuery += " AND DUD.DUD_STATUS <> '9' "
			cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
			cQuery += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
			cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
			cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
			cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
			cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
			cQuery += " AND SA1R.A1_FILIAL = '" + xFilial("SA1")+"'"  
			cQuery += " AND SA1R.A1_COD  = DT6.DT6_CLIREM "
			cQuery += " AND SA1R.A1_LOJA = DT6.DT6_LOJREM "  
			cQuery += " AND SA1R.A1_TIPO <> 'X' "
			cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "   
			cQuery += " AND SA1D.A1_FILIAL = '" + xFilial("SA1")+"'"  
			cQuery += " AND SA1D.A1_COD    = DT6.DT6_CLIDES "
			cQuery += " AND SA1D.A1_LOJA   = DT6.DT6_LOJDES "  
			cQuery += " AND SA1D.A1_TIPO <> 'X' "
			cQuery += " AND SA1D.D_E_L_E_T_ = ' ' "    
			cQuery := ChangeQuery(cQuery)
			
			cAliasDT6 := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDT6,.F.,.T.)
			
			cPesoVge := Iif( (cAliasDT6)->PESO == 0, '1',  AllTrim(TransForm( (cAliasDT6)->PESO, PesqPict('DT6','DT6_VALFRE'))) )
			cPesoVge := StrTran(cPesoVge, '.','')
			cPesoVge := StrTran(cPesoVge, ',','.')  
			(cAliasDT6)->(DbCloseArea())
				
			//Quantidade de documentos da viagem
			cQuery := " SELECT COUNT(DUD_DOC) QTDDOC  "
			cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
			cQuery +=              RetSqlName("DT6") + " DT6, "
			cQuery +=              RetSqlName("SA1") + " SA1R, "
			cQuery +=              RetSqlName("SA1") + " SA1D, "
			cQuery += " WHERE DUD.DUD_FILIAL = '" + xFilial("DUD")+"'"
			cQuery += " AND DUD.DUD_FILORI = '" + cFilOri+"'"
			cQuery += " AND DUD.DUD_VIAGEM = '" + cViagem+"'"
			cQuery += " AND DUD.DUD_STATUS <> '9' "
			cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
			cQuery += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
			cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
			cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
			cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
			cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
			cQuery += " AND SA1R.A1_FILIAL = '" + xFilial("SA1")+"'"  
			cQuery += " AND SA1R.A1_COD  = DT6.DT6_CLIREM "
			cQuery += " AND SA1R.A1_LOJA = DT6.DT6_LOJREM "  
			cQuery += " AND SA1R.A1_TIPO <> 'X' "
			cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "   
			cQuery += " AND SA1D.A1_FILIAL = '" + xFilial("SA1")+"'"  
			cQuery += " AND SA1D.A1_COD    = DT6.DT6_CLIDES "
			cQuery += " AND SA1D.A1_LOJA   = DT6.DT6_LOJDES "  
			cQuery += " AND SA1D.A1_TIPO <> 'X' "
			cQuery += " AND SA1D.D_E_L_E_T_ = ' ' "    
			
			cQuery := ChangeQuery(cQuery)
			
			cAliasDUD := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDUD,.F.,.T.) 
			nQtdDoc := (cAliasDUD)->QTDDOC
			(cAliasDUD)->(DbCloseArea()) 
			
			//Seleciona os documentos da viagem
			cQuery := " SELECT DUD_FILDOC, DUD_DOC, DUD_SERIE, DT6_QTDVOL, SA1R.A1_PESSOA PESSOAREM, SA1R.A1_EST ESTREM, SA1R.A1_COD_MUN COD_MUNREM, "
			cQuery += " SA1R.A1_CGC CGCREM, SA1R.A1_NOME NOMEREM, SA1R.A1_END ENDEREM, SA1R.A1_BAIRRO BAIRROREM , SA1R.A1_CEP CEPREM,"
			cQuery += " SA1D.A1_PESSOA PESSOADES, SA1D.A1_EST ESTDES, SA1D.A1_COD_MUN COD_MUNDES, SA1D.A1_CGC CGCDES, SA1D.A1_NOME NOMEDES, "
			cQuery += " SA1D.A1_END ENDDES, SA1D.A1_BAIRRO BAIRRODES, SA1D.A1_CEP CEPDES "
			cQuery += " FROM " + RetSqlName("DUD") + " DUD, "
			cQuery +=            RetSqlName("DT6") + " DT6, "
			cQuery +=            RetSqlName("SA1") + " SA1R, "
			cQuery +=            RetSqlName("SA1") + " SA1D "
			cQuery += " WHERE DUD.DUD_FILIAL = '"+xFilial("DUD")+"'"
			cQuery += " AND DUD.DUD_FILORI = '"+cFilOri+"'"
			cQuery += " AND DUD.DUD_VIAGEM = '"+cViagem+"'"
			cQuery += " AND DUD.DUD_STATUS <> '9' "
			cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
			cQuery += " AND DT6.DT6_FILIAL = '"+xFilial("DT6") + "'"
			cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
			cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
			cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
			cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
			cQuery += " AND SA1R.A1_FILIAL = '"+xFilial("SA1")+"'"
			cQuery += " AND SA1R.A1_COD    = DT6.DT6_CLIREM "
			cQuery += " AND SA1R.A1_LOJA   = DT6.DT6_LOJREM "    
			cQuery += " AND SA1R.A1_TIPO <> 'X' "
			cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
			cQuery += " AND SA1D.A1_FILIAL = '"+xFilial("SA1")+"'"  
			cQuery += " AND SA1D.A1_COD    = DT6.DT6_CLIDES "
			cQuery += " AND SA1D.A1_LOJA   = DT6.DT6_LOJDES " 
			cQuery += " AND SA1D.A1_TIPO   <> 'X' " 
			cQuery += " AND SA1D.D_E_L_E_T_ = ' '    
			cQuery += " ORDER BY DUD_DOC, DUD_SERIE
			cQuery := ChangeQuery(cQuery)
			
			cAliasDOC := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDOC,.F.,.T.) 
		EndIf		
		
		AAdd (aFields,{'viagem.carga.peso', cPesoVge })  //Peso da viagem
		AAdd (aFields,{'viagem.documento.qtde', Iif(nQtdDoc == 0, '1', AllTrim(Str(nQtdDoc)) )})//Quantidade de doctos.   
			
		If nQtdDoc > 0  
			(cAliasDOC)->(dbGoTop()) 
				
			nCont := 0
			While (cAliasDOC)->(!Eof())
		
				nCont++
						
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.tipo', cTipDoc})//Se Coleta = 11 -ordem de coleta  se transferencia ou entrega = 5=conhecimento
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.numero',  AllTrim((cAliasDOC)->DUD_FILDOC)+"-"+AllTrim((cAliasDOC)->DUD_DOC)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.serie', AllTrim((cAliasDOC)->DUD_SERIE)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.quantidade', AllTrim(cValToChar((cAliasDOC)->DT6_QTDVOL))})
					
				//Informacoes do Remetente
				cTpPessoa := Iif((cAliasDOC)->PESSOAREM=="F", '2', '1')
		  		cCodMun   := TMS120CDUF((cAliasDOC)->ESTREM, '1') + AllTrim((cAliasDOC)->COD_MUNREM)
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal.qtde', '2'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.tipo', '1'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.tipo', AllTrim(cTpPessoa)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.numero', AllTrim((cAliasDOC)->CGCREM)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.nome', SubStr(AllTrim((cAliasDOC)->NOMEREM),1,40)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.logradouro', SubStr(AllTrim((cAliasDOC)->ENDEREM),1,40)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.numero', '01'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.bairro', Substr(AllTrim((cAliasDOC)->BAIRROREM),1,30) })
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cidade.ibge', AllTrim(cCodMun)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cep', AllTrim((cAliasDOC)->CEPREM)})
							
				//Informacoes do Destinatario  
				cTpPessoa := Iif((cAliasDOC)->PESSOADES=="F", '2', '1')
				cCodMun   := 	TMS120CDUF((cAliasDOC)->ESTDES, '1') + AllTrim((cAliasDOC)->COD_MUNDES)
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.tipo', '2'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.tipo', AllTrim(cTpPessoa) })
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.numero', AllTrim((cAliasDOC)->CGCDES)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.nome', SubStr(AllTrim((cAliasDOC)->NOMEDES),1,40) })
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.logradouro', SubStr(AllTrim((cAliasDOC)->ENDDES),1,40) })
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.numero', '01'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.bairro', SubStr(AllTrim((cAliasDOC)->BAIRRODES),1,40) })
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cidade.ibge', AllTrim(cCodMun)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cep', AllTrim((cAliasDOC)->CEPDES)})
			
				(cAliasDOC)->(DbSkip())
			EndDo 
		Else   //Viagem vazia ou viagem sem informacao dos documentos.
			nCont := 1
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.tipo', '5'})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.numero',  'Nao Declarado'}) 
				
			//Informacoes da Transportadora
			cCodMun   := AllTrim(SM0->M0_CODMUN)
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal.qtde', '2'})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.tipo', '1'})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.tipo', '1'})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.numero', AllTrim(SM0->M0_CGC)})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.nome', SubStr(AllTrim(SM0->M0_NOMECOM),1,40)})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.logradouro', SubStr(AllTrim(SM0->M0_ENDCOB),1,40)})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.numero', '01'})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.bairro', Substr(AllTrim(SM0->M0_BAIRCOB),1,30) })
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cidade.ibge', AllTrim(cCodMun)})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cep', AllTrim(SM0->M0_CEPCOB)})
						
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.tipo', '2'})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.tipo', '1' })
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.numero', AllTrim(SM0->M0_CGC)})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.nome', SubStr(AllTrim(SM0->M0_NOMECOM),1,40) })
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.logradouro', SubStr(AllTrim(SM0->M0_ENDCOB),1,40) })
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.numero', '01'})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.bairro', SubStr(AllTrim(SM0->M0_BAIRCOB),1,40) })
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cidade.ibge', AllTrim(cCodMun)})
			AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cep', AllTrim(SM0->M0_CEPCOB)})
		EndIf	
		(cAliasDOC)->(DbCloseArea()) 
				
		DTR->(dbGoTo(nRecDTR))
		nAdiFre := PamAdiFre(cFilOri, cViagem, DTR->DTR_CODVEI, .F. )
			
		cIdOpe:= DUP->DUP_IDOPE
		nQtdSaq:= DUP->DUP_QTDSAQ
		nQtdTra:= DUP->DUP_QTDTRA

		If lDTRQtdSaq 
			cIdOpe := TMSIDPAM(DTR->DTR_FILORI,DTR->DTR_VIAGEM,'2')  //Tipo Parcela do Pagamento da Viagem
			If DTR->DTR_QTDSAQ > 0 .And.  DTR->DTR_QTDTRA > 0  //Tratamento caso os campos criados recentemente estejam com conteudo vazio
				nQtdSaq:= DTR->DTR_QTDSAQ
				nQtdTra:= DTR->DTR_QTDTRA
			EndIf	
		EndIf
		
			cCodBan		:= PamCodBan(DUP->DUP_CODMOT, cIdOpe)
				If nAdiFre > 0 
			nTxAdBan	:= PamTaxTot(cCodBan, nQtdSaq, nQtdTra)
			EndIf
				
			//-- Quando tem taxa de banco, divide adiantamento da taxa de banco
			If lCIOTPerio .And. !Empty(nTxAdBan) .And. !Empty(nAdiFre)
				AAdd (aFields,{'viagem.parcela.qtde', '2'})
			Else
				AAdd (aFields,{'viagem.parcela.qtde', '1'})
			EndIf
		
			AAdd (aFields,{'viagem.parcela1.efetivacao.tipo', '2'})//Efetivacao automatica
		
			If !lCIOTPerio
				nAdiFre += nTxAdBan
			EndIf
		
			If nAdiFre + nTxAdBan == 0
				AAdd (aFields,{'viagem.parcela1.valor', '1.00'}) //Informar o Valor de R$ 1.00 - Normalmente para viagem que tera contrato por periodo, esse valor eh necessario para que o sistema Pamcard nao finaize a viagem.
			ElseIf !Empty(nAdiFre)
				AAdd (aFields,{'viagem.parcela1.valor', StrTran( AllTrim(TransForm( nAdiFre , '@E 999999999.99')), ',','.' )})
			ElseIf !Empty(nTxAdBan)
				AAdd (aFields,{'viagem.parcela1.valor', StrTran( AllTrim(TransForm( nTxAdBan , '@E 999999999.99')), ',','.' )})
			EndIf
			
			If FindFunction('TmsFavPar')
				cTipFav := TmsFavPar(aForPag,lExistFav,nQtdFav,"1") //Adiantamento
			Else
				If nQtdFav > 1
					cTipFav := '2'
				Else
					cTipFav := '1'
				EndIf
			EndIf
			
			AAdd (aFields,{'viagem.parcela1.subtipo', '1'}) //1=Adiantamento
			AAdd (aFields,{'viagem.parcela1.status.id', '1'})//Pendente
			AAdd (aFields,{'viagem.parcela1.data', SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4)})
			AAdd (aFields,{'viagem.parcela1.favorecido.tipo.id', cTipFav })//Se existir favorecido manda a parcela para o subcontratante.
			AAdd (aFields,{'viagem.parcela1.numero.cliente', cParAdi})//Adiantamento
			//-- Quando tem taxa de banco, divide adiantamento da taxa de banco
			If lCIOTPerio .And. !Empty(nTxAdBan) .And. !Empty(nAdiFre)
				AAdd (aFields,{'viagem.parcela2.efetivacao.tipo', '2'})//Efetivacao automatica
				AAdd (aFields,{'viagem.parcela2.valor', StrTran( AllTrim(TransForm( nTxAdBan , '@E 999999999.99')), ',','.' )})
				AAdd (aFields,{'viagem.parcela2.subtipo', '1'}) //1=Adiantamento
				AAdd (aFields,{'viagem.parcela2.status.id', '1'})//Pendente
				AAdd (aFields,{'viagem.parcela2.data', SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4)})
				AAdd (aFields,{'viagem.parcela2.favorecido.tipo.id', cTipFav })//Se existir favorecido manda a parcela para o subcontratante.
				AAdd (aFields,{'viagem.parcela2.numero.cliente', cParTaxa})//Taxa 
			EndIf
			
			nAdiFre := PamAdiFre(cFilOri, cViagem, DTR->DTR_CODVEI, .F. )
			If nAdiFre > 0 //Existe Adiantamento de Frete
				AAdd (aFields,{'viagem.frete.valor.bruto', StrTran( AllTrim(TransForm( nAdiFre, '@E 999999999.99')), ',','.' )})
			Else //Informar o Valor de R$ 1.00
				AAdd (aFields,{'viagem.frete.valor.bruto', '1.00'})
			EndIf
			
				If !Empty(cCodBan) .And. nAdiFre > 0 
		
			nQtdTaf := nQtdSaq + nQtdTra
			aTaxBan := PamTaxBan(cCodBan, nQtdSaq, nQtdTra)	
					If !Empty(aTaxBan)
						AAdd (aFields,{'viagem.frete.item.qtde', AllTrim(Str(Len(aTaxBan)))})
						For nCount := 1 to Len(aTaxBan)
							//aTaxBan[1] DJB_CODBAN
							//aTaxBan[2] DJB_TARIFA
							//aTaxBan[3] DJB_CODTAF
							//aTaxBan[4] VALOR
							//aTaxBan[5] QTDTARIFA
							AAdd (aFields,{'viagem.frete.item'+cValToChar(nCount)+'.tipo', aTaxBan[nCount][3]  })
							AAdd (aFields,{'viagem.frete.item'+cValToChar(nCount)+'.tarifa.quantidade', AllTrim(Str(aTaxBan[nCount][5])) })
							AAdd (aFields,{'viagem.frete.item'+cValToChar(nCount)+'.valor', StrTran( AllTrim(TransForm(aTaxBan[nCount][4], '@E 999999999.99')), ',','.' )})
						Next nCount
					EndIf
				Else
					AAdd (aFields,{'viagem.frete.item.qtde', '0'})
				EndIf
			
			If DTQ->(FieldPos("DTQ_IDCLI")) > 0 .And. !Empty(DTQ->DTQ_IDCLI)
				cIdCli := AllTrim(DTQ->DTQ_IDCLI) 
			EndIf
				
			lRet := PamInsCont(aFields, @aRet, cIdCli) //Chamada da Função
			If lRet .And. nValPdg > 0 .And. lCIOTPerio
			//-- Para CIOT por período, o pedágio será gerado em viagem à parte na Pamcard, por limitações do sistema deles.
			    //TODO fazer o tratamento futuro para CIOT por Período
				//lRet := PamIncViag(cFilOri, cViagem, aRetCNPJ, .T.) 
			EndIf
		
		
		If lRet        
			DTR->(dbGoTo(nRecDTR))
			RecLock('DTR',.F.)
			DTR->DTR_CIOT   := aRet[1]  //Retorno do sistema Pamcard com o nr do CIOT - viagem.antt.ciot.numero		
			MsUnLock()
		
			DTQ->(dbGoTo(nRecDTQ))
			RecLock('DTQ',.F.)
			DTQ->DTQ_IDOPE  := aRet[2]  //Retorno do Sistema Pamcard  - viagem.id
			If DTQ->(FieldPos("DTQ_IDCLI")) > 0
				DTQ->DTQ_IDCLI := aRet[3]  //Retorno do Sistema Pamcard  - viagem.id.cliente
			EndIf
			MsUnLock()
			
			If TableInDic("DJL") .And. DTR->DTR_TPCIOT == '2'
				RecLock("DJL",.T.)
				DJL_FILIAL := xFilial("DJL")
				DJL_CIOT   := DTR->DTR_CIOT
				DJL_CODVEI := DTR->DTR_CODVEI
				DJL_DATINI := dDataBase
				DJL_DATFIM := DTR->DTR_DTFMCI
				DJL_DATFEC := CtoD('')
				DJL_STATUS := '1'
				DJL->(MsUnLock())
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aAreaDTR)
RestArea(aAreaDUP)
RestArea(aAreaDA3)
RestArea(aAreaSA2)
RestArea(aAreaDTQ)
RestArea(aAreaDA4)
RestArea(aAreaDEL)

FwFreeObj(aRet	 	)
FwFreeObj(aFields	)
FwFreeObj(aAreaDTR	)
FwFreeObj(aAreaDUP	)
FwFreeObj(aAreaDA3	)
FwFreeObj(aAreaSA2	)
FwFreeObj(aAreaDTQ	)
FwFreeObj(aAreaDA4	)
FwFreeObj(aAreaDEL	)
Return lRet
