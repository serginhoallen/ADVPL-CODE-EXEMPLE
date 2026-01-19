#Include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"

/*/{Protheus.doc} VED484
    (Função para realizar o pré cadastramento da rotina Sequência de Abastecimento (WMSA030) na tabela ZWM010.)
    @type  Function
    @author Willian Wamser
    @since 31/08/2023
    @version 1.0.0
    /*/

User Function VED484()
	*********************
	Local lContinua:=.F.
	Local nResp:=0
	Local nUM:=1
	Local lRetorno:=.F.
	Local nRecno:=0
	Local nRecnoZWM:=0
	Private nEstrutura:=1
	Private nAltura:=CriaVar("DC2_CAMADA" , .F.)
	Private nLastro:=CriaVar("DC2_LASTRO" , .F.)
	Private nWndBar := 1
	Private nTela 	:= 1
	Private cCodBar := CriaVar("B1_CODBAR" , .F.)
	Private cEndereco := CriaVar("BE_LOCALIZ" , .F.)
	Private nFatConv:=CriaVar("B1_CONV" , .F.)

	while nTela == nWndBar

		nRecno	:= 0
		lContinua:=.T.
		nResp:=0
		nUM:=0
		lRetorno:=.F.
		nEstrutura:=1
		nAltura:=0
		nLastro:=0
		nWndBar := 1
		nTela 	:= 1
		cCodBar := CriaVar("B1_CODBAR" , .F.)
		cEndereco := CriaVar("BE_LOCALIZ" , .F.)
		nFatConv:=0

		TerCls()
		TerCBuffer()	//Libera o buffer de teclado do microterminal
		TerIsQuit() 	//Funcao necessaria para saber se o gerenciador determinou a saida do programa
		
		While(Empty(cCodBar) .or. AllTrim(cCodBar)=='')
			TerSay(00,00,"Produto:")
			cCodBar := CriaVar("B1_CODBAR" , .F.)
			TerGetRead(01,00,@cCodBar,"")

			If TerEsc()
				lContinua:=.F.
				nTela := 0
				Exit
			EndIf

			If(Empty(cCodBar) .or. AllTrim(cCodBar)=='')
				VTAlert("Preencha o campo produto para prosseguir.","Seq. Abastecimento",.t. , 4000)
			EndIf
		EndDo
		TerSay(00,00,"Prod:"+cCodBar)
		nRecno := fSeekProduto(cCodBar)
		lQuant := .f.
		If(lContinua)
			If (nRecno > 0)

				if nRecno > 0
					SB1->(DBGoTo(nRecno))
					cProduto := SB1->B1_COD
					cLocPad  := SB1->B1_LOCPAD
				Else
					cProduto := CriaVar("B1_COD",.F.)
					cLocPad  := "01"
				Endif

				lQuant := .T.
				cEndereco:=""
				While (Empty(cEndereco) .or. AllTrim(cEndereco)=='')
					TerSay(01,00,'                      ')
					TerSay(01,00,"Endereco:")
					cEndereco := CriaVar("BE_LOCALIZ" , .F.)
					TerGetRead(02,00,@cEndereco,"")

					If TerEsc()
						lContinua:=.F.
						nTela := 0
						Exit
					EndIf

					If(Empty(cEndereco) .or. AllTrim(cEndereco)=='')
						VTAlert("Preencha o campo endereço para prosseguir.","Seq. Abastecimento",.t. , 4000)
						Loop
					EndIf

					SBE->(DBSetOrder(1))
					If SBE->(DBSeek(xFilial("SBE")+cLocPad+cEndereco))
						TerSay(01,00,"Endereco:"+cEndereco)
						lContinua:=.T.
						Exit
					Else
						VTAlert("Endereco nao encontrado, verifique o código informado!","Seq. Abastecimento",.t. , 4000)
						nTela:=1
						cEndereco:=""
					Endif
				EndDo

				If lContinua
					nEstrutura:=1
					While lContinua
						TerSay(02,00,'Estrutura:')
						TerSay(03,00,'1-Pick. Caixa')
						TerSay(04,00,'2-Pulmao')
						TerSay(05,00,'4-Pick.Unit')
						TerGetRead(06,00,@nEstrutura,"9" )

						If TerEsc()
							lContinua:=.F.
							nTela := 0
						EndIf

						If nEstrutura<>1 .and. nEstrutura<>2 .and. nEstrutura<>4
							VTAlert("Escolha uma das estruturas físicas mencionadas acima.","Seq. Abastecimento",.t. , 4000)
							nTela := 1
							loop
						EndIf

						If(lContinua)
							SBE->(DBSetOrder(1))
							SBE->(DBSeek(xFilial("SBE")+cLocPad+cEndereco))

							If val(SBE->BE_ESTFIS)<>nEstrutura
								VTAlert("Estrutura física escolhida diverge da estrutura fisica da localização!","Seq. Abastecimento",.t. , 4000)
								nTela:=1
								lContinua:=.F.
								cEndereco:=""
							Else
								Exit
							Endif

						Endif
					EndDo
				End

				If lContinua
					If nEstrutura==1
						TerSay(02,00,'Est:1-Pick.Caixa.')
					ElseIf nEstrutura==2
						TerSay(02,00,'Est:2-Pulmão')
					ElseIf nEstrutura==4
						TerSay(02,00,'Est:4-Pick.Unit')
					Endif

					TerSay(03,00,'                      ')
					TerSay(04,00,'                      ')
					TerSay(05,00,'                      ')
					TerSay(06,00,'                      ')
					TerSay(03,00,'Lastro:')

					nLastro:=0
					While nLastro==0 .and.!TerEsc()
						TerGetRead(04,00,@nLastro,"999999" )
						If TerEsc()
							lContinua:=.F.
							nTela := 0
							Exit
						EndIf
						If(nLastro=0)
							VTAlert("O lastro deve ter um valor maior que zero.","Seq. Abastecimento",.t. , 4000)
							Loop
						EndIF

						TerSay(03,00,'                      ')
						TerSay(03,00,'L:'+cValToChar(nLastro))
					EndDo

					If lContinua
						TerSay(04,00,'                      ')
						TerSay(04,00,'Altura:')
						nAltura:=0
						While nAltura==0.and.!TerEsc()
							TerGetRead(05,00,@nAltura,"@E 999.99")
							TerSay(03,12,'A:'+cValToChar(nAltura))
							If TerEsc()
								lContinua:=.F.
								nTela := 0
								Exit
							EndIf
							If(nAltura=0)
								VTAlert("A altura deve ter um valor maior que zero.","Seq. Abastecimento",.t. , 4000)
								Loop
							EndIF

							TerSay(04,00,'                      ')
							TerSay(05,00,'                      ')
						EndDo
					Endif
				Endif

				If lContinua

					while(nUM<>1 .and. nUM<>2)
						TerSay(04,00,'Un.Med.:1=CX|2=UN')
						TerGetRead(05,00,@nUM,"9" )

						If TerEsc()
							lContinua:=.F.
							nTela := 0
							Exit
						EndIf

						If(nUM<>1 .and. nUM<>2)
							VTAlert("Unidade de medida inválida. Preencha com 1 ou 2.","Seq. Abastecimento",.t. , 4000)
							Loop
						EndIf

					EndDo

					If(lContinua)
						TerSay(04,00,'                      ')
						TerSay(04,00,'Un. Med.:'+Iif(nUM=1,"CX",Iif(nUM=2,"UN","NI")))
						TerSay(05,00,'                      ')

						If(nUM=1)
							While(nFatConv<=0)
								nFatConv:=0
								TerSay(05,00,'Un. por caixa:')
								TerGetRead(06,00,@nFatConv,"@E 9,999.99" )

								If TerEsc()
									lContinua:=.F.
									nTela := 0
									Exit
								EndIf

								If(nFatConv<=0)
									VTAlert("O Fator de conversão deve ter um valor maior que zero.","Seq. Abastecimento",.t. , 4000)
									Loop
								EndIf
							EndDo
						EndIF

						If(lContinua)
							If(nUM=1)
								TerSay(05,00,'                      ')
								TerSay(06,00,'                      ')
								TerSay(05,00,'Fat. Conv.: '+cValToChar(nFatConv))
							EndIf
							TerSay(06,00,'Gravar?(1=Sim|2=Nao)')
							TerGetRead(06,21,@nResp,"9" )

							If lContinua.and.nResp==1
								nRecnoZWM:=rtRecnoZWM(/*SB1->B1_COD,'00000'+cValToChar(nEstrutura),*/cEndereco)
								If(nRecnoZWM>0)
									selDelZWM(nRecnoZWM)
								EndIf
								lRetorno:=inserirZWM(SB1->B1_COD,cEndereco,nLastro,nAltura,nFatConv,nEstrutura,nUM)

								If(lRetorno)
									VTAlert("Registro realizado com sucesso!","Seq. Abastecimento",.t. , 4000)
								EndIf
							

							else
								TerCls()
								VTAlert("Operação abortada","Seq. Abastecimento",.t. , 4000)
							Endif
						Endif
					Endif
				Endif
			Else
				VTAlert("Produto nao encontrado, verifique o codigo de barras ou o codigo do produto!","Seq. Abastecimento",.t. , 4000)
			EndIf
		EndIf
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ANJT004   ºAutor  ³Microsiga           º Data ³  04/30/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Procura pelo produto atraves do codigo, codigo de barras deº±±
±±º          ³ quantidade , ou codigo de barras de volume.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fSeekProduto(cCod)
	******************************
	Local aArea 	:= getArea()
	Local aAreaSB1 	:= SB1->(getArea())
	Local nRecno	:= 0
	Local aRetPE

	SB1->(DBSetOrder(1))   
	If SB1->(DBSeek(XFilial("SB1") + cCod))
		nRecno := SB1->(RecNo())
	Else
		aRetPE:=ExecBlock("CBRETEAN",.F.,.F.,{cCod})
		If !Empty(aRetPE[1])
			nRecno := SB1->(RecNo())
		Endif
	End

	RestArea(aAreaSB1)
	RestArea(aArea)

