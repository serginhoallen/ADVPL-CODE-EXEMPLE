#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#DEFINE  ENTER CHR(13)+CHR(10)

/*/{Protheus.doc} PrcReCalc
Esta funcao efetua os calculos de impostos (ICMS,PIS,COF,etc) com base nas funcoes fiscais.
Observação: Eh necessario ReCalcular os valores ao clicar nos campos UB_PRODUTO, UB_QUANT pq X3_VALID tem a funcao 
			Tk273Calcula que atualiza o UB_VRUNIT com a valor padrao do sistema e desconsidera Novo Preco.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 11/12/2020
@return character, Retornará o mesmo conteúdo do campo em que foi chamada a função
/*/
User Function PrcReCalc()

	Local aArea			:= GetArea()
	Local nLine			:= IIF(Type('ParamIxb')== 'A', ParamIxb[01], n)
	Local cBckReadVar	:= ReadVar()
	Local cReadVar		:= SubStr(ReadVar(),04)
	Local cContCpo		:= IIF(Type(ReadVar()) == 'U', GdFieldGet(cReadVar,nLine), &(ReadVar()))
	Local lExecute		:= IIF(Upper(SubStr(ProcName(3),03)) $ 'RUNLTRIGUER\FCRIALINHA\TK273DELTLV\F190EQUI\F190VALQTD\F051CreateLineDel\'.Or.Upper(ProcName(02))=='FVERREST', .F., .T.)
	
	If ( U_KLLTBComImp( M->UA_TABELA ) .Or. Empty( M->UA_TABELA ) )

		ZeraCposCust( nLine )
		Return( cContCpo )
	EndIf

	If !lExecute .And. Type('ParamIxb')=='A'
		If Len(ParamIxb)>=2 
			lExecute := ParamIxb[02]
		EndIf
	EndIf

	If Type(ReadVar()) == 'U'
		&(ReadVar()) := cContCpo
	EndIf 

	Private nPosProd	:= 0
	Private cCampo		:= SubStr(ReadVar(),04)
	Private nLinha		:= IIF(Type('ParamIxb')== 'A', ParamIxb[01], n)
	Private lDeletado	:= IIF(Type('aCols')   == 'A', aCols[nLinha][Len(aHeader)+1], .T.)
	Private lCheckDel	:= IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=3, ParamIxb[03], .F.), .F.)
	Private lOnlyArray	:= IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=4, ParamIxb[04], .F.), .F.)
	Private lWillDel	:= IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=5, ParamIxb[05], .F.), .F.)
	Private lTelaDesc	:= Upper(SubStr(ProcName(3),03)) == 'CALCPRUN' .Or. Upper(SubStr(ProcName(2),03)) == 'CALCPRUN'
	Private lDescGeral 	:= Upper(SubStr(ProcName(6),03)) == 'REPLACRDESG'
	Private lHistorico 	:= Upper(SubStr(ProcName(7),03)) == 'TLVENT' .Or. Upper(SubStr(ProcName(6),03)) == 'TLVENT'
	Private lCondPgto 	:= cCampo == 'UA_CONDPG' .Or. (Upper(SubStr(ProcName(8),03))$'TMKVLDE4\TMKVCP'.And. Upper(SubStr(ProcName(6),03))=='ACOLSRECALC') // USUARIO ALTEROU COND.PGTO NO BTN.COND.PGATO
	Private lTelaF6		:= (Upper(SubStr(ProcName(8),03))=='TMKVLDE4'.And. Upper(SubStr(ProcName(6),03))=='ACOLSRECALC') // USUARIO ALTEROU (VIA F6) COND.PGTO NO BTN.COND.PGATO
	Private nTmVlrItem  := TamSx3('UB_VLRITEM')[02]
	Private nTmVrUnit   := TamSx3('UB_VRUNIT')[02]
	//??????????????????????????????????????????????????
	//| 'TMKVLDE4'																			
	//| VERIFICA SE CHAMADO Eh DO TMKVLDE4 (BTN. COND.PAGTO) VALIDACAO SE USUARIO TROCOU A COND.PAGTO
	//??????????????????????????????????????????????????

	Private lNF_SUFRAMA	:= MaFisRet(,"NF_DESCZF") > 0
	Private cIT_Campo 	:= ''
	Private cNotCalcImp := SuperGetMV('ES_IMPNCAL',,'IPI\ICR')
	Private nE4Acresc 	:= Posicione('SE4',1,xFilial('SE4')+M->UA_CONDPG,'E4_ACRSFIN')
	Private lRegraDesc 	:= M->UA_DESC1 + M->UA_DESC2 + M->UA_DESC4 + IIF( nLinha > 0, GdFieldGet('UB_DESC',nLinha), 0 ) > 0
	Private lImposto	:= .F.		//	VARIAVEL VERIFICA SE O ITEM TEM IMPOSTO
	Private lCheckQtd  	:= .T.
	Private lAltCabec 	:= .F.
	Private lFirstRun	:= .T.	

	//????????????
	//| 	TELEVENDAS
	//????????????
	Private nPTotal   := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_VLRITEM"	})
	Private nPPrUnit  := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_VRUNIT"	})
	Private nPProduto := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_PRODUTO"	})
	Private nPDescri  := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_DESCRI"	})
	Private nPItem	  := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_ITEM"		})
	Private nPQuant   := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_QUANT"	})
	Private nPBaseI   := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_BASEICM"	})

	Private nPPAcre   := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_ACRE"		})
	Private nPVAcre   := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_VALACRE"	})
	Private nPPDesc   := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_DESC"		})
	Private nPVDesc   := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_VALDESC"	})
	Private nPTES	  := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_TES"		})
	Private nPPrcTab  := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_PRCTAB"	})
	//Private nPDesVen  := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_DESCVEN"	})

	Private nPPrcAcr  := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_VRCACRE"	})
	Private nPTotAcr  := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_TOTACRE"	})

	Private _MERCADORIA	:=	1	// [1] VALOR TOTAL DO MERCADORIA
	Private _DESCONTO	:=	2	// [2] VALOR TOTAL DO DESCONTO
	Private _ACRESCIMO	:=	3	// [3] VALOR DO ACRESCIMO FINANCEIRO DA CONDICAO DE PAGAMENTO
	Private _FRETE		:=	4	// [4] VALOR TOTAL DO FRETE
	Private _DESPESA	:=	5	// [5] VALOR TOTAL DA DESPESA
	Private _TOTAL		:=	6	// [6] TOTAL DO PEDIDO
	Private _SUFRAMA	:=	7	// [7] VALOR TOTAL DA SUFRAMA
	Private _BASEDUP	:=	8	// [8] BASE DA DUPLICATA (VALOR LÍQUIDO DA CONDIçãoo DE PAGAMENTO)


	//????????????????????????????????????????
	//|	ParamIxb															
	//|	ParamIxb[1]	= Numero da Linha										
	//| ParamIxb[2] = Forca a Execucao da Rotina para Recalcular Valores	
	//|	ParamIxb[3] = Verifica Item deletado.(Utilizado na troca UA_TABELA)	
	//|	ParamIxb[4] = Atualiza apenas o aProdXImp, nao aCols				
	//|	ParamIxb[5] = Item sera deletado 
	//????????????????????????????????????????


	//????????????????????????????????????????????
	//| COMPORTAMENTO DESPESA \ ACRESCIMO FINANCEIRO
	//????????????????????????????????????????????
	//|                                                                                    	
	//|. GATILHO CONTATO PREENCHE DEPESA  [ IncDesp() ] 				                    
	//|                                                                                    	
	//| AO INFORMAR PRODUTO, NOVOS ITENS, NAO CONSIDERA DESPESA\ACRES. [ PrcReCalc() ]		
	//| 2.1. UB_VRCACRE = (PRC.TAB-REGRA DESC)+IMPOSTOS+ACRES.FIN                          	
	//|																						
	//|. BOTAO COND.PAGAMENTO 				                                                
	//|    3.1. NA CHAMADA DA TELA DE COND.PAG Eh RATEADO DESP\ACRES (NA BASE DO ICMS) 		
	//|			 AO(s) ITEM(s) PARA COMPOR O VALOR DE CADA PARCELA [ TMKVLDE4 ]				
	//|                                                                                    	
	//|    3.2. AO FECHAR TELA DE COND.PAG Eh ZERADO AS DESPESAS E DESFEITO O RATEADO DO(s)	
	//|         ITEM(s) (BASE DO ICMS Eh RESTAURADA AO VALOR ORIGINAL) [ TMKVCP ] 			
	//|                                                                                    	
	//|. AO CONFIRMAR O ATENDIMENTO Eh REALIZADO O RATEIO IDEM 3.1  [ TKGRPED ] 			
	//|    4.1 CASO NAO FOI CONFIRMADA O ATENDIMENTO N? Eh POSSIVEL DESFAZER O RATEIO		
	//| 		(NAO HA P.E NESSE MOMENTO \ BASE ICMS FICARA COM DESPESAS\ACRES.FINANCEIRO)	 
	//|			 AO INFORMAR NOVO PRODUTO VOLTARA O VALOR DA BASE SEM ACRES.\DESPESA		
	//|			                                                                        	
	//|			                                                                        	
	//|* NAO CONSIDERAR IPI e ICMS RETIDO PARA COMPOR O VALOR UNIT?IO DO PRODUTO			
	//|* IPI ESTA COMPONDO O VALOR DA PARCELA DO(S) TITULO(s)				                
	//|* ICMS RETIDO COMPOEM TOTAL DA NOTA			                                        
	//|			                                                                        	
	//????????????????????????????????????????????

	//??????????????????????????????????????????????????
	//| ARRAY aValores
	//??????????????????????????????????????????????????
	//|#DEFINE MERCADORIA		1	// Valor total do mercadoria								
	//|#DEFINE DESCONTO			2	// Valor total do desconto									
	//|#DEFINE ACRESCIMO		3	// Valor do acrescimo financeiro da condicao de pagamento	
	//|#DEFINE FRETE			4	// Valor total do frete										
	//|#DEFINE DESPESA			5	// Valor total da despesa									
	//|#DEFINE TOTAL			6	// Total do pedido											
	//|#DEFINE SUFRAMA			7	// Valor total da suframa									
	//|#DEFINE BASEDUP			8	// Base da duplicata (Valor líquido da condição de pagamento)
	//|                                                 									          
	//??????????????????????????????????????????????????

	//??????????????????????????????????????????????????
	//| CABEC DO ARRAY - DADOS GERAIS
	//??????????????????????????????????????????????????
	//|Aadd(aProdxImp, {	aCols[n][nPItem],;			//	[01] ITEM          					
	//|						aCols[n][nPProduto],;		//	[02] COD.PRODUTO              		
	//|						cDescProd,;					//	[03] DESCRICAO DO PRODUTO            
	//| 					0 ,;						//	[04] PRECO DE TABELA                     
	//| 					0 ,;						//	[05] VLR.PRODUTO + IMPOSTOS              
	//| 					0 ,;						//	[06] VLR. TOTAL IMPOSTOS 2 DECIMAIS     
	//| 					aCols[n][nPQuant],;			//	[07] QUANTIDADE               		
	//| 					'',;						//  [08] MAIOR QTD\R$\TES (CONSULTADO X OFERT)
	//| 					'',; 						//	[09] Nao usado  	                   
	//|                    	nVlrSuframa ,;				//	[10] DESCONTO SUFRAMA(ICMS/PIS/COFINS)
	//|                    	aCols[n][nPTES],;	        //  [11] TES							      
	//|                    	Cliente\Loja,;              //  [12] Cliente\Loja					
	//|                    	Condicao Pagamento,;        //  [13] Cond.Pagamento					
	//|                    	Tabela de Preco,; 	 	    //  [14] Tabela de Preco				
	//|						aCols[nLinha][nPPrUnit],;	//	[15] R$ Preco Unit. 				
	//|						M->UA_DESC4,;				//	[16] % Desconto Cabec				
	//|						0,;  						//	[17] VLR. TOTAL IMPOSTOS 4 DECIMAIS	
	//|						0,;							//	[18] PRECO A SER PRATICADO                
	//|						0,;							//	[19] ALIQ.ICMS-SUF                      
	//|						UA_DESCG,;					//	[20] % DESCONTO GERAL				
	//|						0,; 						//	[21] SOMA ALIQUOTAS IMPOSTOS		
	//|						0,; 						//	[22] PRECO DA FORMACAO DE PRECO		
	//|						UA_ACREG,;					//	[23] % ACRESCIMO CONCEDIDO VENDEDOR	
	//|						0,;							//	[24] % DESCONTO  CONCEDIDO VENDEDOR	
	//|						.F.			})				//	[25] FLAG EXISTE TES <> NO AT          
	//??????????????????????????????????????????????????
	//| ITENS DO ARRAY - DADOS DOS IMPOSTOS   ( ARRAY DENTRO DO aProdXImp )
	//??????????????????????????????????????????????????
	//|	Aadd(aProdxImp[nPosProd], {	cImposto,;			//	[01] COD.IMPOSTO				
	//|								cDescImp,;			//	[02] DESCRICAO IMPOSTO              
	//|								nBaseImp,;			//	[03] BASE                           
	//|								nAliqImp,;			//	[04] ALIQUOTA                       
	//|								nValorImp,;			//	[05] VALOR                         
	//|								nVlImp4Dec})		//	[06] VALOR                         	
	//|								nTruImp4Dec})		//	[07] VALOR IMPOSTO 4DEC \ QTD -> TRUNCADO
	//??????????????????????????????????????????????????

	nPosProd 	:=	Ascan(aProdxImp, {|X| AllTrim(X[1]) ==  AllTrim(aCols[nLinha][nPItem]) })
	lCheck	 	:=	.T.

	If lExecute .And. (!lDeletado .Or. lCheckDel)

		//| VERIFICA SE HOUVE ALTERACAO DE CLIENTE\COND.PAG\TABELA
		If Len(aProdxImp) >= nLinha .And. nPosProd > 0

			If 	aProdxImp[nPosProd][12] != AllTrim(M->UA_CLIENTE+M->UA_LOJA) .Or.; // aProdxImp[nLinha][13] != AllTrim(M->UA_CONDPG) .Or.;
				aProdxImp[nPosProd][14] != AllTrim(M->UA_TABELA) .Or. aProdxImp[nPosProd][16] != M->UA_DESC4
				
				lAltCabec := .T.

			ElseIf cCampo == 'UB_TES' 
				lCheck	  := IIF( aProdxImp[nPosProd][11] == aCols[nLinha][nPTES], .F., lCheck   )
				lAltCabec := IIF( aProdxImp[nPosProd][11] != aCols[nLinha][nPTES], .T., lAltCabec)		
				//	SE HOUVER ALTERACAO DA TES APAGA OS ITENS DE IMPOSTOS NO ARRAY aProdXImp
			EndIf

			If lDeletado
				lCheck := .F.
			EndIf

		EndIf

		If lCheck

			//??????????????????????????????????????
			//| OCORRENCIA DE CASOS ONDE aNF_IMPOSTO\aValores = VAZIO  (F10)		
			//|																		
			//| aValores[_SUFRAMA] > 0 RODA Tk273Calcula->Tk273ReCalc QUE ZERA aValores
			//|	MaFisRet(1, "IT_PRCUNI") <> GdFieldGet('UB_VRUNIT', 1)				
			//??????????????????????????????????????
			If aValores[_MERCADORIA] == 0 .Or.	aValores[_TOTAL] == 0 .Or. 	aValores[_BASEDUP] == 0
				lReCalImp := .T.
				lReCalDel := IIF(lDeletado, .F., .T.)
				lVisual   := Nil
				lSoItem   := .T.
				MaColsToFis(aHeader,aCols,nLinha,"TK271",lReCalImp,lVisual,lReCalDel,lSoItem)
				Eval(bListRefresh)
			EndIf

			
			//?????????????????
			//| VERIFICA\ATUALIZA DESCONTOS
			//?????????????????
			If !lCondPgto

				If !lHistorico
					lCheck := ChkDesconto()
				Else

					//| SE Eh UM ITEM DO HISTORICO CRIA O ITEM NO ARRAY aProdXImp
					CheckImpXProd({}, .F.)
				EndIf
			Else

				//| ALTERACAO DA COND.PAGTO (F6\TMKVLDE4\ACOLSRECALC)	
				//| ATUALIZA CAMPOS DE R$ IPI, R$ ST, R$ PRECO FINAL	
				//| BUSCA VALORES BASEADO NO PRECO COM ACRESCIMO E QTD 1
				//|	lCheck := .F. - NAO PRECISA RECALCULAR\VERIFICAR 	
				CalcPrcXImp(.F.)
				ImpSobPrcAcre()
				lCheck := .F.				

			EndIf
		EndIf

		If lCheck

			//| CARREGA TODOS OS IMPOSTOS
			aNF_IMPOSTOS := MaFisRet(, "NF_IMPOSTOS")

			If lAltCabec
				//|VERIFICA SE HOUVE ALTERACAO DE CABEC. DO ATENDIMENTO
				//|	SE HOUVE ALTERACAO ZERA ARRAY aProdXImp 		
				//|	OBS.: Eh NECESSARIO CARREGAR ANTES aNF_IMPOSTOS  
				CheckImpXProd({}, .T.)
			EndIf

			//| VERIFICA SE IMPOSTO EXISTE EM aNF_IMPOSTOS	
			//|	 CheckImpXProd() ALIMENTA\ATUALIZA aProdXImp
			If Ascan(aNF_IMPOSTOS, {|X| 'ICM' $ X[2]} ) > 0

				nIT_BASEICM	:= MaFisRet(nLinha, "IT_BASEICM") 		//	Valor da Base de ICMS
				nIT_ALIQICM	:= MaFisRet(nLinha, "IT_ALIQICM") 		//	Aliquota de ICMS
				nIT_VALICM	:= MaFisRet(nLinha, "IT_VALICM") 		//	Valor do ICMS Normal		
				lImposto	:= IIF(lImposto, .T., nIT_VALICM > 0)
				aParametro	:= {'ICM', nIT_BASEICM, nIT_ALIQICM, nIT_VALICM, "IT_VALICM" }	//	[03]
				CheckImpXProd(aParametro)
				
				MAFISALT("IT_BASESOL",acols[n][32],Len(aCols))
				nIT_BASESOL	:= MaFisRet(nLinha, "IT_BASESOL") 		//	Base do ICMS Solidario
				nIT_ALIQSOL	:= MaFisRet(nLinha, "IT_ALIQSOL") 		//	Aliquota do ICMS Solidario
				nIT_VALSOL	:= MaFisRet(nLinha, "IT_VALSOL") 		//	Valor do ICMS Solidario
				lImposto	:= IIF(lImposto, .T., nIT_VALSOL > 0)
				aParametro	:= {'ICR', nIT_BASESOL, nIT_ALIQSOL, nIT_VALSOL, "IT_VALSOL" }	//	[ 19/05 ]
				CheckImpXProd(aParametro)

				nIT_ALIQCMP	:= MaFisRet(nLinha, "IT_ALIQCMP")	 	//	Aliquota para calculo do ICMS Complementar
				nIT_VALCMP	:= MaFisRet(nLinha, "IT_VALCMP") 		//	Valor do ICMS Complementar do item
				lImposto	:= IIF(lImposto, .T., nIT_VALCMP > 0)
				aParametro	:= {'ICC', 0, nIT_ALIQCMP,  nIT_VALCMP, "IT_VALCMP" }	//	[12/22]
				CheckImpXProd(aParametro)

				nIT_BASEICA	:= MaFisRet(nLinha, "IT_BASEICA") 		//	Base do ICMS sobre o frete autonomo
				nIT_VALICA	:= MaFisRet(nLinha, "IT_VALICA") 		//	Valor do ICMS sobre o frete autonomo
				nIT_VALICA	:= MaFisRet(nLinha, "IT_VALICA") 		//	Valor do Frete Autonomo
				lImposto	:= IIF(lImposto, .T., nIT_VALICA > 0)
				aParametro	:= {'ICA', nIT_BASEICA, nIT_VALICA, nIT_VALICA, "IT_VALICA" }		// [ 20 ]
				CheckImpXProd(aParametro)
															
				nIT_BASETST	:= MaFisRet(nLinha, "IT_BASETST")  		//	Base do ICMS sobre o frete autonomo
				nIT_ALIQTST	:= MaFisRet(nLinha, "IT_ALIQTST")  		//	Valor do ICMS sobre o frete autonomo
				nIT_VALTST	:= MaFisRet(nLinha, "IT_VALTST")  		//	Valor do Frete Autonomo
				lImposto	:= IIF(lImposto, .T., nIT_VALTST > 0)
				aParametro	:= {'TST', nIT_BASETST, nIT_ALIQTST, nIT_VALTST, "IT_VALTST" }		// [ 21 ]
				CheckImpXProd(aParametro)

			EndIf
			
			If Ascan(aNF_IMPOSTOS, {|X| 'IPI' $ X[2]} )  > 0
				// O Imposto sobre Produtos Industrializados
				// aIT_IPI 	:= MaFisRet(nLinha, "IT_IPI")
				//MAFISALT("IT_BASEIPI",acols[n][6],Len(aCols))			//	Array contendo os valores de IPI
				nIT_BASEIPI	:= MaFisRet(nLinha, "IT_BASEIPI") 		//	Valor da Base do IPI
				nIT_ALIQIPI	:= MaFisRet(nLinha, "IT_ALIQIPI") 		//	Aliquota de IPI
				nIT_VALIPI 	:= MaFisRet(nLinha, "IT_VALIPI") 		//	Valor do IPI
				lImposto	:= IIF(lImposto, .T., nIT_VALIPI > 0)
				aParametro	:= {'IPI', nIT_BASEIPI, nIT_ALIQIPI, nIT_VALIPI, "IT_VALIPI" }	//	[04]
				CheckImpXProd(aParametro)
			EndIf
			

			If Ascan(aNF_IMPOSTOS, {|X| 'ISS' $ X[2]} ) > 0
				// Instituto Nacional do Seguro Social
				// aIT_ISS 	:= MaFisRet(nLinha, "IT_ISS") 			//	Array contendo os valores de ISS
				nIT_BASEISS := MaFisRet(nLinha, "IT_BASEISS")		//	Base de Calculo do ISS
				nIT_ALIQISS	:= MaFisRet(nLinha, "IT_ALIQISS")  		//	Aliquota de ISS do item
				nIT_VALISS 	:= MaFisRet(nLinha, "IT_VALISS")			//	Valor do ISS do item
				lImposto	:= IIF(lImposto, .T., nIT_VALISS > 0)
				aParametro	:= {'ISS', nIT_BASEISS, nIT_ALIQISS, nIT_VALISS, "IT_VALISS" }	//	[02]
				CheckImpXProd(aParametro)
			EndIf

			If Ascan(aNF_IMPOSTOS, {|X| 'IRR' $ X[2]} ) > 0
				// aIT_IR 		:= MaFisRet(nLinha, "IT_IR")			//	Array contendo os valores do Imposto de renda
				nIT_BASEIRR := MaFisRet(nLinha, "IT_BASEIRR")		//	Base do Imposto de Renda do item
				nIT_ALIQIRR	:= MaFisRet(nLinha, "IT_ALIQIRR") 		//	Aliquota de Calculo do IR do Item
				nIT_VALIRR 	:= MaFisRet(nLinha, "IT_VALIRR")			//	Valor do IR do Item
				lImposto	:= IIF(lImposto, .T., nIT_VALIRR > 0)
				aParametro	:= {'IRR', nIT_BASEIRR, nIT_ALIQIRR, nIT_VALIRR, "IT_VALIRR" }	//	[01]
				CheckImpXProd(aParametro)
			EndIf

			If Ascan(aNF_IMPOSTOS, {|X| 'INSS' $ X[2]} ) > 0
				//	(Instituto Nacional do Seguro Social
				// aIT_INSS 	:= MaFisRet(nLinha, "IT_INSS")		//	Array contendo os valores de INSS
				nIT_BASEINS	:= MaFisRet(nLinha, "IT_BASEINS") 		//	Base de calculo do INSS
				nIT_ALIQINS	:= MaFisRet(nLinha, "IT_ALIQINS") 		//	Aliquota de Calculo do INSS
				nIT_VALINS 	:= MaFisRet(nLinha, "IT_VALINS")			//	Valor do INSS
				lImposto	:= IIF(lImposto, .T., nIT_VALINS > 0)
				aParametro	:= {'INS', nIT_BASEINS, nIT_ALIQINS, nIT_VALINS, "IT_VALINS" }	//	[06]
				CheckImpXProd(aParametro)
			
				nIT_BASEINA	:= MaFisRet(nLinha, "IT_BASEINA") 		//	Base de calculo do INSS Condi?es Especiais
				IT_ALIQINA  := MaFisRet(nLinha, "IT_ALIQINA")		//	Aliquota de calculo do INSS Condi?es Especiais
				nIT_VALINA	:= MaFisRet(nLinha, "IT_VALINA") 		//	Valor do INSS Condi?es Especiais
				lImposto	:= IIF(lImposto, .T., nIT_VALINA > 0)
				aParametro	:= {'INA', nIT_BASEINA, nIT_ALIQINA, nIT_VALINA, "IT_VALINA" }	//	[23]
				CheckImpXProd(aParametro)		
			EndIf				

			If Ascan(aNF_IMPOSTOS, {|X| 'PIS' $ X[2]} ) > 0
				// Programa de Integração Social

				nIT_BASEPIS	:= MaFisRet(nLinha, "IT_BASEPIS") 		//	Base de calculo do PIS
				nIT_ALIQPIS := MaFisRet(nLinha, "IT_ALIQPIS")		//	Aliquota de calculo do PIS
				nIT_VALPIS 	:= MaFisRet(nLinha, "IT_VALPIS")			//	Valor do PIS
				lImposto	:= IIF(lImposto, .T., nIT_VALPIS > 0)
				aParametro	:= {'PIS', nIT_BASEPIS, nIT_ALIQPIS, nIT_VALPIS, "IT_VALPIS" }	//	[09] - 'PIS - Via Retenção'
				CheckImpXProd(aParametro)

				
				nIT_BASEPIS	:= MaFisRet(nLinha, "IT_BASEPS2") 		//	Base de calculo do PIS
				nIT_ALIQPIS := MaFisRet(nLinha, "IT_ALIQPS2")		//	Aliquota de calculo do PIS
				nIT_VALPIS 	:= MaFisRet(nLinha, "IT_VALPS2")		//	Valor do PIS
				lImposto	:= IIF(lImposto, .T., nIT_VALPIS > 0)
				aParametro	:= {'PS2', nIT_BASEPIS, nIT_ALIQPIS, nIT_VALPIS, "IT_VALPS2" }	//	[07] - 'PIS - Via Apuração'
				CheckImpXProd(aParametro)

				
				nIT_BASEPIS	:= MaFisRet(nLinha, "IT_BASEPS3") 		//	Base de calculo do PIS
				nIT_ALIQPIS := MaFisRet(nLinha, "IT_ALIQPS3")		//	Aliquota de calculo do PIS
				nIT_VALPIS 	:= MaFisRet(nLinha, "IT_VALPS3")			//	Valor do PIS
				lImposto	:= IIF(lImposto, .T., nIT_VALPIS > 0)
				aParametro	:= {'PS3', nIT_BASEPIS, nIT_ALIQPIS, nIT_VALPIS, "IT_VALPS3" }	//	[13] - 'PIS - Subst. Tributaria'
				CheckImpXProd(aParametro)
			EndIf

			If Ascan(aNF_IMPOSTOS, {|X| 'COF' $ X[2]} )  > 0
				// Contribuição para o Financiamento da Seguridade Social
				nIT_BASECOF := MaFisRet(nLinha, "IT_BASECOF")		//	Base de calculo do COFINS
				nIT_ALIQCOF := MaFisRet(nLinha, "IT_ALIQCOF")		//	Aliquota de calculo do COFINS		
				nIT_VALCOF	:= MaFisRet(nLinha, "IT_VALCOF") 		//	Valor do COFINS
				lImposto	:= IIF(lImposto, .T., nIT_VALCOF > 0)
				aParametro	:= {'COF', nIT_BASECOF, nIT_ALIQCOF, nIT_VALCOF, "IT_VALCOF" }	//	[08] - 'COFINS - Via Apuração'
				CheckImpXProd(aParametro)
				
						
				nIT_BASECOF := MaFisRet(nLinha, "IT_BASECF2") 		//	Base de calculo do COFINS
				nIT_ALIQCOF := MaFisRet(nLinha, "IT_ALIQCF2") 		//	Aliquota de calculo do COFINS		
				nIT_VALCOF	:= MaFisRet(nLinha, "IT_VALCF2")  		//	Valor do COFINS
				lImposto	:= IIF(lImposto, .T., nIT_VALCOF > 0)
				aParametro	:= {'CF2', nIT_BASECOF, nIT_ALIQCOF, nIT_VALCOF, "IT_VALCF2" }	//	[10] - 'COFINS - Via Retenção'
				CheckImpXProd(aParametro)

				
				nIT_BASECOF := MaFisRet(nLinha, "IT_BASECF3") 		//	Base de calculo do COFINS
				nIT_ALIQCOF := MaFisRet(nLinha, "IT_ALIQCF3") 		//	Aliquota de calculo do COFINS		
				nIT_VALCOF	:= MaFisRet(nLinha, "IT_VALCF3")  		//	Valor do COFINS
				lImposto	:= IIF(lImposto, .T., nIT_VALCOF > 0)
				aParametro	:= {'CF3', nIT_BASECOF, nIT_ALIQCOF, nIT_VALCOF, "IT_VALCF3" }	//	[14] - 'COFINS - Subst. Tributaria'
				CheckImpXProd(aParametro)
			EndIf
				
			If Ascan(aNF_IMPOSTOS, {|X| 'CSL' $ X[2]} ) > 0
				// Contribuição Social sobre o Lucro L?uido
				nIT_BASECSL	:= MaFisRet(nLinha, "IT_BASECSL") 		//	Base de calculo do CSLL
				nIT_ALIQCSL := MaFisRet(nLinha, "IT_ALIQCSL")		//	Aliquota de calculo do CSLL
				nIT_VALCSL	:= MaFisRet(nLinha, "IT_VALCSL") 		//	Valor do CSLL
				lImposto	:= IIF(lImposto, .T., nIT_VALCSL > 0)
				aParametro	:= {'CSL', nIT_BASECSL, nIT_ALIQCSL, nIT_VALCSL, "IT_VALCSL" }	//	[11]
				CheckImpXProd(aParametro)
			EndIf
			
			If Ascan(aNF_IMPOSTOS, {|X| 'FUN' $ X[2]} ) > 0
				//	Fundo de Assist?cia ao Trabalhador Rural		
				nIT_BASEFUN	:= MaFisRet(nLinha, "IT_BASEFUN") 		//	Base de calculo do FunRural
				nIT_PERFUN  := MaFisRet(nLinha, "IT_PERFUN")			//	Aliquota de calculo do FunRural
				nIT_FUNRURAL:= MaFisRet(nLinha, "IT_FUNRURAL") 		//	Valor do FunRural
				lImposto	:= IIF(lImposto, .T., nIT_FUNRURAL > 0)
				aParametro	:= {'FRU', nIT_BASEFUN, nIT_PERFUN, nIT_FUNRURAL, "IT_FUNRURAL" }		//	[24]
				CheckImpXProd(aParametro)
			EndIf	

			If Ascan(aNF_IMPOSTOS, {|X| 'SES' $ X[2]} ) > 0
				nIT_BASESES	:= MaFisRet(nLinha, "IT_BASESES") 		//	Base de calculo do SEST/SENAT
				nIT_ALIQSES := MaFisRet(nLinha, "IT_ALIQSES")			//	Aliquota de calculo do SEST/SENAT
				nIT_VALSES	:= MaFisRet(nLinha, "IT_VALSES") 		//	Valor do SEST/SENAT
				lImposto	:= IIF(lImposto, .T., nIT_VALSES > 0)
				aParametro	:= {'SES', nIT_BASESES, nIT_ALIQSES, nIT_VALSES, "IT_VALSES" }		//	[15]
				CheckImpXProd(aParametro)
			EndIf	

			If Ascan(aNF_IMPOSTOS, {|X| 'FET' $ X[2]} ) > 0
				// Fundo Estadual de Transporte e Habitação (FETHAB) - MT
				nIT_BASEFET	:= MaFisRet(nLinha, "IT_BASEFET")  		//	Base de calculo do FETHAB
				nIT_ALIQFET := MaFisRet(nLinha, "IT_ALIQFET") 		//	Aliquota de calculo do FETHAB
				nIT_VALFET	:= MaFisRet(nLinha, "IT_VALFET")  		//	Valor do FETHAB
				lImposto	:= IIF(lImposto, .T., nIT_VALFET > 0)
				aParametro	:= {'FET', nIT_BASEFET, nIT_ALIQFET, nIT_VALFET, "IT_VALFET" }		//	[16]
				CheckImpXProd(aParametro)
			EndIf
		
			If Ascan(aNF_IMPOSTOS, {|X| 'FAV' $ X[2]} ) > 0
				// Fundo de Apoio a Bovinocultura de Corte
				nIT_BASEFAB	:= MaFisRet(nLinha, "IT_BASEFAB") 		//	Base de calculo do FABOV
				nIT_ALIQFAB := MaFisRet(nLinha, "IT_ALIQFAB") 		//	Aliquota de calculo do FABOV
				nIT_VALFAB	:= MaFisRet(nLinha, "IT_VALFAB")  		//	Valor do FABOV
				lImposto	:= IIF(lImposto, .T., nIT_VALFAB > 0)
				aParametro	:= {'FAB', nIT_BASEFAB, nIT_ALIQFAB, nIT_VALFAB, "IT_VALFAB" }		//	[17]
				CheckImpXProd(aParametro)
			EndIf
				
			If Ascan(aNF_IMPOSTOS, {|X| 'FAC' $ X[2]} ) > 0
				// Fundo de Apoio a Cultura da Soja (FACS) - MT
				nIT_BASEFAC	:= MaFisRet(nLinha, "IT_BASEFAC") 		//	Base de calculo do FACS
				nIT_ALIQFAC := MaFisRet(nLinha, "IT_ALIQFAC") 		//	Aliquota de calculo do FACS
				nIT_VALFAC	:= MaFisRet(nLinha, "IT_VALFAC")  		//	Valor do FACS
				lImposto	:= IIF(lImposto, .T., nIT_VALFAC > 0)
				aParametro	:= {'FAC', nIT_BASEFAC, nIT_ALIQFAC, nIT_VALFAC, "IT_VALFAC" }		//	[18]
				CheckImpXProd(aParametro)
			EndIf			
		
			If Ascan(aNF_IMPOSTOS, {|X| 'FUM' $ X[2]} ) > 0
				// 	Fundo Maranhense de Combate a Pobreza - FUMACOP
				nIT_BASEFUM	:= MaFisRet(nLinha, "IT_BASEFUM") 		//	Base de calculo do FUMACOP
				nIT_ALIQFUM := MaFisRet(nLinha, "IT_ALIQFUM") 		//	Aliquota de calculo do FUMACOP
				nIT_VALFUM	:= MaFisRet(nLinha, "IT_VALFUM")  		//	Valor do FUMACOP
				lImposto	:= IIF(lImposto, .T., nIT_VALFUM > 0)
				aParametro	:= {'FUM', nIT_BASEFUM, nIT_ALIQFUM, nIT_VALFUM, "IT_VALFUM" }		//	[XX]
				CheckImpXProd(aParametro)
			EndIf			

			If Ascan(aNF_IMPOSTOS, {|X| 'SEN' $ X[2]} ) > 0
				// 	Serviço Nacional de Aprendizagem Rural
				nIT_BSSENAR	:= MaFisRet(nLinha, "IT_BSSENAR") 		//	Base de calculo do SENAR
				nIT_ALSENAR := MaFisRet(nLinha, "IT_ALSENAR") 		//	Aliquota de calculo do SENAR
				nIT_VLSENAR	:= MaFisRet(nLinha, "IT_VLSENAR")  		//	Valor do SENAR
				lImposto	:= IIF(lImposto, .T., nIT_VLSENAR > 0)
				aParametro	:= {'SENAR', nIT_BSSENAR, nIT_ALSENAR, nIT_VLSENAR, "IT_VLSENAR" }		//	[XX]
				CheckImpXProd(aParametro)
			EndIf								

			//| SE NAO TEM IMPOSTO NO ITEM 										
			//| VERIFICA SE NO aProdxImp, DO ITEM, EXISTE ALGUM ARRAY DESSE IMPOSTO
			//| SE TIVER DELETA OS IMPOSTOS DO ARRAY 							
			If !lImposto

				If Len(aProdXImp) >= nLinha			
					DelAllImp(nLinha, .F.)
				Else 
					//| CRIA NOVO ITEM NO ARRAY aProdXImp (CABEC+IMPOSTOS)
					CheckImpXProd({}, .F.)
				EndIf

			EndIf
				
			// CALCULO PARA EMBUTIR O VALOR DOS IMPOSTOS  ( POR DENTRO )
			IIF(!lOnlyArray, CalcPrcXImp(.T.), )


			If lCheck .And. !lOnlyArray

				//| ROTINA CARREGAMENTO DA FUNCAO FISCAL COM BASE NO ACOLS E AHEADER
				//| OBS.: NAO RECALCULA... ATUALIZA SIM... PARA SER ATULIZADO NA FUNCAO ImpSobPrcAcre
				lRecalImp	:=	.F.
				lVisual 	:= 	.F.
				lRecalDel 	:=	IIF(lDeletado, .F., .T.)
				lSoItem 	:=	.T.
				MaColsToFis(aHeader,aCols,nLinha,"TK271",lRecalImp,lVisual,lRecalDel,lSoItem)	//	ExpA1: Variavel com a estrutura do aHeader
																								//	ExpA2: Variavel com a estrutura do aCols                     
																								//	-> ExpN3: Item a ser carregado [ Nil = Todos ]          (opc)
																								//	ExpC4: Nome do programa                                 (opc)
																								//	ExpL5: Indica se o recalculo dos impostos deve ser feito(opc)
																								//	ExpL6: Indica se o recalculo dos impostos deve ser feito(opc)
																								//	ExpL7: Indica se o recalculo vai considerar as linhs apagadas
		
				//|  ATUALIZA CAMPOS DE R$ IPI, R$ ST, R$ PRECO FINAL			
				//|  BUSCA VALORES BASEADO NO PRECO COM ACRESCIMO E QTD 1		
				//|  PRECO FINAL = (PRC.C\ACRE + VLR.IPI + VLR.ST ) - VLR.SUFRAMA
				ImpSobPrcAcre()
				
			EndIf

		EndIf

		If !(lNF_SUFRAMA .And. lHistorico)
			lReCalImp := .T.
			lReCalDel := IIF(lDeletado, .F., .T.)
			lVisual   := Nil
			lSoItem   := .T.
			MaColsToFis(aHeader,aCols,nLinha,"TK271",lReCalImp,lVisual,lReCalDel,lSoItem)

			//|	MANOBRA PARA ACERTA VALORES SUFRAMA
			If lNF_SUFRAMA 
				MaFisAlt("IT_PRCUNI",GdFieldGet("UB_VRUNIT", n),nLinha)
				MaFisAlt("IT_VALMERC",A410Arred( GdFieldGet("UB_QUANT", n) * GdFieldGet("UB_VRUNIT", n), "UB_VLRITEM"),nLinha)
			EndIf
		EndIf

		If nPosProd > 0

			//|	VERIFICA SE EXISTES TES <> NO MESMO ATENDIMENTO	
			//| E GRAVA CONSULTADOS X OFERTADOS
			If cCampo $ 'UB_QUANT\UB_TES' .Or. lTelaDesc .Or. lDescGeral
				
				// FLAG INFO QUE EXISTE TES <> NO AT
				If cCampo $ 'UB_QUANT\UB_TES'.And.!Empty(GdFieldGet('UB_TES',nLinha)) .And. Ascan(aProdxImp, {|X| AllTrim(X[11]) != AllTrim(GdFieldGet('UB_TES',nLinha)) }) > 0
					aProdxImp[nPosProd][25] := .T.
				EndIf
				
			EndIf
		EndIf

	EndIf

	__ReadVar := cBckReadVar
	aSort(aProdxImp,,,{|X,Y| X[1] < Y[1] })
	IIF(oGetTLV:oBrowse:ColPos==nPProduto, oGetTLV:oBrowse:ColPos:=(nPQuant-1),)
	Eval(bListRefresh)
	RestArea(aArea)
	nAleeficm := NIL	//limpando variavel usada para armazenar aliquota do ICMS Diferido
