#include 'protheus.ch'

/*/{Protheus.doc} MA650EMP
Responsável por montar array com estrutura do produto
Eh executado no final da função MontEstru(Monta array com estrutura do produto permite manipular informações de empenhos, op´s ou solicitação de compras geradas

@type function
@author Jan Ravier
@since 16/10/2020
/*/

//return

user function MA650EMP

	local aArea     := getArea()
	local aAreaSC2  := SC2->(getArea())
	local aAreaSD4  := SD4->(getArea())
	local aAreaSB1  := SB1->(getArea())
	local aAreaSG1  := SG1->(getArea())
	local aContinua := {.T.,'',''}
	local aEmpenhos := {}
	local aBenefic  := {}
	local aPedidos  := {}
	local aQuery    := {}
	local cQuery    := ''
	local cProduto  := SC2->C2_PRODUTO
	local cOp       := SC2->C2_NUM
	local cItem     := SC2->C2_ITEM
	local cSeq      := SC2->C2_SEQUEN
	local nQtdOp    := SC2->C2_QUANT
	//Incluido o roteiro do SC2 (JP)
	local cRot      := SC2->C2_ROTEIRO

	local aDadPCCab    := u_abreArqCfg('\system\PCBNCAB') /* Chama funcao que abre o arquivo de parametros do cabecario do PC BN */
	local aDadPCIte    := u_abreArqCfg('\system\PCBNITE') /* Chama funcao que abre o arquivo de parametros dos itens do PC BN*/

	local aDadPVCab    := u_abreArqCfg('\system\PVBNCAB') /* Chama funcao que abre o arquivo de parametros do cabecario do PV BN */
	local aDadPVIte    := u_abreArqCfg('\system\PVBNITE') /* Chama funcao que abre o arquivo de parametros dos itens do PV BN*/
	private cOpComp := cOp + cItem + cSeq
	private cFornG2 := SC2->C2_FORNEC // 18/01/21 Alterado por solicitação do cliente verificaremos o fornecedor e loja na OP primeiro antes private cFornG2 := ''
	private cLojaG2 := SC2->C2_LOJA // 18/01/21 Alterado por solicitação do cliente verificaremos o fornecedor e loja na OP primeiro antes private cLojaG2 := ''
	private cTabPC  := ''
	private nPreco  := 0
	private cCond   := posicione('SA2',1,xFilial('SA2') + cFornG2 + cLojaG2,'A2_COND')
	//private nPrecoV := ''
	//private nOPBN   := 1

	//Esta gerando BN para as OPs previstas!!!
	If SC2->C2_TPOP =="P"   //Alterado por solicitação do cliente gerar apenas para FIRMES 18/01/21
		//Acumular as OPs para gerar o Browse no fim da inclusão de todas


		Return
	EndIF

	If Empty(SC2->C2_FORNEC)  //Alterado pois estava gerando para previstas quando OR 27/03/21
		Return
	EndIF


	if len(aDadPCCab) = 0 .or. len(aDadPCIte) = 0 .or. len(aDadPVCab) = 0 .or. len(aDadPVIte) = 0

		aContinua[1] := .F.
		showHelpDlg('MA650EMP',{'Os arquivos de configurações necessários para criação dos pedidos, não foram encontrados.'},5,{'Contate o administrador do sistema'},5)

	endif

	//Escolha do Segundo Fornecedor de BN 23/02/21
	//Retirado por soliciatação do cliente 10/06/21
	//if nOPBN > 1 .AND. !Empty(SC2->C2_LFFOR2)
	//	cFornG2 := SC2->C2_LFFOR2 //C 9
	//    cLojaG2 := SC2->C2_LFLJBN  //C 4
	//endif

	aContinua[1] := u_valProdRot(cProduto,cRot,@cFornG2,@cLojaG2)

	beginTran()

	if aContinua[1]

		beginSql alias 'TMPSD4'

			select * 
			
			  from %table:SD4% SD4
			     , %table:SB1% SB1
			
			 where D4_FILIAL = %xFilial:SD4%
			   and D4_OP = %exp:cOpComp%
			   and SD4.%notdel%

			   and B1_FILIAL = %xFilial:SB1%
			   and B1_COD = D4_COD
			   and SB1.%notdel%

		endSql

		aQuery := getLastQuery()
		cQuery := aQuery[2]

		dbSelectArea('TMPSD4')

		if TMPSD4->(eof())
			aContinua[1] := .F.
		else

			while !TMPSD4->(eof())

				if TMPSD4->B1_TIPO <> 'BN'

					/* Alimento no array de empenhos os produtos que devem estar no PV BN */
					dbSelectArea('DA1')
					dbSetOrder(1) /* DA1_FILIAL+DA1_CODTAB+DA1_CODPRO+DA1_INDLOT+DA1_ITEM   */
					if	dbSeek(xFilial('DA1') +'013'+TMPSD4->D4_COD)
						aAdd(aEmpenhos,{;
							TMPSD4->D4_COD,;
							TMPSD4->D4_QUANT,;
							(Posicione("DA1",1,xFilial("DA1")+'013'+TMPSD4->D4_COD,"DA1_PRCVEN"));
							})
					else
						aAdd(aEmpenhos,{;
							TMPSD4->D4_COD,;
							TMPSD4->D4_QUANT,;
							0.01;
							})

					endif

				else

					/* Alimento no array de beneficiamento o produto que deve estar no PC BN */

					aAdd(aBenefic,{;
						TMPSD4->D4_COD,;
						TMPSD4->D4_QUANT;
						})

				endif

				dbSelectArea('TMPSD4')
				dbskip()

			enddo

		endif

		dbSelectArea('TMPSD4')
		dbCloseArea()

	endif

	if aContinua[1]

		if len(aBenefic) <> 0

			/* Se o array do produto de beneficiamento esta preenchido, entao vou criar o PC BN */ 
			//fwMsgRun(,{|| aContinua := u_geraPCBN(cProduto, cOp, cItem, cSeq, cOpComp, aBenefic, aDadPCCab, aDadPCIte, cFornG2, cLojaG2)},,'Gerando pedidos de beneficiamento')
			fwMsgRun(,{|| aContinua := u_acumPCBN( aBenefic, cFornG2, cLojaG2, cOp, cItem, cSeq)},,'Gerando pedidos de beneficiamento')

			aAdd(aPedidos,aContinua)

		else

			/* Se o array do produto de beneficiamento nao esta preenchido, entao vou abrir a estrutura do produto pai para achar o produto de beneficimaneto */

			beginSql alias 'TMPSG1'

				select G1_COMP, G1_QUANT

				from %table:SG1% SG1
				   , %table:SB1% SB1

				where G1_FILIAL = %xFilial:SG1%
				and G1_COD = %exp:cProduto%
				and SG1.%notdel%

				and B1_FILIAL = %xFilial:SB1%
			    and B1_COD = G1_COMP
				and B1_TIPO = 'BN'
			    and SB1.%notdel%

			endSql

			aQuery := getLastQuery()
			cQuery := aQuery[2]

			dbSelectArea('TMPSG1')

			if !TMPSG1->(eof())

				aAdd(aBenefic,{;
					TMPSG1->G1_COMP,;
					TMPSG1->G1_QUANT * nQtdOp;
					})

			endif

			dbSelectArea('TMPSG1')
			dbCloseArea()


			if len(aBenefic) <> 0


				/* Se o array do produto de beneficiamento esta preenchido, entao vou criar o PC BN */
				//fwMsgRun(,{|| aContinua := u_geraPCBN(cProduto, cOp, cItem, cSeq, cOpComp, aBenefic, aDadPCCab, aDadPCIte, cFornG2, cLojaG2)},,'Gerando pedidos de beneficiamento')
				fwMsgRun(,{|| aContinua := u_acumPCBN( aBenefic, cFornG2, cLojaG2, cOp, cItem, cSeq)},,'Gerando pedidos de beneficiamento')
				aAdd(aPedidos,aContinua)

			else

				/* Se o array do produto de beneficiamento nao esta preenchido, entao vou parar o processamento */
				aContinua[1] := .F.
				aContinua[2] := 'PC'
				aContinua[3] := 'Não foi possível localizar o produto do tipo BN.'

			endif

		endif

	endif

	if aContinua[1]

		if len(aEmpenhos) <> 0

			/* Se o array dos empenhos estiver preenchido, entao vou criar o PV BN */
			fwMsgRun(,{|| aContinua := u_geraPVBN(cProduto, cOp, cItem, cSeq, cOpComp, aEmpenhos, aDadPVCab, aDadPVIte, cFornG2, cLojaG2)},,'Gerando pedidos de beneficiamento')
			aAdd(aPedidos,aContinua)

		else

			aContinua[1] := .F.
			aContinua[2] := 'PV'
			aContinua[3] := 'Não foi possível localizar os produtos para o beneficiamento.'

		endif


	endif

	if !aContinua[1]

		if len(aBenefic) <> 0

			msgStop(aContinua[3])
			/* Cancelo a transacao para liberar as tabelas e cancelar o PC que recem foi criado */
			disarmTransaction()

		endif

	else
		//Aqui geramos os PCs e PVs
