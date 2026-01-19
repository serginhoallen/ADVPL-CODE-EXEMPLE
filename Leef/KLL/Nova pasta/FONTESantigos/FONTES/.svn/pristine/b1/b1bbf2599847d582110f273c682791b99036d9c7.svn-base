#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"

#DEFINE  ENTER CHR(13)+CHR(10)

/*/{Protheus.doc} aColsReCalc
Função que recalcula os valores dos itens do aCols do Tele Vendas.
Chamado via Gatilho nos campos: UA_CLIENTE, UA_TABELA, UA_CONDPG
@type function
@version  12.1.25
@author Jorge Alberto - Solutio
@since 11/12/2020
@return character, Retorna o mesmo conteúdo do campo de origem 
/*/
User Function aColsReCalc()

	Local aArea			:= GetArea()
	Local cContCpo		:= &(ReadVar())
	Local _nX			:= 0
	Local nPos  		:= 0
	Local cOldCpo		:= ''
	Local lAlterou 		:= .F.
	Local lRetorno		:= .T.

	Private cCampo		:= Substr(ReadVar(),04)
	Private _cOpcao		:= IIF(Type('ParamIxb')== 'A', ParamIxb[01], 'TODOS') 
	Private lOnlyArray	:= IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=2, ParamIxb[02], .F.), .F.)
	Private cCondPgto	:= IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=3, ParamIxb[03], M->UA_CONDPG), M->UA_CONDPG)
	Private	lX3VldUser 	:= Left(_cOpcao,7) == 'VLDUSER'

	cCampo		:=	IIF(Upper(SubStr(ProcName(2),03)) == 'TMKVLDE4', 'UA_CONDPG', cCampo)
	cCampo		:=	IIF(Upper(SubStr(ProcName(6),03)) == 'TMKVCP',   'UA_CONDPG', cCampo)

	//??????????????????????????????????????????????????
	//| 'TMKVLDE4'																						 |
	//? VERIFICA SE CHAMADO Eh DO TMKVLDE4 (BTN. COND.PAGTO) VALIDACAO SE USUARIO TROCOU A COND.PAGTO   ?
	//??????????????????????????????????????????????????
			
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
	//| 					0,;							//  [08] %  DO IMPOSTO SOBRE O VALOR UNITARIO	|
	//| 					0,; 						//	[09] R$ DO IMPOSTO SOBRE O VALOR UNITARIO 	|
	//|                    	nVlrSuframa ,;				//	[10] DESCONTO SUFRAMA(ICMS/PIS/COFINS)		|
	//|                    	aCols[n][nPTES],;	        //  [11] TES							        |
	//|                    	Cliente\Loja,;              //  [12] Cliente\Loja							|
	//|                    	Condicao Pagamento,;        //  [13] Cond.Pagamento							|
	//|                    	Tabela de Preco,; 	 	    //  [14] Tabela de Preco						|
	//|						aCols[nLinha][nPPrUnit],;	//	[15] R$ Preco Unit. 						|
	//|						0,;							//	[16] % Desconto Cabec						|
	//|						0,;  						//	[17] VLR. TOTAL IMPOSTOS 4 DECIMAIS			|
	//|						0,;							//	[18] 1o PRECO CALCULADO	(PRECO UNITARIO)	|
	//|						0,;							//	[19] 1o PRECO CALCULADO	(PRECO C\ACRESC)	|
	//|						0,;							//	[20] % DESCONTO GERAL						|
	//|						0,; 						//	[21] SOMA ALIQUOTAS IMPOSTOS				|
	//|						0 		})					//	[22] PRECO DA FORMACAO DE PRECO				|
	//??????????????????????????????????????????????????
	//| ITENS DO ARRAY - DADOS DOS IMPOSTOS   ( ARRAY DENTRO DO aProdXImp )                             |
	//??????????????????????????????????????????????????
	//|	Aadd(aProdxImp[nPosProd], {	cImposto,;			//	[01] COD.IMPOSTO							|
	//|								cDescImp,;			//	[02] DESCRICAO IMPOSTO               		|
	//|								nBaseImp,;			//	[03] BASE                            		|
	//|								nAliqImp,;			//	[04] ALIQUOTA                        		|
	//|								nValorImp,;			//	[05] VALOR                          		|
	//|								nVlImp4Dec})		//	[06] VALOR                         		 	|
	//|                                                									        	    |
	//??????????????????????????????????????????????????

	If ( U_KLLTBComImp( M->UA_TABELA ) .Or. Empty( M->UA_TABELA ) )
		Return( cContCpo )
	EndIf

	If Upper(SubStr(ProcName(2),03)) == 'TLVENT'

		//????????????????
		//? HISTORICO DE ATENDIMENTO	 ?
		//????????????????
		lAlterou  := .T.

	ElseIf cCampo == 'UA_CLIENTE'

		If Len(aProdxImp) > 0 .And. SubStr(Upper(ProcName(2)), 03) != 'TMKVDEL'
			lRetorno :=	.T.
		EndIf
		
	ElseIf cCampo == 'UA_TABELA'
		
		If Len(aProdxImp) > 0 .And. SubStr(Upper(ProcName(2)), 03) != 'TMKVDEL'
		
			nAltTab	:=	Ascan(aProdxImp, {|X| X[14] != AllTrim(M->UA_TABELA) })

			If nAltTab > 0
		
				lAlterou := MsgYesNo('AO MUDAR  [ '+Upper(AllTrim(RetTitle(cCampo)))+' ]  OS VALORES DOS ITENS EXISTENTES SERÃO ALTERADOS.'+ENTER+ENTER+;
									'OS PRODUTOS QUE NÃO ESTÃO RELACIONADOS NA TAB.PREÇO  [ '+M->UA_TABELA+' ]  SERÃO DELETADOS\RESTAURADOS.'+ENTER+ENTER+;
									'DESEJA CONTINUAR ?','aColsReCalc')
				
				If !lAlterou
					cOldCpo		:=	aProdxImp[nAltTab][14]
				EndIf

			EndIf
		
		EndIf

	ElseIf cCampo == 'UA_CONDPG' .And. !Empty(GdFieldGet('UB_PRODUTO', n))

		//???????????????????????????????????????????????????????????
		//| ** FORCAR PARA RECALCULAR **   (NAO EXECUTAR NO X3_VALID)   ( CHAMADA VIA GATILHO OU PROGRAMA)				     |
		//?NECESSARIO RODAR RECALCULO LINHA A LINHA...                                                                      |
		//|	POIS AO TROCAR (OU INFO MESMA) COND.PGTO O SISTEMA ATUALIZA PRECO UNITATIO (PRC.TAB - DESCONTOS)                 ?
		//?NAO ADICIONAR FUNCAO NO X3_VLDUSER PQ DEPOIS DE ATUALIZAR OS VALORES DO PRECO UNITARIO + IMPOSTOS                |
		//|	O SISTEMA ATUALIZA PRECO UNITATIO (PRC.TAB - DESCONTOS)	 														 ?
		//?FUNCAO aColsReCalc CHAMADA VIA BTN COND.PAGTO (F6) E AO ALTERAR CAMPO COND.PAGTO(UA_CONDPG)                      ?
		//???????????????????????????????????????????????????????????
		//????????????????
		//?  MV_PVRECAL - Indica se desabilita o recalculo da tabela de preco no pedido de venda = .T.	 ?
		//    PARAMETRO DESABILITA RECALCULO AO TROCAR A CONDICAO DE PAGAMENTO
		//????????????????
		
		If Len(aProdxImp) > 0 .And. SubStr(Upper(ProcName(2)), 03) != 'TMKVDEL'
		
			nAltPgto :=	Ascan(aProdxImp, {|X| X[13] != AllTrim(cCondPgto) })
			If nAltPgto > 0 

				cOldCpo		:=	aProdxImp[nAltPgto][13] 
				nOldAcresc 	:= 	Posicione('SE4',1,xFilial('SE4')+cOldCpo,	'E4_ACRSFIN')
				nAtuAcresc 	:= 	Posicione('SE4',1,xFilial('SE4')+cCondPgto,	'E4_ACRSFIN')

				lAlterou := IIF(nAtuAcresc == nOldAcresc, .F., .T.)
							
				//lAlterou 	:= .T.		// OBRIGATORIO RECALCULAR X3_VALID TMK273Recalc
				cOldCpo		:=	''
				M->UA_CONDPG:= cCondPgto
				cContCpo	:= M->UA_CONDPG

			Else
				// SE COND.PAGTO EH A MESMA
				// FORCA RECALCULO - PQ X3_VALID RODA TMK273Recal QUE ALTERA VALOR DO PRC.UNIT
				lAlterou 	:= 	.F.
			EndIf
		
		Else
			If SubStr(Upper(ProcName(2)), 03) != 'TMKVDEL'
				lAlterou 	:= 	IIF(Len(aCols) > 0, .T., .F.)
			EndIf
		EndIf


	ElseIf 'UA_DESC' $ cCampo

		lAlterou := .T.

	EndIf


	If !lX3VldUser

		If lAlterou
			
			If _cOpcao == 'TODOS' 
				Processa({|| ExecFor() },'Atualizando Item(s)...','Processando...')
			Else
				ExecFor()
			EndIf
		
			//???????????????????????????
			//? PREENCHE aProxImp COM O NOVO VALOR 			  ?
			//???????????????????????????
			If Upper(SubStr(ProcName(2),03)) != 'TLVENT'
			
				If cCampo == 'UA_CONDPG'	                                  
					nPos := 13
				ElseIf cCampo == 'UA_CLIENTE'
					cCampo := AllTrim(cCampo)+AllTrim(M->UA_LOJA)
					nPos := 12
				ElseIf cCampo == 'UA_TABELA'
					nPos := 14
				EndIf
				
				If nPos > 0
					For _nX := 1 To Len(aProdxImp)
						aProdxImp[_nX][nPos] := IIF(ValType(M->&(cCampo)) != 'N', AllTrim(M->&(cCampo)), M->&(cCampo))
					Next
				EndIf
			EndIf
			
		
		ElseIf !lAlterou .And. !Empty(GdFieldGet('UB_PRODUTO', n))

			// 	REFAZER O CALCULO NOVAMENTE... POIS EXISTE NO X3_VALID DOS CAMPOS 
			//	UA_TABLEA\UA_CLIENTE\UA_DESC4\UA_CONDPG A ROTINA Tk273Recalc(,,.T.) 
			//  QUE ALTERA OS VALORES DOS CAMPOS PARA O VALOR PADRAO ((PRC.TAB-DESCONTO)SEM IMPOSTOS EMBUTIDOS)
		
			lProcessa := .T.
			
			If cCampo == 'UA_CLIENTE' .And. !Empty(cOldCpo)
				M->UA_CLIENTE := cOldCpo
				IIF(Empty(Alias()), (SUA->(ChkFile('SUA')), DbSelectArea('SUA')), )  
				CheckSX3( "UA_CLIENTE", M->UA_CLIENTE )
				
			ElseIf cCampo == 'UA_TABELA' .And. !Empty(cOldCpo)
				M->UA_TABELA := cOldCpo
				IIF(Empty(Alias()), (SUA->(ChkFile('SUA')), DbSelectArea('SUA')), )  
				CheckSX3( "UA_TABELA", M->UA_TABELA )
		
			ElseIf cCampo == 'UA_CONDPG' //.And. !Empty(cOldCpo)
				cContCpo	:=	M->UA_CONDPG
				cOldCpo    	:=	''
				lProcessa  	:= .F.
				//IIF(Empty(Alias()), (SUA->(ChkFile('SUA')), DbSelectArea('SUA')), )  
				//CheckSX3( "UA_CONDPG", M->UA_CONDPG )
			EndIf
		
			// NAO ALTEROU E CAMPO COND.PAGTO NAO PRECISA EXECUTAR  
			If lProcessa
				Processa({|| ExecFor() },'Atualizando Item(s)...','Processando...')
			EndIf
		
		EndIf

		cContCpo := IIF(!Empty(cOldCpo), cOldCpo, cContCpo)

	Else
		cContCpo := lRetorno
	EndIf

	IIF(ValType(oGetTLV) == 'O', oGetTLV:oBrowse:Refresh(),)
	RestArea(aArea)