Return(cContCpo)


Static Function CheckImpXProd(aImpostos, lAltCabec)

	Local aDescImp 	   := {	'IRRF Imposto de Renda',;		//	[01]	-	OK
							'ISS Imp. Serviço',;			//	[02]	-	OK
							'ICMS',;						//	[03]	-	OK
							'IPI',;							//	[04]	-	OK
							'ICMS Retido',;					//	[05]	-	OK 	- IDEM [19]
							'INSS',;						//	[06]	-	OK
							'PIS/PASEP - Via Apuração',;	//	[07]	-	OK
							'COFINS - Via Apuração',;		//	[08]	-	OK
							'PIS/PASEP - Via Retenção',;	//	[09]	-	OK
							'COFINS - Via Retenção',;		//	[10]	-	OK
							'CSLL - Via Retenção',;			//	[11]	-	OK
							'ICMS Complementar',; 			// 	[12]	-	OK
							'PIS/PASEP - Subst. Tributaria',;//	[13]	-	OK
							'COFINS - Subst. Tributaria',;	//	[14]	-	OK
							'SEST/SENAT',;					//	[15]	-	OK
							'FETHAB',;						//	[16]	-	OK
							'FABOV',;						//	[17]	-	xx
							'FACS',;						//	[18]	-	xx
							'ICMS Retido ',;				//	[19]	-	OK 	- IDEM [05]
							'ICMS ref. Frete Autonomo',;	//	[20]	-	OK
							'ICMS ref. Frete Autonomo - ST',;//	[21]	-	OK
							'ICMS Complementar ',;			//	[22]	-	OK	- IDEM [12]
							'INSS Condições Especiais',;	//	[23]	-	OK
							'FUNRURAL ',;					//	[24]	-	OK
							'SUFRAMA';						//	[25]	-	OK
						}

						//  1     2      3      4     5       6      7     8     9     10    11    12    13    14    15     16    17    18  
	Local   aCodImp	:= { 'IRR','ISS', 'ICM', 'IPI', 'SOL', 'INS', 'PS2','CF2','PIS','COF','CSL','CMP','PS3','CF3','SES','FET','FAB','FAC',;
						'ICR', 'ICA', 'TST', 'ICC','INA', 'FRU', 'SUF' }
						// 19   20     21      22    23     24     25

	Local	nX := 0
	Local   lCalcImp  	:= ''

	Private cImposto  := IIF(Len(aImpostos)>=2, aImpostos[01], '')
	Private nBaseImp  := IIF(Len(aImpostos)>=2, aImpostos[02], 0 )
	Private nAliqImp  := IIF(Len(aImpostos)>=3, aImpostos[03], 0 )
	Private nValorImp := IIF(Len(aImpostos)>=4, aImpostos[04], 0 )
			lCalcImp  := IIF(Upper(AllTrim(cImposto)) $ cNotCalcImp, .F., .T.)		//	IPI \ ICMS RETIDO
			cIT_Campo := IIF(Len(aImpostos)>=5, aImpostos[05], '' )
	Default lAltCabec := .F.
	Public nAleeficm  //Variavel usada para armazenar aliquota do ICMS Diferido


	//??????????????????????????????????????????????????
	//| CABEC DO ARRAY - DADOS GERAIS                                                                   |
	//??????????????????????????????????????????????????
	//|Aadd(aProdxImp, {	aCols[n][nPItem],;			//	[01] ITEM          							|
	//|						aCols[n][nPProduto],;		//	[02] COD.PRODUTO              				|
	//|						cDescProd,;					//	[03] DESCRICAO DO PRODUTO            		|
	//| 					0 ,;						//	[04] PRECO DE TABELA                      	|
	//| 					0 ,;						//	[05] VLR.PRODUTO + IMPOSTOS               	|
	//| 					0 ,;						//	[06] VLR. TOTAL IMPOSTOS 2 DECIMAIS      	|
	//| 					aCols[n][nPQuant],;			//	[07] QUANTIDADE               				|
	//| 					'',;						//  [08] MAIOR QTD\R$\TES (CONSULTADO X OFERT)  |
	//| 					'',; 						//	[09] Nao usado							 	|
	//|                    	nVlrSuframa ,;				//	[10] DESCONTO SUFRAMA(ICMS/PIS/COFINS)		|
	//|                    	aCols[n][nPTES],;	        //  [11] TES							        |
	//|                    	Cliente\Loja,;              //  [12] Cliente\Loja							|
	//|                    	Condicao Pagamento,;        //  [13] Cond.Pagamento							|
	//|                    	Tabela de Preco,; 	 	    //  [14] Tabela de Preco						|
	//|						aCols[nLinha][nPPrUnit],;	//	[15] R$ Preco Unit. 						|
	//|						M->UA_DESC4,;				//	[16] % Desconto Cabec						|
	//|						0,;  						//	[17] VLR. TOTAL IMPOSTOS 4 DECIMAIS			|
	//|						0,;							//	[18] PRECO A SER PRATICADO                 	|
	//|						0,;							//	[19] ALIQ.ICMS-SUF                       	|
	//|						UA_DESCG,;					//	[20] % DESCONTO GERAL						|
	//|						0,; 						//	[21] SOMA ALIQUOTAS IMPOSTOS				|
	//|						0,; 						//	[22] PRECO DA FORMACAO DE PRECO				|
	//|						UA_ACREG,;					//	[23] % ACRESCIMO CONCEDIDO VENDEDOR			|
	//|						0,;							//	[24] % DESCONTO CONCEDIDO VENDEDOR			|
	//|						.F.			})				//	[25]                              			|
	//??????????????????????????????????????????????????
	//| ITENS DO ARRAY - DADOS DOS IMPOSTOS   ( ARRAY DENTRO DO aProdXImp )                             |
	//??????????????????????????????????????????????????
	//|	Aadd(aProdxImp[nPosProd], {	cImposto,;			//	[01] COD.IMPOSTO							|
	//|								cDescImp,;			//	[02] DESCRICAO IMPOSTO               		|
	//|								nBaseImp,;			//	[03] BASE                            		|
	//|								nAliqImp,;			//	[04] ALIQUOTA                        		|
	//|								nValorImp,;			//	[05] VALOR                          		|
	//|								nVlImp4Dec})		//	[06] VALOR                         		 	|
	//|								nTruImp4Dec})		//	[07] VALOR IMPOSTO 4DEC \ QTD -> TRUUNCADO  |
	//|                                                									        	    |
	//??????????????????????????????????????????????????



	//??????????????????????????????
	//| VERIFICA SE ITEM + PRODUTO EXISTE NO ARRAY	aProdxImp 	|
	//|  SE NAO EXISTE CRIA NOVO ITEM\PRODUTO NO aProdxImp	  	|
	//|														  	|
	//| lAltCabec == .T. HOUVE ALTERACAO DE CABEC - ZERA ARRAY	|
	//??????????????????????????????
	If Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) == AllTrim(aCols[nLinha][nPProduto]) }) == 0 .Or. lAltCabec

		//	VERIFICA SE EH MESMO ITEM E PRODUTO <> ENTAO DELETA ITEM DO ARRAY E RECREIA NOVAMENTE
		lAltCabec 	:=	IIF(Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) != AllTrim(aCols[nLinha][nPProduto]) }) > 0, .T., lAltCabec)
		cProd08		:=	IIF(lAltCabec, aProdxImp[nLinha][08], '')

		IIF(lAltCabec, DelAllImp(nLinha, .T.), )
		
		nSomaAliq	:= 0
		nVlrSuframa	:= MaFisRet(nLinha, "IT_DESCZF")	//	Valor do desconto da Zona Franca do ITEM

		If nVlrSuframa > 0 .And. lHistorico
			nAliqIMC := MaFisRet(nLinha, "IT_ALIQICM")
			nAliqPIS := MaFisRet(nLinha, "IT_ALIQPIS")
			nAliqCOF := MaFisRet(nLinha, "IT_ALIQCOF")
			nAliqIPI := 0  // MaFisRet(nLinha, "IT_ALIQIPI")
			nSomaAliq:= (nAliqIMC+nAliqPIS+nAliqCOF+nAliqIPI)
		EndIf

							
		aCols[nLinha][nPQuant] := IIF(aCols[nLinha][nPQuant] == 0, 1, aCols[nLinha][nPQuant] )
			
		Aadd(aProdxImp, {	aCols[nLinha][nPItem],;								//	[01] ITEM
							aCols[nLinha][nPProduto],;							//	[02] COD.PRODUTO
							aCols[nLinha][nPDescri],;							//	[03] DESCRICAO DO PRODUTO
							aCols[nLinha][nPPrcTab],;		  					//	[04] PRECO DE TABELA
							0 ,;												//	[05] VLR.PRODUTO + IMPOSTOS
							0 ,;				   								//	[06] VLR. TOTAL IMPOSTOS 2 DECIMAIS
							aCols[nLinha][nPQuant],;							//	[07] QUANTIDADE
							cProd08,;											//  [08] MAIOR QTD\R$\TES DIG. (CONSULTADO X OFERT)
							'' ,;												//	[09] Nao usado
							nVlrSuframa,;										//	[10] DESCONTO SUFRAMA(ICMS\PIS\COFINS)
							aCols[nLinha][nPTES],; 			 					//	[11] TES
							AllTrim(M->UA_CLIENTE+M->UA_LOJA),;     			//  [12] Cliente\Loja
							AllTrim(M->UA_CONDPG),;                				// 	[13] Condicao Pagamento
							AllTrim(M->UA_TABELA),;               				// 	[14] Tabela de Preco
							aCols[nLinha][nPPrUnit],;							//	[15] R$ Preco Unit. 
							M->UA_DESC4,;										//	[16] Desconto Cabec
							0,;													//	[17] VLR. TOTAL IMPOSTOS 4 DECIMAIS
							IIF(lHistorico,GdFieldGet('UB_VRCACRE',nLinha),0) ,;//	[18] PRECO A SER PRATICADO 
							0,;													//	[19] NAO UTILIZADO
							0,; 												//	[20] % DESCONTO GERAL // M->UA_DESCG
							nSomaAliq,  ;										//	[21] SOMA ALIQUOTAS IMPOSTOS
							0,;													//	[22] PRECO DA FORMACAO DE PRECO 
							IIF(lHistorico,GdFieldGet('UB_ACRE',nLinha),0),; 	//	[23] % ACRESCIMO CONCEDIDO VENDEDOR
							0,;													//	[24] % DESCONTO CONCEDIDO VENDEDOR
							.F.			})										//	[25]                               
								
	ElseIf 	Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) != AllTrim(aCols[nLinha][nPProduto]) }) != 0 .Or.;
			Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) == AllTrim(aCols[nLinha][nPProduto]) .And.  AllTrim(X[11]) != AllTrim(aCols[nLinha][nPTES]) }) != 0

		//??????????????????????????????????????
		//|  MESMO ITEM E PRODUTO <>												|
		//|  VERIFICA SE ITEM EXISTE E PRODUTO Eh O MESMO DO ARRAY					|
		//|  SE PRODUTO <> ENTAO ATUALIZA ITEM DO ARRAY                          	|
		//|																			|
		//|  UTILIZADO PARA OS CASOS ONDE Eh INFORMADO UM PRODUTO NO ITEM E         |
		//|  DEPOIS ALTERA-SE PARA OUTRO PRODUTO [ NO MESMO ITEM ] 					| 
		//|																			|
		//|	 VERIFICA SE TES <>														|
		//??????????????????????????????????????

		lProdDif  := Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) != AllTrim(aCols[nLinha][nPProduto]) }) != 0
		nPosProd  := Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) })
		lDelCabec := Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) != AllTrim(aCols[nLinha][nPProduto]) }) != 0
			
		aCols[nLinha][nPQuant] 	:= 	IIF(aCols[nLinha][nPQuant] == 0, 1, aCols[nLinha][nPQuant] )
		aProdxImp[nPosProd][02]	:=	aCols[nLinha][nPProduto]
		aProdxImp[nPosProd][03]	:=	AllTrim(GdFieldGet('UB_DESCRI', nLinha))//Posicione('SB1',1,xFilial('SB1')+ aCols[nLinha][nPProduto],'B1_DESC'))
		aProdxImp[nPosProd][04]	:=	aCols[nLinha][nPPrcTab]			   		//	[04] PRECO DE TABELA
		aProdxImp[nPosProd][05]	:=	0								   		//	[05] VLR.PRODUTO + IMPOSTOS
		aProdxImp[nPosProd][06]	:=	0										//	[06] VLR. TOTAL IMPOSTOS 2 DECIMAIS
		aProdxImp[nPosProd][07]	:=	aCols[nLinha][nPQuant]			   		//	[07] QUANTIDADE
		aProdxImp[nPosProd][09]	:=	""										//	[09] Nao usado
		aProdxImp[nPosProd][10]	:=	0 							 	   		//	[10] VALOR DO DESCONTO DA ZONA FRANCA DO ITEM
		aProdxImp[nPosProd][11]	:=	aCols[nLinha][nPTES]
		If oGetTLV:oBrowse:ColPos != nPTES
			aProdxImp[nPosProd][15]	:=	aCols[nLinha][nPPrUnit]           	//	[15] R$ Preco Unit. 
		EndIf	
		aProdxImp[nPosProd][16]	:=	M->UA_DESC4
		aProdxImp[nPosProd][17]	:=	0										// 	[17] VLR. TOTAL IMPOSTOS 4 DECIMAIS
		aProdxImp[nPosProd][18]	:=	0										// 	[18] PRECO A SER PRATICADO
		aProdxImp[nPosProd][19]	:=	0										// 	[19] ALIQ.ICMS-SUF
		aProdxImp[nPosProd][20]	:=	0										//	[20] % DESCONTO GERAL // M->UA_DESCG
		aProdxImp[nPosProd][21]	:=	0										//	[21] SOMA ALIQUOTAS IMPOSTOS
		aProdxImp[nPosProd][22]	:=	0										//	[22] PRECO DA FORMACAO DE PRECO
		If lProdDif
			aProdxImp[nPosProd][23]	:=	0									//	[23] % ACRESCIMO CONCEDIDO VENDEDOR
			aProdxImp[nPosProd][24]	:=	0									//	[24] % DESCONTO CONCEDIDO VENDEDOR
			aProdxImp[nPosProd][25]	:=	.F.									//	[24] 
		EndIf
	
	ElseIf (lTelaDesc .Or. lDescGeral) 
		If nPosProd > 0
			aProdxImp[nPosProd][15]	:=	aCols[nLinha][nPPrUnit]       	    	//	[15] R$ Preco Unit. 
		EndIf
	EndIf

	nPosProd :=	Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) == AllTrim(aCols[nLinha][nPProduto]) })

	If lFirstRun

		If nValorImp > 0
			
			//??????????????????????????????????????????
			//| lFirstRun FLAG PARA IDENTIFICAR SE Eh A PRIMEIRA VEZ QUE PASSA NESSA FUNCAO		|
			//| UTILIZADO PARA ATUALIZAR ARRAY COM O VALOR DO PRODUTO [ CABEC ]					|
			//??????????????????????????????????????????
			aProdxImp[nPosProd][04]	:=	aCols[nLinha][nPPrcTab] 			//	[04] PRECO DE TABELA
			aProdxImp[nPosProd][07]	:=	aCols[nLinha][nPQuant]				//	[07] QUANTIDADE
		
			//??????????????????????????????
			//|ZERA VLR.PRODUTO + IMPOSTOS	[ CABEC ] 					 |
			//| EM CASO DE ALTERACAO DO VLR.UNITARIO RECALCULA O VALOR	 |
			//??????????????????????????????
			aProdxImp[nPosProd][05]	:=	0                					//	[05] VLR.PRODUTO + IMPOSTOS
			aProdxImp[nPosProd][06]	:=	0                     	 			//	[06] VLR. IMPOSTOS 2 DECIMAIS
			aProdxImp[nPosProd][17]	:=	0                     	 			//	[17] VLR. IMPOSTOS 4 DECIMAIS
			aProdxImp[nPosProd][10]	:=	0 //MaFisRet(nLinha, "IT_DESCZF") 		//	[10] VALOR DO DESCONTO DA ZONA FRANCA DO ITEM

			lDelCabec := Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) != AllTrim(aCols[nLinha][nPProduto]) }) != 0
			DelAllImp(nPosProd, lDelCabec)
			
			lFirstRun := .F.
		EndIf

	EndIf

	//??????????????????????????????
	//|VERIFICA SE IMPOSTO (cImposto) EXISTE NO ARRAY	[ ITEM ] |
	//??????????????????????????????
	nPosImp := 0
	For nX  := 1 To Len(aProdxImp[nPosProd])
		If ValType(aProdxImp[nPosProd][nX]) == 'A'
			If AllTrim(aProdxImp[nPosProd][nX][01]) == AllTrim(cImposto)
				nPosImp := nX
				Exit
			EndIf
		EndIf	
	Next

	//??????????????????????????????????
	//|* VERIFICA SE VALOR DO IMPOSTO MUDOU								|
	//??????????????????????????????????
	//| EX.: AO INFORMAR O MESMO PRODUTO		                        |
	//| O CONTEUDO DO UB_VRUNIT EH ALTERADO PARA O VALOR DE TABELA		|
	//??????????????????????????????????
	lCheckImp := .T.
	If nPosImp > 0
		If 	nBaseImp  ==  aProdxImp[nPosProd][nPosImp][03] .And.;		//	BASE IMPOSTO
			nAliqImp  ==  aProdxImp[nPosProd][nPosImp][04] .And.;		//	ALIQUOTA
			nValorImp ==  aProdxImp[nPosProd][nPosImp][05]				//	VALOR
			lCheckImp := .F.
		EndIf
	EndIf

	If lCheckImp 

		If nValorImp > 0

			//??????????????????????????
			//| INCLUI DADOS DO IMPOSTO NO ARRAY [ ITEM ] 		|
			//??????????????????????????
			nPosCodI 	:=	Ascan(aCodImp, AllTrim(cImposto))
			cDescImp 	:=	IIF(nPosCodI > 0, aDescImp[nPosCodI], '')
			
			//??????????????????????????????????
			//| CALCULO PARA VERIRIFCAR SE VALOR DO IMPOSTO ESTA CORRETO		|
			//| OCORRE DIVERGENCIA DE VALORES, CENTAVOS, QDO O MESMO PRODUTO	|
			//| INFORMADO MAIS DE UMA VEZ.										|
			//|																	|
			//|	-> NAO CHECAR PARA ICMS RETIDO. (BASE*ALIQ) NAO Eh == VALOR IMP	|
			//|	BASE  ICMS RETIDO  = VLR.PROD + FRETE + IPI + ACRESC.FIN		|
			//| VALOR ICMS RETIDO = (BASE * ALIQ) - VALOR ICMS					|
			//??????????????????????????????????
			If !(cImposto $ 'ICR')
				aValorImp 	:= 	ChkVlrImpostos(nBaseImp, nAliqImp, nValorImp, nLinha)
				nValorImp	:=	aValorImp[01]
				nVlrImp4Dec	:=	aValorImp[02]
			Else
				nVlrImp4Dec	:=	0
			EndIf

			// Jorge Alberto - Solutio - 11/06/2021 - Ajuste do cálculo do ICMS Diferido
			If cImposto == 'ICM'
			
				If SF4->F4_CODIGO <> aProdxImp[nPosProd][11]
					DbSelectArea('SF4')
					DbSetOrder(1)
					DbSeek( xFilial('SF4') + aProdxImp[nPosProd][11] )
				EndIf

				If SF4->F4_ICMSDIF == '3' .And. SF4->F4_PICMDIF > 0

					nAliqDif  := nAliqImp - Round( ( SF4->F4_PICMDIF * nAliqImp )/100, 2)
					nAliqImp  := nAliqDif // Aliquota de ICMS com o Diferimento
					nAleeficm := nAliqDif  //LEEF - Variavel recebe aliquota do ICMS Diferido
					nValorImp := Round( nBaseImp * (nAliqDif/100), 2 )
				EndIf
			EndIf
			//Leef - Douglas - ch65583 -----------------------
			//alteracao da carga referencial da aliquota de PIS e COFINS apos MP1159/2023
			If cImposto == 'PS2'
				nAliqPis  :=  nAliqImp - ((nAliqImp * If(nAleeficm<> NIL,nAleeficm,MaFisRet(nLinha, "IT_ALIQICM")))/100) 
				nAliqImp  :=  Round(nAliqPis,2)
				nValorImp := Round( nBaseImp * (nAliqPis/100), 2 )
			Endif
			If cImposto == 'CF2'
				nAliqCof  :=  nAliqImp - ((nAliqImp * If(nAleeficm<> NIL,nAleeficm,MaFisRet(nLinha, "IT_ALIQICM")))/100) 
				nAliqImp  :=  Round(nAliqCof,2)
				nValorImp := Round( nBaseImp * (nAliqCof/100), 2 )
			Endif
			//------------------------------------------------
														//  [ ITEM IMPOSTO ]
			Aadd(aProdxImp[nPosProd], {	cImposto,;		//	[01] COD.IMPOSTO
										cDescImp,;		//	[02] DESCRICAO IMPOSTO
										nBaseImp,;		//	[03] BASE
										nAliqImp,;		//	[04] ALIQUOTA
										nValorImp,;		//	[05] VALOR IMP 2 DECIMAIS
										nVlrImp4Dec})	//	[06] VALOR IMP 4 DECIMAIS
			
			nPosImp := Len(aProdxImp[nPosProd])     

			//	NAO CONSIDERAR IPI E ICMS RETIRO NO CALCULO
			aProdxImp[nPosProd][06]	+=	IIF(lCalcImp, nValorImp,   0)	//	[06] VLR. IMPOSTOS 2 DEC [ CABEC ]
			aProdxImp[nPosProd][17]	+=	IIF(lCalcImp, nVlrImp4Dec, 0)	//	[17] VLR. IMPOSTOS 4 DEC [ CABEC ]

			If nValorImp > 0
				// nValorImp eh em Percentual
			 	// [21] SOMA ALIQUOTA IMPOSTOS
				// Jorge Alberto - 14/09/2021 - #30647 - Alterado cálculo do Imposto para carregar a Aliquota já calculada
				aProdxImp[nPosProd][21]	+=	NoRound(IIF(lCalcImp, nAliqImp, 0), nTmVrUnit )
				// aProdxImp[nPosProd][21]	+=	NoRound(IIF(lCalcImp, ( nValorImp /(aProdxImp[nPosProd][15]*aProdxImp[nPosProd][07]) )*100, 0), nTmVrUnit )
			EndIf

		Else
			IIF(!lHistorico, DelImposto(), )	//	QDO ITEM EH DE HIST E NAO TEM ITEM NO ARRAY aProdXImp
		EndIf

	EndIf