//		if  nPreco = 0.01
		//msgStop('Aloh voce!')
		cAviso := ''
		cAviso += 'Pedidos para o processo de beneficiamento incluídos ' + chr(13) + chr(10)
		cAviso += chr(13) + chr(10)
		//msgStop('Aloh voce! DE NOVO'+str(LEN(aPedidos)))
		//memowrit('c:\temp\pcbn.txt',varinfo('aPedidos',aPedidos)
		//cAviso += 'Produto sem tabela de PRECO!: ' + aPedidos[aScan(aPedidos,{|x| x[2] = 'PC'})][3] + chr(13) + chr(10)
		cAviso +=  aPedidos[aScan(aPedidos,{|x| x[2] = 'PC'})][3] + chr(13) + chr(10)
		cAviso += 'Pedido de venda: ' + aPedidos[aScan(aPedidos,{|x| x[2] = 'PV'})][3] + chr(13) + chr(10)
		cAviso += 'Ordem de Produção: ' + cOpComp + chr(13) + chr(10) //colocado a OP JP 13/01/21
		aviso('Pedidos criados com avisos',cAviso,{'OK'},2)

	endif

endTran()

restArea(aAreaSG1)
restArea(aAreaSB1)
restArea(aAreaSD4)
restArea(aAreaSC2)
restArea(aArea)