Return nRecno

/*/{Protheus.doc} inserirZWM
	(Função responsável por inserir os dados na tabela ZWM010)
	@type  Static Function
	@author Willian Wamser
	@since 11/09/2023
	@version 1.0.0
	@param param_name, param_type, param_descr
	@return return_var, return_type, return_description
/*/
Static Function inserirZWM(cProduto,cEndereco,nLastro,nAltura,nFatConv,nEstrutura,nUm)

	Local lRetorno:=.T.

	lRetorno:=Reclock("ZWM",.T.)
		ZWM->ZWM_COD:=cProduto
		ZWM->ZWM_LOCALI:=cEndereco
		ZWM->ZWM_LASTRO:=nLastro
		ZWM->ZWM_ALTURA:=nAltura
		ZWM->ZWM_QTDCX:=nFatConv
		ZWM->ZWM_ESTRUT:='00000'+cValToChar(nEstrutura)
		If nUm==1
			ZWM->ZWM_UM:="CX"
		ElseIf nUm==2
			ZWM->ZWM_UM:="UN"
		Endif
		ZWM->ZWM_CDUSCA=RetCodUsr()
		ZWM->ZWM_DTCADA=DDATABASE
		ZWM->ZWM_IMPORT="2"
	ZWM->(MSUnlock())