Return()


Static Function DelImposto(nPosImp, lDelImp)

	Local nX := 0
	Default lDelImp := .F.

	If Ascan(aNF_IMPOSTOS, {|X| X[1] == cImposto}) == 0 .Or. lDelImp
		
		If !lDelImp
			nPosProd := Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) == allTrim(aCols[nLinha][nPProduto]) })
			//??????????????????????????????
			//|VERIFICA SE IMPOSTO (cImposto) EXISTE NO ARRAY	[ ITEM ] |
			//??????????????????????????????
			nPosImp := 0
			For nX  := 1 To Len(aProdxImp[nPosProd])
				If ValType(aProdxImp[nPosProd][nX]) == 'A'
					If AllTrim(aProdxImp[nPosProd][nX][01]) == AllTrim(cImposto)
						nPosImp := nX
						Exit
					EndIf
				EndIf	
			Next
		EndIf
		

		If nPosImp > 0

			//	DELETA ITEM DO ARRAY
			aDel(aProdxImp[nPosProd], nPosImp)
			
			// REFAZ O ARRAY SEM O ITEM DELETADO - aDel RETIRA O ARRAY MAS COLOCA COMO NIL
			nTamArray :=  0		//	TAMANHO DO ARRAY
			lArray	  := .F.	//	VERIFICA SE EXISTE ALGUM ARRAY [ ITEM ] DENTO DE aProdxImp
																	
			For nX:=1 To Len(aProdxImp[nPosProd])
				If ValType(aProdxImp[nPosProd][nX]) != 'U'
					nTamArray++
					lArray	:=	IIF(lArray, .T., ValType(aProdxImp[nPosProd][nX]) == 'A' )
				EndIf
			Next
			
			If nTamArray > 0
				// REDIMENSIONA O ARRAY
				aSize(aProdxImp[nPosProd], nTamArray)

				//	SENAO EXISTIR [ ITEM ] NO ARRAY ZERA VLR. [ CABEC ] 
				If !lArray
					//	ZERA VALORES
					aProdxImp[nPosProd][05]	:=	0            				//	[05] VLR.PRODUTO + IMPOSTOS
					aProdxImp[nPosProd][06]	:=	0                     	 	//	[06] VLR. IMPOSTOS 2 DECIMAIS
					aProdxImp[nPosProd][17]	:=	0                     	 	//	[06] VLR. IMPOSTOS 4 DECIMAIS
					nSomaAliq := 0
				
					If MaFisRet(nLinha, "IT_DESCZF") > 0 .And. lHistorico
						nAliqIMC := MaFisRet(nLinha, "IT_ALIQICM")
						nAliqPIS := MaFisRet(nLinha, "IT_ALIQPIS")
						nAliqCOF := MaFisRet(nLinha, "IT_ALIQCOF")
						nAliqIPI := 0  // MaFisRet(nLinha, "IT_ALIQIPI")
						nSomaAliq:= (nAliqIMC+nAliqPIS+nAliqCOF+nAliqIPI)
					EndIf

					aProdxImp[nPosProd][21]	:=	nSomaAliq					//	[21] SOMA ALIQUOTA IMPOSTOS

				EndIf

			EndIf

		EndIf

	Else

		//????????????????????????????
		//|   	VERIFICA SE EH MESMO ITEM POREM PRODUTOS <>
		//| 	DELETA ITEM QUE EH DIFERENTE
		//????????????????????????????
		nPosProd := Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) != AllTrim(aCols[nLinha][nPProduto]) })
		If nPosProd > 0
			DelAllImp(nPosProd, .T.)
		Else
			// CASO nPosProd == ZERO nPosProd RETORNA O CONTEUDO CORRETO
			nPosProd := Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) == AllTrim(aCols[nLinha][nPProduto]) })	
		EndIf

	EndIf		