Return(cContCpo)

Static Function ExecFor()

	Local _nX := 0

	If _cOpcao == 'TODOS'

		ProcRegua(Len(aCols))

		For _nX := 1 To Len(aCols)
				
			If ( GdFieldGet('UB_QUANT',_nX)==0  ) 		
				Loop		    
			Endif
				
			If ( !Empty(GdFieldGet('UB_PRODUTO',_nX)) .AND. (GdFieldGet('UB_VRUNIT ',_nX))<>0)

				IncProc('Processando... '+AllTrim(Str(_nX))+' de '+AllTrim(Str(Len(aCols)))+' Item(s)')
				
				nLinha		:=	_nX
				lForcExec 	:= 	.F.
				lCheckDel	:=	.T.
				ExecBlock('PrcReCalc',.F.,.F.,{nLinha, lForcExec, lCheckDel, lOnlyArray})
			EndIf
		Next

	Else
			
		If ( !Empty(GdFieldGet('UB_PRODUTO', n)) .AND. GdFieldGet('UB_QUANT',n)>0 .AND. GdFieldGet('UB_VRUNIT ',N)>0  )
			nLinha 	 	:=	n
			lForcExec 	:= .F.
			lCheckDel	:= .T.
			ExecBlock('PrcReCalc',.F.,.F.,{nLinha, lForcExec, lCheckDel})
		EndIf
	EndIf

Return()



/*/{Protheus.doc} KLLTBComImp
Função que verifica se a Tabela de Preço está configurada com Imposto incluso.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 15/12/2020
@param cTabela, character, Código da Tabela de Preço
@return logical, .T. se a tabela de preço está configurada com Imposto, .F. está sem imposto incluso
/*/
User Function KLLTBComImp( cTabela  )

	Local lComImposto	:= .F.
	Local aArea			:= {}
	Local cAliAtu		:= ""

	If !Empty( cTabela )

		aArea	:= GetArea()
		cAliAtu := Alias()

		DbSelectArea("DA0")
		DbSetOrder( 1 )
		If DbSeek( FWxFilial( "DA0") + cTabela )
			lComImposto := DA0->DA0_IMPOST == "S"
		EndIf

		If !Empty( cAliAtu )
			DbSelectArea( cAliAtu )
		EndIf
		RestArea(aArea)
	
	EndIf

Return( lComImposto )