Return lRetorno


/*/{Protheus.doc} rtRecnoZWM
	(retorna o código R_E_C_N_O_ do registro encontrado.)
	@type  Static Function
	@author Willian Wamser
	@since 13/09/2023
	@version 1.0.0
	@param cProduto, String, código do produto procurado
	@param cEstrutura, String, estrutura procurada
	@param cEndereco, String, endereço procurado
	@return nRecno, inteiro, recno do registro encontrado (Se retornar 0 não encontrou)
/*/
Static Function rtRecnoZWM(/*cProduto,cEstrutura,*/cEndereco)

	Local cQuery:=""
	Local nRecno:=0

	cQuery+=" SELECT "
	cQuery+=" 	R_E_C_N_O_ RECNO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("ZWM")+" "
	cQuery+=" WHERE "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	ZWM_FILIAL='"+xFilial("ZWM")+"' "
	/*cQuery+=" 	AND "
	cQuery+=" 	ZWM_COD='"+cProduto+"' "
	cQuery+=" 	AND "
	cQuery+=" 	ZWM_ESTRUT='"+cEstrutura+"' "*/
	cQuery+=" 	AND "
	cQuery+=" 	ZWM_LOCALI='"+cEndereco+"' "
	cQuery+=" 	AND "
	cQuery+=" 	ZWM_CDUSCA='"+RetCodUsr()+"' "
	/*cQuery+=" 	AND "
	cQuery+=" 	ZWM_DTCADA='"+DtoS(Date())+"' "*/

	If Select("QRYZWM") <> 0
		QRYZWM->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZWM"

	If (QRYZWM->(!Eof()) .and. QRYZWM->RECNO>0)
		nRecno:=QRYZWM->RECNO
	EndIf

Return nRecno

/*/{Protheus.doc} selDelZWM
	(Função que procura o registro na ZWM010 pelo código RECNO e deleta o mesmo.)
	@type  Static Function
	@author Willian Wamser
	@since 13/09/2023
	@version 1.0.0
	@param nRecno, inteiro, Número RECNO procurado 
/*/
Static Function selDelZWM(nRecno)

	DBSELECTAREA("ZWM")
	DBSETORDER(3)
	DBGOTO(nRecno)
	RecLock('ZWM', .F.)
    	ZWM->(DbDelete())
    ZWM->(MsUnlock())
		
Return 