Return()


Static Function DelAllImp(nPosProd, lDelCabec)

	Local nX	:= 0

	lDelCabec	:= IIF(ValType(lDelCabec)=='U', .F., lDelCabec)
	nPosProd  	:= IIF(ValType(nPosProd) =='U',   0, nPosProd )
	nPosProd  	:= IIF(nPosProd>0,nPosProd, Ascan(aProdxImp, {|X| AllTrim(X[1]) == AllTrim(aCols[nLinha][nPItem]) .And. AllTrim(X[2]) == AllTrim(aCols[nLinha][nPProduto]) }) )

	If nPosProd > 0

		//????????????????????????????
		//|SE lDelCabec == .T. DELETA TODO O ITEM DO ARRAY
		//????????????????????????????
		If lDelCabec 
		
			aCopia := {}	
			For nX := 1 To Len(aProdxImp)
				If nX != nPosProd
					Aadd(aCopia, aProdxImp[nX])
				EndIf
			Next  
			
			aProdxImp := aCopia
			aSort(aProdxImp,,,{|X,Y| X[1] < Y[1] })

		Else
		
			nTamArray :=  0	// TAMANHO DO ARRAY
			lArray	  := .F.// VERIFICA SE EXISTE ALGUM ARRAY [ ITEM ] DENTO DE aProdxImp
					
			If Len(aProdxImp) >= nPosProd
			
				//??????????????????????????????
				//|VERIFICA SE IMPOSTO (cImposto) EXISTE NO ARRAY	[ ITEM ]
				//??????????????????????????????
				For nX   := 1 To Len(aProdxImp[nPosProd])
			
					If ValType(aProdxImp[nPosProd][nX]) == 'A'
						
						Do While ValType(aProdxImp[nPosProd][nX]) == 'A'
							aDel(aProdxImp[nPosProd],nX)
							lArray := .F.
						EndDo
								
						Exit
					Else
						nTamArray++
					EndIf
				
				Next

				// REFAZ O ARRAY SEM O ITEM DELETADO - aDel RETIRA O ARRAY MAS COLOCA COMO NIL
				If nTamArray > 0
					// REDIMENSIONA O ARRAY
					aSize(aProdxImp[nPosProd], nTamArray)
			
					//	SENAO EXISTIR [ ITEM ] NO ARRAY ZERA VLR. [ CABEC ] 
					If !lArray		
						//	ZERA VALORES
						//aProdxImp[nPosProd][04]	:=	aCols[nLinha][nPPrcTab]		//	[04] PRECO DE TABELA
						aProdxImp[nPosProd][05]	:=	0            					//	[05] VLR.PRODUTO + IMPOSTOS
						aProdxImp[nPosProd][06]	:=	0               	      	 	//	[06] VLR. IMPOSTOS 2 DECIMAIS
						aProdxImp[nPosProd][17]	:=	0               	      	 	//	[06] VLR. IMPOSTOS 4 DECIMAIS					
						aProdxImp[nPosProd][11]	:=  aCols[nLinha][nPTES]			//	[11] TES

						nSomaAliq := 0				
						If MaFisRet(nLinha, "IT_DESCZF") > 0 .And. lHistorico
							nAliqIMC := MaFisRet(nLinha, "IT_ALIQICM")
							nAliqPIS := MaFisRet(nLinha, "IT_ALIQPIS")
							nAliqCOF := MaFisRet(nLinha, "IT_ALIQCOF")
							nAliqIPI := 0  // MaFisRet(nLinha, "IT_ALIQIPI")
							nSomaAliq:= (nAliqIMC+nAliqPIS+nAliqCOF+nAliqIPI)
						EndIf
		
						aProdxImp[nPosProd][21]	:=	nSomaAliq						//	[21] SOMA ALIQUOTA IMPOSTOS

					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

