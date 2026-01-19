#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} REPOM
Integração de Contrato Carreteiro com a Repom
@author Fabio S. Assarice	
@since 20/02/2018
@version P12.1.17
@return N/A
@description - Faz o envio e retorno de XML do contrato carreteiro com a Repom, uma vez que na versão 12 a Totvs não conseguiu deixar funcionando esta rotina. 
/*/

user function REPOM(cFilOri,cViagem,nOpcx)
	Local	aArea		:=	GetArea()
	Local	aAreaDTY	:= 	DTY->(GetArea())
	Local	aAreaDTR	:= 	DTR->(GetArea())
	Local	aAreaDTQ	:= 	DTQ->(GetArea())
	Local	aAreaDA3	:= 	DA3->(GetArea())
	Local	aAreaDA4	:= 	DA4->(GetArea())
	Local	aAreaSA2	:= 	SA2->(GetArea())
	Local	aAreaSA1	:= 	SA1->(GetArea())
	Local	aAreaDTC	:= 	DTC->(GetArea())
	Local	aAreaSDG	:= 	SDG->(GetArea())
	Local	aAreaDEG	:= 	DEG->(GetArea())
	Local	aAreaDT6	:= 	DT6->(GetArea())
	Local	aAreaDUM	:= 	DUM->(GetArea())
	Local	aAreaDUD	:= 	DUD->(GetArea())
	Local	aAreaDUO	:= 	DUO->(GetArea())
	Local	aAreaSIX	:= 	SIX->(GetArea())
	Local	aAreaDEP	:= 	DEP->(GetArea()) 
	Local	aAreaDTW	:= 	DTW->(GetArea())
	Local	aAreaDES	:= 	DES->(GetArea())
	
	Default	cFilOri		:=	DTY->DTY_FILORI
	Default	cViagem		:=	DTY->DTY_VIAGEM
	Default nOpcx		:=	3
	
	If nOpcx == 3
		cTextFun := "a INCLUSÃO"
	ElseIf nOpcx == 4
		cTextFun := "a QUITAÇÃO" 
	Else
		cTextFun := "o CANCELAMENTO"
	EndIf

	DTY->(DbSetOrder(2))
	If DTY->(dbSeek(xFilial('DTY') + cFilOri + cViagem))
		If (nOpcx == 3 .and. Empty(DTY_PRCTRA)) .or. (nOpcx <> 3 .and. !Empty(DTY_PRCTRA))
			If MsgYesNo("Deseja Transmitir " + cTextFun + " do Contrato da Viagem: " + cViagem + " ?")
				Processa( { || fProcCtr(cFilOri,cViagem,nOpcx) }, "*REPOM - Ambipar", "Carregando dados, aguarde....", .F. )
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
	RestArea(aAreaDTR)
	RestArea(aAreaDTQ)
	RestArea(aAreaDA3)
	RestArea(aAreaDA4)
	RestArea(aAreaSA2)
	RestArea(aAreaSA1)
	RestArea(aAreaDTC)
	RestArea(aAreaSDG)
	RestArea(aAreaDEG)
	RestArea(aAreaDT6)
	RestArea(aAreaDUM)
	RestArea(aAreaDUD)
	RestArea(aAreaDUO)
	RestArea(aAreaSIX)
	RestArea(aAreaDEP) 
	RestArea(aAreaDTW)
	RestArea(aAreaDES)
	RestArea(aArea)	
return

static function fProcCtr(cFilOri,cViagem,nOpcx)
	Local	cCodOpe		:=	"01" //-- REPOM Tecnologia
	Local	cXML 		:=	""
	Local 	lTMSXML    	:= 	GetMV( 'MV_TMSXML',, .F. )
	Local 	aMsgErr    	:= 	{}
	Local 	lRet       	:= 	.F.
	Local 	oObj, oXML
	Local 	cError   	:= 	''
	Local 	cWarning 	:= 	''
	Local 	nDocsOpe  	:= 	Max(1,GetMV( 'MV_DOCSOPE',,999999)) //-- Qtde. de Documentos que devem compor o XML de envio para a Operadora
	Local 	lRepom		:= 	SuperGetMV( 'MV_VSREPOM',, '1' ) == '2' .And. SuperGetMV( 'MV_TMSOPDG',, '1' ) == '2'	
	Local 	nQtdEixo   	:= 	0 // Qtde de Eixos da Carreta.
	Local 	nQtdExSus	:= 	0 // Qtde de Eixos da Carreta Suspensos na Volta.
	Local 	nTotEixo   	:= 	0 // Qtde de Eixos total da composição
	Local	cCodVei		:=	""
	Local	cCodRb1		:=	""
	Local	cCodRb2		:=	""
	Local	cCodRb3		:=	""
	Local	cAllowFro	:= 	"2|3"	
	Local	cOper		:=	""
	Local	cTipo		:= 	""
	Local	nCntCTRCs	:=	0
	Local	cFroVei		:=	""
	Local	cRoteir 	:= 	""
	Local	cPercur 	:= 	""
	Local	lCalPdg 	:= 	.T.
	Local 	cDesPdg		:= 	SuperGetMV('MV_DESPDG',,'')
	Local	cPosIPI		:=	""
	Local	nCntNFs		:=	0
	Local	cQuebra		:=	""
	Local 	lIdentDoc 	:= 	DTC->(ColumnPos("DTC_DOCTMS")) > 0	
	Local	aNFs		:=	{}
	Local	nAux		:=	0
	Local	nPeso    	:=	0
	Local	nValMerc 	:=	0
	Local	cCodForn	:=	""
	Local	cLojForn	:=	""
	Local	cCodMot		:=	""
	Local	cRNTRC		:=	""
	Local	cRota		:=	""
	Local	lFailPdg	:=	.F.
	Local	nValPdg		:=	0
	Local	cCliDes		:=	""
	Local	cLojDes		:=	""
	Local	nTotValAdi	:=	0
	Local	nValFrete	:=	0
	Local	nPerAdi		:=	SuperGetMv("ZZ_PERADI",,80)
	Local	cTextFun	:=	""
	Local	cSvcError  	:= 	""
	Local	cSoapFCode  := 	""
	Local	cSoapFDescr := 	""
	Local	lValida		:=	.T.
	Local	cPrcTra		:=	""
	Local	cCIOT		:=	""
	
	DTQ->(dbSetOrder(2))
	If DTQ->(dbSeek(xFilial('DTQ')+cFilOri+cViagem))
	    // verifica se Status da viagem permite envio ao REPOM
	    If (DTQ->DTQ_STATUS == '1') .and. (nOpcx == 3) 
	    	Alert("Não é possível transmitir contrato para viagem com status Em Aberto! Operação Cancelada!")
			Return()
		elseif (DTQ->DTQ_STATUS == '9') .and. ((nOpcx == 3) .or. (nOpcx == 4))
	    	Alert("Não é possível transmitir contrato para viagem com status Cancelada! Operação Cancelada!")
			Return()
		EndIf					
	    
		If DTQ->DTQ_TIPVIA == StrZero( 2, Len( DTQ->DTQ_TIPVIA ) ) //Vazia
			cOper := SuperGetMv('MV_OPREPOM',,"") //Código da Operação
		EndIf	
		cRota := DTQ->DTQ_ROTA
		DTR->(dbSetOrder(1))
		If DTR->(dbSeek(xFilial('DTR')+cFilOri+cViagem)) .and. !Empty(DTR->DTR_CODVEI)
			//nPerAdi := DTR->DTR_PERADI
			nValFrete := U_CALVLFPG(cFilOri, cViagem)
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
			SA2->(DbSetOrder(1))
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
			DA3->(dbSetOrder(1))
			If DA3->(dbSeek(xFilial('DA3') + cCodVei)) 
				If DA3->DA3_ATIVO == "2"
					Alert("Cadastro de Veículo Bloqueado! Operação Cancelada!")
					Return()			
				EndIf	
				cFroVei := DA3->DA3_FROVEI		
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
		SDG->(DbSetOrder(5))  //-- se ja existe uma movimentacao de custo para ele, significa que ja foi gerado e baixado no SE2
		SDG->(DbSeek(xFilial("SDG") + cFilOri + cViagem + cCodVei))  
		While SDG->(!Eof()) .And. SDG->DG_FILIAL == xFilial('SDG') .And. SDG->DG_FILORI == cFilOri .And. SDG->DG_VIAGEM == cViagem .And.  SDG->DG_CODVEI == cCodVei
			If AllTrim(SDG->DG_CODDES) == AllTrim(cDesPdg) 
				lCalPdg := .F. 
				EXIT
			EndIF  
			SDG->(dbSkip()) 	
		Enddo 		

	Else
		Alert("Viagem não localizada! Operação Cancelada!")
		Return()
	Endif

	DEG->(DbSetOrder(1))
	DEG->(dbSeek(xFilial('DEG')+cCodOpe))
	oObj := WSIntegracao():New()
	oObj:_URL                  := DEG->DEG_URLWS //-- Seta a URL conforme cadastro da Operadora 
	oObj:cStrCliente           := AllTrim(DEG->DEG_IDOPE)
	oObj:cStrAssinaturaDigital := AllTrim(DEG->DEG_CODACE)
	IncProc("Montando o XML...")
	If cCodOpe == "01" //-- REPOM Tecnologia

		If nOpcx == 3 // Incluir
			//*******************************
			//** XML - EMISSAO DO CONTRATO **
			//*******************************
			cXML += '<processo_transporte>'
			cXML += 	'<dados_operacionais>'
			cXML += 		'<cliente_codigo>' + AllTrim(DEG->DEG_IDOPE) + '</cliente_codigo>'
			cXML += 		'<os_codigo></os_codigo>'
			cXML += 		'<os_trecho></os_trecho>'   

			//Código da Operação
			If Empty(cOper)
				DUD->(DbSetOrder(5)) //-- Posiciona no Movimento de Viagem para obter codigo dos Documentos da viagem
				If DUD->(dbSeek(xFilial("DUD") + cFilOri + cViagem))
					DT6->(DbSetOrder(1)) //-- Posiciona no Doc. de Viagem para obter os Devedores
					If DT6->(dbSeek(xFilial("DT6") + DUD->DUD_FILDOC + DUD->DUD_DOC + DUD->DUD_SERIE)) 
						cCliDes := DT6->DT6_CLIDES
						cLojDes := DT6->DT6_LOJDES						
						DUO->(DbSetOrder(1)) //-- Posiciona no Perfil do Cliente					
						If DUO->(dbSeek(xFilial("DUO") + DT6->DT6_CLIDEV + DT6->DT6_LOJDEV)) 
							If DUO->DUO_PGPEDG = '1' //-- Se algum cliente pagar pedagio
								lCalPdg := .F.      //-- ele nao sera pago pela Repom
							EndIF						
							If DUD->DUD_SERTMS == '3'
								If !Empty(DUO->DUO_OPEENT)
									cOper := DUO->DUO_OPEENT
								EndIf
							ElseIf DUD->DUD_SERTMS == '1'
								If !Empty(DUO->DUO_OPECOL)
									cOper := DUO->DUO_OPECOL
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf

			If !Empty(cOper) 
				cXML += 		'<operacao_codigo>' + AllTrim(cOper) + '</operacao_codigo>'
			Else 
				cXML += 		'<operacao_codigo></operacao_codigo>'
			EndIf

			//-- Verifica a amarracao Rota X Roteiro/Percurso
			SIX->(DbSetOrder(1))
			If SIX->( dbSeek( 'DEK' + '3' ) )
				DEK->(DbSetOrder(3))
				If DEK->(dbSeek(xFilial('DEK') + DTQ->DTQ_ROTA + cFroVei + cCodOpe))
					cRoteir := AllTrim(DEK->DEK_ROTEIR)
					cPercur := AllTrim(DEK->DEK_CODPER)
				ElseIf DEK->( dbSeek(xFilial('DEK') + DTQ->DTQ_ROTA + '0' + cCodOpe) )
					cRoteir := AllTrim(DEK->DEK_ROTEIR)
					cPercur := AllTrim(DEK->DEK_CODPER)
				ElseIf DEK->( dbSeek(xFilial('DEK') + DTQ->DTQ_ROTA + ' ' + cCodOpe) )
					cRoteir := AllTrim(DEK->DEK_ROTEIR)
					cPercur := AllTrim(DEK->DEK_CODPER)
				EndIf
			Else
				DEK->(DbSetOrder(2))
				If DEK->( dbSeek(xFilial('DEK') + DTQ->DTQ_ROTA + cCodOpe) )
					cRoteir := AllTrim(DEK->DEK_ROTEIR)
					cPercur := AllTrim(DEK->DEK_CODPER)
				EndIf
			EndIf                  

			cXML +=	'<roteiro_cliente_codigo></roteiro_cliente_codigo>'  //novo 

			If !Empty(cRoteir) .And. !Empty(cPercur)
				cXML += 		'<roteiro_codigo>' + Alltrim(cRoteir) + '</roteiro_codigo>'
				cXML += 		'<percurso_codigo>' + Alltrim(cPercur) + '</percurso_codigo>'
			Else
				cXML += 		'<roteiro_codigo/>'
				cXML += 		'<percurso_codigo/>'
			EndIf  

			If  ! lCalPdg
				cXML += 		'<roteiro_passagem_pedagio>' + '2' + '</roteiro_passagem_pedagio>' // 0 = paga ida, padrao() / 2 = nao paga
			Endif

			cXML += 		'<filial_codigo></filial_codigo>'
			cXML += 		'<filial_codigo_cliente>' + AllTrim(cFilOri) + '</filial_codigo_cliente>'
			cXML += 		'<processo_cliente_codigo>' + AllTrim(cFilOri) + AllTrim(cViagem) + '</processo_cliente_codigo>'

			DUP->(DbSetOrder(1))
			If DUP->(dbSeek(xFilial('DUP') + cFilOri + cViagem ))
				cCodMot := DUP->DUP_CODMOT
				If DUP->( ColumnPos('DUP_CONDUT') ) > 0
					WHILE DUP->(!EOF()) .and. xFilial('DUP') +  cFilOri + cViagem  ==	DUP->DUP_FILIAL + DUP->DUP_FILORI + DUP->DUP_VIAGEM
						IF DUP->DUP_CONDUT == '1'
							Exit
						EndIF
						DUP->(DbSkip())
					EndDO		      
				EndIf
				DEL->(dbSetOrder(2))
				If DEL->(dbSeek(xFilial("DEL") + cCodMot + cCodOpe))
					RecLock("DUP",.F.)
						DUP_IDOPE := DEL->DEL_IDOPE
					MsUnLock()
				EndIf
				
				cXML += 		'<cartao_codigo>' + AllTrim(DUP->DUP_IDOPE) + '</cartao_codigo>'
			Else
				cXML += 		'<cartao_codigo></cartao_codigo>'		
			EndIf

			cXML += 		'<usuario></usuario>' 

			//-- 23/08/2017: Conforme a orientação da Repom, não indicar esta TAG 
			cLocQuit := StrZero( 0, Len( SA2->A2_LOCQUIT ) ) 	//Filial

			cXML += 	'<quitacao_liberada>' + Alltrim(cLocQuit) + '</quitacao_liberada>' //novo
			cXML += 	'</dados_operacionais>' 
			cXML += 	'<configuracoes_viagem>'
			cXML += 		'<data_saida>' + SubStr(DtoS(Date()),7,2) + '/' + SubStr(DtoS(Date()),5,2) + '/' + SubStr(DtoS(Date()),1,4) + '</data_saida>'
			cXML += 		'<hora_saida>' + Substr(Time(),1,2)+':'+Substr(Time(),4,2) + '</hora_saida>'
			cXML += 		'<coleta_tempo_previsto></coleta_tempo_previsto>'  //nao tem
			cXML += 		'<observacao></observacao>'                        //nao tem
			cXML += 	'</configuracoes_viagem>'

			cXML += 	'<documentos_integrados>'
			cXML += 		'<conhecimentos>'

			DUD->(DbSetOrder(2))
			If DUD->(DbSeek(xFilial('DUD') + cFilOri + cViagem))
				While DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == xFilial('DUD') + cFilOri + cViagem
					If nCntCTRCs < nDocsOpe        
						If DUD->DUD_SERTMS == StrZero(1,Len(DTQ->DTQ_SERTMS))      
							cTipo:= '6'   //Ordem de Coleta
						Else    
							DTC->(DbSetOrder(7))
							If DTC->(DbSeek(xFilial('DTC')+DUD->(DUD_DOC+DUD_SERIE+DUD_FILDOC)))
								If lIdentDoc
									cTipo := DTC->DTC_DOCTMS
								Else
									cTipo:= Posicione('DC5',1,xFilial('DC5')+DTC->DTC_SERVIC,'DC5_DOCTMS')
								EndIf
								If cTipo $ ( '5', 'D', 'F', 'G')
									cTipo:= '3'  //Nota Fiscal
								Else	
									cTipo:= '0'  //CTRC
								EndIf
							EndIf
						EndIf

							
						cXML += 		'<conhecimento>'
						cXML += 			'<ctrc_codigo>' + AllTrim(DUD->DUD_DOC) + '</ctrc_codigo>'
						cXML += 			'<ctrc_serie>' + AllTrim(DUD->DUD_SERIE) + '</ctrc_serie>'
						cXML += 			'<ctrc_filial></ctrc_filial>'   //nao tem
						cXML += 			'<ctrc_filial_codigo_cliente>' + AllTrim(DUD->DUD_FILORI) + '</ctrc_filial_codigo_cliente>'
//						cXML += 			'<manifesto_codigo>' + AllTrim(DUD->DUD_MANIFE) + '</manifesto_codigo>'   //nao tem
//						cXML += 			'<manifesto_filial>' + AllTrim(DUD->DUD_FILMAN) + '</manifesto_filial>'   //nao tem 					
						cXML += 			'<documento_tipo>' + Alltrim(cTipo) + '</documento_tipo>'   //novo
						cXML += 			'<nfs>'

						//**********************************************************
						//**Ponto de Entrada para determinar quais documentos irao**
						//**compor o XML de envio para a Operadora de Frotas      **
						//**********************************************************
						//**Formato do vetor aNFs:                                **
						//**aNFs[1] - Numero do Documento                         ** 
						//**aNFs[2] - Serie do Documento                          ** 
						//**aNFs[3] - Codigo do Cliente Remetente                 ** 
						//**aNFs[4] - Loja do Cliente Remetente                   ** 
						//**aNFs[5] - Codigo do Cliente Destinatario              ** 
						//**aNFs[6] - Loja do Cliente Destinatario                **  
						//**aNFs[7] - Peso                                        ** 
						//**aNFs[8] - Valor da Mercadoria                         ** 
						//**********************************************************


						aNFs := {} //-- Limpa o array de documentos para nao repeti-los na emissao
						If DUD->DUD_SERTMS <> StrZero(1,Len(DTQ->DTQ_SERTMS))
							DTC->(DbSetOrder(7))
							DTC->(DbSeek(xFilial('DTC')+DUD->(DUD_DOC+DUD_SERIE+DUD_FILDOC)))
							While DTC->(DTC_FILIAL+DTC_DOC+DTC_SERIE+DTC_FILDOC) == xFilial('DUD')+DUD->(DUD_DOC+DUD_SERIE+DUD_FILDOC)
								AAdd( aNFs, {	DTC->DTC_NUMNFC,;
								DTC->DTC_SERNFC,;
								DTC->DTC_CLIREM,;
								DTC->DTC_LOJREM,;
								DTC->DTC_CLIDES,;
								DTC->DTC_LOJDES,;
								DTC->DTC_PESO,;
								DTC->DTC_VALOR } ) 
								
								//Guarda o primeiro registro que tiver o codigo B1_POSIPI informado, conforme REPOM													
								If Empty(cPosIPI)  
									cPosIpi:= Posicione('SB1',1,xFilial('SB1')+DTC->DTC_CODPRO,'B1_POSIPI')												
								EndIf	 

								DTC->(DbSkip())
							EndDo
						Else
							DUM->(DbSetOrder(1))
							DUM->(dbSeek(xFilial('DUM')+DUD->(DUD_FILORI+DUD_DOC)))
							While DUM->(DUM_FILIAL+DUM_FILORI+DUM_NUMSOL) == xFilial('DUM') + DUD->(DUD_FILORI+DUD_DOC)
								AAdd( aNFs, {,,,,,,DUM->DUM_PESO, DUM->DUM_VALMER} )   

								//Guarda o primeiro registro que tiver o codigo B1_POSIPI informado, conforme REPOM													
								If Empty(cPosIPI)  
									cPosIpi:= Posicione('SB1',1,xFilial('SB1')+DUM->DUM_CODPRO,'B1_POSIPI')												
								EndIf	

								DUM->(DbSkip())
							EndDo		
						EndIf

						If DUD->DUD_SERTMS <> StrZero(1,Len(DTQ->DTQ_SERTMS))
							ASort(aNFs,,,{|x,y| x[1] < y[1] })
							cQuebra := ''
							nCntNFs := If( nDocsOpe > Len(aNFs), Len(aNFs), nDocsOpe )
							For nAux := 1 To nCntNFs
								If cQuebra <> aNFs[nAux,1]
									cXML += 	'<nf>'
									cXML += 		'<nf_codigo>' + AllTrim( aNFs[nAux,1] ) + '</nf_codigo>'
									cXML += 		'<nf_serie>' + AllTrim( aNFs[nAux,2] ) + '</nf_serie>'
									//-- Remetente
									SA1->(DbSetOrder(1))
									SA1->(dbSeek(xFilial('SA1') + aNFs[nAux,3] + aNFs[nAux,4]))
									cXML +=			'<nf_remetente_cnpj>' + AllTrim(SA1->A1_CGC) + '</nf_remetente_cnpj>'
									cXML +=			'<nf_remetente_razao>' + AllTrim(SA1->A1_NOME) + '</nf_remetente_razao>'
									//-- Destinatario
									SA1->(DbSetOrder(1))
									cCliDes := aNFs[nAux,5]
									cLojDes := aNFs[nAux,6]
									SA1->(dbSeek(xFilial('SA1') + cCliDes + cLojDes))
									cXML += 		'<nf_destinatario_cnpj>' + AllTrim(SA1->A1_CGC) + '</nf_destinatario_cnpj>'
									cXML += 		'<nf_destinatario_razao>' + AllTrim(SA1->A1_NOME) + '</nf_destinatario_razao>'
									cXML += 	'</nf>'
								EndIf
								cQuebra  := aNFs[nAux,1]
								nPeso    += aNFs[nAux,7]
								nValMerc += aNFs[nAux,8]
							Next
						Else
							For nAux := 1 To Len(aNFs)
								nPeso    += aNFs[nAux,7]
								nValMerc += aNFs[nAux,8]
							Next
						EndIf

						cXML += 			'</nfs>'
						cXML += 		'</conhecimento>'
					EndIf
					DUD->(DbSkip())
					nCntCTRCs++
				EndDo
			EndIf   
			cXML += 		'</conhecimentos>'
			cXML += 	'</documentos_integrados>'

			SA2->(DbSetOrder(1))
			SA2->(dbSeek(xFilial('SA2') + cCodForn + cLojForn))
			cXML += 	'<dados_contratado>'
			cXML += 		'<contratado_cnpj_cpf>' + AllTrim(SA2->A2_CGC) + '</contratado_cnpj_cpf>'
			cRNTRC := AllTrim(SA2->A2_RNTRC)

			DA4->(DbSetOrder(1))
			DA4->(dbSeek(xFilial('DA4') + cCodMot))
			cXML += 		'<motorista_cpf>' + AllTrim(DA4->DA4_CGC) + '</motorista_cpf>'

			DA3->(DbSetOrder(1))
			DA3->(dbSeek(xFilial('DA3')	+ cCodVei))
			cXML += 		'<cavalo_placa>' + AllTrim(DA3->DA3_PLACA) + '</cavalo_placa>'
			cXML += 		'<rastreador_codigo>' + Iif(DA3->(FieldPos("DA3_CODRAS")) > 0,AllTrim(DA3->DA3_CODRAS),'') + '</rastreador_codigo>'
			
			//-- Inicializa Variáveis para contagem dos eixos (total e Carretas)
			nTotEixo := DA3->DA3_QTDEIX // Inicializa o total de eixo com a Qtde de eixo do veiculo Tracionador
			nQtdExSus := DA3->DA3_ZEXSUS // Inicializa o total de eixo com a Qtde de eixo suspenso do veiculo Tracionador
			nQtdEixo := 0			
			If !Empty(cCodRb1)
				//-- Posiciona no Cadastro de Veiculos (Reboque 1)
				DA3->(DbSetOrder(1))
				If DA3->(dbSeek(xFilial('DA3') + cCodRb1))
					nQtdEixo += DA3->DA3_QTDEIX
					nQtdExSus += DA3->DA3_ZEXSUS
					cPlaca:= AllTrim(DA3->DA3_PLACA)					
				EndIf

				//-- Posiciona no Cadastro de Veiculos (Reboque 2), enviar a ultima placa e RNTRC da carreta
				If !Empty(cCodRb2)
					DA3->(DbSetOrder(1))
					If DA3->(dbSeek(xFilial('DA3') + cCodRb2))
						nQtdEixo += DA3->DA3_QTDEIX
						nQtdExSus += DA3->DA3_ZEXSUS
						cPlaca:= AllTrim(DA3->DA3_PLACA)
					EndIf
				EndIf
				//-- Posiciona no Cadastro de Veiculos (Reboque 2), enviar a ultima placa e RNTRC da carreta
				If ! Empty(cCodRb3)
					DA3->(DbSetOrder(1))
					If DA3->(dbSeek(xFilial('DA3') + cCodRb3))
						nQtdEixo += DA3->DA3_QTDEIX
						nQtdExSus += DA3->DA3_ZEXSUS
						cPlaca:= AllTrim(DA3->DA3_PLACA)
					EndIf
				EndIf
				cXML += 		'<carreta_placa>' + cPlaca	+ '</carreta_placa>'
				cXML += 		'<carreta_rntrc>' + cRNTRC + '</carreta_rntrc>' //novo
				cXML += 		'<carreta_numero_eixos>' + AllTrim(Str(nQtdEixo,2))	+ '</carreta_numero_eixos>'	
				Conout(AllTrim(Str(nQtdEixo,2)))
			Else
				cXML += 		'<carreta_placa></carreta_placa>'
				cXML += 		'<carreta_rntrc>' + cRNTRC + '</carreta_rntrc>' //novo
				cXML += 		'<carreta_numero_eixos></carreta_numero_eixos>'				
			EndIf
			cXML += 	'<eixos_suspensos_ida>0</eixos_suspensos_ida>'  //novo
			cXML += 	'<eixos_suspensos_volta>' + Alltrim(Str(nQtdExSus)) + '</eixos_suspensos_volta>'  //novo

			cXML += 	'</dados_contratado>'
			cXML += 	'<dados_carga>'

			//-- Valida valor do pedágio antes da emissão do contrato
			nTotEixo += nQtdEixo // Soma a qtde de eixos da carreta ao total da composição
			IncProc("Calculando o pedágio para a rota da viagem...") 
			nValPdg := fOperPdg( cCodOpe, cRota, nTotEixo, @lFailPdg, cFroVei, , cRoteir, cPercur )
			
			If lFailPdg .Or. nValPdg <> DTR->DTR_VALPDG
				If !lFailPdg
					aAdd(aMsgErr,{ "O valor do pedágio na Viagem " + " ("+AllTrim(Str(DTR->DTR_VALPDG))+")"+;   
					" "+ " difere do valor calculado pela Operadora neste momento" + " ("+AllTrim(Str(nValPdg))+"). ",'',''}) 
					aAdd(aMsgErr,{"É necessário revisar a quantidade de eixos na viagem e " + " " + "atualizar o valor do pedágio com a Operadora no Complemento de Viagem.",'',''}) //--  ## 
				EndIf
				lFailPdg := .T.
				lRet := .F.
			EndIf
			If DTQ->DTQ_SERTMS == StrZero(1,Len(DTQ->DTQ_SERTMS))
				SA1->(DbSetOrder(1))
				SA1->(dbSeek(xFilial('SA1') + cCliDes + cLojDes))												
				cXML += 	'<carga_destinatario_cpf_cnpj>' + AllTrim(SA1->A1_CGC) + '</carga_destinatario_cpf_cnpj>'  
				cXML += 	'<carga_destinatario_nome_razao_social>' + AllTrim(SA1->A1_NOME) + '</carga_destinatario_nome_razao_social>'  
			EndIf                

			cXML += 	'<antt_ncm_codigo_classificacao_mercadoria>' + SubStr(AllTrim(cPosIpi),1,4) + '</antt_ncm_codigo_classificacao_mercadoria>'  

			nTotValAdi := noround(((nValFrete * nPerAdi) / 100),2) // utilizada função noround para passar valor no REPOM
			cXML += 		'<liberador_codigo></liberador_codigo>'
			cXML += 		'<liberacao_codigo></liberacao_codigo>'
			cXML += 		'<carga_tipo_codigo></carga_tipo_codigo>'
			cXML += 		'<carga_peso>' + AllTrim(Str(nPeso,11,2)) + '</carga_peso>'
			cXML += 		'<carga_valor>' + AllTrim(Str(nValMerc,14,2)) + '</carga_valor>'
			cXML += 		'<carga_volume></carga_volume>'
			cXML += 		'<carga_unidade_codigo></carga_unidade_codigo>'
			cXML += 	'</dados_carga>'
			cXML += 	'<dados_frete>'
			cXML += 		'<valor_frete>' + AllTrim(Str(nValFrete,14,2)) + '</valor_frete>'
			cXML += 		'<valor_adiantamento>' + AllTrim(Str(nTotValAdi,14,2)) + '</valor_adiantamento>'
			cXML += 		'<valor_vale_combustivel/>'
			cXML += 		'<relacao_quitacao>2</relacao_quitacao>'
			cXML += 		'<relacao_adiantamento>2</relacao_adiantamento>'
			SA2->(DbSetOrder(1))
			If  SA2->(DbSeek(xFilial("SA2")+cCodForn+cLojForn))
				cLocQuit := SA2->A2_LOCQUIT
			EndIf
			//-- Viagem Vazia, o local de quitacao sera sempre em Filial, por nao haver baixa antecipada
			If DTQ->DTQ_TIPVIA == StrZero( 2, Len( DTQ->DTQ_TIPVIA ) ) 
				cLocQuit := StrZero( 0, Len( SA2->A2_LOCQUIT ) ) 	//Filial
			EndIf
			cXML += 		'<local_quitacao_tipo>'+AllTrim(cLocQuit)+'</local_quitacao_tipo>'
			cXML += 		'<local_quitacao_codigo/>'
			cXML += 		'<local_quitacao_codigo_cliente/>'
			cXML += 	'</dados_frete>'
			cXML += 	'<movimentos>'   //novo
			cXML += 	'</movimentos>'
			cXML += '</processo_transporte>'

		ElseIf nOpcx == 4 // Quitação

		Else // Exclusão ou Cancelamento de Contrato
			 //***********************************
		 	 //**XML - CANCELAMENTO DO CONTRATO **
			 //***********************************
			DTR->(DbSetOrder(1))
			If DTR->(dbSeek(xFilial('DTR') + cFilOri + cViagem))
				cXML := ''
				cXML += '<contrato>'
				cXML += 	'<cliente_codigo>'             + AllTrim(DEG->DEG_IDOPE) + '</cliente_codigo>'
				cXML += 	'<processo_transporte_codigo>' + AllTrim(DTR->DTR_PRCTRA) + '</processo_transporte_codigo>'
				cXML += 	'<processo_cliente_codigo>'    + cFilOri + cViagem + '</processo_cliente_codigo>'
				cXML += 	'<filial_codigo_cliente>'      + cFilAnt + '</filial_codigo_cliente>'
				cXML +=		'<login/>'
				cXML += '</contrato>'
			EndIf
		EndIf
	EndIf
	//-- Remove Caracteres especiais no cXML
	cXML := TMSNoAcento( cXML )

	//-- Gera XML em Disco
	If lTMSXML
		If nOpcx <> 5
			TMSLogXML( cXML, 'EmiteContrato.XML' )
		Else
			TMSLogXML( cXML, 'CancelaContrato.XML' )
		EndIf
	EndIf

	
	//-- Aciona o WEBSERVICE
	IncProc("Aguarde... Transmitindo dados para a REPOM")
	oObj:cStrXMLIn := cXML
	If nOpcx == 3
		If oObj:EmiteContrato()
			//-- Grava XML em disco
			If lTMSXML
				TMSLogXML( oObj:cStrXMLOut, 'EmiteContratoResult.XML' )
			EndIf

			If oObj:lEmiteContratoResult
				//******************************************************
				//**TRATA O XML DE RETORNO COM A MENSAGEM DE SUCESSO **
				//******************************************************
				//-- Remove acentos do XML de retorno
				oObj:cStrXMLOut := NoAcento( OemToAnsi(oObj:cStrXMLOut) )				
				oObj:cStrXMLOut := StrTran(oObj:cStrXMLOut,"\r\n","")
				oObj:cStrXMLOut := StrTran(oObj:cStrXMLOut,CRLF,"")
				
				If Empty(oObj:cStrXMLOut)
					Alert("Operação não concluída! Arquivo de retorno da Repom está vazio, entre em contato com a Repom para verificar.")
				Else
					//-- Cria Objeto XML
					oXML := XMLParser( oObj:cStrXMLOut , "_", @cError, @cWarning )
	
					cPrcTra := oXML:_Processo_Transporte:_Processo_Transporte_Codigo:Text
					cCIOT := oXML:_Processo_Transporte:_Dados_Viagem:_CIOT:Text
					
					//TODO Gravar Código do Processo DTR e DTY	
					DTR->(DbSetOrder(1))
					If DTR->(dbSeek(xFilial('DTR') + cFilOri + cViagem))							
						RecLock('DTR',.F.)
							DTR_PRCTRA := cPrcTra
							DTR_CIOT   := cCIOT
							DTR_PERADI := nPerAdi
							//DTR_ADIFRE := nTotValAdi
							DTR_CODOPE := cCodOpe 
							DTR_VALPDG := nValPdg
							DTR_VALFRE := nValFrete
							DTR_PRVFRE := nValFrete
						MsUnLock()
		
						DTY->(DbSetOrder(2))
						If DTY->(dbSeek(xFilial('DTY') + cFilOri + cViagem))
							RecLock('DTY',.F.)
								DTY_PRCTRA := cPrcTra
								DTY_IDOPE := cPrcTra
								DTY_CODOPE := cCodOpe
								DTY_VALPDG := nValPdg
								DTY_ADIFRE := nTotValAdi
								DTY_VALFRE := nValFrete
								DTY_BASIMP := nValFrete
							MsUnLock()
						EndIf
						//TODO Gerar SDG do Adiantamento
					EndIf
					//oXML:_Processo_Transporte:_Dados_Viagem:_valor_pedagio:Text
					Aviso("Inclusão de Contrato Repom", "Inclusão Concluída com Sucesso! Processo: " + cPrcTra,{"OK"})
					
					If nValPdg > 0 .and. oXML:_Processo_Transporte:_Dados_Viagem:_Status_Pedagio:Text == "0"
						Alert("Pedágio não carregado! Possível problema com saldo na Repom para Pedágio")
					EndIf
				EndIf
			Else
				//*************************************************
				//*TRATA O XML DE RETORNO COM A MENSAGEM DE ERRO **
				//*************************************************
				//-- Remove acentos do XML de retorno
				oObj:cStrXMLErr := NoAcento( OemToAnsi(oObj:cStrXMLErr) )
				
				oObj:cStrXMLOut := StrTran(oObj:cStrXMLOut,"\r\n","")
				oObj:cStrXMLOut := StrTran(oObj:cStrXMLOut,CRLF,"")
				
				//-- Cria Objeto XML
				oXML := XMLParser( oObj:cStrXMLErr , "_", @cError, @cWarning )			
				aMsgErr := TMSErrOper(cCodOpe, oObj:cStrXMLErr, '1')
				MsgAlert("ERRO: " + oObj:cStrXMLErr, "Erro ao Incluir!",{"OK"})
			EndIf
		Else			
			lValida:=.F.
		EndIf
	ElseIf nOpcx == 4  //quitação
		//será feito no padrão
		
		If .t.
		
		Else
			lValida:=.F.
		EndIf		
	Else
		//-- Cancelamento do Contrato
		If oObj:CancelaContrato()
			If oObj:lCancelaContratoResult

				//-- Atualiza o Log de Transacoes
				TMSGerLog( cCodOpe, 'CC', 'E', DTY->(DTY_FILIAL+DTY_NUMCTC), 'DTY', '1' )
				//-- Exclui as passagens referentes ao contrato...
				DEP->(DbSetOrder(1)) //-- DEP_FILIAL+DEP_FILORI+DEP_VIAGEM+DEP_ORDEM
				If DEP->(MsSeek(xFilial('DEP') + cFilOri + cViagem))
					While DEP->(MsSeek(xFilial('DEP') + cFilOri + cViagem))
						//*************************************
						//**EXCLUI A OPERACAO DE TRANSPORTE  **
						//*************************************
						DTW->(DbSetOrder(1))
						If DTW->(MsSeek(xFilial('DTW') + cFilOri + cViagem + DEP->DEP_SEQDTW ))
							RecLock('DTW',.F.)
								DTW->(DbDelete())
							MsUnLock()
						EndIf
						//**********************
						//**EXCLUI A PASSAGEM **
						//**********************
						RecLock('DEP',.F.)
							DEP->(DbDelete())
						MsUnLock()
					EndDo
				EndIf				
				//-- Exclui os dados referente a Quitacao
				DES->(DbSetOrder(1))
				If DES->(MsSeek(xFilial('DES') + cFilOri + cViagem))
					RecLock('DES',.F.)
						DES->(DbDelete())
					MsUnLock()
				EndIf
				
				If DTR->(dbSeek(xFilial('DTR') + cFilOri + cViagem))							
					RecLock('DTR',.F.)
						DTR_PRCTRA := ""
						DTR_CIOT   := ""
						DTR_PERADI := 0
						DTR_ADIFRE := 0
						DTR_CODOPE := ""						
					MsUnLock()
	
					DTY->(DbSetOrder(2))
					If DTY->(dbSeek(xFilial('DTY') + cFilOri + cViagem))
						RecLock('DTY',.F.)
							DTY_PRCTRA := ""
							DTY_CODOPE := ""
							DTY_VALPDG := 0
							DTY_ADIFRE := 0
						MsUnLock()
					EndIf
					//TODO Gerar SDG do Adiantamento
					
					Aviso("Cancelamento de Contrato Repom", "Cancelamento Concluído com Sucesso!",{"OK"})
				EndIf
			Else
				aMsgErr := TMSErrOper(cCodOpe, oObj:cStrXMLErr, '1')
				MsgAlert("ERRO: " + oObj:cStrXMLErr, "Erro ao Cancelar!",{"OK"})
				lRet := .F.
	        EndIf
	    Else
	    	lValida:=.F.
		EndIf	
	EndIf
	
	If !lValida
		//**************************************
		//*NAO FOI POSSIVEL EXECUTAR O METODO **
		//**************************************
		Aviso("AVISO", "Problemas na Comunicação com a Operadora!", {"OK"} ) //"AVISO" "Problemas na Comunicação com a Operadora!" "OK"
		cSvcError  	:= GetWSCError()		// Resumo do erro
		cSoapFCode  := GetWSCError(2)		// Soap Fault Code
		cSoapFDescr := GetWSCError(3)		// Soap Fault Description

		If !Empty(cSoapFCode)
			// Caso a ocorrência de erro esteja com o fault_code preenchido ,
			// a mesma teve relação com a chamada do serviço .
			Aviso("AVISO" + ' - ' + cSoapFCode, cSoapFDescr , {"OK"} ) //"AVISO"###"OK"
		Else
			// Caso a ocorrência não tenha o soap_code preenchido
			// Ela está relacionada a uma outra falha ,
			// provavelmente local ou interna.
			Aviso("AVISO", cSvcError, {"OK"}) //"AVISO"###"OK"
		Endif
		
	EndIf
return

/* Acessa o WebService da Operadora para retornar o valor do Pedagio */
Static Function fOperPdg( cCodOpe, cRotaVge, nQtdEix, lFailPdg, cFroVei, aPtoDca, cRoteir, cPercur )
	Local 	aArea    	:= 	GetArea()
	Local 	aAreaSIX 	:= 	SIX->(GetArea())
	Local 	cXML     	:= 	''
	Local 	nValPdg  	:= 	0
	Local 	nCodEixo 	:= 	0 // Codigo da quantidade de eixos no sistema Pamcard
	Local 	cError   	:= 	''
	Local 	cWarning 	:= 	''	
	Local 	aMsgErr  	:= 	{}
	Local 	lTMSXML  	:= 	GetMV( 'MV_TMSXML',, .F. )
	Local 	aRetCNPJ 	:= 	{} // Array com dados de contratente e filial de origem
	Local 	aFields  	:= 	{} 
	Local 	oObj, oXML
	
	Default aPtoDca		:= 	{}

	lFailPdg := .F.

	SetVarNameLen( 255 )

	If cCodOpe == '01' //-- REPOM TECNOLOGIA
		DEG->( DbSetOrder(1) )
		If DEG->( dbSeek(xFilial('DEG')+cCodOpe) )
			//-- Gera XML para envio 
			cXML += '<roteiro>'
			If !Empty(cRoteir) .And. !Empty(cPercur)
				cXML += '	<roteiro_codigo>' + cRoteir + '</roteiro_codigo>'
				cXML += '	<percurso_codigo>' + cPercur + '</percurso_codigo>'
			Else
				cXML += '	<roteiro_codigo/>'
				cXML += '	<percurso_codigo/>'
			EndIf
			cXML += '	<roteiro_cliente_codigo/>'

			cXML += '	<numero_eixos>' + AllTrim( Str(nQtdEix) ) + '</numero_eixos>'
			cXML += '	<eixos_suspensos_ida>0</eixos_suspensos_ida>'
			cXML += '	<eixos_suspensos_volta>0</eixos_suspensos_volta>'

			cXML	+= '</roteiro>'

			//-- Remove Acentos e Caracteres especiais
			cXML := TMSNoAcento( cXML )

			//-- Gera XML em Disco
			If lTMSXML
				TMSLogXML( cXML, 'RoteiroValorTotalVPRs.XML' )
			EndIf

			oObj := WSIntegracao():New()
			oObj:cStrCliente           := AllTrim(DEG->DEG_IDOPE)
			oObj:cStrAssinaturaDigital := AllTrim(DEG->DEG_CODACE)
			oObj:cstrXmlIn             := cXML
			oObj:_URL                  := DEG->DEG_URLWS //-- Seta a URL conforme cadastro da Operadora

			If oObj:RoteiroValorTotalVPRs()
				If oObj:lRoteiroValorTotalVPRsResult
					//-- Remove os acentos do XML de Retorno
					oObj:cStrXMLOut := TMSNoAcento( oObj:cStrXMLOut )
					//-- Gera XML em Disco
					If lTMSXML
						TMSLogXML( oObj:cStrXMLOut, 'RoteiroValorTotalVPRsResult.XML' )
					EndIf
					//-- Coverte em Objeto o XML de retorno enviado pela Operadora
					oXML := XMLParser( oObj:cStrXMLOut, '_', @cError, @cWarning )

					nValPdg := Val(oXML:_VALOR_VPR:_VALOR_TOTAL_VPR:TEXT)
				Else
					aMsgErr := TMSErrOper(cCodOpe, oObj:cStrXMLErr, '1')
					lFailPdg := .T.
				EndIf
			Else
				aMsgErr := TMSErrOper(cCodOpe,, '2')
				lFailPdg := .T.
			EndIf
		EndIf

		If lFailPdg
			TmsMsgErr( aMsgErr )
		EndIf

		// Integracao Sistema PamCard	
	ElseIf cCodOpe == '02' //-- PAMCARY

		nCodEixo := PamCatVeic(nQtdEix)                            
		aRetCNPJ := PamCNPJEmp(cCodOpe) //Funcao para obter CNPJ da contrante e filial de origem 

		//Montagem Array com Dados - PamCard   
		AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
		AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
		AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
		AAdd (aFields,{'viagem.veiculo.categoria', cValToChar(nCodEixo) } )

		//-- Verifica se o cliente trabalha com rota ou com pontos de descarga para calculo de pedagio e envio do contrato
		If SuperGetMv("MV_PAMROTA",.F.,.T.)
			AAdd (aFields,{'viagem.rota.nome', AllTrim(cRotaVge) } )
			AAdd (aFields,{'viagem.pedagio.obter.praca', 'N' } )
			AAdd (aFields,{'viagem.pedagio.obter.rota' , 'N' } )
			nValPdg := PamRouter(aFields)
		ElseIf Len(aPtoDca) > 0
			//-- Retorna pontos de descarga da viagem
			PamPtoDca(@aFields,,, aPtoDca )
			AAdd (aFields,{'viagem.pedagio.obter.praca', 'N' } )
			AAdd (aFields,{'viagem.pedagio.obter.rota' , 'N' } )
			nValPdg := PamRouter(aFields)
		EndIf

	EndIf

	SetVarNameLen( 10 )
	RestArea( aArea )
	RestArea( aAreaSIX )
Return( nValPdg )