return


//static function valProdRot(cProduto)
user function valProdRot(cProduto,cRot,cFornG2,cLojaG2)

	Local aArea     := GetArea()
	local lRet     := .F.
	local cProdbn  := ''


	cProdbn := "BN"+cProduto
//alert("prod " + cProdbn)
//valido o cadastro de produtos
	dbSelectArea('SB1')
	dbSetOrder(1) /* B1_FILIAL+B1_COD   */
	if	dbSeek(xFilial('SB1') + cProdbn)
//Alert('Produto não possui BN ' + cProdbn)
		if SB1->B1_TIPO <> 'BN'
			Alert('Não é TIPO BN no cadastro de produto ' + cProdbn)
			lRet     := .F.
		else

			lRet     := .T.
		endif

	else
		lRet     := .F.
	endif

//valido se tem operação com RECURSO BN 699
	IF lRet
		dbSelectArea('SG2')
		dbSetOrder(1) // G2_FILIAL, G2_PRODUTO, G2_CODIGO, G2_OPERAC, R_E_C_N_O_, D_E_L_E_T_
// Localizo os dados do roteiro de producao 
		lRet699     := .F.
		if	dbSeek(xFilial('SG2') + cProduto + cRot)
			//alert("G2 " + cProduto + cRot)
			do while !(SG2->(eof())) .AND.SG2->G2_FILIAL == xFilial('SG2') .AND. SG2->G2_PRODUTO == cProduto .AND. SG2->G2_CODIGO == cRot

				if SG2->G2_RECURSO = '699'
					//alert("G2 " + SG2->G2_RECURSO)
					lRet699     := .T.
/*
				Else
				//alert("Não localizou Operação 699 na SG2 cadastrar!")
				lRet     := .F.
*/
				ENDIF
				SG2->(dbskip())
			enddo
/*
		else

			lRet699     := .F.
*/
		endif
		lRet := lRet699
	ENDIF
	RestArea(aArea)
return lret