Return()


Static Function CalcPrcXImp(lPrcxImp)

	//??????????????????????????????????????????????????
	//| CABEC DO ARRAY - DADOS GERAIS                                                                   |
	//??????????????????????????????????????????????????
	//|Aadd(aProdxImp, {	aCols[n][nPItem],;			//	[01] ITEM          							|
	//|						aCols[n][nPProduto],;		//	[02] COD.PRODUTO              				|
	//|						cDescProd,;					//	[03] DESCRICAO DO PRODUTO            		|
	//| 					0 ,;						//	[04] PRECO DE TABELA                      	|
	//| 					0 ,;						//	[05] VLR.PRODUTO + IMPOSTOS               	|
	//| 					0 ,;						//	[06] VLR. TOTAL IMPOSTOS 2 DECIMAIS      	|
	//| 					aCols[n][nPQuant],;			//	[07] QUANTIDADE               				|
	//| 					'',;						//  [08] MAIOR QTD\R$\TES (CONSULTADO X OFERT)  |
	//| 					'',; 						//	[09] Nao usado		                      	|
	//|                    	nVlrSuframa ,;				//	[10] DESCONTO SUFRAMA(ICMS/PIS/COFINS)		|
	//|                    	aCols[n][nPTES],;	        //  [11] TES							        |
	//|                    	Cliente\Loja,;              //  [12] Cliente\Loja							|
	//|                    	Condicao Pagamento,;        //  [13] Cond.Pagamento							|
	//|                    	Tabela de Preco,; 	 	    //  [14] Tabela de Preco						|
	//|						aCols[nLinha][nPPrUnit],;	//	[15] R$ Preco Unit. 						|
	//|						M->UA_DESC4,;				//	[16] % Desconto Cabec						|
	//|						0,;  						//	[17] VLR. TOTAL IMPOSTOS 4 DECIMAIS			|
	//|						0,;							//	[18] PRECO A SER PRATICADO                 	|
	//|						0,;							//	[19] ALIQ.ICMS-SUF                       	|
	//|						UA_DESCG,;					//	[20] % DESCONTO GERAL						|
	//|						0,; 						//	[21] SOMA ALIQUOTAS IMPOSTOS				|
	//|						0,; 						//	[22] PRECO DA FORMACAO DE PRECO				|
	//|						UA_ACREG,;					//	[23] % ACRESCIMO CONCEDIDO VENDEDOR			|
	//|						0,;							//	[24] % DESCONTO CONCEDIDO VENDEDOR			|
	//|						.F.			})				//	[25]                               			|
	//??????????????????????????????????????????????????
	//| ITENS DO ARRAY - DADOS DOS IMPOSTOS   ( ARRAY DENTRO DO aProdXImp )                             |
	//??????????????????????????????????????????????????
	//|	Aadd(aProdxImp[nPosProd], {	cImposto,;			//	[01] COD.IMPOSTO							|
	//|								cDescImp,;			//	[02] DESCRICAO IMPOSTO               		|
	//|								nBaseImp,;			//	[03] BASE                            		|
	//|								nAliqImp,;			//	[04] ALIQUOTA                        		|
	//|								nValorImp,;			//	[05] VALOR                          		|
	//|								nVlImp4Dec})		//	[06] VALOR                         		 	|
	//|								nTruImp4Dec})		//	[07] VALOR IMPOSTO 4DEC \ QTD -> TRUUNCADO  |
	//|                                                									        	    |
	//??????????????????????????????????????????????????

	If lPrcxImp

		nSuframa := MaFisRet(nLinha, "IT_DESCZF")
		aProdxImp[nPosProd][10] := nSuframa
		If nSuframa > 0
			nAliqIMC := MaFisRet(nLinha, "IT_ALIQICM")
			nAliqPIS := MaFisRet(nLinha, "IT_ALIQPIS")
			nAliqCOF := MaFisRet(nLinha, "IT_ALIQCOF")
			nAliqIPI := 0  // MaFisRet(nLinha, "IT_ALIQIPI")
			aProdxImp[nPosProd][21] := (nAliqIMC+nAliqPIS+nAliqCOF+nAliqIPI)
			aProdxImp[nPosProd][19] := nAliqIMC
		EndIf

		// Jorge Alberto - 14/09/2021 - #30647 - Alterado cálculo do Imposto para calcular SEM a quantidade, pois isso será feito no final.
		nVlrTotal	:=	aCols[nLinha][nPPrUnit]
		// nVlrTotal	:=	Round(aCols[nLinha][nPPrUnit] * aCols[nLinha][nPQuant], nTmVlrItem )
		nVlrImp 	:=	aProdxImp[nPosProd][21]
		nNewPreco	:=	NoRound((nVlrTotal / ((100 - nVlrImp) / 100)), nTmVrUnit )
		
		// Jorge Alberto - 14/09/2021 - #30647 - Alterado cálculo do Imposto pois aqui multiplicará pela Quantidade
		aProdxImp[nPosProd][05] := Round(nNewPreco * aCols[nLinha][nPQuant], nTmVlrItem )
		// aProdxImp[nPosProd][05] := nNewPreco
	EndIf


	//??????????????????
	//| ATUALIZA VALORES DO ACOLS
	//??????????????????
	//	lOnlyArray = ATUALIZA APENAS ARRAY COM OS IMPOSTOS... 
	//				 UTILIZADO NOS CASOS DO ATENDIMENTO JA ESTA FATURADO VIA HISTORICO

	If !lOnlyArray

		//????????????????????????????????????????
		//| 	ATUALIZA PRECO UNITARIO\TOTAL e PRECO COM ACRESCIMO FINANCEIRO
		//????????????????????????????????????????
		// lPrcTD = USUARIO INFORMOU PRECO A SER PRATICADO\DESC\ACRESC (TELA DESCONTO - LINHA) OU PRECO DE HISTORICO
		aProdXImp[nPosProd][18] := IIF(lHistorico,GdFieldGet('UB_VRCACRE',nLinha),0)
		
		lPrcTD 	 := IIF(aProdXImp[nPosProd][18] > 0, .T., .F.)
		If lPrcxImp
		
			// Jorge Alberto - 14/09/2021 - #30647 - Alterado cálculo do Imposto para não usar a Quantidade.
			nPrcUnit := nNewPreco
			// nPrcUnit := NoRound( (nNewPreco / aCols[nLinha][nPQuant]), nTmVrUnit )

			If nE4Acresc == 0 .And. lPrcTD
				nPrcUnit := aProdXImp[nPosProd][18]
			EndIf

		Else	
			nPrcUnit := aCols[nLinha][nPPrUnit]
		EndIf

		nPrcAcre 	:= 	NoRound( (nPrcUnit  * (1+(nE4Acresc/100))), nTmVrUnit )
		lDif4Dec	:=	.F.

		//??????????????????????????????????????????????????
		//| MANOBRA HISTORICO - ITENS QUE DEVEM SER RECALCULADOS POREM NAO PRECISA AJUSTAR O PRC.C\ACRE	
		//| UTILIZADO NOS CASOS ONDE O AT > 2 DIAS E PROGRAMA RECALCULA PRCUNIT "E" PRC.C\ACRE
		//??????????????????????????????????????????????????
		lPrcxImp	:=	IIF(lHistorico, .F., lPrcxImp)
		
		If lPrcTD .And. lPrcxImp 

			//????????????????????????????????????
			//| MANOBRA PARA ACERTAR PRECO A SER PRATICADO (TELA DESCONTO - LINHA)
			//????????????????????????????????????
			If nPrcAcre != aProdXImp[nPosProd][18]

				//????????????????????
				//| PRECO C\ACRESC  VERIFICA\AJUSTA
				//????????????????????
				nDifer	 := aProdXImp[nPosProd][18] - nPrcAcre
				//nPrcAcre := (nPrcUnit  * (1+(nE4Acresc/100)))		//	PRC\ACRE COM TODOS DECIMAIS
				If nDifer != 0

					nQtdAlert := 0
					Do While .T.

						nPrcAcre 	:= NoRound((nPrcUnit  * (1+(nE4Acresc/100))), nTmVrUnit ) 
						lDif4Dec	:= IIF((nPrcAcre - aProdXImp[nPosProd][18]) == -0.0001, .T., .F.)
						If nPrcAcre == aProdXImp[nPosProd][18] .Or. lDif4Dec
							EXIT
						EndIf
						
						//????????????????????
						//| PRECO UNITARIO VERIFICA\AJUSTA
						//????????????????????
						If aProdXImp[nPosProd][18] > nPrcAcre
							nDifer 	 := aProdXImp[nPosProd][18] - nPrcAcre
							nPrcUnit += NoRound(nDifer, nTmVrUnit )

						ElseIf aProdXImp[nPosProd][18] < nPrcAcre 
							nDifer 	 := nPrcAcre - aProdXImp[nPosProd][18]
							nPrcUnit -= NoRound(nDifer, nTmVrUnit )

						Else

							If nPrcAcre >= NoRound((nPrcUnit * (1+(nE4Acresc/100))), nTmVrUnit )
								nPrcUnit += NoRound(nDifer, nTmVrUnit )
							ElseIf nPrcAcre <= NoRound((nPrcUnit * (1+(nE4Acresc/100))), nTmVrUnit )
								nPrcUnit -= NoRound(nDifer, nTmVrUnit )
							EndIf
			
						EndIf
					
						nQtdAlert++
						If nQtdAlert > 30
							MsgAlert('POSSÍVEL PROBLEMA NA FORMULAÇÃO DO PREÇO'+ENTER+'ENTRE EM CONTATO COM TI.','PrcReCalc.prw \ CalcPrcXImp()') 
							EXIT
						EndIf
						
					EndDo
				
				EndIf
				
			EndIf	
		
		EndIf

		aCols[nLinha][nPPrUnit]	:= NoRound(nPrcUnit, nTmVrUnit )
		aCols[nLinha][nPTotal] 	:= Round( (aCols[nLinha][nPPrUnit]*aCols[nLinha][nPQuant]), nTmVlrItem )

		aCols[nLinha][nPPrcAcr]	:= NoRound((nPrcUnit * (1+(nE4Acresc/100))), nTmVrUnit )
		aCols[nLinha][nPTotAcr]	:= Round((aCols[nLinha][nPPrcAcr] * aCols[nLinha][nPQuant]) , nTmVrUnit )

		If lPrcTD .And. !lPrcxImp .And. !lDif4Dec
			aProdXImp[nPosProd][18] := aCols[nLinha][nPPrcAcr]
		EndIf

	EndIf

Return()

Static Function ImpSobPrcAcre()

	//????????????????????????????????????
	//| ATUALIZA PRECO UNITARIO COM O PRECO COM ACRESCIMO 				
	//????????????????????????????????????
	Local nOrigPrcUnit	:=	GdFieldGet('UB_VRUNIT',	 nLinha)
	Local nOrigQuant	:=	GdFieldGet('UB_QUANT', 	 nLinha)
	Local nOrigTotal	:=	GdFieldGet('UB_VLRITEM', nLinha)
	Local nVlrImpST		:=	0
	Local nVlrImpIPI	:=	0
	Local naValDesp		:=	MaFisRet(nLinha, "IT_DESPESA")
	Local naValAcre		:=	MaFisRet(nLinha, "IT_ACRESCI")
	Local naValFrete	:=	MaFisRet(nLinha, "IT_FRETE")
	Local nSuframa		:=	MaFisRet(nLinha, "IT_DESCZF")

	Local lRecalImp		:=	.T.
	Local lVisual 		:= 	Nil
	Local lRecalDel 	:= 	IIF(lDeletado, .F., .T.)
	Local lSoItem 		:= 	.T.
	Local lZeraDesp		:=	IIF(aValores[_DESPESA] + aValores[_ACRESCIMO] > 0, .T., .F.)

	//??????????????????
	//|  RESTAURA DESPESAS\ACRESCIMO
	//??????????????????
	IIF(lZeraDesp, MaFisAlt("IT_DESPESA", naValDesp+naValAcre, nLinha, .T.,,,,.F.), )
	IIF(lZeraDesp, MaFisAlt("IT_FRETE",   naValFrete,          nLinha, .T.,,,,.F.), )
	
	GdFieldPut('UB_VRUNIT', nOrigPrcUnit, 	nLinha)
	GdFieldPut('UB_VLRITEM',nOrigTotal, 	nLinha)	
	GdFieldPut('UB_QUANT',	nOrigQuant, 	nLinha)	

	MaFisAlt("IT_PRCUNI", 	nOrigPrcUnit,	nLinha)
	MaFisAlt("IT_QUANT", 	nOrigQuant, 	nLinha)		
	MaFisAlt("IT_VALMERC",	nOrigTotal, 	nLinha)
	
	//????????????????????????????????????
	//| ROTINA CARREGAMENTO DA FUNCAO FISCAL COM BASE NO ACOLS E AHEADER
	//????????????????????????????????????
	lRecalImp	:=	IIF(nSuframa == 0, .F., .T.)
	lVisual 	:= 	Nil
	lRecalDel 	:= 	IIF(lDeletado, .F., .T.)
	lSoItem 	:= 	.T. 
	MaColsToFis(aHeader,aCols,nLinha,"TK271",lRecalImp,lVisual,lRecalDel,lSoItem)	//	ExpA1: Variavel com a estrutura do aHeader                   
																					//	ExpA2: Variavel com a estrutura do aCols                     
																					//	-> ExpN3: Item a ser carregado [ Nil = Todos ]          (opc)
																					//	ExpC4: Nome do programa                                 (opc)
																					//	ExpL5: Indica se o recalculo dos impostos deve ser feito(opc)
																					//	ExpL6: Indica se o recalculo dos impostos deve ser feito(opc)
																					//	ExpL7: Indica se o recalculo vai considerar as linhs apagadas


	aNF_IMPOSTOS := MaFisRet(, "NF_IMPOSTOS")
	
	//????????????????????????????????????????????
	//|	BUSCA VALOR DO ICMS - HOUVE CASOS QUE VLR.ICMS ESTAVA COM DIVERGENCIA
	//???????????????????????????????????????????
	If Ascan(aNF_IMPOSTOS, {|X| 'ICM' == X[1]} ) > 0 .And. Ascan(aNF_IMPOSTOS, {|X| 'ICR' $ X[1]} ) > 0
		cIT_Campo 	:= "IT_VALICM"
		aValorImp 	:= 	ChkVlrImpostos( MaFisRet(nLinha, "IT_BASEICM"), MaFisRet(nLinha,"IT_ALIQICM"), MaFisRet(nLinha, "IT_VALICM"), nLinha, lRecalImp, 'IMPST')
	EndIf
	
	//????????????????????????????????????????????
	//|	BUSCA VALOR DO IPI ( REFERNTE AO PRECO COM ACRESCIMO NAO CONSIDERANDO DESPESAS)
	//????????????????????????????????????????????
	If Ascan(aNF_IMPOSTOS, {|X| 'IPI' == X[1]} ) > 0
		If MaFisRet(nLinha, "IT_VALIPI") > 0
			aValorImp 	:= 	ChkVlrImpostos( MaFisRet(nLinha, "IT_BASEIPI"), MaFisRet(nLinha,"IT_ALIQIPI"), MaFisRet(nLinha, "IT_VALIPI"), nLinha, .F.)
			nVlrImpIPI	:=	aValorImp[01]
		EndIf
	EndIf
	//??????????????????????????????????????????????????????
	//| BUSCA VALOR DO ICMS RETIDO - ST ( REFERNTE AO PRECO COM ACRESCIMO NAO CONSIDERANDO DESPESAS )
	//??????????????????????????????????????????????????????
	nPosST :=	Ascan(aNF_IMPOSTOS, {|X| 'ICR' $ X[1]})
	If nPosST > 0
		nVlrImpST	:=	MaFisRet(nLinha, "IT_VALSOL")
	EndIf

	//??????????????????????????????????????????????????????
	//| ATUALIZA CAMPOS DE R$ IMPOSTOS ( VALORES REFERENTE A PRECO COM ACRESCIMO NAO CONSIDERANDO DESPESAS ) 
	//??????????????????????????????????????????????????????
	//??????????????
	//|   ICMS RETIDO - ST
	//??????????????
	GdFieldPut('UB_ST', nVlrImpST, nLinha)
	
	//??????????????
	//|   IPI
	//??????????????
	nPrcComIpi := Round( GdFieldGet('UB_VRCACRE', nLinha) + nVlrImpIPI, nTmVlrItem)
	GdFieldPut('UB_ACREIPI', nPrcComIpi  , nLinha)								//	PRECO + IPI
	GdFieldPut('UB_ALIQIPI', MaFisRet(nLinha, "IT_ALIQIPI"), 	nLinha)			//	% IPI
	GdFieldPut('UB_VALIPI',  nVlrImpIPI, nLinha)								//	VALOR IPI - MaFisRet(nLinha, "IT_VALIPI")

Return()


Static Function ChkDesconto()

	//????????????????????????????????????
	//|	FUNCAO ATUALIZA COM VALORES PADRAO E VERIFICA\ATUALIZA DESCONTO
	//????????????????????????????????????

	Local lCpoCabec	 := Left(cCampo,2) == 'UA'
	Local nPriori	 := 0
	Local nVlrDesRD	 := 0
	Local nReplDesc	 := 0
	Local nA		 := 0
	Local nD		 := 0
	Local lVerifica  := .T.
	Local aAcrescimo := {}
	Local aDesconto	 := {}
	Local nAcreUser  := GdFieldGet('UB_ACRE',nLinha)
	Local nOriVrUnit := GdFieldGet('UB_VRUNIT',nLinha)
	Local nPrcUnit   := nOriVrUnit
	Local nTotal	 := GdFieldGet('UB_VLRITEM',nLinha)
	Local lTk273Calc := .F.
	Local lRepLnAlm2 := .F.

	If GdFieldPos(cCampo) > 0 .And. cCampo != 'UB_TES'
		//????????????????????????????????????
		//|QUANDO EXECUTADO O TK273CALCULA RODA VERIFICACAO PADRAO.		
		//|UB_VRUNIT JA ESTA COM DESCONTOS PADROES (UA_DESC1,2,3e4 UB_DESC)
		//????????????????????????????????????
		lTk273Calc := "TK273CALCULA" $ Upper(aHeader[GdFieldPos(cCampo)][6])
	EndIf

	If lTelaDesc .Or. lCpoCabec .Or. GdFieldPos(cCampo) > 0 .Or. lTelaF6 .Or. lHistorico

		//????????????????????????
		//| VERIFICA SE DEVE CHECAR ROTINA
		//????????????????????????
		If lTelaDesc
			
			If nPosProd > 0
			
				//????????????????????????
				//| VERIFICA SE PRECO FINAL == PRECO C\ACRESC
				//????????????????????????
				If nAcreUser > 0
					nPercCalc := 1+(nAcreUser/100)
				Else
					nPercCalc := 1
				EndIf

				nPrcFinal := Round( GdFieldGet('UB_VRCACRE', nLinha) * nPercCalc, nTmVrUnit )
				nVlrImp   := aProdxImp[nPosProd][21]							
				nPrcFinal := Round( (nPrcFinal / ((100 - nVlrImp) / 100)), nTmVrUnit )
				nPrcFinal := Round(nPrcFinal * (1+(nE4Acresc/100)), nTmVrUnit  )
			
				If nPrcFinal == GdFieldGet('UB_VRCACRE', nLinha)
					lVerifica := .F.
				EndIf

			Else
				lVerifica := .F.
			EndIf
		EndIf

		If lVerifica

			//??????????????????
			//|   DESCONTO COMP.ST \ ICMS
			//??????????????????
			nDescCompST := 	0 //ExecBlock('ChkDCompST', .F., .F., {nLinha} )
			nDescICM	:=	0 //ExecBlock('ChkDescICM', .F., .F., {nLinha} )
			
			If nDescCompST > 0
				Aadd(aDesconto, {nPriori++, 'COMP.ST', nDescCompST})
			EndIf
			
			If nDescICM > 0
				Aadd(aDesconto, {nPriori++, 'ICM', nDescICM})
			EndIf

			//??????????????????
			//|   ARRAY DE ACRESCIMO
			//??????????????????
			If nAcreUser > 0
				Aadd(aAcrescimo, {'UB_ACRE', nAcreUser} )
				If nPosProd > 0
					aProdxImp[nPosProd][23] := nAcreUser
				EndIf
			EndIf


			//??????????????????????????????????
			//| FORCA PRC.UNIT = PRC.TAB PARA CALCULAR DESCONTOS\ACRESCIMOS
			//??????????????????????????????????
			GdFieldPut('UB_VRUNIT', GdFieldGet('UB_PRCTAB',nLinha), nLinha)	

			
			//??????????????????????????
			//|      D E S C O N T O   	C A S C A T E A D O
			//??????????????????????????
			aSort(aDesconto,,,{|X,Y| X[1] < Y[1]})
			nContDesc :=  100
			For nD := 1 To Len(aDesconto)
				nPercDesc 	:=	aDesconto[nD][03] / 100
				nContDesc 	:= 	nContDesc - (nContDesc * nPercDesc)
			Next
			nPercDesc := 100 - nContDesc
			nPercDesc += M->UA_DESC1 + M->UA_DESC2 + M->UA_DESC3 + M->UA_DESC4

			If nPercDesc > 0
				//????????????????????????
				//|   ATUALIZA PRECO UNITARIO COM DESCONTO
				//????????????????????????
				nPercCalc := 1-(nPercDesc/100)
				nPrcUnit  := (GdFieldGet('UB_VRUNIT',nLinha) * nPercCalc )
				
				GdFieldPut('UB_VRUNIT', nPrcUnit, nLinha)

				//??????????????????????????????
				//|  ATUALIZA TOTAL PRECO UNIT. SEM ACRESCIMO FINANCEIRO
				//??????????????????????????????
				//nTotal	:=	A410Arred(GdFieldGet('UB_VRUNIT',nLinha) * GdFieldGet('UB_QUANT',nLinha), 'UB_VLRITEM') // [F] A410Arred( (GdFieldGet('UB_VRUNIT',nLinha) * GdFieldGet('UB_QUANT',nLinha) ),'UB_VLRITEM')	
				nTotal	:=	Round(GdFieldGet('UB_VRUNIT',nLinha) * GdFieldGet('UB_QUANT',nLinha), nTmVlrItem ) // [F] A410Arred( (GdFieldGet('UB_VRUNIT',nLinha) * GdFieldGet('UB_QUANT',nLinha) ),'UB_VLRITEM')	
				GdFieldPut('UB_VLRITEM', nTotal, nLinha)
			EndIf

			//????????????????
			//|   	 A C R E S C I M O
			//????????????????
			For nA := 1 To Len(aAcrescimo)
			
				nAcreUser := aAcrescimo[nA][02]
			
				//????????????????????????
				//|  ATUALIZA PRECO UNITARIO COM ACRESCIMO
				//????????????????????????
				nPercCalc := 1+(nAcreUser/100)
				nPrcUnit := GdFieldGet('UB_VRUNIT',nLinha) * nPercCalc
				
				GdFieldPut('UB_VRUNIT', nPrcUnit, nLinha)
			
				//??????????????????????????????
				//|  ATUALIZA TOTAL PRECO UNIT. SEM ACRESCIMO FINANCEIRO
				//??????????????????????????????
				nTotal	:=	Round( GdFieldGet('UB_VRUNIT',nLinha) * GdFieldGet('UB_QUANT',nLinha), nTmVlrItem )
				GdFieldPut('UB_VLRITEM', nTotal, nLinha)
			Next

			//????????????????????????
			//| ALTERA PRECO UNITARIO COM O NOVOS VALORES
			//????????????????????????
			If GdFieldGet('UB_VRUNIT', nLinha)	!= nOriVrUnit
				
				MaFisAlt("IT_PRCUNI", 	nPrcUnit, nLinha)
				MaFisAlt("IT_QUANT", 	GdFieldGet('UB_QUANT',nLinha), nLinha)
				MaFisAlt("IT_VALMERC",	(GdFieldGet("UB_VRUNIT",nLinha)*GdFieldGet('UB_QUANT',nLinha)), nLinha)
				MaFisAlt("IT_TOTAL",	(GdFieldGet("UB_VRUNIT",nLinha)*GdFieldGet('UB_QUANT',nLinha)), nLinha)
			EndIf    
			
			//??????????????????
			//| 	  VERIFICA DESCONTOS
			//??????????????????
			nDescGeral	:=	0 // IIF(nPosProd > 0, aProdxImp[nPosProd][20], M->UA_DESCG)
			nDescVend 	:= 	IIF(nPosProd > 0, aProdxImp[nPosProd][24], IIF(nReplDesc > 0, nReplDesc, 0))

			//????????????????????????
			//| VALIDACAO QDO CRIA NOVA LINHA - ALMOX02
			//????????????????????????
			If lRepLnAlm2
				nDescGeral	:=	0
				nDescVend 	:= 	nReplDesc
			EndIf
			
			//??????????????????
			//| PREENCHE CAMPO TOTAL DESCONTO
			//??????????????????
			nTotDesc	:=	M->UA_DESC1 + M->UA_DESC2 + M->UA_DESC4 + nDescGeral + nDescVend + nVlrDesRD 
			GdFieldPut('UB_TOTDESC', nTotDesc,	 nLinha)

			//????????????????????????????
			//| PREENCHE CAMPO DESCONTO CONCEDIDO + DESCONTO GERAL
			//????????????????????????????
			//GdFieldPut('UB_DESCVEN', nDescGeral + nDescVend, nLinha)

			// verifica se existe desconto do vendedor
			// caso nao tenha zera [18] para nao considerar lPratic (preco a ser praticado) na funcao CalcPrcxImp
			If nPosProd > 0
				
				If lHistorico 
					aProdXImp[nPosProd][18] := GdFieldGet('UB_VRCACRE', nLinha)
				EndIf
				// Não tem as posições 23 ou 24
				If aProdxImp[nPosProd][23] + aProdxImp[nPosProd][24] == 0
					aProdXImp[nPosProd][18]	:=	0
				EndIf	        
			EndIf
		EndIf
	EndIf

Return(lVerifica)



Static Function ChkVlrImpostos(nBaseImp, nAliqImp, nValorImp, nLinha, lUpdate, cImposto)

	Local aValorImp := 	{}
	Default lUpdate	:=	.T.
	Default cImposto:=	''

	//??????????????????????????????????????????????????
	//| CALCULO PARA VERIRIFCAR SE VALOR DO IMPOSTO ESTA CORRETO	
	//| OCORRE DIVERGENCIA DE VALORES, CENTAVOS, QDO O MESMO PRODUTO
	//| INFORMADO MAIS DE UMA VEZ OU MESMO PRODUTO COM QUANTIDADES <>. 
	//|																
	//??????????????????????????????????????????????????
	//|EX.: QUANTIDADE == 1 UN.							
	//|													
	//|	ITEM | PRODUTO	 |	BASEIMP    | ALIQ  |  VLR.IMP  
	//|	 01	 | 00000007	 |	R$ 14.58   |  12%  |  R$ 1.75  
	//|	 02	 | 00000007	 |	R$ 14.58   |  12%  |  R$ 1.76  
	//|													
	//|	* FUNCAO VERIFICA SE (BASE * ALIQ) = VLR.IMP	
	//|													
	//??????????????????????????????????????????????????
	//|																			
	//|EX.: QUANTIDADE > 1 UN.													
	//|																			
	//|	ITEM | PRODUTO	 |	QUANT | PRECO 	   | BASEIMP  | ALIQ  |  VLR.IMP  	|                 
	//|	 01	 | 00000007	 |	  1	  | R$ 17.3588 | R$ 14.58 |  12%  |  R$ 1.7496	|                 
	//|	 02	 | 00000007	 |	  4	  | R$ 17.3544 | R$ 58.32 |  12%  |  R$ 6.9984	|
	//|																			
	//|	[ VALOR IMPOSTOS ITEM 01 - QUANT. 1 ]                                                     
	//| IMP   |   BASE	 | ALIQ  | VLR.PROTHEUS | VLR.4DECIMAIS                                   
	//|	ICM	  |	R$ 14.58 | 12%	 |  R$ 1.75   	| R$ 1.7496                                       
	//|	IPI	  |	R$ 13.50 | 8%	 |  R$ 1.08  	| R$ 1.0800                                       
	//|	COF	  |	R$ 13.50 | 1.65% |  R$ 0.22  	| R$ 0.2228 								      
	//|	PIS	  |	R$ 13.50 | 7.6	 |  R$ 1.03  	| R$ 1.0260 								      
	//|	TOTAL: 	          		    R$ 3.00  	| R$ 2.9984 							
	//|																			
	//|																			
	//|	[ VALOR IMPOSTOS ITEM 01 - QUANT. 4 ]                                                     
	//| IMP   |   BASE	 | ALIQ  | VLR.PROTHEUS | VLR.4DECIMAIS                                   
	//|	ICM	  |	R$ 58.32 | 12%	 |  R$ 7.00   	| R$ 6.9984 					
	//|	IPI	  |	R$ 54.00 | 8%	 |  R$ 4.32  	| R$ 4.3200                                       
	//??????????????????????????????????????????????????
	//| COF***|	R$ 54.00 | 1.65% |  R$ 0.89  	| R$ 0.8910
	//??????????????????????????????????????????????????
	//|	PIS	  |	R$ 54.00 | 7.6	 |  R$ 4.10  	| R$ 4.1040                                    
	//|	TOTAL: 	          		    R$ 11.99 	| R$ 11.9934 		
	//|																
	//|																
	//|	* FUNCAO VERIFICA SE VLR.IMP ESTA CONFORME INDEPENDENTE DA QUANT.                      
	//|	  EX.: COFINS                                                                          
	//|                                                                                        
	//|	  ROUND((54.00/100)*1.65,04) = R$ 0.8910 [ (BASE/100)*ALIQ ]
	//|	  ROUND( 0.8910/ 4, 02)		 = R$ 0.22   [ 0.8910 / QUANT  ]
	//|	  ROUND( 0.22  / 4, 02)		 = R$ 0.88	 [ 0.22   / QUANT  ]
	//|	  VLRIMP := 0.88											
	//|																
	//??????????????????????????????????????????????????
	//|	-> NAO CHECAR PARA ICMS RETIDO. (BASE*ALIQ) NAO Eh == VALOR IMP	
	//|	BASE  ICMS RETIDO  = VLR.PROD + FRETE + IPI + ACRESC.FIN		
	//| VALOR ICMS RETIDO = (BASE * ALIQ) - VALOR ICMS					
	//|																	
	//??????????????????????????????????????????????????

	nVlrImp4Dec := Round((nBaseImp/100) * nAliqImp, nTmVrUnit )
	nReCalcImp 	:= Round((nBaseImp/100) * nAliqImp, nTmVlrItem )
	If 	nValorImp != nReCalcImp .And. !(cImposto $ 'SUF\ICR')
		nValorImp := nReCalcImp
		If lUpdate
			MaFisAlt(cIT_Campo, nReCalcImp, nLinha)
			If cImposto == 'IMPST'
				//??????????????????????????????????????????????????????
				//| IDENTIFICADO NECESSIDADE DE AJUSTE QUANDO NO CALCULO DO ICMS ST SISTEMA CALCULANDO COM DIVERGENCIA.
				//|  EX.: VALICM <> BASEICM * ALIQICM 																
				//|	 BASEICM= 8.9, ALIQICM=17, VALICM=1.52 (CORRETO=1.513) MaFisAlt CORRIGE DE 1.52 PARA 1.51		
				//|	 DEPOIS Eh NECESSARIO RODAR MaFisReCal IT_BASESOL PARA QUE VALSOL TAMBEM ALTERE					
				//??????????????????????????????????????????????????????
				MaFisRecal( "IT_BASESOL",  nLinha)
			EndIf
		EndIf
	EndIf

	Aadd(aValorImp, nValorImp) 
	Aadd(aValorImp, nVlrImp4Dec)

Return(aValorImp)


User Function ChkMaColsToFis()

	Local lTelaF6  		:=	Upper(SubStr(ProcName(2),03)) $ 'TMKCND\TMKVLDE4\TMKVCP\TMKCPG'
	Local lExecuta		:=	.T.
	Local lNF_SUFRAMA	:=	MaFisRet(,"NF_DESCZF") > 0
	Local nX			:= 0
	Local nCountLn	:=	IIF(Type('ParamIxb')== 'A', ParamIxb[01], Len(aProdXImp))
	Local lForca	:=	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=2, ParamIxb[02], .F.), .F.)

	For nX := 1 To nCountLn

		If lTelaF6
			nLinha := Nil 
		Else
		
			// SE NENHUM ITEM FOI ATUALIZADO VIA MaColsToFis ENTAO RODA PARA TODOS UMA UNICA VEZ
			nLinha := IIF(lForca, Nil, IIF(Ascan(aProdXImp, {|X| X[25] == .T.}) == 0, Nil, nX))
		
			If nLinha == Nil 
				aEval(aProdxImp, {|aProdxImp|aProdxImp[25] := .T.})
			Else
		
				// SE ITEM JA RODOU O MaColsToFis NAO PRECISA PROCESSAR NOVAMENTE        
				If aProdXImp[nLinha][25] == .T.
					Loop
				Else
					//	GRAVA FLAG INFO QUE RODOU MaColsToFis
					aProdXImp[nLinha][25] := .T.
				EndIf
			EndIf
		EndIf

		If lExecuta
			//????????????????????????????????????
			//| ROTINA CARREGAMENTO DA FUNCAO FISCAL COM BASE NO ACOLS E AHEADER	|
			//????????????????????????????????????
			lReCalImp	:= 	.T. //IIF(MaFisRet(, "NF_DESCZF")>0, .F., .T.)
			lReCalDel 	:= 	IIF(nLinha==Nil, .T., IIF(aCols[nLinha][Len(aHeader)+1], .F., .T.))
			lVisual 	:= 	Nil
			lSoItem		:=	IIF(nLinha==Nil, Nil, .T.)	 // Nil
			MaColsToFis(aHeader,aCols,nLinha,"TK271",lRecalImp,lVisual,lRecalDel,lSoItem)	

			//?????????????????????????????????????????
			//|MaColsToFis(aHeader,aCols,nItem,cProg,lRecalc,lVisual,lDel,lSoItem)        
			//|	DEFAULT lRecalc := .F.                                                    
			//|	DEFAULT lVisual	:= .F.                                                    
			//|	DEFAULT lDel    := .F.	//Indica que a linha deletada sera considerada
			//|	DEFAULT lSoItem	:= .F.												
			//?????????????????????????????????????????
			//| ExpA1: Variavel com a estrutura do aHeader                                
			//| ExpA2: Variavel com a estrutura do aCols                                  
			//| ExpN3: Item a ser carregado [ Nil = Todos ]             (opc)             
			//| ExpC4: Nome do programa                                 (opc)             
			//| ExpL5: Indica se o recalculo dos impostos deve ser feito(opc) - DEFAUL .F.
			//| ExpL6: Indica se o recalculo dos impostos deve ser feito(opc) - DEFAUL .F.
			//| ExpL7: Indica se o recalculo vai considerar as linhs apagadas - DEFAUL .F.
			//| ExpL7 == .T. Executa MaFisDel()                                           
			//?????????????????????????????????????????
			//???????????????????????????????????????????????
			//| MaFisEndLoad(nY,Iif(lVisual,3,If(lSoItem,2,Nil)))
			//???????????????????????????????????????????????
			//| 1-(Default) Executa o recalculo de todos os itens para efetuar a atualizacao do cabecalho
			//| 2-Executa a soma do item para atualizacao do cabecalho.
			//| 3-Nao executa a atualizacao do cabecalho.
			//???????????????????????????????????????????????
		EndIf

		If nLinha == Nil
			Exit
		EndIf

	Next

	IIF(!lNF_SUFRAMA, Eval(bListRefresh),)

Return()


/*/{Protheus.doc} ZeraCposCust
Zera os valores dos campos customizados
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 21/01/2021
@param nLinha, numeric, Número da linha do atendimento
/*/
Static Function ZeraCposCust( nLinha )

	GdFieldPut('UB_ST'     , 0, nLinha )
	GdFieldPut('UB_VRCACRE', 0, nLinha )
	GdFieldPut('UB_TOTACRE', 0, nLinha )
	GdFieldPut('UB_ACREIPI', 0, nLinha )
	GdFieldPut('UB_ALIQIPI', 0,	nLinha )
	GdFieldPut('UB_VALIPI' , 0, nLinha )

Return
