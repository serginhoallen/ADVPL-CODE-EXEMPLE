#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "SHELL.CH"

#DEFINE CRLF CHR(13)+CHR(10)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ ML_EPV  ≥ Autor ≥  Jose Vergani         ≥ Data ≥ 10/12/2007  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Rotina de exportacao dos dados para o palm vendedores        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Exclusivo para Divibom                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
USER FUNCTION imp_mov()

	Local _lContinua    := .F.
	Local cAliasV       := ""
	Local _nContV       := 0
	Local _aVend        := {}
	Local oEdit1
	Local oEdit2

	Private _aArqTrb    := {}
	Private _aHistCli   := {}
	Private cArqTRB     := ""
	Private cArqTRB2    := ""
	Private sLin        := ""
	Private _sLocDef    := ""
	Private _cVendedor  := ""
	Private _oDlg2

//Variaveis com o que deve ser gerado
	Private aComboBx1   := {"","Por Quantidade?"            ,"Por Valor?","Mix Gold ?"}
	Private aComboBx2	  := {"","Geral - Todos os Vendedores","Rota Especifica"}
	Private cComboBx1   := ""
	Private cComboBx2   := ""
	Private cEdit1	     := Space(04)
	Private cEdit11	  := Space(07)
	Private cEdit12	  := Space(06)
	Private cEdit2	     := Space(04)
	Private cEdit3	     := Space(07)
	Private cEdit4	     := Space(07)
	Private cEdit5	     := Space(07)
	Private dEdit13     := CTOD("")
	Private dEdit14     := CTOD("")
	Private nEdit6	     := 8.00
	Private nEdit7	     := 1.00
	Private _d1         := CTOD("")
	Private _d2         := CTOD("")
	Private lCheckBx1  := .T.
	Private lCheckBx10 := .T.
	Private lCheckBx11 := .T.
	Private lCheckBx12 := .T.
	Private lCheckBx13 := .T.
	Private lCheckBx14 := .T.
	Private lCheckBx15 := .T.
	Private lCheckBx16 := .T.
	Private lCheckBx17 := .T.
	Private lCheckBx18 := .T.
	Private lCheckBx19 := .T.
	Private lCheckBx2  := .T.
	Private lCheckBx20 := .T.
	Private lCheckBx21 := .F.
	Private lCheckBx22 := .T.
	Private lCheckBx23 := .T.
	Private lCheckBx24 := .T.
	Private lCheckBx25 := .T.
	Private lCheckBx26 := .F.
	Private lCheckBx27 := .T.
	Private lCheckBx28 := .F.
	Private lCheckBx3  := .F.
	Private lCheckBx4  := .T.
	Private lCheckBx5  := .T.
	Private lCheckBx6  := .T.
	Private lCheckBx7  := .T.
	Private lCheckBx8  := .T.
	Private lCheckBx9  := .T.


	_lContinua := GeraParam(aComboBx1,    @cComboBx1,   aComboBx2,    @cComboBx2,   @cEdit1,      @cEdit11,;
		@cEdit12,     @cEdit2,      @cEdit3,      @cEdit4,      @cEdit5,      @nEdit6,;
		@nEdit7,      @lCheckBx1,   @lCheckBx10,  @lCheckBx11,  @lCheckBx12,  @lCheckBx13,;
		@lCheckBx14,  @lCheckBx15,  @lCheckBx16,  @lCheckBx17,  @lCheckBx18,  @lCheckBx19,;
		@lCheckBx2,   @lCheckBx20,  @lCheckBx21,  @lCheckBx22,  @lCheckBx23,  @lCheckBx24,;
		@lCheckBx25,  @lCheckBx26,  @lCheckBx27,  @lCheckBx28,  @lCheckBx4,   @lCheckBx5,;
		@lCheckBx6,   @lCheckBx7,   @lCheckBx8,   @lCheckBx9,   @dEdit13,     @dEdit14)

//INICIO DO PROCESSAMENTO
	If _lContinua

		//CASO A GERACAO DE PRODUTOS TENHA SIDO SELECIONADA, CHAMA A JANELA DAS DATAS
		If (lCheckBx3)
			_GeraProd(@_d1,@_d2)
		EndIf

		//SELECIONA OS VENDEDORES
		If Empty(cEdit12)
			_aAreaV := GetArea()
			cAliasV := GetNextAlias()
			_sQuery := ""
			_sQuery += "SELECT SA3.A3_COD"
			_sQuery += "  FROM "+RetSQLName("SA3")+" SA3 "
			_sQuery += " WHERE SA3.D_E_L_E_T_ = '' "
			_sQuery += "   AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
			_sQuery += "   AND SA3.A3_SUPER   <> '' "
			_sQuery += "   AND SA3.A3_COD NOT IN ('000   ','100   ','101   ','102   ','203   ','999   ','999001' ) "
			_sQuery += "ORDER BY SA3.A3_COD "
			DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasV,.T.,.F.)
			Do While !(cAliasV)->(Eof())
				AADD(_aVend, (cAliasV)->A3_COD)
				(cAliasV)->(DbSkip())
			EndDo
			(cAliasV)->(DbCloseArea())
			RestArea(_aAreaV)
		Else
			AADD(_aVend, cEdit12)
		EndIf

		cArqTRB2 := GetNextAlias()

		//CRIA E POPULA O ARQUIVO TEMPORARIO
		u_ArqTrb ("Cria", cArqTRB2, {{"COD_VEND"   ,"C", 006, 0},;  // Codigo do vendedor
		{"TRB_CODPRO" ,"C", 015, 0},;  // Codigo do produto
		{"TRB_DESCRI" ,"C", 030, 0},;  // Descricao do produto
		{"TRB_QTDISP" ,"N", 014, 0},;  // Qtd. Disponivel
		{"TRB_DTBASE" ,"D", 008, 0},;  // Data de Geracao do Arquivo
		{"TRB_QEST"   ,"N", 014, 0},;  // Qtd. Estoque
		{"TRB_QPEDC"  ,"N", 014, 0},;  // Qtd. Pedido de Compra
		{"TRB_QVEND"  ,"N", 014, 0},;  // Qtd. Vendida
		{"TRB_QNOTA"  ,"N", 014, 0}},; // Qtd. Notas
		{"COD_VEND+TRB_CODPRO"}, ;  //INDICE -> VENDEDOR + PRODUTO
		_aArqTrb)

		//INICIA A GERACAO DOS ARQUIVOS CONFORME O SELECIONADO PELO USUARIO
		For _nContV := 1 To Len(_aVend)

			_sLocDef := "C:\EXPORTA\"+AllTrim(_aVend[_nContV])+"\"  //LOCAL PADRAO DOS ARQUIVOS

			//Cria diretorios, caso nao exista
			MAKEDIR("C:\EXPORTA\")
			MAKEDIR("C:\EXPORTA\"+AllTrim(_aVend[_nContV]))

			//LIMPA O DIRETORIO LOCAL CASO TENHA ALGUM LIXO
			AEVAL(DIRECTORY("C:\EXPORTA\"+AllTrim(_aVend[_nContV])+"\*.*"), { |aFile| FERASE(_sLocDef+aFile[1])})

			//LIMPA O DIRETORIO REMOTO CASO TENHA ALGUM LIXO
		/*AEVAL(DIRECTORY("X:\ERP\PROTHEUS11\PROTHEUS_DATA\EXPORTA\"+AllTrim(_aVend[_nContV])+"\*.*"),;
		      { |aFile| FERASE("X:\ERP\PROTHEUS11\PROTHEUS_DATA\EXPORTA\"+AllTrim(_aVend[_nContV])+"\"+aFile[1])})*/
		      
		AEVAL(DIRECTORY("X:\ERP\PROTHEUS12\PROTHEUS_DATA\EXPORTA\"+AllTrim(_aVend[_nContV])+"\*.*"),;
		      { |aFile| FERASE("X:\ERP\PROTHEUS12\PROTHEUS_DATA\EXPORTA\"+AllTrim(_aVend[_nContV])+"\"+aFile[1])})
		
		_sLocDef += AllTrim(_aVend[_nContV])
		
		// Informacoes do vendedor
		expvendedo(_aVend[_nContV], nEdit6, nEdit7, dEdit13, dEdit14)
		
		// Considera saldo a entregar do pedido de compra
		If (lCheckBx1)
			explacre(_aVend[_nContV])                   // Lacre
			expoper(_aVend[_nContV])                    // nao utilizada
		EndIf
		
		If (lCheckBx2)
			expcliente(_aVend[_nContV], _aHistCli) // Clientes
			expprospct(_aVend[_nContV])                             // Prospects
			expstspct()                                             // Status dos prospects
			expvisprp(_aVend[_nContV])                              // Visitas aos prospects
			expgrpcli()                                             // Grupo de clientes
		EndIf
		
		If (lCheckBx3)
			expproduto(_aVend[_nContV], lCheckBx21, cArqTRB2, _d1, _d2) // produtos
			expestcmp(_aVend[_nContV])                                  // produtos comprados
		EndIf
		
		If (lCheckBx4)                                 // conservadoras
			expconserv(_aVend[_nContV])
		Else
			expconserv(NIL)
		EndIf
	
		expLocal() //LOCAL DAS CONSERVADORAS // por Gustavo Cornelli - 29/12/11		
	
		If (lCheckBx5)                                 // indenizacoes pagas e a pagar
			expindepag(_aVend[_nContV])
			expinpagar(_aVend[_nContV])
		EndIf
		
		If (lCheckBx6)                                 // titulos
			exptitulos(_aVend[_nContV])
		EndIf
		
		If (lCheckBx7)                                 // grupos
			expgrupos(_aVend[_nContV])
		EndIf
		
		If (lCheckBx8)                                 // roteiros
			exproteiro(_aVend[_nContV])
		EndIf
		
		If (lCheckBx9)                                 // litragem
			explitrage(_aVend[_nContV], cEdit1, cEdit2)
		EndIf
		
		If (lCheckBx10)                                // cond pagamento
			expcondpag(_aVend[_nContV])
		EndIf
		
		If (lCheckBx11)                                // contatos
			//expcontato(_aVend[_nContV])
		EndIf
		
		If (lCheckBx12)                                // mensagens
			//expmensage(_aVend[_nContV])
		EndIf
		
		If (lCheckBx13)                                // estados
			//
		EndIf
		
		If (lCheckBx14)                                // motivo nao atendimento
			expmotnao(_aVend[_nContV])
		EndIf
		
		If (lCheckBx16)                                // descricao da lista de preco
			expdescric(_aVend[_nContV])
		EndIf
		
		If (lCheckBx17)                                // lista de preco
			explista(_aVend[_nContV], lCheckBx21)
		EndIf
		
		If (lCheckBx18)
			expdescgru(_aVend[_nContV])                 // descontos por cliente e grupo
			expdescsub(_aVend[_nContV])                 // descontos por cliente e subgrupo
			expdescpro(_aVend[_nContV])                 // descontos por cliente e produto
			expdescgrp(_aVend[_nContV])                 // descontos por grupo de clientes
		EndIf
		
		If (lCheckBx18)
			expcontrat(_aVend[_nContV])                 // contratos de clientes
		EndIf
		
		If (lCheckBx19)
			expmetasv(_aVend[_nContV], cEdit4, cEdit5)  // metas do vendedor
		EndIf
		
		If (lCheckBx20)
			expconcor(_aVend[_nContV])                  // concorrentes
		EndIf
		
		If (lCheckBx22)
			expdias(_aVend[_nContV], cEdit3)            // dias nao uteis
		EndIf
		
		If (lCheckBx23)
			expcliex(_aVend[_nContV])                   // clientes exclusivos da concorrencia
		EndIf
		
		If (lCheckBx24)
			expclico(_aVend[_nContV])                   // clientes x concorrencia
		EndIf
		
		If (lCheckBx25)
			expmetxre(_aVend[_nContV], cEdit11)         // meta de venda x produto
		EndIf
		
		expmotind(_aVend[_nContV])                     // motivos das indenizacoes
		
		If cComboBx1 == "Por Quantidade?"
			expbongru()                                 // bonificacoes por grupo
		ElseIf cComboBx1 == "Por Valor?"
			expbonval()                                 // bonificacoes por valor
		Else
			expbonmix()                                 // bonificacoes para a promocao MixGold
		EndIf
		
		If (lCheckBx28)
			expestadic(_aVend[_nContV])                 //estoque adicional
		EndIf
		
		expmercha(_aVend[_nContV], lCheckBx21)         // itens de merchandising
		expmerchc(_aVend[_nContV])                     // itens de merchandising por cliente
		expmarcac(_aVend[_nContV])                     // marca das conservadoras
		expmodelc(_aVend[_nContV])                     // modelo das conservadoras
		expsituac(_aVend[_nContV])                     // situacao das conservadoras
		expfreque(_aVend[_nContV])                     // frequencia de entrega
		expprazoe(_aVend[_nContV])                     // prazo de entrega
		expconbon(_aVend[_nContV])                     // contratos de bonificacao
		expcanalc(_aVend[_nContV])                     // canal do cliente
		
		expmotate(_aVend[_nContv])                     // motivos de atendimento fora do roteiro
		
		//EXPORTACAO DA CONTAGEM DE ESTOQUE
		expctest(_aVend[_nContV],dEdit13,dEdit14)      // contagem de produtos do cliente
		
		//HISTORICO DE VENDAS (VENDA E DEVOLUCAO)
		expnfdev(_aHistCli,dEdit13,dEdit14)            // relacao de notas fiscais devolvidas
		exphistv(_aHistCli,dEdit13,dEdit14)            // historico de vendas do vendedor

		
		_Zipa(_aVend[_nContV])                         // compacta os arquivos e envia para o FTP
		
	Next _nContV
	
	//IMPRESSAO DO RELATORIO DE PRODUTOS DOS VENDEDORES
	If (lCheckBx3)  //Produtos/Estoques Adicionais
		DbSelectArea(cArqTRB2)
		(cArqTRB2)->(DbGoTop())
		If !(cArqTRB2)->(Eof())
			Rel_FPROD(cArqTRB2, _d1, _d2)
		EndIf
	EndIf
	
	u_ArqTrb ("FechaTodos",,,,_aArqTrb)
	
	MsgInfo("ExportaÁ„o ConcluÌda!","Aviso")
	
EndIf

Return

//Identificacao dos vendedores
Static Function expvendedo(_cVendedor,nEdit6,nEdit7, dEdit13, dEdit14)

Local _aArea     := GetArea()
Local nHdl       := fCreate(_sLocDef+"VEND.TXT",0)

DbSelectArea("SA3")
DbSetOrder(1)
DbSeek(xFilial("SA3")+_cVendedor)
Do While !Eof() .and. SA3->A3_FILIAL == xFilial("SA3") .And. SA3->A3_COD == _cVendedor
	
	INCPROC("Exportando dados vendedor " + _cVendedor)
	
	sLin := StrZero(Val(SA3->A3_COD),3)      //Codigo do Vendedor
	sLin += LEFT(SA3->A3_NOME,20)            //Nome do Vendedor
	sLin += StrZero((nEdit6*100),4)          //Percentual de Juros ao Mes
	sLin += StrZero((nEdit7*100),4)          //Percentual de Multa
	sLin += DTOS(dDataBase)                  //Data da GeraÁ„o do Arquivo
	sLin += "N"                              //Limite de Credito (L=Libera, B=Bloqueia, N=Nao Consiste)
	sLin += "B"                              //Estoque (L=Libera, B=Bloqueia, N=Nao Consiste)
	sLin += "L"                              //Titulos Atrasados (L=Avisa e Libera, B=Bloqueia)
	sLin += "S"                              //Bonificacao (S=Permite Digitar, N=Nao Permite Digitar)
	sLin += StrZero(SA3->A3_QTDVOL,4)        //Quantidade MÌnima de Volumes
	sLin += "0000"                           //Percentual de ICMS
	sLin += StrZero(SA3->A3_VLRMIN * 100, 7) //Valor Minimo do Pedido
	sLin += DTOS(SA3->A3_DTINIC)             //Data Inicial para Atualizacao do Cadastro
	sLin += DTOS(SA3->A3_DTFINC)             //Data Final para Atualizacao do Cadastro
	sLin += DTOS(SA3->A3_DTINII)             //Data Inicial para Atualizacao Inventario de Cons.
	sLin += DTOS(SA3->A3_DTFINI)             //Data Final para Atualizacao Inventario de Cons
	sLin += SA3->A3_LIBINDE                  //Obrigatorio pedido antes da Indenizacao
	sLin += SA3->A3_CONTAG                   //Contagem (S=Obrigatorio, N=Nao Obrigatorio)
	sLin += SA3->A3_SUGEST                   //Sugestao (S=Obrigatorio, N=Nao Obrigatorio)
	sLin += DTOS(dEdit13)                    //Data Inicial p/ Importacao das NF (historico de vendas)
	sLin += DTOS(dEdit14)                    //Data Final p/ Importacao das NF (historico de vendas)
	sLin += SA3->A3_KBCONTD                  //Habilita / Desabilita campos de contagem de estoque (S=Habilita,N=Desabilita)
	sLin += SA3->A3_KBSENES                  //Habilita / Desabilita a senha para alteracao do estoque (S=Habilita,N=Desabilita)
	sLin += SA3->A3_KBSENRT                  //Habilita / Desabilita a senha para alteracao de clientes em roteiro (S=Habilita,N=Desabilita)
	sLin += SA3->A3_KBDELPE                  //Habilita / Desabilita a tela para a delecao dos pedidos quando o vendedor realizar a transmissao (S=Habilita,N=Desabilita)
	
	//Numero da semana em que o vendedor esta 0 ou 1
	//nSem := VAL(LEFT(RetSem(DDATABASE),2))
	nSem:= Val(Left(retSem(dDataBase),2))-IIF(DOW(StoD(Left(DtoS(dDataBase), 4)+'0101'))==1, 0, 1)
	//MSGALERT(nSem)
	nValSem := IIF((nSem%2 == 0),1,0) // 0 
	//msgalert(nSem%2)
	If DOW(DATE()) == 7 .And. nValSem == 0  //DOW(DDATABASE) == 7 -> SABADO 
	//msgalert(nValSem)
		sLin += "1"
	ElseIf DOW(DATE()) == 7 .And. nValSem == 1
		sLin += "0"
	Else
		sLin += cValToChar(nValSem)
	EndIf
	
	sLin += CRLF //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))   // Grava a linha no arquivo
	
	DbSelectArea("SA3")
	DbSkip()
	
End Do

RestArea(_aArea)

fclose(nHdl)

Return

//Identificacao dos clientes
Static Function expcliente(_cVendedor, _aHistCli)

Local _aArea     := {}
Local _aArea2    := {}
Local _aArea3    := {}
Local _lRotOk    := .F.
Local cTmpAlias  := ""
Local cTmpAlias2 := ""
Local cTmpAlias3 := ""
Local _sQuery    := ""
Local _xCodAnt   := "######"
Local nHdl       := fCreate(_sLocDef+'CLIV.TXT',0)

_aArea    := GetArea()
cTmpALias := GetNextAlias()
_sQuery   := ""
_sQuery   += " SELECT SA1.A1_COD, "
_sQuery   += "        SA1.A1_LOJA, "
_sQuery   += "        SA1.A1_NOME, "
_sQuery   += "        SA1.A1_NREDUZ, "
_sQuery   += "        SA1.A1_END, "
_sQuery   += "        SA1.A1_CONTATO, "
_sQuery   += "        SA1.A1_BAIRRO, "
_sQuery   += "        SA1.A1_MUN, "
_sQuery   += "        SA1.A1_EST, "
_sQuery   += "        SA1.A1_TEL, "
_sQuery   += "        SA1.A1_TEL1, "
//_sQuery   += "        SA1.A1_TEL2, "
_sQuery   += "        SA1.A1_CELULAR, "
_sQuery   += "        SA1.A1_INSCR, "
_sQuery   += "        SA1.A1_CGC, "
_sQuery   += "        SA1.A1_COND, "
_sQuery   += "        SA1.A1_LC, "
_sQuery   += "        SA1.A1_RISCO, "
_sQuery   += "        SA1.A1_TABELA, "
_sQuery   += "        SA1.A1_ULTCOM, "
_sQuery   += "        SA1.A1_DTCAD, "
_sQuery   += "        SA1.A1_DTCANC, "
//_sQuery   += "        SA1.A1_POTENCI, "
_sQuery   += "        SA1.A1_EMAIL, "
_sQuery   += "        SA1.A1_EXCLUSI, "
_sQuery   += "        SA1.A1_POSFREG, "
_sQuery   += "        SA1.A1_METR, "
_sQuery   += "        SA1.A1_CEP, "
_sQuery   += "        SA1.A1_CODCAN, "
_sQuery   += "        SA1.A1_INSCRM, "
_sQuery   += "        SA1.A1_SOCIO1, "
_sQuery   += "        SA1.A1_CPFSOC1, "
_sQuery   += "        SA1.A1_SOCIO2, "
_sQuery   += "        SA1.A1_CPFSOC2, "
_sQuery   += "        SA1.A1_NOMBCO, "
_sQuery   += "        SA1.A1_NUMAGE, "
_sQuery   += "        SA1.A1_NUMCTA, "
_sQuery   += "        SA1.A1_FREQUEN, "
_sQuery   += "        SA1.A1_PRAZO, "
_sQuery   += "        SA1.A1_LIBMIN, "
_sQuery   += "        SA1.A1_OBRINVE, "
_sQuery   += "        SA1.A1_DTANCNT, "
_sQuery   += "        SA1.A1_GRPVEN, "  
//ALTERADO PARA CONTRATO DE EXCLUSIVIDADE 05/03/12   
_sQuery   += "        SA1.A1_CTREXC, "    
_sQuery   += "        SA1.A1_DURACAO, " 
_sQuery   += "        SA1.A1_VALDE, "          
_sQuery   += "        SA1.A1_VALATE, "
_sQuery   += "        SA1.A1_BONIFIC "
_sQuery   += "   FROM "+RetSqlName("SA1")+" SA1 "
_sQuery   += "  WHERE SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery   += "    AND SA1.A1_VEND    = '"+_cVendedor+"' "
//_sQuery   += "    AND SA1.A1_MSBLQL  <> '1' "
_sQuery   += "    AND SA1.A1_POSFREG <> 'N' "
_sQuery   += "    AND SA1.D_E_L_E_T_ = '' "
_sQuery   += " ORDER BY SA1.A1_COD "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	IncProc("Processando cliente... " + (cTmpAlias)->a1_cod )
	
	//EXPORTA SOMENTE OS CLIENTES DO ROTEIRO SELECIONADO
	
	If !Empty((cTmpAlias)->A1_ULTCOM)
		
		_aArea2 := GetArea()
		cTmpAlias2 := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT DA7.DA7_CLIENT "
		_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
		_sQuery += "        "+RetSqlName("DA7")+" DA7 "
		_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
		_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
		_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
		_sQuery += "    AND DA6.DA6_ROTA BETWEEN '"+Alltrim(_cVendedor)+"0"+"' AND '"+Alltrim(_cVendedor)+"9"+"' "
		_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_cVendedor)+"' "
		_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_cVendedor)+"' "
		_sQuery += "    AND DA7.DA7_CLIENT = '"+(cTmpAlias)->A1_COD+"' "
		_sQuery += "    AND DA7.DA7_LOJA   = '"+(cTmpAlias)->A1_LOJA+"' "
		DbUseArea( .T., "TOPCONN", TCGENQRY(,,_sQuery), cTmpAlias2, .F., .T.)
		If !(cTmpAlias2)->(Eof())
			_lRotOK := .T.
		EndIf
		(cTmpAlias2)->(DbCloseArea())
		RestArea(_aArea2)
		
		//O CLIENTE NAO ESTA NO ROTEIRO DEFINIDO
		//IGNORA E PEGA O PROXIMO
		If !(_lRotOk)
			(cTmpAlias)->(DbSkip())
			Loop
		EndIf
		
	EndIf
	
	If _xCodAnt != (cTmpAlias)->A1_COD
		
		//ADICIONA O CLIENTE E O VENDEDOR AO ARRAY PARA GERAR O HISTORICO NA SEQUENCIA
		AADD(_aHistCli, {_cVendedor,(cTmpAlias)->A1_COD})
		
		sLin := StrZero(VAL((cTmpAlias)->A1_COD),8)                                         //Codigo do cliente
		sLin += LEFT((cTmpAlias)->A1_NOME,40)                                               //Nome do Cliente
		sLin += LEFT((cTmpAlias)->A1_NREDUZ+Replicate(Space(01),40),40)                     //Nome Fantasia
		sLin += LEFT((cTmpAlias)->A1_END,40)                                                //Endereco
		sLin += LEFT((cTmpAlias)->A1_CONTATO,15)                                            //Nome do Contato
		sLin += LEFT((cTmpAlias)->A1_BAIRRO,20)                                             //Bairro
		sLin += LEFT((cTmpAlias)->A1_MUN+Replicate(Space(01),20),20)                        //Cidade
		sLin += LEFT((cTmpAlias)->A1_EST,2)                                                 //Estado
		sLin += LEFT((cTmpAlias)->A1_TEL,15) 																//Telefone
		sLin += LEFT((cTmpAlias)->A1_INSCR,14) 															//Inscricao Estadual
		sLin += StrZero(Val((cTmpAlias)->A1_CGC),14) 													//CNPJ
		sLin += StrZero(Val((cTmpAlias)->A1_COND),3) 													//Codigo da condicao de pagamento
		sLin += IIf((cTmpAlias)->A1_LC > 99999999,"99999999",StrZero(A1_LC * 100,8)) 			//Valor limite de credito
		sLin += IIf((cTmpAlias)->A1_RISCO=="A","0",IIf((cTmpAlias)->A1_RISCO=="E","2","1")) //Bloqueio (0=Nulo,1=Parcial(aviso),2=Total)
		sLin += LEFT((cTmpAlias)->A1_TABELA,3) 															//Codigo da lista de precos
		sLin += "000" 																								//Codigo da Operacao
		sLin += (cTmpAlias)->A1_ULTCOM 																		//Data da Ultima Compra
		sLin += (cTmpAlias)->A1_EMAIL          															//Endereco de e-mail - trocar para 60
		sLin += IIf(empty((cTmpAlias)->A1_DTCANC),"01","02") 											//Status do cliente (01=Ativo,02=Inativo)
		sLin += (cTmpAlias)->A1_DTCAD 																		//Data de cadastro
		sLin += " " 																								//(cTmpAlias)->A1_POTENCI //Potencial do cliente
		sLin += StrZero(ROUND((cTmpAlias)->A1_METR,0)*100, 6) 										//Media de atraso
		sLin += (cTmpAlias)->A1_CEP 																			//CEP
		sLin += LEFT((cTmpAlias)->A1_CODCAN + space(4),4) 												//Codigo do canal
		sLin += LEFT((cTmpAlias)->A1_TEL1,15) 																//Telefone 2
		sLin += LEFT((cTmpAlias)->A1_CELULAR,15) 															//Telefone 3
		sLin += IIF(Empty((cTmpAlias)->A1_DTANCNT),"00000000",(cTmpAlias)->A1_DTANCNT) 		//Data de aniversario do contato
		sLin += LEFT((cTmpAlias)->a1_inscrm,18) 															//Inscricao Municipal
		sLin += LEFT((cTmpAlias)->a1_socio1,30) 															//Nome do Socio 1
		sLin += LEFT((cTmpAlias)->a1_cpfsoc1,14) 															//CPF do Socio 1
		sLin += LEFT((cTmpAlias)->a1_socio2,30) 															//Nome do Socio 2
		sLin += LEFT((cTmpAlias)->a1_cpfsoc2,14) 															//CPF do Socio 2
		sLin += LEFT((cTmpAlias)->a1_nombco,30) 															//Nome do banco
		sLin += LEFT((cTmpAlias)->a1_numage,07) 															//Numero da agencia
		sLin += LEFT((cTmpAlias)->a1_numcta,15) 															//Numero da conta
		sLin += strzero(val((cTmpAlias)->a1_frequen),3) 												//Codigo da Frequencia de Visita
		sLin += strzero(val((cTmpAlias)->a1_prazo),3) 													//Codigo do Prazo de Entrega
		sLin += _bonifica ((cTmpAlias)->a1_cod, (cTmpAlias)->a1_loja) 								//Libera Bonificacao Valor (L=Libera, B=Bloqueia)
		sLin += (cTmpAlias)->a1_libmin 																		//Libera Valor minimo do pedido (S=Sim, N=Nao)
		sLin += (cTmpAlias)->a1_obrinve 																		//Obriga Inventario (S=Sim, N=Nao)
		sLin += (cTmpAlias)->a1_grpven                                                      //Grupo do cliente
		//Alterado para teste inf contrato 05/03/12
		sLin += LEFT((cTmpAlias)->a1_ctrexc,3)                                                     //Contrato exclusivo (S=Sim, N=Nao
		sLin += LEFT((cTmpAlias)->a1_duracao,10)                                                //DuraÁ„o do contrato
		sLin += LEFT((cTmpAlias)->a1_valde,8)                                                   //Data inicial
		sLin += LEFT((cTmpAlias)->a1_valate,8)                                                  //data Final
		sLin += PADL(StrTran(StrTran(TRANSFORM((cTmpAlias)->a1_bonific, "@e 999,999.99"), ",", ""), ".", ""), 10, "0")                                                     //valor do Contrato 
		// ate aqui
		sLin += CRLF 																								//Quebra de linha e retorno do carro
		
		fwrite(nHdl,sLin,Len(sLin))
		
	EndIf
	
	_xCodAnt := (cTmpAlias)->A1_COD
	_lRotOk  := .F.
	
	(cTmpAlias)->(DbSkip())
	
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

_xCodAnt := "XXXXXX"

//Identificacao das Assistencias Tecnicas - SubQuery
_aArea3 := GetArea()
cTmpALias3 := GetNextAlias()
_sQuery := ""
_sQuery := " SELECT SA1.A1_COD, "
_sQuery += "        SA1.A1_NOME, "
_sQuery += "        SA1.A1_NREDUZ, "
_sQuery += "        SA1.A1_END, "
_sQuery += "        SA1.A1_CONTATO, "
_sQuery += "        SA1.A1_BAIRRO, "
_sQuery += "        SA1.A1_EST, "
_sQuery += "        SA1.A1_TEL, "
_sQuery += "        SA1.A1_INSCR, "
_sQuery += "        SA1.A1_CGC, "
_sQuery += "        SA1.A1_COND, "
_sQuery += "        SA1.A1_LC, "
_sQuery += "        SA1.A1_RISCO, "
_sQuery += "        SA1.A1_TABELA, "
_sQuery += "        SA1.A1_ULTCOM, "
_sQuery += "        SA1.A1_DTCAD, "
_sQuery += "        SA1.A1_DTCANC, "
//_sQuery += "        SA1.A1_POTENCI, "
_sQuery += "        SA1.A1_EMAIL, "
_sQuery += "        SA1.A1_EXCLUSI, "
_sQuery += "        SA1.A1_POSFREG "
_sQuery += "   FROM "+RetSqlName("SA1") + " SA1, ( SELECT XA1.A1_MUN "
_sQuery += " 									             FROM " + RetSqlName("SA1") + " XA1 "
_sQuery += " 												   WHERE XA1.A1_FILIAL   = '"+xFilial("SA1")+"' "
_sQuery += " 													  AND XA1.A1_VEND     = '"+_cVendedor+"' "
_sQuery += " 													  AND XA1.A1_MSBLQL   <> '1' "
_sQuery += "                                         AND XA1.A1_CODCANC  IN ('','01') "
_sQuery += "                                         AND XA1.A1_POSFREG  <> 'N' "
_sQuery += " 													  AND XA1.D_E_L_E_T_  = '' "
_sQuery += " 												GROUP BY XA1.A1_MUN) QUERY1 "
_sQuery += "  WHERE SA1.A1_VEND    = '101' "
_sQuery += "   AND SA1.A1_MUN     = QUERY1.A1_MUN "
_sQuery += "   AND SA1.A1_MSBLQL  <> '1' "
_sQuery += "   AND SA1.A1_CODCANC IN ('','01') "
_sQuery += "   AND SA1.A1_POSFREG <> 'N' "
_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
_sQuery += " ORDER BY SA1.A1_COD "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias3,.F.,.T.)
Do While !(cTmpAlias3)->(EOF())
	
	incproc("Processando assistencia tecnica... " +(cTmpAlias3)->A1_COD )
	
	If _xCodAnt != (cTmpAlias3)->A1_COD
		
		sLin := StrZero(VAL((cTmpAlias3)->A1_COD),8)                     									//Codigo do cliente
		sLin += LEFT((cTmpAlias3)->A1_NOME,40) 																	//Nome do cliente
		sLin += LEFT((cTmpAlias3)->A1_NREDUZ+Replicate(Space(01),40),40)  								//Nome fantasia
		sLin += LEFT((cTmpAlias3)->A1_END,40) 																		//Endereco
		sLin += LEFT((cTmpAlias3)->A1_CONTATO,15) 																//Nome do Contato
		sLin += LEFT((cTmpAlias3)->A1_BAIRRO,20)	 																//Bairro
		
		_aArea4 := GetArea()
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek(xFilial("SA1")+(cTmpAlias3)->A1_COD)
			sLin += LEFT(SA1->A1_MUN+Replicate(Space(01),20),20) 												//Municipio
		EndIf
		RestArea(_aArea4)
		
		sLin += LEFT((cTmpAlias3)->A1_EST,2) 																		//Estado
		sLin += LEFT((cTmpAlias3)->A1_TEL,15) 																		//Telefone
		sLin += LEFT((cTmpAlias3)->A1_INSCR,14) 																	//Incricao Estadual
		sLin += StrZero(Val((cTmpAlias3)->A1_CGC),14) 															//CGC
		sLin += StrZero(Val((cTmpAlias3)->A1_COND),3) 															//Codigo da condicao de pagamento
		sLin += IIf((cTmpAlias3)->A1_LC>99999999,"99999999",StrZero((cTmpAlias3)->A1_LC * 100,8)) //Limite de Credito
		sLin += IIf((cTmpAlias3)->A1_RISCO=="A","0",IIf((cTmpAlias3)->A1_RISCO=="E","2","1")) 		//Risco do cliente
		sLin += LEFT((cTmpAlias3)->A1_TABELA,3) 																	//Tabela de precos
		sLin += "000" 																										//Codigo de operacoes
		sLin += (cTmpAlias3)->A1_ULTCOM 																				//Data da ultima compra
		sLin += (cTmpAlias3)->A1_EMAIL         																	//e-mail - trocar para 60
		sLin += IIf(Empty((cTmpAlias3)->A1_DTCANC),"01","02") 												//Data de cancelamento
		sLin += (cTmpAlias3)->A1_DTCAD 																				//Data de cadastro
		sLin += " "																											//(cTmpAlias3)->A1_POTENCI //Potencial
		sLin += CRLF 																										//Quebra de linha e retorno do carro
		
		fwrite(nHdl,sLin,Len(sLin))   // Grava a linha no arquivo
		
	EndIf
	
	_xCodAnt := (cTmpAlias3)->A1_COD
	
	(cTmpAlias3)->(DbSkip())
	
End Do
(cTmpAlias3)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao das informacoes dos prospects
Static Function expprospct(_cVendedor)

Local _sQuery    := ""
Local sLin       := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'CLIPR.TXT',0)

_sQuery := ""
_sQuery += " SELECT SUS.US_COD,"
_sQuery += "        SUS.US_NOME,"
_sQuery += "        SUS.US_NREDUZ,"
_sQuery += "        SUS.US_END,"
_sQuery += "        SUS.US_CONTATO,"
_sQuery += "        SUS.US_BAIRRO,"
_sQuery += "        SUS.US_MUN,"
_sQuery += "        SUS.US_EST,"
_sQuery += "        SUS.US_TEL,"
_sQuery += "        SUS.US_INSCR,"
_sQuery += "        SUS.US_CGC,"
_sQuery += "        SUS.US_COND,"
_sQuery += "        SUS.US_LC,"
_sQuery += "        SUS.US_EMAIL,"
_sQuery += "        SUS.US_DATA,"
_sQuery += "        SUS.US_CEP,"
_sQuery += "        SUS.US_CANAL,"
_sQuery += "        SUS.US_TEL1,"
_sQuery += "        SUS.US_TEL2,"
_sQuery += "        SUS.US_INSCRM,"
_sQuery += "        SUS.US_SOCIO1,"
_sQuery += "        SUS.US_CPF1,"
_sQuery += "        SUS.US_SOCIO2,"
_sQuery += "        SUS.US_CPF2,"
_sQuery += "        SUS.US_BANCO,"
_sQuery += "        SUS.US_AGENCIA,"
_sQuery += "        SUS.US_CONTA,"
_sQuery += "        SUS.US_FREQUEN,"
_sQuery += "        SUS.US_PRAZO,"
_sQuery += "        SUS.US_DTLIMPR"
_sQuery += "   FROM "+RetSQLName("SUS")+" SUS "
_sQuery += "  WHERE SUS.D_E_L_E_T_ = '' "
_sQuery += "    AND SUS.US_FILIAL  = '"+xFilial("SUS")+"' "
_sQuery += "    AND SUS.US_VEND    = '"+_cVendedor+"' "
_sQuery += "    AND SUS.US_STATUS  IN ('1','2','3','4') "
_sQuery += " ORDER BY SUS.US_COD "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Exportando relacao de prospects... "+(cTmpAlias)->US_COD)
	
	sLin := StrZero(VAL((cTmpAlias)->US_COD),08)               //Codigo do cliente
	sLin += LEFT((cTmpAlias)->US_NOME,40)                      //Nome do cliente
	sLin += LEFT((cTmpAlias)->US_NREDUZ,40)                    //Nome fantasia
	sLin += LEFT((cTmpAlias)->US_END,40)                       //Endereco
	sLin += LEFT((cTmpAlias)->US_CONTATO,15)                   //Nome do contato
	sLin += LEFT((cTmpAlias)->US_BAIRRO,20)                    //Bairro
	sLin += LEFT((cTmpAlias)->US_MUN,20)                       //Cidade
	sLin += (cTmpAlias)->US_EST                                //Estado ou UF
	sLin += (cTmpAlias)->US_TEL                                //Telefone
	sLin += LEFT((cTmpAlias)->US_INSCR,14)                     //InscriÁ„o Estadual
	sLin += (cTmpAlias)->US_CGC                                //CGC
	sLin += (cTmpAlias)->US_COND                               //Codigo da condicao de pagamento
	sLin += STRZERO(((cTmpAlias)->US_LC*100),08)               //Limite de credito
	sLin += "2"                                                //Bloqueio
	sLin += "000"                                              //Codigo da lista de precos
	sLin += "000"                                              //Codigo da operacao
	sLin += "00000000"                                         //Data da ultima compra
	sLin += (cTmpAlias)->US_EMAIL                              //E-mail - versao nova alterar para 60
	sLin += "01"                                               //Ativo - Inativo
	sLin += (cTmpAlias)->US_DATA                               //Data do cadastro
	sLin += "D"                                                //Potencial do cliente
	sLin += "000000"                                           //Maior atraso
	sLin += (cTmpAlias)->US_CEP                                //Cep
	sLin += STRZERO(VAL(ALLTRIM((cTmpAlias)->US_CANAL)),04)    //Canal
	sLin += (cTmpAlias)->US_TEL1                               //Telefone 1
	sLin += (cTmpAlias)->US_TEL2                               //Telefone 2
	sLin += "00000000"                                         //Maior atraso
	sLin += (cTmpAlias)->US_INSCRM                             //Inscricao municipal
	sLin += LEFT((cTmpAlias)->US_SOCIO1,30)                    //Nome do primeiro socio
	sLin += (cTmpAlias)->US_CPF1                               //CPF do primeiro socio
	sLin += LEFT((cTmpAlias)->US_SOCIO2,30)                    //Nome do segundo socio
	sLin += (cTmpAlias)->US_CPF2                               //CPF do segundo socio
	sLin += SPACE(30)                                          //Nome do banco
	sLin += STRZERO(VAL((cTmpAlias)->US_AGENCIA),07)           //Numero da agencia
	sLin += STRZERO(VAL((cTmpAlias)->US_CONTA),15)             //Numero da conta
	sLin += STRZERO(VAL((cTmpAlias)->US_FREQUEN),03)           //Frequencia de visitas
	sLin += LEFT((cTmpAlias)->US_PRAZO,3)                      //Prazo de Entrega
	sLin += "B"                                                //Libera bonificacao valor (L/B)
	sLin += "N"                                                //Libera valor minimo pedido (S/N)
	sLin += "N"                                                //Obriga Inventario (S/N)
	sLin += (cTmpAlias)->US_DTLIMPR                            //Data limite para nova visita
	sLin += CRLF                                              //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao dos Status dos Prospects
Static Function expstspct()

Local _sQuery    := ""
Local sLin       := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'STCO.TXT',0)

_sQuery := ""
_sQuery := "SELECT SX5.X5_CHAVE, "
_sQuery += "       SX5.X5_DESCRI "
_sQuery += " FROM "+RetSqlName("SX5")+" SX5 "
_sQuery += "WHERE SX5.X5_FILIAL = '"+xfilial("SX5")+"' "
_sQuery += "  AND SX5.D_E_L_E_T_ = '' "
_sQuery += "  AND SX5.X5_TABELA  = 'ZH' "
_sQuery += "ORDER BY SX5.X5_CHAVE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Exportando status dos prospects..."+(cTmpAlias)->X5_DESCRI)
	
	sLin := ALLTRIM((cTmpAlias)->X5_CHAVE)  //CODIGO DO STATUS
	sLin += LEFT((cTmpAlias)->X5_DESCRI,40) //DESCRICAO DO STATUS
	sLin += CRLF
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao das visitas aos prospects
Static Function expvisprp(_cVendedor)

Local _sQuery    := ""
Local sLin       := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'VIPR.TXT',0)

_sQuery := ""
_sQuery += "SELECT ZZ2.ZZ2_DTVISP, "
_sQuery += "       ZZ2.ZZ2_CODPRP, "
_sQuery += "       ZZ2.ZZ2_CODSTS, "
_sQuery += "       ZZ2.ZZ2_OBSPSP "
_sQuery += "  FROM "+RetSQLName("ZZ2")+" ZZ2 "
_sQuery += " WHERE ZZ2.D_E_L_E_T_ = '' "
_sQuery += "   AND ZZ2.ZZ2_FILIAL = '"+xFilial("ZZ2")+"' "
_sQuery += "   AND ZZ2.ZZ2_CODVEN = '"+_cVendedor+"' "
_sQuery += "   AND ZZ2.ZZ2_CODCLI = '' "
_sQuery += "   AND ZZ2.ZZ2_LOJCLI = '' "
_sQuery += "ORDER BY ZZ2_DTVISP "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Exportando visitas aos prospects..."+(cTmpAlias)->ZZ2_CODPRP)
	
	sLin := (cTmpAlias)->ZZ2_DTVISP                 //DATA DA VISITA
	sLin += STRZERO(VAL((cTmpAlias)->ZZ2_CODPRP),8) //CODIGO DO PROSPECT
	sLin += STRZERO(VAL((cTmpAlias)->ZZ2_CODSTS),3) //CODIGO DO STATUS
	sLin += LEFT((cTmpAlias)->ZZ2_OBSPSP,120)       //OBSERVACAO
	sLin += CRLF                                   //QUEBRA DE LINHA E RETORNO DO CARRO
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Grupos de clientes
Static Function expgrpcli()

Local _sQuery    := ""
Local sLin       := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'GRPCLI.TXT',0)

_sQuery := ""
_sQuery += " SELECT ACY.ACY_GRPVEN, "
_sQuery += "        ACY.ACY_DESCRI "
_sQuery += "   FROM "+RetSQLName("ACY")+" ACY "
_sQuery += "  WHERE ACY.D_E_L_E_T_ = '' "
_sQuery += "    AND ACY.ACY_FILIAL = '"+xFilial("ACY")+"' "
_sQuery += " ORDER BY ACY.ACY_GRPVEN "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Exportando grupos de clientes..."+(cTmpAlias)->ACY_GRPVEN)
	
	sLin := (cTmpAlias)->ACY_GRPVEN           //CODIGO DO GRUPO DE CLIENTE
	sLin += (cTmpAlias)->ACY_DESCRI           //DESCRICAO DO GRUPO DE CLIENTE
	sLin += SPACE(20)                         //ESPACO RESTANTE
	sLin += CRLF                             //QUEBRA DE LINHA E RETORNO DO CARRO
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Produtos e estoques adicionais
Static Function expproduto(_cVendedor, lCheckBx21, cArqTRB2, _d1, _d2)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local _aArea2    := {}
Local _aArea3    := {}
Local _aArea4    := {}
Local cTmpAlias  := GetNextAlias()
Local cTmpAlias2 := ""
Local cTmpAlias3 := GetNextAlias()
Local _nSld      := 0
Local _nSldped   := 0
Local _nSldest   := 0
Local _npercent  := 0
Local _nVenvend  := 0
Local _nVentota  := 0
Local _cQtdDisp  := ""
Local nHdl       := fCreate(_sLocDef+'PROD.TXT',0)

//CRIA ARQUIVO TEMPORARIO COM OS SALDOS

//LE DE ARQUIVO TEXTO OS INDICES

//CALCULA A QUANTIDADE DE ESTOQUE DE CADA VENDEDOR BASEADO NO INDICE

//RETIRA DO ARQUIVO TEMPORARIO OS SALDOS CALCULADOS

//Identificacao dos Produtos
_sQuery := ""
_sQuery := "SELECT SB1.B1_COD, "
_sQuery += "       SB1.B1_DESC, "
_sQuery += "       SB1.B1_UM, "
_sQuery += "       SB1.B1_ATIVO, "
_sQuery += "       SB1.B1_GRUPO, "
_sQuery += "       SB1.B1_QE, "
_sQuery += "       SB1.B1_SUBGPO, "
_sQuery += "       SB1.B1_DCONV, "
_sQuery += "       B5.B5_2CODBAR, " //SB1.B1_CODBAR, "
_sQuery += "       SB1.B1_KTPPALM, "
_sQuery += "       SB1.B1_MSBLQL "
_sQuery += "  FROM "+RetSqlName("SB1")+" SB1, "
_sQuery +=  RetSqlName("SB5")+" B5 " 
_sQuery += " WHERE SB1.B1_FILIAL  = '"+xfilial("SB1")+"' "
_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
_sQuery += "   AND B5.D_E_L_E_T_ = '' "
_sQuery += "   AND SB1.B1_COD = B5.B5_COD "
If !(lCheckBx21)
	// Exporta produtos inativos = "N"
	_sQuery += "   AND   SB1.B1_ATIVO   <> 'N' "
EndIf
_sQuery += "   AND SB1.B1_GRUPO  IN ('0001','0002','0003','0004','0005','0006','0007') "
_sQuery += "   AND SB1.B1_MSBLQL <> '1' "
_sQuery += " ORDER BY SB1.B1_COD, "
_sQuery += "          SB1.B1_GRUPO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Processando produto... "+(cTmpAlias)->b1_cod)
	
	_nSld    := 0
	_nSldped := 0
	_nSldest := 0
	
	//TOTAL DE VENDAS DO PRODUTO PELO VENDEDOR
	_aArea2 := GetArea()
	cTmpAlias2 := GetNextAlias()
	_sQuery := ""
	_sQuery := "SELECT SUM(D2.D2_QUANT) AS QUANT "
	_sQuery += " FROM "+RetSqlName("SD2")+" D2 (nolock),"
	_sQuery += "      "+RetSqlName("SB1")+" B1 (nolock),"
	_sQuery += "      "+RetSqlName("SA1")+" A1 (nolock),"
	_sQuery += "      "+RetSqlName("SF2")+" F2 (nolock)"
	_sQuery += " WHERE D2.D_E_L_E_T_ = '' "
	_sQuery += "   AND B1.D_E_L_E_T_ = '' "
	_sQuery += "   AND A1.D_E_L_E_T_ = '' "
	_sQuery += "   AND F2.D_E_L_E_T_ = '' "
	_sQuery += "   AND D2.D2_FILIAL  = '"+xFILIAL("SD2")+"'"
	_sQuery += "   AND B1.B1_FILIAL  = '"+xFILIAL("SB1")+"'"
	_sQuery += "   AND A1.A1_FILIAL  = '"+xFILIAL("SA1")+"'"
	_sQuery += "   AND F2.F2_FILIAL  = '"+xFILIAL("SF2")+"'"
	_sQuery += "   AND D2.D2_COD     = B1.B1_COD"
	_sQuery += "   AND D2.D2_CLIENTE = A1.A1_COD"
	_sQuery += "   AND D2.D2_CLIENTE = F2.F2_CLIENTE"
	_sQuery += "   AND D2.D2_LOJA    = F2.F2_LOJA"
	_sQuery += "   AND D2.D2_DOC     = F2.F2_DOC"
	_sQuery += "   AND D2.D2_SERIE   = F2.F2_SERIE"
	_sQuery += "   AND D2.D2_EMISSAO BETWEEN '"+DTOS(_d1)+"' AND '"+DTOS(_d2)+"' "
	_sQuery += "   AND D2.D2_COD     = '"+(cTmpAlias)->B1_COD+"' "
	_sQuery += "   AND F2.F2_VEND1   = '"+_cVendedor+"' "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias2,.F.,.T.)
	If !(cTmpAlias2)->(EOF())
		_nVenvend := (cTmpAlias2)->QUANT
	EndIf
	(cTmpAlias2)->(DbCloseArea())
	RestArea(_aArea2)
	
	//TOTAL DE VENDAS DO PRODUTO
	_aArea3 := GetArea()
	cTmpAlias3 := GetNextAlias()
	_sQuery := ""
	_sQuery := " SELECT SUM(D2.D2_QUANT) AS QUANT "
	_sQuery += "  FROM "+RetSqlName("SD2") + " D2 (nolock), "
	_sQuery += "       "+RetSqlName("SB1") + " B1 (nolock), "
	_sQuery += "       "+RetSqlName("SA1") + " A1 (nolock), "
	_sQuery += "       "+RetSqlName("SF2") + " F2 (nolock) "
	_sQuery += " WHERE D2.D_E_L_E_T_ = '' "
	_sQuery += "   AND B1.D_E_L_E_T_ = '' "
	_sQuery += "   AND A1.D_E_L_E_T_ = '' "
	_sQuery += "   AND F2.D_E_L_E_T_ = '' "
	_sQuery += "   AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
	_sQuery += "   AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "   AND F2.F2_FILIAL  = '"+XFILIAL("SF2")+"' "
	_sQuery += "   AND D2.D2_COD     = B1.B1_COD "
	_sQuery += "   AND D2.D2_CLIENTE = A1.A1_COD "
	_sQuery += "   AND D2.D2_CLIENTE = F2.F2_CLIENTE "
	_sQuery += "   AND D2.D2_LOJA    = F2.F2_LOJA "
	_sQuery += "   AND D2.D2_DOC     = F2.F2_DOC "
	_sQuery += "   AND D2.D2_SERIE   = F2.F2_SERIE "
	_sQuery += "   AND D2.D2_EMISSAO BETWEEN '"+DTOS(_d1)+"' AND '"+DTOS(_d2)+"' "
	_sQuery += "   AND D2.D2_COD     = '"+(cTmpAlias)->B1_COD+"' "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias3,.F.,.T.)
	If !(cTmpAlias3)->(EOF())
		_nVentota := (cTmpAlias3)->QUANT
	End If
	(cTmpAlias3)->(DbCloseArea())
	RestArea(_aArea3)
	
	//Calcula o percentual para o estoque
	_nPercent := Round( (_nVenvend * 100 ) / _nVentota , 2 )
	
	//Caso nao encontre vendas para o produto
	//Determina-se 1% no momento da geracao
	If _nVenvend == 0 .or. _nVentota == 0
		_nPercent := 1
	EndIf
	
	// Monta o estoque disponivel
	_aArea4 := GetArea()
	DbSelectArea("SB2")
	DbSetOrder(1)
	If DbSeek(xFilial("SB2")+(cTmpAlias)->B1_COD+"01")
		If (lCheckBx15) // considera saldo do pedido de compra
			_nSld    := sb2->b2_qatu + sb2->b2_salpedi
			_nSldped := sb2->b2_salpedi
			_nSldest := sb2->b2_qatu
		else
			_nSld    := sb2 -> b2_qatu
			_nSldped := 0
			_nSldest := sb2->b2_qatu
		EndIf
	EndIf
	RestArea(_aArea4)
	
	// Gera a quantidade disponivel conforme o percentual encontrado
	// Caso o grupo seja o 0004 disponibiliza todo o estoque para
	// todos os vendedores - Resolucao dia 10/11/2008
	If ALLTRIM((cTmpAlias)->B1_GRUPO) == "0004"
		_cQtdDisp := strzero (_nSld*100, 14)
	Else
		//_cQtdDisp := strzero ((_nSld*_nPercent)/100, 12) + "00"
		_cQtdDisp := strzero (round(_nSld/15,2), 12) + "00"
	EndIf
	
	sLin := ""
	sLin := LEFT((cTmpAlias)->B1_COD,6)              //Codigo do Produto
	sLin += LEFT((cTmpAlias)->B1_DESC+Space(40),40)  //Descricao do Produto
	sLin += LEFT((cTmpAlias)->B1_UM+Space(02),2)     //Unidade de Medida para venda
	sLin += StrZero(Val((cTmpAlias)->B1_GRUPO),4)    //Codigo do Grupo
	sLin += StrZero(Val((cTmpAlias)->B1_SUBGPO),2)   //Codigo do Subgrupo
	sLin += StrZero((cTmpAlias)->B1_QE,3)            //Quantidade na Embalagem
	sLin += _cQtdDisp                                //Quantidade Disponivel no Estoque
	sLin += StrZero((cTmpAlias)->B1_DCONV*100 , 14)   //Litragem do produto
	sLin += IIF((cTmpAlias)->B1_MSBLQL=="1","I","A") //Produto Ativo (A=Ativo,I=Inativo)
	sLin += LEFT((cTmpAlias)->B5_2CODBAR,13)          //Codigo de barras do produto B1_CODBAR
	sLin += B1_KTPPALM                               //Tipo do produto para bonificacao mixgold (L=Lancamento,M=MixGold,O=Outros)
	sLin += CRLF                                    //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	// cria registros no arquivo temporario
	_aAreaTmp := GetArea()
	DbSelectArea(cArqTRB2)
	(cArqTRB2)->(DbSetOrder(1))
	If !((cArqTRB2)->(DbSeek(_cVendedor+(cTmpAlias)->B1_COD)))
		RecLock(cArqTRB2,.T.)
		(cArqTRB2)->cod_vend   := _cVendedor
		(cArqTRB2)->trb_codpro := (cTmpAlias)->B1_COD
		(cArqTRB2)->trb_descri := (cTmpAlias)->B1_DESC
		(cArqTRB2)->trb_qtdisp := (VAL(_cQtdDisp)/100)
		(cArqTRB2)->trb_dtbase := dDatabase
		(cArqTRB2)->trb_qest   := _nSldest
		(cArqTRB2)->trb_qpedc  := _nSldped
		(cArqTRB2)->trb_qvend  := _nvenvend
		(cArqTRB2)->trb_qnota  := _nventota
		MsUnlock(cArqTRB2)
	EndIf
	RestArea(_aAreaTmp)
	
	//grava no arquivo para posterior consulta
	//_aAreaTmp := GetArea()
	//DbSelectArea("ZZ7")
	//ZZ7->(DbSetOrder(1))
	//If !(ZZ7->(DbSeek(_cVendedor+(cTmpAlias)->B1_COD+DTOS(DDATABASE))))
	//	RecLock("ZZ7",.T.)
	//	ZZ7->ZZ7_ := _cVendedor           //CODIGO DO VENDEDOR
	//	ZZ7->ZZ7_ := (cTmpAlias)->B1_COD  //CODIGO DO PRODUTO
	//	ZZ7->ZZ7_ := (VAL(_cQtdDisp)/100) //QTDE GERADA PARA O VENDEDOR
	//	ZZ7->ZZ7_ := dDataBase            //DATA DA GERACAO
	//	ZZ7->ZZ7_ := _nSldest             //SALDO EM ESTOQUE
	//	ZZ7->ZZ7_ := _nSldped             //SALDO DO PEDIDO DE COMPRA
	//	ZZ7->ZZ7_ := _nvenvend            //TOTAL VENDIDO PELO VENDEDOR NO PERIODO
	//	ZZ7->ZZ7_ := _nventota            //TOTAL VENDIDO DO PRODUTO NO PERIODO
	//	ZZ7->ZZ7_ := _d1                  //DATA INICIAL DO PERIODO GERADO
	//	ZZ7->ZZ7_ := _d2                  //DATA FINAL DO PERIODO GERADO
	//	MsUnlock("ZZ7")
	//EndIf
	//RestArea(_aAreaTmp)
	
	//u__Log((cTmpAlias)->B1_COD+" | "+_cQtdDisp)
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Estoque de produtos comprados
Static Function expestcmp(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'ESCOM.TXT',0)

_sQuery := ""
_sQuery += " SELECT SC7.C7_PRODUTO, "
_sQuery += "        SB1.B1_DESC, "
_sQuery += "        SUM(SC7.C7_QUANT) QUANT, "
_sQuery += "        SC7.C7_DATPRF "
_sQuery += "   FROM "+RetSqlName("SC7")+" SC7, "
_sQuery += "        "+RetSqlName("SB1")+" SB1 "
_sQuery += "  WHERE SC7.D_E_L_E_T_ = '' "
_sQuery += "    AND SB1.D_E_L_E_T_ = '' "
_sQuery += "    AND SC7.C7_FILIAL  = '"+xFilial("SC7")+"' "
_sQuery += "    AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
_sQuery += "    AND SB1.B1_COD     = SC7.C7_PRODUTO "
_sQuery += "    AND SB1.B1_GRUPO   < '0010' "
_sQuery += "    AND SC7.C7_ENCER   = '' "
_sQuery += " GROUP BY SC7.C7_PRODUTO, "
_sQuery += "          SB1.B1_DESC, "
_sQuery += "          SC7.C7_DATPRF "
_sQuery += " ORDER BY SC7.C7_PRODUTO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	sLin := LEFT(ALLTRIM((cTmpAlias)->C7_PRODUTO),6) //CODIGO DO PRODUTO
	sLin += STRZERO((cTmpAlias)->QUANT, 14)          //QUANTIDADE COMPRADA
	sLin += (cTmpAlias)->C7_DATPRF                   //DATA DE ENTREGA
	sLin += CRLF                                    //QUEBRA DE LINHA E RETORNO DO CARRO
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Produtos adicionais - Gerado somente em caso de haver carreta
//                    - comprada fora de hora e o produto chegar
//                    - apÛs a geracao dos arquivos para os vendedores
Static Function expestadic(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _nOpc      := 0
Local _nSaldo    := 0.00
Local _sLin      := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local oOk 	     := LoadBitmap(GetResources(), "LBOK")
Local oNo 	     := LoadBitmap(GetResources(), "LBNO")
Local oTimer
Local nTimeOut   := 20*1000 //em segundos
Local nHdl       := 0
Private _oDlgT
// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.
Private INCLUI := .F.
Private ALTERA := .F.
Private DELETA := .F.

// Privates das ListBoxes
Private aListBox1 := {}
Private oListBoxT

//Aadd(aListBox1,{.F.,"Codigo","DescriÁ„o"})

//BUSCA TODOS OS PRODUTOS
_sQuery := ""
_sQuery := " SELECT SB1.B1_COD, "
_sQuery += "        SB1.B1_DESC "
_sQuery += "   FROM "+RetSqlName("SB1")+" SB1 "
_sQuery += "  WHERE SB1.D_E_L_E_T_ = '' "
_sQuery += "    AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
If !(lCheckBx21)
	// Exporta produtos inativos = "N"
	_sQuery += "   AND   SB1.B1_ATIVO   <> 'N' "
EndIf
_sQuery += "    AND SB1.B1_MSBLQL <> '1' "
_sQuery += "    AND SB1.B1_GRUPO  IN ('0001','0002','0003','0004','0005','0006','0007') "
_sQuery += " ORDER BY SB1.B1_COD "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	AADD(aListBox1, {.F., ALLTRIM((cTmpAlias)->B1_COD), ALLTRIM((cTmpAlias)->B1_DESC), 0})
	(cTmpAlias)->(DbSkip())
EndDo
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

//MONTA A TELA PARA A SELE«√O DOS PRODUTOS
DEFINE MSDIALOG _oDlgT TITLE "Estoque Adicional de Produtos" FROM 264,382 TO 643,1051 PIXEL
@ 178,247 Button "Cancelar" Size 037,012 Action(_nOpc := 2, _oDlgT:End()) PIXEL OF _oDlgT
@ 178,292 Button "OK"       Size 037,012 Action(_nOpc := 1, _oDlgT:End()) PIXEL OF _oDlgT
@ 003,004 ListBox oListBoxT Fields ;
HEADER "","Codigo","DescriÁ„o", "Quantidade";
Size 327,172 Of _oDlgT Pixel;
ColSizes 50,50,50;
On DBLCLICK (If(SX5Troca(@aListBox1,oListBoxT:nAt,oTimer,oListBoxT,_oDlgT,"2"),oListBoxT:Refresh(),_oDlgT:End())) NOSCROLL PIXEL

oTimer := TTimer():New(nTimeOut,{|| oDlg:End() },oDlg)

//(aListBox1[oListBoxT:nAt,1] := !(aListBox1[oListBoxT:nAt,1]), oListBoxT:Refresh(),
//ON DBLCLICK (If(SX5Troca(@aSerNF,oQual:nAt,@oTimer,nTimeOut,oQual,cTpNrNfs),oQual:Refresh(),oDlg:End())) NOSCROLL PIXEL

oListBoxT:SetArray(aListBox1)
oListBoxT:bLine := {||{If(aListBox1[oListBoxT:nAT,1],oOk,oNo),aListBox1[oListBoxT:nAT,02],aListBox1[oListBoxT:nAT,03],aListBox1[oListBoxT:nAT,04]}}
//{ || {aListBox1[oListBoxT:nAT,1],aListBox1[oListBoxT:nAT,2]}}

ACTIVATE MSDIALOG _oDlgT CENTERED

//APOS A SELECAO DOS PRODUTOS GERA NO ARQUIVO PARA EXPORTACAO
If _nOpc == 1
	
	//SO CRIA O ARQUIVO CASO O USUARIO NAO CANCELE A TELA DE SELECAO
	nHdl := fCreate(_sLocDef+'ATUES.TXT',0)
	
	For x:=1 To Len(aListBox1)
		If (aListBox1[x,1])
			_sLin := ""
			_sLin += DTOS(DDATABASE)+";"
			_sLin += ALLTRIM(aListBox1[x,2])+";"
			DbSelectArea("SB2")
			DbSetOrder(1)
			If DbSeek(xFilial("SB2")+aListBox1[x,2])
				_nSaldo := ROUND((SB2->B2_QATU/15),2)+";"
			EndIf
			_sLin += STRZERO(_nSaldo,8)+";"
			_sLin += CRLF
			
			//GRAVA O REGISTRO NO ARQUIVO TEXTO
			fwrite(nHdl,sLin,Len(sLin))
		EndIf
	Next x
	
	//FECHA O ARQUIVO TEXTO
	fClose(nHdl)
EndIf

Return

//Conservadoras
Static Function expconserv(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local _aArea2    := GetArea()
Local cTmpAlias  := GetNextAlias()
Local cTmpAlias2 := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'CONS.TXT',0)

//QUANDO HOUVER INVENTARIO DE CONSERVADORAS CRIAR O ARQUIVO
//MAS NAO ENVIAR DADOS. ZERANDO AS INFORMACOES DO PALM DO VENDEDOR
If _cVendedor != NIL
	
	_sQuery := ""
	_sQuery := "SELECT ST9.T9_CLIENTE, "
	_sQuery += "       ST9.T9_FABRICA, "
	_sQuery += "       ST9.T9_CODMOD, "
	_sQuery += "       ST9.T9_STSKIBN, "
	_sQuery += "       ST9.T9_CODIMOB, "
	_sQuery += "       ST9.T9_CODBEM, "
	_sQuery += "       ST9.T9_SERIE, "
	_sQuery += "       ST7.T7_NOME, "
	_sQuery += "       ST9.T9_NOME, "
	_sQuery += "       SA1.A1_VEND, "
	_sQuery += "       ST9.T9_HASTE, "
	_sQuery += "       ST9.T9_WLOCALI "
	_sQuery += "FROM "+RetSqlName("ST7")+" ST7, "
	_sQuery += "     "+RetSqlName("ST9")+" ST9, "
	_sQuery += "     "+RetSqlName("SA1")+" SA1 "
	_sQuery += "WHERE ST7.T7_FABRICA = ST9.T9_FABRICA "
	_sQuery += "  AND ST9.T9_CLIENTE = SA1.A1_COD "
	_sQuery += "  AND ST9.T9_LOJACLI = SA1.A1_LOJA "
	//If (lCheckBx26)
	// conservadoras independentes do vendedor Sim ou Nao
	_sQuery += "  AND SA1.A1_VEND      = '"+_cVendedor+"' "
	//EndIf
	_sQuery += "  AND SA1.A1_FILIAL   = '"+xfilial("SA1")+"' "
	_sQuery += "  AND ST9.T9_FILIAL   = '"+xfilial("ST9")+"' "
	_sQuery += "  AND ST7.T7_FILIAL   = '"+xfilial("ST7")+"' "
	_sQuery += "  AND ST9.D_E_L_E_T_  = '' "
	_sQuery += "  AND ST7.D_E_L_E_T_  = '' "
	_sQuery += "  AND SA1.D_E_L_E_T_  = '' "
	_sQuery += " ORDER BY ST9.T9_CODBEM "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())
		
		incproc("Processando Conservadoras cliente ..." +(cTmpAlias)->t9_cliente )
		
		sLin := StrZero(VAL((cTmpAlias)->T9_CLIENTE),8) //Codigo do cliente
		sLin += LEFT((cTmpAlias)->T9_CODBEM,9) //,6)          //Numero do ativo fixo
		sLin += LEFT((cTmpAlias)->T9_SERIE,8)           //Numero do gabinete
		sLin += LEFT((cTmpAlias)->T9_FABRICA,6)         //Marca
		sLin += LEFT((cTmpAlias)->T9_CODMOD,6)          //Modelo
		sLin += LEFT((cTmpAlias)->T9_STSKIBN,2)         //Codigo da situacao
		sLin += LEFT((cTmpAlias)->T9_HASTE,1)           //Haste (S=Sim,N=Nao)
		sLin += LEFT((cTmpAlias)->T9_WLOCALI,3)           //LocalizaÁ„o
		sLin += CRLF                                   //Quebra de linha e retorno do carro
		
		fwrite(nHdl,sLin,Len(sLin))
		
		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)
	
	//Conservadoras assistencia tecnica
	_aArea2    := GetArea()
	cTmpAlias2 := GetNextAlias()
	_sQuery := ""
	_sQuery := "SELECT ST9.T9_CLIENTE, "
	_sQuery += "       ST9.T9_FABRICA, "
	_sQuery += "       ST9.T9_CODMOD, "
	_sQuery += "       ST9.T9_STSKIBN, "
	_sQuery += "       ST9.T9_CODIMOB, "
	_sQuery += "       ST9.T9_CODBEM, "
	_sQuery += "       ST9.T9_SERIE, "
	_sQuery += "       ST7.T7_NOME, "
	_sQuery += "       ST9.T9_NOME, "
	_sQuery += "       SA1.A1_VEND "
	_sQuery += "FROM "+RetSqlName("ST7")+" ST7, "
	_sQuery += "     "+RetSqlName("ST9")+" ST9, "
	_sQuery += "     "+RetSqlName("SA1")+" SA1 "
	_sQuery += "WHERE ST7.T7_FABRICA = ST9.T9_FABRICA "
	_sQuery += "  AND ST9.T9_CLIENTE = SA1.A1_COD "
	_sQuery += "  AND ST9.T9_LOJACLI = SA1.A1_LOJA "
	_sQuery += "  AND SA1.A1_VEND    = '101' "
	_sQuery += "  AND SA1.A1_FILIAL  = '" + xfilial("SA1") + "' "
	_sQuery += "  AND ST9.T9_FILIAL  = '" + xfilial("ST9") + "' "
	_sQuery += "  AND ST7.T7_FILIAL  = '" + xfilial("ST7") + "' "
	_sQuery += "  AND ST9.D_E_L_E_T_ = '' "
	_sQuery += "  AND ST7.D_E_L_E_T_ = '' "
	_sQuery += "  AND SA1.D_E_L_E_T_ = '' "
	_sQUery += " ORDER BY ST9.T9_CODBEM "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias2,.F.,.T.)
	Do While !(cTmpAlias2)->(EOF())
		
		incproc("Conservadoras das assitencias tecnicas..."+(cTmpAlias2)->t9_cliente)
		
		sLin := StrZero(VAL((cTmpAlias2)->T9_CLIENTE),8) //Codigo do cliente
		sLin += LEFT((cTmpAlias2)->T9_CODBEM,9) //,6) //Numero do ativo
		sLin += LEFT((cTmpAlias2)->T9_SERIE,8) //Numero do gabinete
		sLin += LEFT((cTmpAlias2)->T9_FABRICA,6) //Marca
		sLin += LEFT((cTmpAlias2)->T9_CODMOD,6) //Modelo
		sLin += LEFT((cTmpAlias2)->T9_STSKIBN,2) //Codigo da situacao  
		sLin += CRLF //Quebra de linha e retorno do carro
		
		fwrite(nHdl,sLin,Len(sLin))
		
		(cTmpAlias2)->(DbSkip())
	End Do
	(cTmpAlias2)->(DbCloseArea())
	RestArea(_aArea2)
EndIf

fclose(nHdl)

Return


//Indenizacoes pagas
Static Function expindepag(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'INDP.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZD.ZD_CLIENTE, "
_sQuery += "       SZD.ZD_LOJA, "
_sQuery += "       SZD.ZD_NUMNF, "
_sQuery += "       SZD.ZD_EMINF, "
_sQuery += "       SZD.ZD_DTPGIND, "
_sQuery += "       SA1.A1_VEND, "
_sQuery += "       SZD.ZD_CODIGO, "
_sQuery += "       SZD.ZD_VALOR AS VALOR "
_sQuery += "  FROM "+RetSqlName("SZD")+" SZD, "
_sQuery += "       "+RetSqlName("SA1")+" SA1 "
_sQuery += " WHERE SZD.ZD_CLIENTE = SA1.A1_COD "
_sQuery += "   AND SZD.ZD_LOJA    = SA1.A1_LOJA "
_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
_sQuery += "   AND SZD.ZD_FILIAL  = '"+xFilial("SZD")+"' "
_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery += "   AND SZD.D_E_L_E_T_ = '' "
_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
_sQuery += " ORDER BY SZD.ZD_CODIGO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Indenizacoes Pagas Selecionadas..."+(cTmpAlias)->zd_codigo)
	
	sLin := StrZero(Val((cTmpAlias)->ZD_CLIENTE),8) //Codigo do Cliente
	sLin += StrZero(Val((cTmpAlias)->ZD_CODIGO),6)  //Codigo de Indenizacao
	sLin += (cTmpAlias)->ZD_DTPGIND                 //Data da Indenizacao
	sLin += StrZero((cTmpAlias)->VALOR * 100,9)     //Valor da Indenizacao
	sLin += RIGHT((cTmpAlias)->ZD_NUMNF,6)          //Numero da Nota Fiscal
	sLin += (cTmpAlias)->ZD_EMINF                   //Data da nota fiscal
	sLin += CRLF 	                                 //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Indenizacoes a pagar
Static Function expinpagar(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'INDA.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZB.ZB_CLIENTE, "
_sQuery += "       SZB.ZB_LOJA, "
_sQuery += "       SZB.ZB_CODIGO, "
_sQuery += "       SZB.ZB_DATA, "
_sQuery += "       SA1.A1_VEND, "
_sQuery += "       SZB.ZB_SALDO AS SALDO "
_sQuery += "  FROM "+RetSqlName("SZB")+" SZB, "
_sQuery += "       "+RetSqlName("SA1")+" SA1 "
_sQuery += " WHERE SZB.ZB_CLIENTE = SA1.A1_COD "
_sQuery += "   AND SZB.ZB_LOJA    = SA1.A1_LOJA "
_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
_sQuery += "   AND SZB.ZB_FILIAL  = '"+xfilial("SZB")+"' "
_sQuery += "   AND SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
_sQuery += "   AND SZB.D_E_L_E_T_ = '' "
_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
_sQuery += "   AND SZB.ZB_SALDO   > 0.00 "
//_sQuery += "   AND SZB.ZB_STATUS  = '2' "
_sQuery += "   AND SZB.ZB_SITUA  IN ('6','7') "
_sQuery += "   AND SZB.ZB_TIPO    <> '003' "
_sQuery += " ORDER BY SZB.ZB_CODIGO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Indenizacoes a Pagar..." +(cTmpAlias)->zb_codigo )
	
	sLin := StrZero(Val((cTmpAlias)->ZB_CLIENTE),8) //Codigo do Cliente
	sLin += StrZero(Val((cTmpAlias)->ZB_CODIGO),6)  //Codigo de Indenizacao
	sLin += (cTmpAlias)->ZB_DATA                    //Data da Indenizacao
	sLin += StrZero((cTmpAlias)->SALDO * 100,9)     //Valor da Indenizacao
	sLin += "V"                                     //Tipo da Indenizacao (V=Valor,P=Produto)
	sLin += CRLF                                   //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Titulos financeiro
Static Function exptitulos(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'TITU.TXT',0)
Local _CliAnt    := ""
Local _NumAnt    := ""
Local _PreAnt    := ""
Local _ParAnt    := ""


_sQuery  := ""
_sQuery  := " SELECT SE1.E1_CLIENTE,"
_sQuery  += "        SE1.E1_NUM,"
_sQuery  += "        SE1.E1_TIPO,"
_sQuery  += "        SE1.E1_PREFIXO,"
_sQuery  += "	      SE1.E1_PARCELA,"
_sQuery  += " 		   SE1.E1_EMISSAO,"
_sQuery  += "	 	   SE1.E1_VENCREA,"
_sQuery  += "	  	   SE1.E1_VALOR "
_sQuery  += "   FROM "+RetSqlName("SE1")+" SE1 "
_sQuery  += " WHERE SE1.E1_SALDO   <> 0 "
_sQuery  += "   AND SE1.E1_TIPO    <> 'NCC' "
_sQuery  += "   AND SE1.E1_FILIAL  = '"+xfilial("SE1")+"' "
_sQuery  += "   AND SE1.D_E_L_E_T_ = '' "
_sQuery  += "   AND SE1.E1_VEND1  = '"+AllTrim(_cVendedor)+"' "
_sQuery  += "ORDER BY SE1.E1_CLIENTE, "
_sQuery  += "         SE1.E1_NUM, "
_sQuery  += "         SE1.E1_PREFIXO, "
_sQuery  += "         SE1.E1_PARCELA "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Duplicatas Selecionadas..."+(cTmpAlias)->e1_cliente )
	
	If _CliAnt <> (cTmpAlias)->E1_CLIENTE .Or.;
		_NumAnt <> (cTmpAlias)->E1_NUM     .Or.;
		_PreAnt <> (cTmpAlias)->E1_PREFIXO .Or.;
		_ParAnt <> (cTmpAlias)->E1_PARCELA
		
		_cValor := StrZero((cTmpAlias)->E1_VALOR,12,2)
		_cValor := Substr(_cValor,5,5)+RIGHT(_cValor,2)
		
		sLin := StrZero(Val((cTmpAlias)->E1_CLIENTE),8)                                  //CODIGO DO CLIENTE
		sLin += IIf(alltrim((cTmpAlias)->E1_TIPO)=="CH","1","2")                         //TIPO DO DOCUMENTO(1=CHEQUE,2=DUPLICATA)
		sLin += "0"+(cTmpAlias)->E1_NUM                                                  //NUMERO DO DOCUMENTO
		sLin += (cTmpAlias)->E1_EMISSAO                                                  //DATA DE EMISSAO
		sLin += (cTmpAlias)->E1_VENCREA                                                  //DATA DE VENCIMENTO
		sLin += _cValor                                                                  //VALOR DO DOCUMENTO
		sLin += CRLF                                                                    //QUEBRA DE LINHA E RETORNO DO CARRO
		
		fwrite(nHdl,sLin,Len(sLin))
		
	EndIf
	
	_CliAnt := (cTmpAlias)->E1_CLIENTE
	_NumAnt := CVALTOCHAR(VAL((cTmpAlias)->E1_NUM))
	_PreAnt := (cTmpAlias)->E1_PREFIXO
	_ParAnt := (cTmpAlias)->E1_PARCELA
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao grupos
Static Function expgrupos(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'GRUP.TXT',0)

_sQuery  := ""
_sQuery  := "SELECT SBM.BM_GRUPO, "
_sQuery  += "       SBM.BM_DESC "
_sQuery  += "  FROM "+RetSqlName("SBM")+" SBM "
_sQuery  += " WHERE SBM.BM_GRUPO  IN ('0001','0002','0003','0004','0005','0007') "
_sQuery  += "   AND SBM.BM_FILIAL  = '"+xfilial("SBM")+"' "
_sQuery  += "   AND SBM.D_E_L_E_T_ = '' "
_sQuery  += "ORDER BY SBM.BM_GRUPO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Processando grupos..." +(cTmpAlias)->bm_grupo )
	
	sLin := StrZero(Val((cTmpAlias)->BM_GRUPO),4) //Identificao do grupo de produtos
	sLin += LEFT((cTmpAlias)->BM_DESC,30)         //Descricao do grupo de produtos
	sLin += CRLF                                 //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao roteiros
Static Function exproteiro(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'ROTE.TXT',0)

_sQuery := ""
_sQuery := " SELECT DA7.DA7_PERCUR, "
_sQuery += "        DA7.DA7_ROTA, "
_sQuery += "        DA7.DA7_SEQUEN, "
_sQuery += "        DA7.DA7_CLIENT "
_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
_sQuery += "        "+RetSqlName("DA7")+" DA7 "
_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
_sQuery += "    AND DA6.DA6_ROTA BETWEEN '"+AllTrim(_cVendedor)+"0"+"' AND '"+AllTrim(_cVendedor)+"9"+"' "
_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_cVendedor)+"' "
_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_cVendedor)+"' "
_sQuery += " ORDER BY DA7_PERCUR, "
_sQuery += "          DA7_SEQUEN, "
_sQuery += "          DA7_CLIENT "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Clientes P/ Rota Selecionados... "+(cTmpAlias)->da7_client)
	
	//VERIFICA SE O CLIENTE ESTA ROTEIRO, CASO NAO ESTEJA, NAO ENTRA NA EXPORTACAO
	_Visita := substr((cTmpAlias)->DA7_PERCUR,4,1)
	
	If _Visita $ "01234"
		_Semana := "0"
	elseIf _Visita $ "56789"
		_Semana := "1"
	elseIf _Visita $ "ABCDE"
		_Semana := "2"
	elseIf _Visita $ "FGHIJ"
		_Semana := "3"
	EndIf
	
	_DiaSemana := substr((cTmpAlias)->DA7_PERCUR,4,1)
	
	do case
		case _DiaSemana $ "05AF"
			_Dia := "2"    // Seg
		case _DiaSemana $ "16BG"
			_Dia := "3"    // Ter
		case _DiaSemana $ "27CH"
			_Dia := "4"    // Qua
		case _DiaSemana $ "38DI"
			_Dia := "5"    // Qui
		case _DiaSemana $ "49EJ"
			_Dia := "6"    // Sex
	endcase
	
	sLin := StrZero(Val( _Semana ),1)               //Codigo do Roteiro
	sLin += _Dia                                    //Dia da semana(1=Segunda,2=Terca,3=Quarta,4=Quinta,5=Sexta)
	sLin += StrZero(Val((cTmpAlias)->DA7_CLIENT),8) //Codigo do cliente
	sLin += StrZero(Val((cTmpAlias)->DA7_SEQUEN),3) //Sequencia de visita no dia
	sLin += CRLF                                   //Quebra da linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao litragem
Static Function explitrage(_cVendedor, cEdit1, cEdit2)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local cArqTrb    := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'LITR.TXT',0)
Local _aArqTrb   := {}

u_ArqTrb ("Cria", cArqTrb, {{"XCLI" ,"C",006,0},;  // Codigo do cliente
{"XANO" ,"C",004,0},;  // Ano
{"XGRU" ,"C",004,0},;  // Grupo de Produto
{"XM01" ,"N",014,0},;  // Valor de Janeiro
{"XM02" ,"N",014,0},;  // Valor de Fevereiro
{"XM03" ,"N",014,0},;  // Valor de Marco
{"XM04" ,"N",014,0},;  // Valor de Abril
{"XM05" ,"N",014,0},;  // Valor de Maio
{"XM06" ,"N",014,0},;  // Valor de Junho
{"XM07" ,"N",014,0},;  // Valor de Julho
{"XM08" ,"N",014,0},;  // Valor de Agosto
{"XM09" ,"N",014,0},;  // Valor de Setembro
{"XM10" ,"N",014,0},;  // Valor de Outubro
{"XM11" ,"N",014,0},;  // Valor de Novembro
{"XM12" ,"N",014,0}},; // Valor de Dezembro
{"XCLI+XANO+XGRU"}, ;  //INDICE -> CLIENTE + ANO + GRUPO
_aArqTrb)

_sQuery := ""
_sQuery := " SELECT SZY.ZY_CLI, "
_sQuery += "        SZY.ZY_ANO, "
_sQuery += "        SZY.ZY_MES, "
_sQuery += "        SUM(SZY.ZY_LITROS) AS LITROS, "
_sQuery += "        SZY.ZY_GRUPO "
_sQuery += "   FROM "+RetSqlName("SZY")+" SZY, "
_sQuery += "        "+RetSqlName("SA1")+" SA1  "
_sQuery += "  WHERE SZY.ZY_CLI     = SA1.A1_COD "
_sQuery += "    AND SZY.ZY_LOJA    = SA1.A1_LOJA "
_sQuery += "    AND SZY.ZY_ANO BETWEEN '"+cEdit1+"' AND '"+cEdit2+"'"
_sQuery += "    AND SA1.A1_VEND    = '"+Alltrim(_cVendedor)+"' "
_sQuery += "    AND SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
_sQuery += "    AND SZY.ZY_FILIAL  = '"+xfilial("SZY")+"' "
_sQuery += "    AND SZY.D_E_L_E_T_ = '' "
_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
_sQuery += " GROUP BY SZY.ZY_CLI, "
_sQuery += "          SZY.ZY_GRUPO, "
_sQuery += "          SZY.ZY_ANO, "
_sQuery += "          SZY.ZY_MES "
_sQuery += " ORDER BY SZY.ZY_CLI,
_sQuery += "          SZY.ZY_GRUPO, "
_sQuery += "          SZY.ZY_ANO, "
_sQuery += "          SZY.ZY_MES "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Processando Litragens..." +(cTmpAlias)->zy_grupo)
	
	DbSelectArea(cArqTrb)
	If !dbseek((cTmpAlias)->ZY_CLI+(cTmpAlias)->ZY_ANO+(cTmpAlias)->ZY_GRUPO)
		RecLock(cArqTrb,.T.)
		Replace XCLI WITH (cTmpAlias)->ZY_CLI
		Replace XANO WITH (cTmpAlias)->ZY_ANO
		Replace XGRU WITH (cTmpAlias)->ZY_GRUPO
		Replace XM01 WITH IIF((cTmpAlias)->ZY_MES =="01", (cTmpAlias)->LITROS,0)
		Replace XM02 WITH IIF((cTmpAlias)->ZY_MES =="02", (cTmpAlias)->LITROS,0)
		Replace XM03 WITH IIF((cTmpAlias)->ZY_MES =="03", (cTmpAlias)->LITROS,0)
		Replace XM04 WITH IIF((cTmpAlias)->ZY_MES =="04", (cTmpAlias)->LITROS,0)
		Replace XM05 WITH IIF((cTmpAlias)->ZY_MES =="05", (cTmpAlias)->LITROS,0)
		Replace XM06 WITH IIF((cTmpAlias)->ZY_MES =="06", (cTmpAlias)->LITROS,0)
		Replace XM07 WITH IIF((cTmpAlias)->ZY_MES =="07", (cTmpAlias)->LITROS,0)
		Replace XM08 WITH IIF((cTmpAlias)->ZY_MES =="08", (cTmpAlias)->LITROS,0)
		Replace XM09 WITH IIF((cTmpAlias)->ZY_MES =="09", (cTmpAlias)->LITROS,0)
		Replace XM10 WITH IIF((cTmpAlias)->ZY_MES =="10", (cTmpAlias)->LITROS,0)
		Replace XM11 WITH IIF((cTmpAlias)->ZY_MES =="11", (cTmpAlias)->LITROS,0)
		Replace XM12 WITH IIF((cTmpAlias)->ZY_MES =="12", (cTmpAlias)->LITROS,0)
	Else
		RecLock(cArqTrb,.F.)
		Replace XM01 WITH XM01 + IIF((cTmpAlias)->ZY_MES =="01", (cTmpAlias)->LITROS,0)
		Replace XM02 WITH XM02 + IIF((cTmpAlias)->ZY_MES =="02", (cTmpAlias)->LITROS,0)
		Replace XM03 WITH XM03 + IIF((cTmpAlias)->ZY_MES =="03", (cTmpAlias)->LITROS,0)
		Replace XM04 WITH XM04 + IIF((cTmpAlias)->ZY_MES =="04", (cTmpAlias)->LITROS,0)
		Replace XM05 WITH XM05 + IIF((cTmpAlias)->ZY_MES =="05", (cTmpAlias)->LITROS,0)
		Replace XM06 WITH XM06 + IIF((cTmpAlias)->ZY_MES =="06", (cTmpAlias)->LITROS,0)
		Replace XM07 WITH XM07 + IIF((cTmpAlias)->ZY_MES =="07", (cTmpAlias)->LITROS,0)
		Replace XM08 WITH XM08 + IIF((cTmpAlias)->ZY_MES =="08", (cTmpAlias)->LITROS,0)
		Replace XM09 WITH XM09 + IIF((cTmpAlias)->ZY_MES =="09", (cTmpAlias)->LITROS,0)
		Replace XM10 WITH XM10 + IIF((cTmpAlias)->ZY_MES =="10", (cTmpAlias)->LITROS,0)
		Replace XM11 WITH XM11 + IIF((cTmpAlias)->ZY_MES =="11", (cTmpAlias)->LITROS,0)
		Replace XM12 WITH XM12 + IIF((cTmpAlias)->ZY_MES =="12", (cTmpAlias)->LITROS,0)
	EndIf
	Msunlock(cArqTrb)
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

DbSelectArea(cArqTrb)
DbGoTop()
Do While !EOF()
	
	incproc("Salvando Litragens..." +(cArqTrb)->xcli)
	
	sLin := StrZero(Val((cArqTrb)->XCLI),8)                                        //Codigo do Cliente
	sLin += (cArqTrb)->XANO                                                        //Ano
	sLin += StrZero(Val((cArqTrb)->XGRU),4)                                        //Codigo do Grupo
	sLin += StrZero(IIf((cArqTrb)->XM01 > 999999,999999,(cArqTrb)->XM01 * 100),14) //Litragem de Janeiro
	sLin += StrZero(IIf((cArqTrb)->XM02 > 999999,999999,(cArqTrb)->XM02 * 100),14) //Litragem de Fevereiro
	sLin += StrZero(IIf((cArqTrb)->XM03 > 999999,999999,(cArqTrb)->XM03 * 100),14) //Litragem de Marco
	sLin += StrZero(IIf((cArqTrb)->XM04 > 999999,999999,(cArqTrb)->XM04 * 100),14) //Litragem de Abril
	sLin += StrZero(IIf((cArqTrb)->XM05 > 999999,999999,(cArqTrb)->XM05 * 100),14) //Litragem de Maio
	sLin += StrZero(IIf((cArqTrb)->XM06 > 999999,999999,(cArqTrb)->XM06 * 100),14) //Litragem de Junho
	sLin += StrZero(IIf((cArqTrb)->XM07 > 999999,999999,(cArqTrb)->XM07 * 100),14) //Litragem de Julho
	sLin += StrZero(IIf((cArqTrb)->XM08 > 999999,999999,(cArqTrb)->XM08 * 100),14) //Litragem de Agosto
	sLin += StrZero(IIf((cArqTrb)->XM09 > 999999,999999,(cArqTrb)->XM09 * 100),14) //Litragem de Setembro
	sLin += StrZero(IIf((cArqTrb)->XM10 > 999999,999999,(cArqTrb)->XM10 * 100),14) //Litragem de Outubro
	sLin += StrZero(IIf((cArqTrb)->XM11 > 999999,999999,(cArqTrb)->XM11 * 100),14) //Litragem de Novembro
	sLin += StrZero(IIf((cArqTrb)->XM12 > 999999,999999,(cArqTrb)->XM12 * 100),14) //Litragem de Dezembro
	sLin += CRLF                                                                  //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	DbSelectArea(cArqTrb)
	(cArqTrb)->(DbSkip())
	
End Do

fclose(nHdl)

u_ArqTrb ("Fecha",cArqTrb,,,_aArqTrb)

Return

//Exportacao condicao de pagamento
Static Function expcondpag(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'PRAZ.TXT',0)

_sQuery := ""
_sQuery := " SELECT SE4.E4_CODIGO, "
_sQuery += "        SE4.E4_DESCRI, "
_sQuery += "        SE4.E4_COND, "
_sQuery += "        SE4.E4_ACRSFIN "
_sQuery += "   FROM "+RetSqlName("SE4")+" SE4 "
_sQuery += "  WHERE SE4.E4_FILIAL  = '"+xfilial("SE4")+"' "
_sQuery += "    AND SE4.D_E_L_E_T_ = '' "
_sQuery += " ORDER BY SE4.E4_CODIGO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Condicoes de Pagamento..." +(cTmpAlias)->e4_codigo )
	
	sLin := StrZero(Val((cTmpAlias)->E4_CODIGO),3)    //Codigo da condicao
	sLin += LEFT((cTmpAlias)->E4_DESCRI+SPACE(30),30) //Descricao da condicao de pagamento
	sLin += StrZero(Val((cTmpAlias)->E4_COND),3)      //Quantidade de dias
	sLin += StrZero((cTmpAlias)->E4_ACRSFIN * 100,4)  //%Acrescimo financeiro
	sLin += "B"                                       //Identificador da forma de pagamento (B=Banco,C=Cheque,D=Dinheiro)
	sLin += CRLF                                     //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao contatos
Static Function expcontato(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'CONT.TXT',0)

_sQuery := ""
_sQuery := " SELECT SZQ.ZQ_COD, "
_sQuery += "        SZQ.ZQ_NOME "
_sQuery += "   FROM "+RetSqlName("SZQ")+" SZQ "
_sQuery += " WHERE SZQ.ZQ_FILIAL  = '"+xfilial("SZQ")+"' "
_sQuery += "   AND SZQ.D_E_L_E_T_ = '' "
_sQuery += " ORDER BY SZQ.ZQ_COD "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Remetentes e destinatarios..." +(cTmpAlias)->zq_cod )
	
	sLin := StrZero(Val((cTmpAlias)->ZQ_COD),3)     //Codigo do contato
	sLin += LEFT((cTmpAlias)->ZQ_NOME+SPACE(20),20) //Descricao do contato
	sLin += CRLF                                   //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao mensagens
Static Function expmensage(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'MENS.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZ0.Z0_CODIGO, "
_sQuery += "       SZ0.Z0_DATA, "
_sQuery += "       SZ0.Z0_HORA, "
_sQuery += "       SZ0.Z0_MENS "
_sQuery += " FROM "+RetSqlName("SZ0")+" SZ0 "
_sQuery += "WHERE SZ0.Z0_FILIAL  = '"+xfilial("SZ0")+"' "
_sQuery += "  AND SZ0.D_E_L_E_T_ = '' "
_sQuery += "  AND SZ0.Z0_VEND    = '"+_cVendedor+"' "
_sQuery += "  AND SZ0.Z0_DATA    >= '"+Dtos(dDataBase-7)+"' "
_sQuery += "ORDER BY SZ0.Z0_VEND, "
_sQuery += "         SZ0.Z0_DATA, "
_sQuery += "         SZ0.Z0_HORA "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
TCSetField(cTmpAlias,"Z0_DATA","D")
Do While !(cTmpAlias)->(EOF())
	
	incproc("Mensagens... " +(cTmpAlias)->z0_codigo)
	
	sLin := StrZero(Val((cTmpAlias)->Z0_CODIGO),3)    //Codigo do Remetente
	sLin += DTOS((cTmpAlias)->Z0_DATA)                //Data
	sLin += LEFT((cTmpAlias)->Z0_HORA,2)              //Hora
	sLin += Substr((cTmpAlias)->Z0_HORA,4,2)          //Minutos
	sLin += LEFT((cTmpAlias)->Z0_MENS+Space(120),120) //Descricao
	sLin += CRLF                                     //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao motivo de nao atendimento
Static Function expmotnao(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'MOTI.TXT',0)

_sQuery := ""
_sQuery := "SELECT SX5.X5_CHAVE, "
_sQuery += "       SX5.X5_DESCRI "
_sQuery += " FROM "+RetSqlName("SX5")+" SX5 "
_sQuery += "WHERE SX5.X5_FILIAL = '"+xfilial("SX5")+"' "
_sQuery += "  AND SX5.D_E_L_E_T_ = '' "
_sQuery += "  AND SX5.X5_TABELA  = 'A5' "
_sQuery += "ORDER BY SX5.X5_CHAVE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Motivos de nao Atendimento..." +(cTmpAlias)->x5_chave )
	
	sLin := StrZero(Val((cTmpAlias)->X5_CHAVE),2)                    //Codigo do motivo
	sLin += LEFT((cTmpAlias)->X5_DESCRI,40)                          //Descricao do motivo
	sLin += IIf(strzero(val((cTmpAlias)->x5_chave),2)=="01","N","S") //Obriga inventario (S=Sim,N=Nao)
	sLin += CRLF                                                    //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao descricao da lista de preco
Static Function expdescric(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'LPRE.TXT',0)

_sQuery := ""
_sQuery := "SELECT DA0.DA0_CODTAB, "
_sQuery += "       DA0.DA0_DESCRI "
_sQuery += "  FROM "+RetSqlName("DA0")+" DA0 "
_sQuery += " WHERE DA0.DA0_FILIAL = '"+xfilial("DA0")+"' "
_sQuery += "   AND DA0.DA0_ATIVO  = '1' "
_sQuery += "   AND DA0.D_E_L_E_T_ = '' "
_sQuery += "ORDER BY DA0.DA0_CODTAB "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Descricao das listas de preco... "+(cTmpAlias)->da0_codtab)
	
	sLin := LEFT((cTmpAlias)->DA0_CODTAB,3)            //codigo da lista de preco
	sLin += LEFT((cTmpAlias)->DA0_DESCRI+Space(30),30) //Descricao da lista de preco
	sLin += CRLF                                      //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao lista de precos
Static Function explista(_cVendedor, lCheckBx21)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'PREC.TXT',0)

_sQuery := ""
_sQuery := "SELECT DA1.DA1_CODTAB,
_sQuery += "       DA1.DA1_CODPRO,
_sQuery += "       DA1.DA1_PRCVEN,
_sQuery += "       SB1.B1_DESC,
_sQuery += "       SB1.B1_UM,
_sQuery += "       SB1.B1_ATIVO, "
_sQuery += "       SB1.B1_GRUPO,
_sQuery += "       SB1.B1_QE "
_sQuery += "  FROM "+RetSqlName("DA1")+" DA1,"
_sQuery += "       "+RetSqlName("DA0")+" DA0,"
_sQuery += "       "+RetSqlName("SB1")+" SB1 "
_sQuery += " WHERE DA1.DA1_FILIAL = '"+xfilial("DA1")+"' "
_sQuery += "   AND DA0.DA0_FILIAL = '"+xfilial("DA0")+"' "
_sQuery += "   AND SB1.B1_FILIAL  = '"+xfilial("SB1")+"' "
_sQuery += "   AND DA1.D_E_L_E_T_ = '' "
_sQuery += "   AND DA0.D_E_L_E_T_ = '' "
_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
_sQuery += "   AND DA1.DA1_CODPRO = SB1.B1_COD "
_sQuery += "   AND DA0.DA0_CODTAB = DA1.DA1_CODTAB "
_sQuery += "   AND DA0.DA0_ATIVO  = '1' "
//If !(lCheckBx21)
// produtos inativos = Nao (Envia somente ativos)
//_sQuery += "   AND B1.B1_ATIVO    <> 'N' "
//EndIf
_sQuery += "   AND SB1.B1_GRUPO    < 10 "
_sQuery += "ORDER BY DA1.DA1_CODTAB, "
_sQuery += "         DA1.DA1_CODPRO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Listas de preco... "+(cTmpAlias)->da1_codtab)
	
	sLin := LEFT((cTmpAlias)->DA1_CODTAB,3)          //Codigo da Lista de Preco
	sLin += LEFT((cTmpAlias)->DA1_CODPRO,6)          //Codigo do Produto
	sLin += STRZERO((cTmpAlias)->DA1_PRCVEN*100 , 7) //Preco de Venda
	sLin += "0000000"                                //Valor da Subs. Tributaria ou Valor da Base
	sLin += CRLF                                    //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao descontos por cliente e grupo de produtos
Static Function expdescgru(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'DESCG.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZ3.Z3_CLIENTE,
_sQuery += "       SZ3.Z3_GRUPO, "
_sQuery += "       SZ3.Z3_PARTDT, "
_sQuery += "       SZ3.Z3_INICIO, "
_sQuery += "       SZ3.Z3_FIM "
_sQuery += "  FROM "+RetSqlName("SZ3")+" SZ3 "
_sQuery += " WHERE SZ3.Z3_FILIAL  = '"+xfilial("SZ3")+"' "
_sQuery += "   AND SZ3.D_E_L_E_T_ = '' "
_sQuery += "   AND SZ3.Z3_GRUPO   <> '' "
_sQuery += "   AND SZ3.Z3_SUBGPO  = '' "
_sQuery += "   AND SZ3.Z3_GRPCLI  = '' "
_sQuery += "   AND SZ3.Z3_CLIENTE <> '' "
_sQuery += "   AND SZ3.Z3_PRODUTO = '' "
_sQuery += "   AND SZ3.Z3_FIM     >= '"+DTOS(dDataBase)+"'"
_sQuery += "ORDER BY SZ3.Z3_CLIENTE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Descontos cliente e grupo de produtos... "+(cTmpAlias)->z3_cliente)
	
	sLin := STRZERO(VAL((cTmpAlias)->Z3_CLIENTE),8) //Codigo do Cliente
	sLin += STRZERO(VAL((cTmpAlias)->Z3_GRUPO),4)   //Codigo do Grupo
	sLin += STRZERO((cTmpAlias)->Z3_PARTDT,4)       //Percentual de Descontos
	sLin += (cTmpAlias)->Z3_INICIO                  //Data de Validade Inicial
	sLin += (cTmpAlias)->Z3_FIM                     //Data de Validade Final
	sLin += CRLF                                   //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao descontos por cliente e sub-grupo
Static Function expdescsub(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'DESCSG.TXT',0)

_sQuery := "SELECT SZ3.Z3_CLIENTE, "
_sQuery += "		 SZ3.Z3_GRUPO, "
_sQuery += "		 SZ3.Z3_PARTDT, "
_sQuery += "		 SZ3.Z3_INICIO, "
_sQuery += "		 SZ3.Z3_FIM, "
_sQuery += "		 SZ3.Z3_SUBGPO "
_sQuery += "  FROM " + RetSqlName("SZ3")+" SZ3 "
_sQuery += " WHERE SZ3.Z3_FILIAL  = '"+xfilial("SZ3")+"' "
_sQuery += "   AND SZ3.D_E_L_E_T_ = '' "
_sQuery += "   AND SZ3.Z3_GRUPO   <> '' "
_sQuery += "   AND SZ3.Z3_SUBGPO  <> '' "
_sQuery += "   AND SZ3.Z3_GRPCLI  = '' "
_sQuery += "   AND SZ3.Z3_CLIENTE <> '' "
_sQuery += "   AND SZ3.Z3_PRODUTO = '' "
_sQuery += "   AND SZ3.Z3_FIM     >= '"+DTOS(dDataBase)+"' "
_sQuery += "ORDER BY SZ3.Z3_CLIENTE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Desc p/cliente X sub-grupo... " +(cTmpAlias)->z3_cliente )
	
	sLin := STRZERO(VAL((cTmpAlias)->Z3_CLIENTE),8) //Codigo do Cliente
	sLin += STRZERO(VAL((cTmpAlias)->Z3_GRUPO),4)   //Codigo do Grupo
	sLin += STRZERO(VAL((cTmpAlias)->Z3_SUBGPO),2)  //Codigo do Subgrupo
	sLin += STRZERO((cTmpAlias)->Z3_PARTDT,4)       //Percentual de Descontos
	sLin += (cTmpAlias)->Z3_INICIO                  //Data de Validade Inicial
	sLin += (cTmpAlias)->Z3_FIM                     //Data de Validade Final
	sLin += CRLF                                   //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao descontos por cliente e produto
Static Function expdescpro(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'DESCP.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZ3.Z3_CLIENTE,
_sQuery += "		 SZ3.Z3_GRUPO, "
_sQuery += "		 SZ3.Z3_PARTDT, "
_sQuery += "		 SZ3.Z3_INICIO, "
_sQuery += "       SZ3.Z3_FIM, "
_sQuery += "		 SZ3.Z3_SUBGPO, "
_sQuery += "		 SZ3.Z3_PRODUTO "
_sQuery += "  FROM " + RetSqlName("SZ3")+" SZ3 "
_sQuery += " WHERE SZ3.Z3_FILIAL  = '" + xfilial("SZ3") + "' "
_sQuery += "   AND SZ3.D_E_L_E_T_ = '' "
_sQuery += "   AND SZ3.Z3_GRUPO   = '' "
_sQuery += "   AND SZ3.Z3_SUBGPO  = '' "
_sQuery += "   AND SZ3.Z3_GRPCLI  = ''  "
_sQuery += "   AND SZ3.Z3_CLIENTE <> '' "
_sQuery += "   AND SZ3.Z3_PRODUTO <> '' "
_sQuery += "   AND SZ3.Z3_FIM     >= '"+DTOS(dDataBase)+"' "
_sQuery += "ORDER BY SZ3.Z3_CLIENTE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Desconto cliente X produto... " +(cTmpAlias)->z3_cliente )
	
	sLin := STRZERO(VAL((cTmpAlias)->Z3_CLIENTE),8)  //Codigo do cliente
	sLin += STRZERO(VAL((cTmpAlias)->Z3_PRODUTO), 6) //Codigo do produto
	sLin += STRZERO((cTmpAlias)->Z3_PARTDT, 4)       //Percentual de descontos
	sLin += (cTmpAlias)->Z3_INICIO                   //Data de Validade Inicial
	sLin += (cTmpAlias)->Z3_FIM                      //Data de Validade Final
	sLin += CRLF                                    //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Desconto por grupo de clientes
Static Function expdescgrp(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'DESCC.TXT',0)

_sQuery := ""
_sQuery := " SELECT SZ3.Z3_CLIENTE, "
_sQuery += " 	     SZ3.Z3_GRPCLI, "
_sQuery += "  	     SZ3.Z3_PARTDT, "
_sQuery += "   	  SZ3.Z3_INICIO, "
_sQuery += "        SZ3.Z3_FIM, "
_sQuery += "		  SZ3.Z3_SUBGPO, "
_sQuery += "		  SZ3.Z3_PRODUTO "
_sQuery += "   FROM " + RetSqlName("SZ3")+" SZ3 "
_sQuery += "  WHERE SZ3.Z3_FILIAL  = '"+xfilial("SZ3")+"' "
_sQuery += "    AND SZ3.D_E_L_E_T_ = '' "
_sQuery += "    AND SZ3.Z3_GRUPO   = '' "
_sQuery += "    AND SZ3.Z3_SUBGPO  = '' "
_sQuery += "    AND SZ3.Z3_GRPCLI  <> '' "
_sQuery += "    AND SZ3.Z3_CLIENTE = '' "
_sQuery += "    AND SZ3.Z3_PRODUTO = '' "
_sQuery += "    AND SZ3.Z3_FIM     >= '"+DTOS(dDataBase)+"' "
_sQuery += "ORDER BY SZ3.Z3_CLIENTE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Desconto Cliente X produto... " +(cTmpAlias)->z3_cliente)
	
	sLin := STRZERO(VAL((cTmpAlias)->Z3_CLIENTE),8)  //Codigo do Cliente
	sLin += STRZERO(VAL((cTmpAlias)->Z3_GRPCLI),6)   //Codigo do Grupo do Cliente
	sLin += IIF((cTmpAlias)->Z3_PARTDT>999, STRZERO(((cTmpAlias)->Z3_PARTDTd),4),STRZERO(((cTmpAlias)->Z3_PARTDT*100),4)) //Percentual de descontos
	sLin += (cTmpAlias)->Z3_INICIO                   //Data de Validade Inicial
	sLin += (cTmpAlias)->Z3_FIM                      //Data de Validade Final
	sLin += CRLF                                    //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao contratos de clientes
Static Function expcontrat(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local _aArea2    := GetArea()
Local _aArea3    := GetArea()
Local cTmpAlias  := GetNextAlias()
Local cTmpAlias2 := GetNextAlias()
Local cTmpAlias3 := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'CONTC.TXT',0)
Local nHdl2      := fCreate(_sLocDef+'BOCON.TXT',0)
Local nHdl3      := fCreate(_sLocDef+'CONTE.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZR.ZR_CLIENTE, "
_sQuery += "       SZR.ZR_CODIGO, "
_sQuery += "       SZR.ZR_DTINI, "
_sQuery += "       SZR.ZR_DTFIN, "
_sQuery += "       SZR.ZR_TOTAL, "
_sQuery += "       SZR.ZR_SALDO, "
_sQuery += "       SZR.ZR_META, "
_sQuery += "       SZR.ZR_EXCLUS, "
_sQuery += "       SZR.ZR_COMPR, "
_sQuery += "       SZR.ZR_ADESAO, "
_sQuery += "       SZR.ZR_OUTROS "
_sQuery += "  FROM "+RetSqlName("SZR")+" SZR ,"
_sQuery += "       "+RetSqlName("SA1")+" SA1 "
_sQuery += " WHERE SZR.ZR_FILIAL  = '"+xFilial("SZR")+"' "
_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery += "   AND SZR.D_E_L_E_T_ = '' "
_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
_sQuery += "   AND SA1.A1_COD     = SZR.ZR_CLIENTE "
_sQuery += "   AND SZR.ZR_SALDO   > 0 "
_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
_sQuery += " ORDER BY SZR.ZR_CLIENTE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	INCPROC("Contratos por cliente..." +(cTmpAlias)->zr_cliente)
	
	sLin := StrZero(VAL((cTmpAlias)->ZR_CLIENTE),8)  //CODIGO DO CLIENTE
	sLin += (cTmpAlias)->ZR_CODIGO                   //CODIGO DO CONTRATO
	sLin += (cTmpAlias)->ZR_DTINI                    //DATA INICIAL DO CONTRATO
	sLin += (cTmpAlias)->ZR_DTFIN                    //DATA FINAL DO CONTRATO
	sLin += STRZERO((cTmpAlias)->ZR_TOTAL*100,09)    //VALOR DA BONIFICACAO
	sLin += STRZERO((cTmpAlias)->ZR_SALDO*100,09)    //SALDO DE BONIFICACAO
	sLin += STRZERO((cTmpAlias)->ZR_META*100,14)     //METAS DE LITROS DO CONTRATO
	sLin += (cTmpAlias)->ZR_EXCLUS                   //CONTRATO EXCLUSIVO (S=SIM/N=NAO)
	sLin += (cTmpAlias)->ZR_COMPR                    //TERMO DE COMPROMISSO (S=SIM,N=NAO)
	sLin += (cTmpAlias)->ZR_ADESAO                   //TERMO DE ADESAO (S=SIM, N=NAO)
	sLin += CRLF                                    //QUEBRA DE LINHA E RETORNO DO CARRO
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

// Bonificacoes pagas por contratos com cliente
_aArea2    := GetArea()
cTmpAlias2 := GetNextAlias()
_sQuery := ""
_sQuery := "SELECT SZS.ZS_CLIENTE, "
_sQuery += "       SZS.ZS_CODIGO, "
_sQuery += "       SZS.ZS_VALOR, "
_sQuery += "       SZS.ZS_NUMNF, "
_sQuery += "       SZS.ZS_LITROS, "
_sQuery += "       SZS.ZS_DTPGTO "
_sQuery += "  FROM "+RetSqlName("SZS")+" SZS ,"
_sQuery += "       "+RetSqlName("SA1")+" SA1 "
_sQuery += " WHERE SZS.ZS_FILIAL  = '"+xFilial("SZS")+"' "
_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery += "   AND SZS.D_E_L_E_T_ = '' "
_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
_sQuery += "   AND SA1.A1_COD     = SZS.ZS_CLIENTE "
_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
_sQuery += " ORDER BY SZS.ZS_CLIENTE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias2,.F.,.T.)
Do While !(cTmpAlias2)->(EOF())
	
	incproc("Contratos pagos por cliente..." +(cTmpAlias2)->zs_cliente )
	
	sLin := StrZero(VAL((cTmpAlias2)->ZS_CLIENTE),8) //CODIGO DO CLIENTE
	sLin += (cTmpAlias2)->ZS_CODIGO                  //CODIGO DO CONTRATO
	sLin += STRZERO((cTmpAlias2)->ZS_VALOR*100, 9)   //VALOR BONIFICADO
	sLin += STRZERO((cTmpAlias2)->ZS_LITROS*100, 14) //LITROS BONIFICADOS
	sLin += (cTmpAlias2)->ZS_DTPGTO                  //DATA DO PAGAMENTO
	sLin += RIGHT(ALLTRIM((cTmpAlias2)->ZS_NUMNF),6) //NUMERO DA NOTA FISCAL
	sLin += CRLF                                    //QUEBRA DE LINHA E RETORNO DO CARRO
	
	fwrite(nHdl2,sLin,Len(sLin))
	
	(cTmpAlias2)->(DbSkip())
End Do
(cTmpAlias2)->(DbCloseArea())
RestArea(_aArea2)

fclose(nHdl2)

//Exportacao dos contratos de clientes exclusivos da concorrencia
_aArea3    := GetArea()
cTmpAlias3 := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT ZZ3.ZZ3_CODCLI, "
_sQuery += "        ZZ3.ZZ3_TPCONT, "
_sQuery += "        ZZ3.ZZ3_TMPCON, "
_sQuery += "        ZZ3.ZZ3_DTINIC, "
_sQuery += "        ZZ3.ZZ3_DATFIM, "
_sQuery += "        ZZ3.ZZ3_VLRBON, "
_sQuery += "        ZZ3.ZZ3_METALT, "
_sQuery += "        ZZ3.ZZ3_CODCON "
_sQuery += "   FROM "+RETSQLNAME("ZZ3")+" ZZ3 "
_sQuery += "  WHERE ZZ3.D_E_L_E_T_ = '' "
_sQuery += "    AND ZZ3.ZZ3_FILIAL = '"+xFilial("ZZ3")+"'"
_sQuery += "    AND ZZ3.ZZ3_CODVEN = '"+_cVendedor+"'"
_sQuery += " ORDER BY ZZ3.ZZ3_CODCLI "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias3,.F.,.T.)
Do While !(cTmpAlias3)->(EOF())
	
	incproc("Contratos exclusivos da concorrencia..." +(cTmpAlias3)->ZZ3_CODCLI )
	
	sLin := STRZERO(VAL((cTmpAlias3)->ZZ3_CODCLI),8)   //CODIGO DO CLIENTE
	sLin += LEFT(ALLTRIM((cTmpAlias3)->ZZ3_TPCONT),30) //DESCRICAO DO TIPO DE CONTRATO
	sLin += LEFT((cTmpAlias3)->ZZ3_TMPCON,10)          //TEMPO DE CONTRATO
	sLin += (cTmpAlias3)->ZZ3_DTINIC                   //DATA INICIAL DO CONTRATO
	sLin += (cTmpAlias3)->ZZ3_DATFIM                   //DATA FINAL DO CONTRATO
	sLin += STRZERO((cTmpAlias3)->ZZ3_VLRBON*100,9)    //VALOR BONIFICADO
	sLin += STRZERO((cTmpAlias3)->ZZ3_METALT*100,14)   //META EM LITROS/CONTRATO
	sLin += STRZERO(VAL((cTmpAlias3)->ZZ3_CODCON),8)   //CODIGO DO CONCORRENTE
	sLin += CRLF                                      //QUEBRA DE LINHA E RETORNO DO CARRO
	
	fwrite(nHdl3,sLin,Len(sLin))
	
	(cTmpAlias3)->(DbSkip())
End Do
(cTmpAlias3)->(DbCloseArea())
RestArea(_aArea3)

fclose(nHdl3)

Return

//Exportacao metas do vendedor
Static Function expmetasv(_cVendedor, cEdit4, cEdit5)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'META.TXT',0)

MsgRun("Aguarde... Ajustando Metas",,{||aju_meta(_cVendedor, cEdit4, cEdit5)})

_sQuery := ""
_sQuery := " SELECT SZN.ZN_MESANO, "
_sQuery += "        SZN.ZN_VENDE, "
_sQuery += "        SZN.ZN_GRUPO, "
_sQuery += "        SZN.ZN_TOTAL, "
_sQuery += "        SZN.ZN_ATING "
_sQuery += "   FROM "+RetSqlName("SZN")+" SZN "
_sQuery += "  WHERE SZN.D_E_L_E_T_ = '' "
_sQuery += "    AND SZN.ZN_VENDE = '" + _cVendedor + "' "
_sQuery += "    AND RIGHT(SZN.ZN_MESANO,4) + LEFT(SZN.ZN_MESANO,2) BETWEEN '"+STRTRAN(cEdit4,"/","")+"' AND '"+STRTRAN(cEdit5,"/","")+"' "
_sQuery += " ORDER BY SZN.ZN_MESANO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Metas atingidas... " +(cTmpAlias)->zn_grupo )
	
	sLin := RIGHT((cTmpAlias)->ZN_MESANO,4) + LEFT((cTmpAlias)->ZN_MESANO,2) //Ano e Mes
	sLin += (cTmpAlias)->ZN_GRUPO                                            //Codigo do Grupo
	sLin += STRZERO((cTmpAlias)->ZN_TOTAL * 1000, 13)                        //Meta Litragem
	sLin += STRZERO((cTmpAlias)->ZN_ATING * 1000, 13)                        //Meta Atingida
	sLin += CRLF                                                            //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao concorrentes
Static Function expconcor(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'CONCO.TXT',0)

_sQuery := ""
_sQuery := "SELECT AC3.AC3_CODCON, "
_sQuery += "       AC3.AC3_NOME "
_sQuery += "  FROM "+RetSqlName("AC3")+" AC3 "
_sQuery += " WHERE AC3.AC3_FILIAL = '" + xfilial("AC3") + "' "
_sQuery += "   AND AC3.D_E_L_E_T_ = '' "
_sQuery += " ORDER BY AC3.AC3_CODCON "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Concorrentes..." +(cTmpAlias)->ac3_codcon )
	
	sLin := StrZero(Val((cTmpAlias)->AC3_CODCON),8)  //Codigo do concorrente
	sLin += LEFT((cTmpAlias)->AC3_NOME+SPACE(20),20) //Descricao do concorrente
	sLin += CRLF                                    //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao Dias nao uteis
Static Function expdias(_cVendedor, cEdit3)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'DIAN.TXT',0)

_sQuery := ""
_sQuery := " SELECT SZG.ZG_DATA "
_sQuery += "   FROM "+RetSqlName("SZG")+" SZG "
_sQuery += "  WHERE SZG.ZG_FILIAL  = '"+xFilial("SZG")+"' "
_sQuery += "    AND SZG.D_E_L_E_T_ = '' "
_sQuery += "    AND LEFT(SZG.ZG_DATA, "+str(len(alltrim(STRTRAN(cEdit3,"/",""))),1)+") = '"+ALLTRIM(STRTRAN(cEdit3,"/",""))+"' "
_sQuery += " ORDER BY SZG.ZG_DATA "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Salvando dias uteis... " +(cTmpAlias)->zg_data )
	
	sLin := (cTmpAlias)->ZG_DATA //Dia util
	sLin += CRLF                //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao clientes exclusivos da concorrencia
Static Function expcliex(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'CLCON.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZH.ZH_CODIGO, "
_sQuery += "       SZH.ZH_NOME, "
_sQuery += "       SZH.ZH_NREDUZ, "
_sQuery += "       SZH.ZH_END, "
_sQuery += "       SZH.ZH_CONTATO, "
_sQuery += "       SZH.ZH_BAIRRO, "
_sQuery += "       SZH.ZH_MUN, "
_sQuery += "       SZH.ZH_VEND, "
_sQuery += "       SZH.ZH_UF, "
_sQuery += "       SZH.ZH_TEL, "
_sQuery += "       SZH.ZH_TEL1, "
_sQuery += "       SZH.ZH_TEL2, "
_sQuery += "       SZH.ZH_CGC, "
_sQuery += "       SZH.ZH_COND, "
_sQuery += "       SZH.ZH_LC, "
_sQuery += "       SZH.ZH_TABELA, "
_sQuery += "       SZH.ZH_EMAIL, "
_sQuery += "       SZH.ZH_DTCAD, "
_sQuery += "       SZH.ZH_CEP, "
_sQuery += "       SZH.ZH_POTENCI, "
_sQuery += "       SZH.ZH_CANAL, "
_sQuery += "       SZH.ZH_ANIVER, "
_sQuery += "       SZH.ZH_INSCR, "
_sQuery += "       SZH.ZH_INSCRM, "
_sQuery += "       SZH.ZH_SOCIO1, "
_sQuery += "       SZH.ZH_CPFSOC1, "
_sQuery += "       SZH.ZH_SOCIO2, "
_sQuery += "       SZH.ZH_CPFSOC2, "
_sQuery += "       SZH.ZH_NOMBCO, "
_sQuery += "       SZH.ZH_NUMAGE, "
_sQuery += "       SZH.ZH_NUMCTA, "
_sQuery += "       SZH.ZH_FREQUEN, "
_sQuery += "       SZH.ZH_PRAZO, "
_sQuery += "       SZH.ZH_ACTVEND,"
_sQuery += "       SZH.ZH_VLCTRCQ,"
_sQuery += "       SZH.ZH_FAIXAVL,"
_sQuery += "       SZH.ZH_POSSCNQ"
_sQuery += "  FROM "+RetSqlName("SZH")+" SZH "
_sQuery += " WHERE SZH.ZH_FILIAL  = '"+xFilial("SZH")+"' "
_sQuery += "   AND SZH.D_E_L_E_T_ = '' "
_sQuery += "   AND SZH.ZH_VEND    = '"+_cVendedor+"' "
_sQuery += "   AND SZH.ZH_CODIGO  > '000999' "
_sQuery += " ORDER BY SZH.ZH_CODIGO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Clientes exclusivos da concorrencia... "+(cTmpAlias)->zh_codigo)
	
	sLin := StrZero(VAL((cTmpAlias)->ZH_CODIGO),8)                                          //Codigo do cliente
	sLin += LEFT((cTmpAlias)->ZH_NOME,40)                                                   //Nome do cliente
	sLin += LEFT((cTmpAlias)->ZH_NREDUZ,40)                                                 //Nome fantasia
	sLin += LEFT((cTmpAlias)->ZH_END,40)                                                    //Endereco
	sLin += LEFT((cTmpAlias)->ZH_CONTATO,15)                                                //Nome do contato
	sLin += LEFT((cTmpAlias)->ZH_BAIRRO,20)                                                 //Bairro
	sLin += LEFT((cTmpAlias)->ZH_MUN,20)                                                    //Cidade
	sLin += (cTmpAlias)->ZH_UF                                                              //Estado ou UF
	sLin += (cTmpAlias)->ZH_TEL                                                             //Telefone
	sLin += (cTmpAlias)->ZH_INSCR                                                           //Inscricao Estadual
	sLin += (cTmpAlias)->ZH_CGC                                                             //CGC
	sLin += (cTmpAlias)->ZH_COND                                                            //Condicao de pagamento
	sLin += IIf((cTmpAlias)->ZH_LC>99999999,"99999999",StrZero((cTmpAlias)->ZH_LC * 100,8)) //Limite de credito
	sLin += "1"                                                                             //Bloqueio
	sLin += (cTmpAlias)->ZH_TABELA                                                          //Codigo da lista de precos
	sLin += "000"                                                                           //Codigo da operacao
	sLin += "00000000"                                                                      //Data da ultima compra
	sLin += (cTmpAlias)->ZH_EMAIL                                                           //E-mail - versao nova alterar para 60
	sLin += "01"                                                                            //Cliente 1=Ativo/2=Inativo
	sLin += (cTmpAlias)->ZH_DTCAD                                                           //Data de cadastro
	sLin += (cTmpAlias)->ZH_POTENCI                                                         //Potencial do cliente
	sLin += "000000"                                                                        //Media de atraso
	sLin += (cTmpAlias)->ZH_CEP                                                             //CEP
	sLin += LEFT((cTmpAlias)->ZH_CANAL + space(4),4)                                        //Codigo do canal
	sLin += LEFT((cTmpAlias)->ZH_TEL1,15)                                                   //Telefone 1
	sLin += LEFT((cTmpAlias)->ZH_TEL2,15)                                                   //Telefone 2
	sLin += (cTmpAlias)->ZH_ANIVER                                                          //Data de aniversario do contato
	sLin += LEFT((cTmpAlias)->zh_inscrm, 18)                                                //Inscricao municipal
	sLin += LEFT((cTmpAlias)->zh_socio1, 30)                                                //Nome do socio 1
	sLin += LEFT((cTmpAlias)->zh_cpfsoc1, 14)                                               //CPF do socio 1
	sLin += LEFT((cTmpAlias)->zh_socio2, 30)                                                //Nome do socio 2
	sLin += LEFT((cTmpAlias)->zh_cpfsoc2, 14)                                               //CPF do socio 2
	sLin += LEFT((cTmpAlias)->zh_nombco, 30)                                                //Nome do banco
	sLin += LEFT((cTmpAlias)->zh_numage, 07)                                                //Numero da agencia
	sLin += LEFT((cTmpAlias)->zh_numcta, 15)                                                //Numero da conta
	sLin += strzero(val((cTmpAlias)->zh_frequen),3)                                         //Frequencia de visita
	sLin += strzero(val((cTmpAlias)->zh_prazo),3)                                           //Prazo de entrega
	sLin += (cTmpAlias)->ZH_POSSCNQ                                                         //Possibilidade de conquista
	sLin += LEFT((cTmpAlias)->ZH_ACTVEND, 20)                                               //Acao de vendas
	sLin += IIf((cTmpAlias)->ZH_VLCTRCQ > 999, STRZERO(((cTmpAlias)->ZH_VLCTRCQ),08), STRZERO(((cTmpAlias)->ZH_VLCTRCQ*100),08) ) //Valor do contrato para conquista
	sLin += IIf((cTmpAlias)->ZH_FAIXAVL > 999, STRZERO(((cTmpAlias)->ZH_FAIXAVL),05) , STRZERO(((cTmpAlias)->ZH_FAIXAVL*100),05) ) //Faixa de volume
	sLin += CRLF                                                                           //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao clientes x concorrencia
Static Function expclico(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'CONCL.TXT',0)

_sQuery := ""
_sQuery := "SELECT SA1.A1_COD, "
_sQuery += "       SA1.A1_CODCONC "
_sQuery += "  FROM "+RetSqlName("SA1")+" SA1 "
_sQuery += " WHERE SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
_sQuery += "   AND SA1.A1_POSFREG <> 'N' "
_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
_sQuery += "   AND SA1.A1_CODCONC IS NOT NULL "
_sQuery += " ORDER BY SA1.A1_COD "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Salvando Concorrente X cliente... " +(cTmpAlias)->a1_cod)
	
	sLin := StrZero(VAL((cTmpAlias)->A1_COD),8)     //Codigo do cliente
	sLin += StrZero(VAL((cTmpAlias)->A1_CODCONC),8) //Codigo do concorrente
	sLin += CRLF                                   //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao motivo da indenizacao
Static Function expmotind(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'MOTIN.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZ4.Z4_COD, "
_sQuery += "       SZ4.Z4_DESCRI, "
_sQuery += "       SZ4.Z4_OBRATIV "
_sQuery += "  FROM "+RetSqlName("SZ4")+" SZ4 "
_sQuery += " WHERE SZ4.Z4_FILIAL  = '"+xFilial("SZ4")+"' "
_sQuery += "   AND SZ4.D_E_L_E_T_ = '' "
_sQuery += " ORDER BY SZ4.Z4_COD "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	Incproc("Salvando Motivos de indenizacao... " +(cTmpAlias)->z4_cod )
	
	sLin := StrZero(VAL((cTmpAlias)->Z4_COD),3) //Codigo do Motivo de Indenizacao
	sLin += LEFT((cTmpAlias)->Z4_DESCRI,40)     //Descricao do Motivo de Indenizacao
	sLin += (cTmpAlias)->Z4_OBRATIV             //Obriga Ativo (S=Sim,N=Nao)
	sLin += CRLF                               //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao bonificacao por grupo e quantidade
Static Function expbongru()

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'BOGRP.TXT',0)
Local nHdl2      := fCreate(_sLocDef+'VOGRP.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZI.ZI_GRUPO, "
_sQuery += "       SZI.ZI_QTVEN, "
_sQuery += "       SZI.ZI_QTBON, "
_sQuery += "       SZI.ZI_CODPRO, "
_sQuery += "       SZI.ZI_SUBGRP "
_sQuery += "  FROM " + RetSqlName("SZI") + " SZI "
_sQuery += " WHERE SZI.ZI_FILIAL  = '" + xFilial("SZI") + "' "
_sQuery += "   AND SZI.D_E_L_E_T_ = '' "
_sQuery += " ORDER BY SZI.ZI_GRUPO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	Incproc("Bonificacao por grupo QTDE... " +(cTmpAlias)->zi_grupo )
	
	sLin := StrZero(VAL((cTmpAlias)->ZI_GRUPO),4)           //Codigo do grupo
	sLin += StrZero((cTmpAlias)->ZI_QTVEN * 100 , 14)       //Qtd de venda para cada bonificacao
	sLin += StrZero((cTmpAlias)->ZI_QTBON * 100 , 14)       //Qtd bonificacao para cada venda
	sLin += LEFT((cTmpAlias)->ZI_CODPRO, 06)                //Codigo do Item para bonificacao
	sLin += StrZero(Val(ALLTRIM((cTmpAlias)->ZI_SUBGRP)),2) //Codigo do Subgrupo
	sLin += CRLF                                           //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)
fclose(nHdl2)

Return

//Exportacao bonificacao por grupo e valor
Static Function expbonval()

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'VOGRP.TXT',0)
Local nHdl2      := fCreate(_sLocDef+'BOGRP.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZP.ZP_GRUPO, "
_sQuery += "       SZP.ZP_VALOR, "
_sQuery += "       SZP.ZP_QTDBONI, "
_sQuery += "       SZP.ZP_CODPRO, "
_sQuery += "       SZP.ZP_SUBGRP "
_sQuery += "  FROM "+RetSqlName("SZP")+" SZP "
_sQuery += " WHERE SZP.ZP_FILIAL  = '"+xFilial("SZP")+"' "
_sQuery += "   AND SZP.D_E_L_E_T_ = '' "
_sQuery += "ORDER BY SZP.ZP_GRUPO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Salvando Bonificacao por grupo VALOR... " +(cTmpAlias)->zp_grupo )
	
	sLin := StrZero(VAL((cTmpAlias)->ZP_GRUPO),4)           //Codigo do grupo
	sLin += StrZero((cTmpAlias)->ZP_VALOR*100,07)           //Valor de venda
	sLin += StrZero((cTmpAlias)->ZP_QTDBONI*100,14)         //Quantidade bonificada
	sLin += LEFT((cTmpAlias)->ZP_CODPRO,06)                 //Codigo do item para bonificacao
	sLin += StrZero(VAL(ALLTRIM((cTmpAlias)->ZP_SUBGRP)),2) //Subgrupo do produto
	sLin += CRLF                                           //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)
fclose(nHdl2)

Return

//Exportacao bonificacao promocao Mix Gold
Static Function expbonmix()

Local sLin       := ""
Local sLin2      := ""
Local _cCodProm  := "######"
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'GOLD.TXT',0)
Local nHdl2      := fCreate(_sLocDef+'GOLDP.TXT',0)

_sQuery := ""
_sQuery := "SELECT ZZ8.ZZ8_KCODPR, "
_sQuery += "       ZZ8.ZZ8_KDTINI, "
_sQuery += "       ZZ8.ZZ8_KDTFIM, "
_sQuery += "       ZZ8.ZZ8_KQTDEL, "
_sQuery += "       ZZ8.ZZ8_KQTDEM, "
_sQuery += "       ZZ8.ZZ8_KQTDEB, "
_sQuery += "       ZZ8.ZZ8_KPRIOP, "
_sQuery += "       ZZ8.ZZ8_KCODGR, "
_sQuery += "       ZZ8.ZZ8_KCDSUB, "
_sQuery += "       ZZ8.ZZ8_KCDPRD, "
_sQuery += "       ZZ8.ZZ8_KQTBON "
_sQuery += "  FROM "+RetSqlName("ZZ8")+" ZZ8 "
_sQuery += " WHERE ZZ8.ZZ8_FILIAL  = '"+xFilial("ZZ8")+"' "
_sQuery += "   AND ZZ8.D_E_L_E_T_ = '' "
_sQuery += "ORDER BY ZZ8.ZZ8_KCODPR "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
TcSetField(cTmpAlias,"ZZ8_KDTINI","D")
TcSetField(cTmpAlias,"ZZ8_KDTFIM","D")
Do While !(cTmpAlias)->(EOF())
	
	incproc("Salvando Bonificacao MIX GOLD... " +(cTmpAlias)->ZZ8_KCODPR)
	
	//TESTA SE A DATA DA GERACAO ESTA NA VIGENCIA DA PROMOCAO
	If (cTmpAlias)->ZZ8_KDTINI <= DDATABASE .AND. DDATABASE <= (cTmpAlias)->ZZ8_KDTFIM
		
		//GRAVA O ARQUIVO DE CABECALHO
		If _cCodProm != (cTmpAlias)->ZZ8_KCODPR
			
			_cCodProm := (cTmpAlias)->ZZ8_KCODPR
			
			sLin := ""
			sLin := StrZero(VAL(_cCodProm),03)                        //Codigo da promocao
			sLin += StrZero((cTmpAlias)->ZZ8_KQTDEL,03)               //Quantidade de produtos lancamento
			sLin += StrZero((cTmpAlias)->ZZ8_KQTDEB,03)               //Quantidade de produtos mixGold
			sLin += StrZero((cTmpAlias)->ZZ8_KQTDEB,03)               //Quantidade maxima de produtos para bonificar
			sLin += StrZero(VAL((cTmpAlias)->ZZ8_KPRIOP),03)          //Prioridade da promocao
			sLin += CRLF                                             //Quebra de linha e retorno do carro
			
			fwrite(nHdl,sLin,Len(sLin))
		EndIf
		
		//GRAVA O ARQUIVO DE ITENS DA PROMOCAO
		If _cCodProm == (cTmpAlias)->ZZ8_KCODPR
			sLin2 := ""
			sLin2 := StrZero(VAL(_cCodProm),03)                       //Codigo da promocao
			sLin2 += StrZero(VAL((cTmpAlias)->ZZ8_KCODGR),04)         //Codigo do grupo
			sLin2 += StrZero(VAL((cTmpAlias)->ZZ8_KCDSUB),02)         //Codigo do subgrupo
			sLin2 += LEFT((cTmpAlias)->ZZ8_KCDPRD,06)                 //Codigo do produto a bonificar
			sLin2 += StrZero((cTmpAlias)->ZZ8_KQTDEB,03)              //Quantidade para bonificar
			sLin2 += CRLF                                            //Quebra de linha e retorno do carro
			
			fwrite(nHdl2,sLin2,Len(sLin2))
		EndIf
		
	EndIf
	
	(cTmpAlias)->(DbSkip())
	
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)
fclose(nHdl2)

Return

//Exportacao itens merchandising
Static Function expmercha(_cVendedor, lCheckBx21)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'MERC.TXT',0)

_sQuery := ""
_sQuery := "SELECT SB1.B1_COD, "
_sQuery += "       SB1.B1_DESC "
_sQuery += "  FROM "+RetSqlName("SB1")+" SB1 "
_sQuery += " WHERE SB1.B1_FILIAL  = '"+xfilial("SB1")+"' "
_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
//If !(lCheckBx21)
// Exporta produtos inativos = "N"
//	_sQuery += "   AND   B1.B1_ATIVO   <> 'N' "
//EndIf
_sQuery += "   AND SB1.B1_MSBLQL <> '1' "
_sQuery += "   AND SB1.B1_TIPO    = 'ME' "
_sQuery += "ORDER BY SB1.B1_COD "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Salvando itens de merchandising... " +(cTmpAlias)->b1_cod )
	
	sLin := LEFT((cTmpAlias)->B1_COD,15)  //Codigo do item
	sLin += LEFT((cTmpAlias)->B1_DESC,40) //Descricao do item
	sLin += CRLF                         //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao itens merchandising por cliente
Static Function expmerchc(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'MCLI.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZO.ZO_CLIENTE, "
_sQuery += "       SZO.ZO_PRODUTO, "
_sQuery += "       SZO.ZO_QUANT, "
_sQuery += "       SZO.ZO_DATA "
_sQuery += "  FROM "+RetSqlName("SZO")+" SZO,"
_sQuery += "       "+RetSqlName("SA1")+" SA1 "
_sQuery += " WHERE SZO.ZO_FILIAL  = '"+xFilial("SZO")+"' "
_sQuery += "   AND SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
_sQuery += "   AND SA1.A1_COD     = SZO.ZO_CLIENTE "
_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
_sQuery += "   AND SA1.A1_MSBLQL  <> '1' "
_sQuery += "   AND SA1.A1_CODCANC IN ('','01') "
_sQuery += "   AND SA1.A1_POSFREG <> 'N' "
_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
_sQuery += "   AND SZO.D_E_L_E_T_ = '' "
_sQuery += "ORDER BY SZO.ZO_CLIENTE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Salvando itens merchandising X cliente... " +(cTmpAlias)->ZO_CLIENTE )
	
	sLin := StrZero(VAL((cTmpAlias)->ZO_CLIENTE),8) //Codigo do cliente
	sLin += Strzero((cTmpAlias)->ZO_QUANT,4)        //Quantidade de itens no cliente
	sLin += LEFT((cTmpAlias)->ZO_PRODUTO, 15)       //Codigo do item de merchandising
	sLin += (cTmpAlias)->ZO_DATA                    //Data da inclusao do item
	sLin += CRLF                                   //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao marcas das conservadoras
Static Function expmarcac(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'MARCA.TXT',0)

_sQuery := ""
_sQuery := "SELECT ST7.T7_FABRICA, "
_sQuery += "       ST7.T7_NOME "
_sQuery += "  FROM "+RetSqlName("ST7")+" ST7 "
_sQuery += " WHERE ST7.T7_FILIAL  = '" + xFilial("ST7")+"' "
_sQuery += "   AND ST7.T7_FABRICA >= '000100' "
_sQuery += "   AND ST7.D_E_L_E_T_ = '' "
_sQuery += "ORDER BY ST7.T7_FABRICA"
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	Incproc("Salvando marcas das conservadoras... " +LEFT((cTmpAlias)->t7_nome,10) )
	
	sLin := LEFT((cTmpAlias)->T7_FABRICA,6) //Codigo da marca
	sLin += LEFT((cTmpAlias)->T7_NOME,40)   //Descricao da marca
	sLin += CRLF                           //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao modelo da conservadoras
Static Function expmodelc(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'MODC.TXT',0)

_sQuery := ""
_sQuery := "SELECT SX5.X5_CHAVE, "
_sQuery += "       SX5.X5_DESCRI "
_sQuery += " FROM "+RetSqlName("SX5")+" SX5 "
_sQuery += "WHERE SX5.X5_FILIAL  = '"+xFilial("SX5")+"' "
_sQuery += "  AND SX5.D_E_L_E_T_ = '' "
_sQuery += "  AND SX5.X5_TABELA  = 'ZC' "
_sQuery += "ORDER BY SX5.X5_CHAVE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Modelo das conservadoras..." +(cTmpAlias)->x5_chave )
	
	sLin := LEFT((cTmpAlias)->X5_CHAVE,6)   //Codigo do modelo
	sLin += LEFT((cTmpAlias)->X5_DESCRI,40) //Descricao do modelo
	sLin += CRLF                           //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao situacao das conservadoras
Static Function expsituac(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'SITCO.TXT',0)

_sQuery := ""
_sQuery := "SELECT SX5.X5_CHAVE, "
_sQuery += "       SX5.X5_DESCRI "
_sQuery += "  FROM "+RetSqlName("SX5")+" SX5 "
_sQuery += " WHERE SX5.X5_FILIAL  = '"+xfilial("SX5")+"' "
_sQuery += "   AND SX5.D_E_L_E_T_ = '' "
_sQuery += "   AND SX5.X5_TABELA  = 'Z3' "
_sQuery += "ORDER BY SX5.X5_CHAVE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Situacao das conservadoras..." +(cTmpAlias)->x5_chave )
	
	sLin := LEFT((cTmpAlias)->X5_CHAVE,2)   //Codigo da situacao
	sLin += LEFT((cTmpAlias)->X5_DESCRI,30) //Descricao da situacao
	sLin += CRLF                           //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao metas de venda x realizado
Static Function expmetxre(_cVendedor, cEdit11)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'METAP.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZM.ZM_VEND, "
_sQuery += "       SZM.ZM_ANOMES, "
_sQuery += "       SZM.ZM_COD, "
_sQuery += "       SZM.ZM_ESTCXS, "
_sQuery += "       SZM.ZM_ATICXS "
_sQuery += "  FROM "+RetSqlName("SZM")+" SZM,"
_sQuery += "       "+RetSqlName("SB1")+" SB1 "
_sQuery += " WHERE SZM.ZM_FILIAL  = '"+xFilial("SZM")+"' "
_sQuery += "   AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
_sQuery += "   AND SZM.ZM_VEND    = '"+_cVendedor+"' "
_sQuery += "   AND SB1.B1_COD     = SZM.ZM_COD "
_sQuery += "   AND SZM.ZM_ANOMES  = '"+STRTRAN(cEdit11,"/","")+"' "
_sQuery += "   AND SZM.D_E_L_E_T_ = '' "
_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
_sQuery += " ORDER BY SZM.ZM_VEND "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Meta de Vendas X Realizado..." +(cTmpAlias)->zm_anomes )
	
	sLin := (cTmpAlias)->ZM_ANOMES              //Ano e Mes
	sLin += LEFT((cTmpAlias)->ZM_COD, 6)        //Codigo do produto
	sLin += STRZERO((cTmpAlias)->ZM_ESTCXS, 13) //Meta
	sLin += STRZERO((cTmpAlias)->ZM_ATICXS, 13) //Atingido
	sLin += CRLF                               //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao frequencia de visita
Static Function expfreque(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'FREVI.TXT',0)

//Codigo da frequencia + Descricao da frequencia
sLin := "001"+"SEMANAL"+SPACE(33)
sLin += CRLF

fWrite(nHdl,sLin,Len(sLin))

//Codigo da frequencia + Descricao da frequencia
sLin := "002"+"BISEMANAL"+SPACE(31)
sLin += CRLF

fWrite(nHdl,sLin,Len(sLin))

//Codigo da frequencia + Descricao da frequencia
sLin := "003"+"QUINZENAL 0"+SPACE(29)
sLin += CRLF

fWrite(nHdl,sLin,Len(sLin))

//Codigo da frequencia + Descricao da frequencia
sLin := "004"+"QUINZENAL 1"+SPACE(29)
sLin += CRLF

fWrite(nHdl,sLin,Len(sLin))

fclose(nHdl)

Return

//Exportacao prazo de entrega
Static Function expprazoe(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'PRZEN.TXT',0)

_sQuery := ""
_sQuery := "SELECT SX5.X5_CHAVE, "
_sQuery += "       SX5.X5_DESCRI "
_sQuery += "  FROM "+RetSqlName("SX5")+" SX5 "
_sQuery += " WHERE SX5.X5_FILIAL  = '" + xfilial("SX5") + "' "
_sQuery += "   AND SX5.D_E_L_E_T_ = '' "
_sQuery += "   AND SX5.X5_TABELA  = 'Z9' "
_sQuery += "ORDER BY SX5.X5_CHAVE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Prazos de entrega..." +(cTmpAlias)->x5_chave )
	
	sLin := StrZero(Val((cTmpAlias)->X5_CHAVE),3) //Codigo do prazo de entrega
	sLin += LEFT((cTmpAlias)->X5_DESCRI,40)       //Descricao do prazo de entrega
	sLin += CRLF                                 //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return


//Exportacao contrato de bonificacao do cliente
Static Function expconbon(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'CONBF.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZR.ZR_CLIENTE, "
_sQuery += "       SZR.ZR_LOJA, "
_sQuery += "       SZR.ZR_TOTAL AS TOTAL, "
_sQuery += "       SZR.ZR_SALDO AS SALDO, "
_sQuery += "       SUM(SZS.ZS_VALOR) AS VLRPAGO "
_sQuery += "FROM "+RetSqlName("SZR")+" SZR, "
_sQuery += "     "+RetSqlName("SZS")+" SZS, "
_sQuery += "     "+RetSqlName("SA1")+" SA1 "
_sQuery += "WHERE SZR.ZR_FILIAL   = '" + xFilial("SZR") + "' "
_sQuery += "  AND SZS.ZS_FILIAL   = '" + xFilial("SZS") + "' "
_sQuery += "  AND SA1.A1_FILIAL   = '" + xFilial("SA1") + "' "
_sQuery += "  AND SZR.D_E_L_E_T_  = '' "
_sQuery += "  AND SZS.D_E_L_E_T_  = '' "
_sQuery += "  AND SA1.D_E_L_E_T_  = '' "
_sQuery += "  AND SZR.ZR_CLIENTE  = SZS.ZS_CLIENTE "
_sQuery += "  AND SZR.ZR_LOJA     = SZS.ZS_LOJA "
_sQuery += "  AND SZR.ZR_CLIENTE  = SA1.A1_COD "
_sQuery += "  AND SZR.ZR_LOJA     = SA1.A1_LOJA "
_sQuery += "  AND SA1.A1_VEND     = '"+_cVendedor+"' "
//_sQuery += "  AND SZR.ZR_SALDO > 0 "
_sQuery += " GROUP BY SZR.ZR_CLIENTE, "
_sQuery += "			 SZR.ZR_LOJA, "
_sQuery += "          SZR.ZR_TOTAL, "
_sQuery += "          SZR.ZR_SALDO "
_sQuery += " ORDER BY SZR.ZR_CLIENTE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Contrato bonificacao cliente... " +(cTmpAlias)->zr_cliente )
	
	sLin := STRZERO(VAL((cTmpAlias)->ZR_CLIENTE),8) //Codigo do cliente
	sLin += STRZERO((cTmpAlias)->TOTAL , 9)         //Total bonificado
	sLin += STRZERO((cTmpAlias)->VLRPAGO , 9)       //Valor pago
	sLin += CRLF                                   //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao canal de distribuicao do cliente
Static Function expcanalc(_cVendedor)

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := fCreate(_sLocDef+'CANAL.TXT',0)

_sQuery := ""
_sQuery := "SELECT SX5.X5_CHAVE, "
_sQuery += "       SX5.X5_DESCRI "
_sQuery += " FROM "+RetSqlName("SX5")+" SX5 "
_sQuery += " WHERE SX5.X5_TABELA  = 'ZE'"
_sQuery += "   AND SX5.D_E_L_E_T_ = '' "
_sQuery += "ORDER BY SX5.X5_CHAVE "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())
	
	incproc("Canal do cliente... " + x5_chave )
	
	sLin := LEFT((cTmpAlias)->X5_CHAVE,4)   //Codigo do canal
	sLin += LEFT((cTmpAlias)->X5_DESCRI,40) //Descricao do canal
	sLin += CRLF                           //Quebra de linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Lacres de conservadoras
Static Function explacre(_cVendedor)

Local nHdl       := fCreate(_sLocDef+'LACRE.TXT',0)

fclose(nHdl)

Return

//Operacoes
Static Function expoper(_cVendedor)

Local nHdl       := fCreate(_sLocDef+'OPER.TXT',0)

fclose(nHdl)

Return

//Motivo de Atendimento Fora do Roteiro
Static Function expmotate(_cVendedor)

Local _aArea     := GetArea()
Local sLin       := ""
Local nHdl       := fCreate(_sLocDef+'MROT.TXT',0)
Local _sQuery
Local cAliasTmp

_aAreaQry := GetArea()
cAliasTmp := GetNextAlias()
_sQuery := " SELECT ZZ5.ZZ5_CODMOT, "
_sQuery += "        ZZ5.ZZ5_DESMOT "
_sQuery += "   FROM "+RetSqlName("ZZ5")+" ZZ5 "
_sQuery += "  WHERE ZZ5.D_E_L_E_T_ = '' "
_sQuery += "    AND ZZ5.ZZ5_FILIAL = '"+xFilial("ZZ5")+"'"
_sQuery += " ORDER BY ZZ5.ZZ5_CODMOT "
DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.F.)
Do While !(cAliasTmp)->(Eof())
	
	sLin := ""
	sLin := (cAliasTmp)->zz5_codmot    //CODIGO DO MOTIVO DE ATENDIMENTO FORA DO ROTEIRO
	sLin += (cAliasTmp)->zz5_desmot    //DESCRICAO DO MOTIVO DE ATENDIMENTO FORA DO ROTEIRO
	sLin += CRLF                      //QUEBRA DE LINHA E RETORNO DO CARRO
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cAliasTmp)->(DbSkip())
End Do
(cAliasTmp)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return

//Eportacao da Contagem de Produtos do Cliente
Static Function expctest(_cVendedor,dDataI,dDataF)

Local _aArea     := GetArea()
Local sLin       := ""
Local nHdl       := fCreate(_sLocDef+'ESTQ.TXT',0)
Local _sQuery
Local cAliasTmp

//EXPORTA SOMENTE OS ITENS QUE TIVERAM CONTAGEM E NAO TIVERAM VENDA
_aAreaQry := GetArea()
cAliasTmp := GetNextAlias()
_sQuery := ""
_sQuery := " SELECT ZZ6.ZZ6_DTEMIS, "
_sQuery += "        ZZ6.ZZ6_CODCLI, "
_sQuery += "        ZZ6.ZZ6_CODPRD, "
_sQuery += "        ZZ6.ZZ6_QTDEST "
_sQuery += "   FROM "+RetSqlName("ZZ6")+" ZZ6 "
_sQuery += "  WHERE ZZ6.D_E_L_E_T_ = '' "
_sQuery += "    AND ZZ6.ZZ6_FILIAL = '"+xFilial("ZZ6")+"' "
_sQuery += "    AND ZZ6.ZZ6_CODVEN = '"+_cVendedor+"' "
_sQuery += "    AND ZZ6.ZZ6_DTEMIS BETWEEN '"+DTOS(dDataBase-1)+"' AND '"+DTOS(dDataBase)+"'"
_sQuery += "    AND NOT EXISTS ( SELECT SD2.D2_COD "
_sQuery += " 							  FROM "+RetSqlName("SD2")+" SD2, "
_sQuery += "                            "+RetSqlName("SF2")+" SF2 "
_sQuery += " 							 WHERE SD2.D_E_L_E_T_ = '' "
_sQuery += " 							   AND SF2.D_E_L_E_T_ = '' "
_sQuery += " 							   AND SF2.F2_FILIAL  = '"+xFilial("SF2")+"' "
_sQuery += " 							   AND SD2.D2_FILIAL  = '"+xFilial("SD2")+"' "
_sQuery += " 							   AND SD2.D2_CLIENTE = SF2.F2_CLIENTE "
_sQuery += " 							   AND SD2.D2_LOJA    = SF2.F2_LOJA "
_sQuery += " 							   AND SD2.D2_DOC     = SF2.F2_DOC "
_sQuery += " 							   AND SD2.D2_SERIE   = SF2.F2_SERIE "
_sQuery += " 							   AND SD2.D2_TIPO    = 'N' "
_sQuery += " 							   AND SD2.D2_LOCAL   = '01' "
_sQuery += " 							   AND SF2.F2_CLIENTE = ZZ6.ZZ6_CODCLI "
_sQuery += " 							   AND SF2.F2_LOJA    = ZZ6.ZZ6_LOJCLI "
_sQuery += " 							   AND SD2.D2_COD     = ZZ6.ZZ6_CODPRD "
_sQuery += " 							   AND SD2.D2_EMISSAO = ZZ6.ZZ6_DTEMIS "
_sQuery += " 							   AND SF2.F2_VEND1   = ZZ6.ZZ6_CODVEN "
_sQuery += " 							GROUP BY SF2.F2_CLIENTE, "
_sQuery += " 							         SD2.D2_COD ) "
_sQuery += "   ORDER BY ZZ6.ZZ6_CODCLI, "
_sQuery += "            ZZ6.ZZ6_CODPRD "
_sQuery := ChangeQuery(_sQuery)
DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.F.)
Do While !(cAliasTmp)->(Eof())
	
	sLin := ""
	sLin := (cAliasTmp)->ZZ6_DTEMIS              //DATA DE EMISSAO DA CONTAGEM
	sLin += ALLTRIM((cAliasTmp)->ZZ6_CODCLI)     //CODIGO DO CLIENTE DA CONTAGEM
	sLin += (cAliasTmp)->ZZ6_CODPRD              //CODIGO DO PRODUTO
	sLin += STRZERO((cAliasTmp)->ZZ6_QTDEST, 8)  //QUANTIDADE INFORMADA NA CONTAGEM
	sLin += CRLF                                //QUEBRA DE LINHA E RETORNO DO CARRO
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cAliasTmp)->(DbSkip())
End Do
(cAliasTmp)->(DbCloseArea())
RestArea(_aAreaQry)

fclose(nHdl)

RestArea(_aArea)
Return

//Notas fiscais de devolucao
Static Function expnfdev(_aHistCli,dEdit13,dEdit14)

Local _aArea      := GetArea()
Local _nX         := 0
Local nQtdLitr    := 0
Local cVendAtu    := "######"
Local _sQuery
Local cAliasTmp
Local cAliasTmp2
Local sLin
Local nHd1
Local nHd2


For _nX := 1 To Len(_aHistCli)
	
	If _aHistCli[_nX,1] != cVendAtu
		nHd1     := fCreate(_sLocDef+'NFSD.TXT',0)
		nHd2     := fCreate(_sLocDef+'ITED.TXT',0)
		cVendAtu := _aHistCli[_nX,1]
	EndIf
	
	If _aHistCli[_nX,1] == cVendAtu
		
		sLin  := ""
		sLin2 := ""
		
		//EXPORTA A INFORMACAO DO CABECALHO DAS NOTAS
		_aAreaQry := GetArea()
		cAliasTmp := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT SF1.F1_DOC, "
		_sQuery += "        SF1.F1_SERIE, "
		_sQuery += "        SF1.F1_FORNECE, "
		_sQuery += "        SF1.F1_LOJA, "
		_sQuery += "        SF1.F1_EMISSAO, "
		_sQuery += "        SF1.F1_VALBRUT, "  //TOTAL DA NOTA
		_sQuery += "        SF1.F1_DESCONT, " //TOTAL DE DESCONTOS DA NOTA
		_sQuery += "        SF1.F1_VALMERC "  //TOTAL DO VALOR DOS PRODUTOS
		_sQuery += "   FROM "+RetSQLName("SF1")+" SF1 "
		_sQuery += "  WHERE SF1.D_E_L_E_T_ = '' "
		_sQuery += "    AND SF1.F1_FILIAL  = '"+xFilial("SF1")+"' "
		_sQuery += "    AND SF1.F1_FORNECE = '"+_aHistCli[_nX,2]+"' "
		_sQuery += "    AND SF1.F1_LOJA    = '01' "
		_sQuery += "    AND SF1.F1_DTDIGIT BETWEEN '"+DTOS(dEdit13)+"' AND '"+DTOS(dEdit14)+"' "
		_sQuery += "    AND SF1.F1_TIPO    = 'D' " //TIPO DE NOTA DEVOLUCAO
		_sQuery += " ORDER BY SF1.F1_DOC "
		DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.F.)
		Do While !(cAliasTmp)->(Eof())
			
			nQtdLitr := 0
			
			IncProc("Exportando historico de NF de Devolucao...")
			
			//EXPORTA A INFORMACAO DOS ITENS DAS NOTAS
			_aAreaQry2 := GetArea()
			cAliasTmp2 := GetNextAlias()
			_sQuery    := ""
			_sQuery := " SELECT SD1.D1_COD, "
			_sQuery += "        SD1.D1_GRUPO, "
			_sQuery += "        SD1.D1_QUANT, "
			_sQuery += "        SD1.D1_VUNIT, "
			_sQuery += "        SD1.D1_DESC, "
			_sQuery += "        SD1.D1_QTSEGUM "
			_sQuery += "   FROM "+RetSQLName("SD1")+" SD1 "
			_sQuery += "  WHERE SD1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SD1.D1_FILIAL  = '"+xFilial("SD1")+"' "
			_sQuery += "    AND SD1.D1_DOC     = '"+(cAliasTmp)->F1_DOC+"' "
			_sQuery += "    AND SD1.D1_SERIE   = '"+(cAliasTmp)->F1_SERIE+"' "
			_sQuery += "    AND SD1.D1_FORNECE = '"+(cAliasTmp)->F1_FORNECE+"' "
			_sQuery += "    AND SD1.D1_LOJA    = '"+(cAliasTmp)->F1_LOJA+"' "
			DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp2,.T.,.F.)
			Do While !(cAliasTmp2)->(Eof())
				
				sLin2 := ""
				sLin2 += RIGHT((cAliasTmp)->F1_DOC,6)    	          //NUMERO DA NOTA FISCAL
				sLin2 += STRZERO(VAL((cAliasTmp2)->D1_COD),6) 	    //CODIGO DO PRODUTO
				sLin2 += STRZERO(((cAliasTmp2)->D1_QUANT)*100,13)   //QUANTIDADE
				sLin2 += STRZERO(((cAliasTmp2)->D1_VUNIT)*100,7)    //PRECO DE VENDA
				sLin2 += STRZERO(((cAliasTmp2)->D1_DESC)*100,4)     //PERCENTUAL DE DESCONTO
				sLin2 += STRZERO(VAL((cAliasTmp)->F1_FORNECE),8)    //CODIGO DO CLIENTE
				sLin2 += (cAliasTmp)->F1_EMISSAO           		    //DATA DE EMISSAO
				sLin2 += CRLF 									  			 //Quebra de linha e retorno do carro
				
				fwrite(nHd2,sLin2,Len(sLin2))
				
				nQtdLitr := nQtdLitr + (cAliasTmp2)->D1_QTSEGUM
				
				(cAliasTmp2)->(DbSkip())
			End Do
			(cAliasTmp2)->(DbCloseArea())
			RestArea(_aArea)
			
			sLin := STRZERO(VAL((cAliasTmp)->F1_FORNECE),8)   //CODIGO DO CLIENTE
			sLin += RIGHT((cAliasTmp)->F1_DOC,6)     	        //NUMERO DA NOTA FISCAL
			sLin += "000000"                                  //PEDIDO DO PDA
			sLin += (cAliasTmp)->F1_EMISSAO                   //DATA DE EMISSAO
			sLin += "000000000000000"                         //NUMERO DA ORDEM DE COMPRA DO CLIENTE
			sLin += "1"                                       //TIPO DA OPERACAO (1=VENDA,2=BONIFICACAO)
			sLin += STRZERO(((cAliasTmp)->F1_VALBRUT)*100,13) //TOTAL DA NOTA
			sLin += STRZERO(((cAliasTmp)->F1_DESCONT)*100,9)  //TOTAL DE DESCONTOS
			sLin += "000000000"                               //TOTAL DE INDENIZACOES
			sLin += STRZERO(((cAliasTmp)->F1_VALMERC)*100,13) //TOTAL DOS PRODUTOS
			sLin += "000000000"                               //TOTAL SUBSTITUICAO TRIBUTARIA
			sLin += SPACE(100)                                //OBSERVACOES COM MOTIVO DA DEVOLUCAO
			sLin += STRZERO((nQtdLitr)*100,9)                 //LITRAGEM
			sLin += CRLF                                     //Quebra de linha e retorno do carro
			
			fwrite(nHd1,sLin,Len(sLin))
			
			(cAliasTmp)->(DbSkip())
		End Do
		(cAliasTmp)->(DbCloseArea())
		RestArea(_aAreaQry)
		
	EndIf
	
Next _nX

fclose(nHd2)
fclose(nHd1)

RestArea(_aArea)

fclose(nHd2)
fclose(nHd1)

Return

//Historico de vendas
Static Function exphistv(_aHistCli,dEdit13,dEdit14)

Local _aArea      := GetArea()
Local _nX         := 0
Local nQtdLitr    := 0
Local cVendAtu    := "######"
Local _sQuery
Local cAliasTmp
Local cAliasTmp2
Local sLin
Local nHd1
Local nHd2


For _nX := 1 To Len(_aHistCli)
	
	If _aHistCli[_nX,1] != cVendAtu
		nHd1     := fCreate('C:\EXPORTA\'+AllTrim(_aHistCli[_nX,1])+'\'+AllTrim(_aHistCli[_nX,1])+'NFS.TXT',0)
		nHd2     := fCreate('C:\EXPORTA\'+AllTrim(_aHistCli[_nX,1])+'\'+AllTrim(_aHistCli[_nX,1])+'ITE.TXT',0)
		cVendAtu := _aHistCli[_nX,1]
	EndIf
	
	If _aHistCli[_nX,1] == cVendAtu
		
		sLin  := ""
		sLin2 := ""
		
		//EXPORTA A INFORMACAO DO CABECALHO DAS NOTAS
		_aAreaQry := GetArea()
		cAliasTmp := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT SF2.F2_DOC, "
		_sQuery += "        SF2.F2_SERIE, "
		_sQuery += "        SF2.F2_CLIENTE, "
		_sQuery += "        SF2.F2_LOJA, "
		_sQuery += "        SF2.F2_EMISSAO, "
		_sQuery += "        SF2.F2_VALFAT, "  //TOTAL DA NOTA
		_sQuery += "        SF2.F2_DESCONT, " //TOTAL DE DESCONTOS DA NOTA
		_sQuery += "        SF2.F2_DESCCAB, " //TOTAL DE DESCONTOS DE INDENIZACAO
		_sQuery += "        SF2.F2_VALMERC "  //TOTAL DO VALOR DOS PRODUTOS
		_sQuery += "   FROM "+RetSQLName("SF2")+" SF2 "
		_sQuery += "  WHERE SF2.D_E_L_E_T_ = '' "
		_sQuery += "    AND SF2.F2_FILIAL  = '"+xFilial("SF2")+"' "
		_sQuery += "    AND SF2.F2_CLIENTE = '"+_aHistCli[_nX,2]+"' "
		_sQuery += "    AND SF2.F2_LOJA    = '01' "
		_sQuery += "    AND SF2.F2_EMISSAO BETWEEN '"+DTOS(dEdit13)+"' AND '"+DTOS(dEdit14)+"' "
		_sQuery += "    AND SF2.F2_TIPO    = 'N' " //TIPO DE NOTA NORMAL
		_sQUery += " ORDER BY SF2.F2_DOC "
		DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.F.)
		Do While !(cAliasTmp)->(Eof())
			
			nQtdLitr := 0
			
			IncProc("Exportando historico NF de Venda...")
			
			//EXPORTA A INFORMACAO DOS ITENS DAS NOTAS
			_aAreaQry2 := GetArea()
			cAliasTmp2 := GetNextAlias()
			_sQuery := ""
			_sQuery := " SELECT SD2.D2_COD, "
			_sQuery += "        SD2.D2_GRUPO, "
			_sQuery += "        SD2.D2_QUANT, "
			_sQuery += "        SD2.D2_PRCVEN, "
			_sQuery += "        SD2.D2_DESC, "
			_sQuery += "        SD2.D2_QTSEGUM "
			_sQuery += "   FROM "+RetSQLName("SD2")+" SD2 "
			_sQuery += "  WHERE SD2.D_E_L_E_T_ = '' "
			_sQuery += "    AND SD2.D2_FILIAL  = '"+xFilial("SD2")+"' "
			_sQuery += "    AND SD2.D2_DOC     = '"+(cAliasTmp)->F2_DOC+"' "
			_sQuery += "    AND SD2.D2_SERIE   = '"+(cAliasTmp)->F2_SERIE+"' "
			_sQuery += "    AND SD2.D2_CLIENTE = '"+(cAliasTmp)->F2_CLIENTE+"' "
			_sQuery += "    AND SD2.D2_LOJA    = '"+(cAliasTmp)->F2_LOJA+"' "
			DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp2,.T.,.F.)
			Do While !(cAliasTmp2)->(Eof())
				
				sLin2 := ""
				sLin2 += RIGHT((cAliasTmp)->F2_DOC,6)    	          //NUMERO DA NOTA FISCAL
				sLin2 += STRZERO(VAL((cAliasTmp2)->D2_COD),6) 	    //CODIGO DO PRODUTO
				sLin2 += (cAliasTmp2)->D2_GRUPO        	          //GRUPO DO PRODUTO
				sLin2 += STRZERO(((cAliasTmp2)->D2_QUANT)*100,5)    //QUANTIDADE
				sLin2 += STRZERO(((cAliasTmp2)->D2_PRCVEN)*100,7)   //PRECO DE VENDA
				sLin2 += STRZERO(((cAliasTmp2)->D2_DESC)*100,4)     //PERCENTUAL DE DESCONTO
				sLin2 += STRZERO(((cAliasTmp2)->D2_QTSEGUM)*1000,9) //LITRAGEM
				sLin2 += STRZERO(VAL((cAliasTmp)->F2_CLIENTE),8)    //CODIGO DO CLIENTE
				sLin2 += (cAliasTmp)->F2_EMISSAO                    //DATA DE EMISSAO
				sLin2 += CRLF 									          //Quebra de linha e retorno do carro
				
				fwrite(nHd2,sLin2,Len(sLin2))
				
				nQtdLitr := nQtdLitr + (cAliasTmp2)->D2_QTSEGUM
				
				(cAliasTmp2)->(DbSkip())
			End Do
			(cAliasTmp2)->(DbCloseArea())
			RestArea(_aArea)
			
			sLin := STRZERO(VAL((cAliasTmp)->F2_CLIENTE),8)   //CODIGO DO CLIENTE
			sLin += RIGHT((cAliasTmp)->F2_DOC,6)     	        //NUMERO DA NOTA FISCAL
			sLin += "000000"                                  //PEDIDO DO PDA
			sLin += (cAliasTmp)->F2_EMISSAO                   //DATA DE EMISSAO
			sLin += "000000000000000"                         //NUMERO DA ORDEM DE COMPRA DO CLIENTE
			sLin += "1"                                       //TIPO DA OPERACAO
			sLin += STRZERO(((cAliasTmp)->F2_VALFAT)*100,13)  //TOTAL DA NOTA
			sLin += STRZERO(((cAliasTmp)->F2_DESCONT)*100,9)  //TOTAL DE DESCONTOS
			sLin += STRZERO(((cAliasTmp)->F2_DESCCAB)*100,9)  //TOTAL DE INDENIZACOES
			sLin += STRZERO(((cAliasTmp)->F2_VALMERC)*100,13) //TOTAL DOS PRODUTOS
			sLin += "000000000"                               //TOTAL SUBSTITUICAO TRIBUTARIA
			sLin += STRZERO((nQtdLitr)*100,9)                 //LITRAGEM
			sLin += Iif(ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+(cAliasTmp)->F2_CLIENTE+"01","A1_PESSOA"))=="F","S","N") //FATURADA PARA PESSOA FISICA (S=SIM,N=NAO)
			sLin += "00000"                                   //QUANTIDADE EM ESTOQUE NO DIA DA VENDA
			sLin += CRLF                                     //Quebra de linha e retorno do carro
			
			fwrite(nHd1,sLin,Len(sLin))
			
			(cAliasTmp)->(DbSkip())
		End Do
		(cAliasTmp)->(DbCloseArea())
		RestArea(_aAreaQry)
		
	EndIf
	
Next _nX

fclose(nHd2)
fclose(nHd1)

RestArea(_aArea)

fclose(nHd2)
fclose(nHd1)

Return

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥FUNCAO QUE ZIPA OS ARQUIVOS GERADOS     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function _Zipa(_cVendedor)

Local aLista     := {}

aLista := DIRECTORY("C:\EXPORTA\"+Alltrim(_cVendedor)+"\*.*")

If len(aLista) > 0
	MsgRun("Aguarde... Compactando Arquivo(s)",,{||TrataArqs(_cVendedor)})
Else
	Alert("Nao ha arquivos a compactar na pasta do vendedor "+ALLTRIM(_cVendedor)+" !")
EndIf

Return

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥COMPACTA OS ARQUIVOS E APAGA DA PASTA PARA NAO HAVER PROBLEMAS COM A PROXIMA ≥
//≥GERACAO DE ARQUIVOS (REPLICAR OU IMPORTAR DOBRADO...)                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function TrataArqs(_cVendedor)

//2013  Local path       := "C:\Arquivos de Programas\7-zip\7za.exe"
Local path       := "C:\Arquivos de Programas\7-zip\7z.exe"
Local _sDirLoc   := "C:\EXPORTA\"+Alltrim(_cVendedor)+"\"
Local cFileOrg   := "C:\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"REM.ZIP"
//Local cFileDest  := "X:\ERP\PROTHEUS11\PROTHEUS_DATA\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"REM.ZIP"
Local cFileDest  := "X:\ERP\PROTHEUS12\PROTHEUS_DATA\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"REM.ZIP"
Local _sFileUp   := "\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"REM.ZIP"
Local _sComand   := path+SPACE(01)+"a -tzip"+SPACE(01)+cFileOrg+SPACE(01)+"C:\EXPORTA\"+Alltrim(_cVendedor)+"\*.txt"
Local _sTestCmd  := path+SPACE(01)+"t"      +SPACE(01)+cFileOrg+SPACE(01)+" *.txt"

//VERIFICA SE O 7ZIP ESTA INSTALADO
If (File(path))
	
	//EXECUTA COMPACTACAO MINIMIZADO
	WaitRun(_sComand,0)
	
	//EXECUTA TESTE DO ARQUIVO COMPACTADO
	WaitRun(_sTestCmd,0)
	
	//COPIA PARA A PASTA DE EXPORTACAO CASO EXISTA O ARQUIVO
	If File(cFileOrg)
		__COPYFILE(UPPER(ALLTRIM(cFileOrg)), UPPER(ALLTRIM(cFileDest)))
		//CPYT2S(UPPER(ALLTRIM(cFileOrg)), UPPER(ALLTRIM(cFileDest)))
	EndIf
	
	//AGUARDA A FINALIZACAO DA COPIA ANTES DE APAGAR
	InKey(20)
	
	//APAGA TODOS ARQUIVOS DA PASTA SE O COMPUTADOR TIVER O 7-ZIP INSTALADO
	AEVAL(DIRECTORY("C:\EXPORTA\"+Alltrim(_cVendedor)+"\*.TXT"), { |aFile| FERASE(_sDirLoc+aFile[1])})
Else
	MsgInfo("O Arquivo "+cFileOrg+" nao foi gerado. Verifique se o programa 7Zip esta instalado corretamente!")
EndIf

//ENVIA PARA O FTP
If (lCheckBx27)
	U__UpLoad(_sFileUp, ALLTRIM(_cVendedor))
EndIf

Return


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Relatorio para a imprimir os produtos gerados para cada vendedor       ∫±±
±±∫                                                                       ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function Rel_FPROD(cArqTrb2, _d1, _d2)

cString  := cArqTrb2
cDesc1   := "Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2   := "produtos gerados para cada vendedor "
cDesc3   := ""
tamanho  := "M"
aReturn  := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha   := {}
nLastKey := 0
cPerg    := Padr("RELPRD",Len(SX1->X1_GRUPO))
titulo   := "Produtos Gerados p/ Vendedor"
wnrel    := "Rel_fprod"
nomeprog := wnrel
nTipo    := 0
nLin     := 0
nTamNf   := 32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
EndIf

fErase(__RelDir + wnrel + '.##r')

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
EndIf

RptStatus({|| RptFProd(_d1, _d2)})

Return

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Funcao de impressao                                                    ∫±±
±±∫                                                                       ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function RptFProd(_d1, _d2)

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1
_codVnd := "######"

cabec1 := "CODIGO     DESCRICAO DO PRODUTO              QPALM    QEST     QPC  QVEN    QTNF"
cabec2 := "Periodo p/nf de venda: " + DTOC(_d1) +" ate " + DTOC(_d2)
li := 60
DbSelectArea(cArqTrb2)
(cArqTrb2)->(DbGoTop())
Do While !(cArqTrb2)->(Eof())
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf
	
	If _codVnd != (cArqTrb2)->cod_vend
		li++
		@ li, 000 psay "Produtos gerados para o vendedor: "+(cArqTrb2)->cod_vend picture "@!"
		_codVnd := (cArqTrb2)->cod_vend
		li++
	EndIf
	
	@ li, 000 psay (cArqTrb2)->trb_codpro             picture "@!"
	@ li, 012 PSAY LEFT((cArqTrb2)->trb_descri, 28)   picture "@!"
	@ li, 041 PSAY (cArqTrb2)->trb_qtdisp             picture "@E 999,999.99"
	@ li, 052 PSAY (cArqTrb2)->trb_qest               picture "@E 999,999"
	@ li, 060 PSAY (cArqTrb2)->trb_qpedc              picture "@E 999,999"
	@ li, 067 PSAY (cArqTrb2)->trb_qvend              picture "@E 99,999"
	@ li, 073 PSAY (cArqTrb2)->trb_qnota              picture "@E 9999,999"
	li++
	
	(cArqTrb2)->(DbSkip())
	
EndDo

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
EndIf

MS_FLUSH()

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±                       Funcoes Genericas                                ∫±±
±±∫                                                                       ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥FUNCAO QUE AJUSTA A META DOS VENDEDORES ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function aju_meta(_sVend, _dDtIni, _dDtFim)

	Local _aAreaQry  := {}
	Local _aAreaQry2 := {}
	Local cAliasTmp  := ""
	Local cAliasTmp2 := ""
	Local _sQuery    := ""
	Local _cMes      := RIGHT(_dDtIni,2)
	Local _cAno      := LEFT(_dDtIni,4)
	Local _dIni      := CTOD("01/"+_cMes+"/"+_cAno)
	Local _dFim      := LastDay(_dIni)

//TOTAL FATURADO - ALIMENTA A COLUNA DE METAS ATINGIDAS
	_aAreaQry := GetArea()
	cAliasTmp := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT SA1.A1_VEND, "
	_sQuery += "        SD2.D2_GRUPO AS GRUPO, "
//Troca_Segunda_Unidade
//_sQuery += "        SUM(SD2.D2_QTSEGUM) AS LITROS "
	_sQuery += "        SUM(ROUND(SD2.D2_QUANT*SB1.B1_DCONV,3)) AS LITROS "
	_sQuery += " FROM "+RetSqlName("SD2")+" SD2, "
	_sQuery += "      "+RetSqlName("SB1")+" SB1, "
	_sQuery += "      "+RetSqLName("SA1")+" SA1, "
	_sQuery += "      "+RetSqlName("SF4")+" SF4 "
	_sQuery += " WHERE SD2.D_E_L_E_T_ = '' "
	_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SF4.D_E_L_E_T_ = '' "
	_sQuery += "   AND SD2.D2_FILIAL  = '"+xFilial("SD2")+"' "
	_sQuery += "   AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery += "   AND SF4.F4_FILIAL  = '"+xFilial("SF4")+"' "
	_sQuery += "   AND SD2.D2_COD     = SB1.B1_COD "
	_sQuery += "   AND SD2.D2_CLIENTE = SA1.A1_COD "
	_sQuery += "   AND SD2.D2_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SD2.D2_TES     = SF4.F4_CODIGO "
	_sQuery += "   AND SF4.F4_CALCLIT = 'S' "
	_sQuery += "   AND SD2.D2_EMISSAO BETWEEN '"+DTOS(_dIni)+"' AND '"+DTOS(_dFim)+"' "
	_sQuery += "   AND SA1.A1_VEND    = '"+_sVend+"' "
	_sQuery += "   AND SB1.B1_GRUPO   BETWEEN '0001' AND '0007' "
	_sQuery += " GROUP BY SA1.A1_VEND, "
	_sQuery += "       SD2.D2_GRUPO "
	_sQuery += " ORDER BY SA1.A1_VEND, "
	_sQuery += "       SD2.D2_GRUPO "
	DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.f.)
	Do While !(cAliasTmp)->(Eof())
		DbSelectArea("SZN")
		DbSetOrder(1)
		If DbSeek(xFilial("SZN")+_cMes+_cAno+_sVend+(cAliasTmp)->grupo)
			RecLock("SZN",.F.)
			SZN->ZN_ATING := (cAliasTmp)->LITROS
			MsUnlock("SZN")
		EndIf
		(cAliasTmp)->(DbSkip())
	EndDo
	(cAliasTmp)->(DbCloseArea())
	RestArea(_aAreaQry)

//TOTAL DEVOLVIDO - ALIMENTA A COLUNA DE METAS ATINGIDAS
	_aAreaQry2 := GetArea()
	cAliasTmp2 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT SA3.A3_COD, "
	_sQuery += "        SD1.D1_GRUPO AS GRUPO, "
//Troca_Segunda_Unidade
//_sQuery += "        SUM(SD1.D1_QTSEGUM) AS DEVOLU "
	_sQuery += "        SUM(ROUND(SD1.D1_QUANT*B1_DCONV,3)) AS DEVOLU "
	_sQuery += " FROM "+RetSqlName("SD1")+" SD1, "
	_sQuery += "      "+RetSqlName("SA1")+" SA1, "
	_sQuery += "      "+RetSqlName("SB1")+" SB1, "
	_sQuery += "      "+RetSqlName("SA3")+" SA3 "
	_sQuery += " WHERE SD1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "   AND SB1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "   AND SA3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "   AND SD1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA3.D_E_L_E_T_ = '' "
	_sQuery += "   AND SD1.D1_FORNECE = SA1.A1_COD "
	_sQuery += "   AND SD1.D1_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SA1.A1_VEND    = SA3.A3_COD "
	_sQuery += "   AND SD1.D1_TIPO    = 'D' "
	_sQuery += "   AND SD1.D1_CF      = '1411' "
	_sQuery += "   AND SD1.D1_COD     = SB1.B1_COD "
	_sQuery += "   AND SD1.D1_LOCAL   = '01' "
	_sQuery += "   AND SD1.D1_DTDIGIT BETWEEN '"+DTOS(_dIni)+"' AND '"+DTOS(_dFim)+"' "
	_sQuery += "   AND SA1.A1_VEND    = '"+_sVend+"' "
	_sQuery += " GROUP BY SA3.A3_COD, "
	_sQuery += "       SD1.D1_GRUPO "
	_sQuery += " ORDER BY SA3.A3_COD, "
	_sQuery += "       SD1.D1_GRUPO "
	DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp2,.T.,.f.)
	Do While !(cAliasTmp2)->(Eof())
		DbSelectArea("SZN")
		DbSetOrder(1)
		If DbSeek(xFilial("SZN")+_cMes+_cAno+_sVend+(cAliasTmp2)->grupo)
			RecLock("SZN",.F.)
			SZN->ZN_ATING := SZN->ZN_ATING - (cAliasTmp2)->DEVOLU
			MsUnlock("SZN")
		EndIf
		(cAliasTmp2)->(DbSkip())
	EndDo
	(cAliasTmp2)->(DbCloseArea())
	RestArea(_aAreaQry2)

Return

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥FUNCAO QUE VERIFICA O STATUS DA BONIFICACAO DO CLIENTE ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function _bonifica (_param1, _param2)

	Local _aArea := GetArea()

	_sit    := "L"
	DbSelectArea("SZZ")
	DbSetOrder(2)
	DbSeek(xFilial("SZZ") + _param1 + _param2 )
	Do While !Eof() .and. xFilial("SZZ") + _param1 + _param2 == zz_filial + zz_cliente + zz_loja
		If month(ddatabase) == month(zz_dtbonif) .and. year(ddatabase) == year(zz_dtbonif)
			_sit := "B"
		EndIf
		DbSelectArea("SZZ")
		DbSkip()
	End Do

	RestArea(_aArea)

Return(_sit)

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥FUNCAO QUE CRIA TELA DE PARAMETROS PARA A EXPORTACAO  ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function GeraParam(aComboBx1,   cComboBx1,   aComboBx2,   cComboBx2,   cEdit1,      cEdit11,;
		cEdit12,     cEdit2,      cEdit3,      cEdit4,      cEdit5,      nEdit6,;
		nEdit7,      lCheckBx1,   lCheckBx10,  lCheckBx11,  lCheckBx12,  lCheckBx13,;
		lCheckBx14,  lCheckBx15,  lCheckBx16,  lCheckBx17,  lCheckBx18,  lCheckBx19,;
		lCheckBx2,   lCheckBx20,  lCheckBx21,  lCheckBx22,  lCheckBx23,  lCheckBx24,;
		lCheckBx25,  lCheckBx26,  lCheckBx27,  lCheckBx28,  lCheckBx4,   lCheckBx5,;
		lCheckBx6,   lCheckBx7,   lCheckBx8,   lCheckBx9,   dEdit13,     dEdit14)

// Variaveis Locais da Funcao
	Local oCheckBox1
	Local oCheckBox10
	Local oCheckBox11
	Local oCheckBox12
	Local oCheckBox13
	Local oCheckBox14
	Local oCheckBox15
	Local oCheckBox16
	Local oCheckBox17
	Local oCheckBox18
	Local oCheckBox19
	Local oCheckBox2
	Local oCheckBox20
	Local oCheckBox21
	Local oCheckBox22
	Local oCheckBox23
	Local oCheckBox24
	Local oCheckBox25
	Local oCheckBox26
	Local oCheckBox27
	Local oCheckBox28
	Local oCheckBox3
	Local oCheckBox4
	Local oCheckBox5
	Local oCheckBox6
	Local oCheckBox7
	Local oCheckBox8
	Local oCheckBox9
	Local oEdit1
	Local oEdit11
	Local oEdit12
	Local oEdit2
	Local oEdit3
	Local oEdit4
	Local oEdit5
	Local oEdit6
	Local oEdit7
	Local _lRet := .F.

// Variaveis da Funcao de Controle e GertArea/RestArea
	Local _aArea   		:= {}
	Local _aAlias  		:= {}

// Variaveis Private da Funcao
	Private _oDlg

// Variaveis que definem a Acao do Formulario
	Private VISUAL := .F.
	Private INCLUI := .F.
	Private ALTERA := .F.
	Private DELETA := .F.

	DEFINE MSDIALOG _oDlg TITLE "Selecao de Parametros" FROM 178,183 TO 665,985 PIXEL

// Cria as Groups do Sistema
	@ 133,273 TO 185,392 LABEL "Rotas" PIXEL OF _oDlg
	@ 194,292 TO 231,385 LABEL ""      PIXEL OF _oDlg

// Cria Componentes Padroes do Sistema
	@ 009, 004 Say "Lacres ->" Size 024,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 009, 094 CheckBox oCheckBox1 Var lCheckBx1 Prompt "Sim / N„o" Size  034,006 PIXEL OF _oDlg

	@ 009, 138 Say "Lista de PreÁo ->" Size  042,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 009, 227 CheckBox oCheckBox17 Var lCheckBx17 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 009, 271 Say "Ano / Mes Meta Produto - >" Size 068,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 009, 358 MsGet oEdit11 Var cEdit11 Picture "9999/99" Size 038,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 023, 004 Say "Clientes ->" Size 026,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 023, 094 CheckBox oCheckBox2 Var lCheckBx2 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg
	oCheckBox2:Disable()

	@ 023, 138 Say "Ano Litragem De:" Size 043,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 023, 227 MsGet oEdit1 Var cEdit1 Picture "9999" Size 033,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 023, 271 Say "Conserv / Indep / Vendedor ->" Size 075,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 023, 360 CheckBox oCheckBox26 Var lCheckBx26 Prompt "Sim / Nao" Size 034,006 PIXEL OF _oDlg
	oCheckBox26:Disable()

	@ 037, 004 Say "Produtos ->" Size 029,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 037, 094 CheckBox oCheckBox3 Var lCheckBx3 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 037, 138 Say "Ano Litragem Ate:" Size 044,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 037, 227 MsGet oEdit2 Var cEdit2 Picture "9999" Size 033,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 037, 271 Say "Bonificacoes ->" Size 038,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 037, 341 ComboBox cComboBx1 Items aComboBx1 Size 054,010 PIXEL OF _oDlg

	@ 051, 004 Say "Conservadoras ->" Size 043,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 051, 094 CheckBox oCheckBox4 Var lCheckBx4 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg
//oCheckBox4:Disable()

	@ 051, 138 Say "Contratos Clientes ->" Size 050,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 051, 227 CheckBox oCheckBox18 Var lCheckBx18 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 066, 004 Say "Indenizacoes ->" Size 039,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 066, 094 CheckBox oCheckBox5 Var lCheckBx5 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 066, 138 Say "Metas de Vendas ->" Size 049,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 066, 227 CheckBox oCheckBox19 Var lCheckBx19 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg
	oCheckBox19:Disable()

	@ 142, 281 ComboBox cComboBx2 On Change(_oDlg:Refresh(), _VldTela(@cComboBx2,@_oDlg,@cEdit12,@oEdit12)) Items aComboBx2 Size 106,010 PIXEL OF _oDlg

	@ 079, 004 Say "Titulos ->" Size 023,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 079, 094 CheckBox oCheckBox6 Var lCheckBx6 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg
	oCheckBox6:Disable()

	@ 079, 138 Say "Concorrentes ->" Size 039,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 079, 227 CheckBox oCheckBox20 Var lCheckBx20 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 162, 283 Say "Especifica ->" Size 032,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 161, 320 MsGet oEdit12 Var cEdit12 F3 "SA3" Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	oEdit12:Disable()

	@ 094, 004 Say "Grupos ->" Size 025,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 094, 094 CheckBox oCheckBox7 Var lCheckBx7 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 094, 138 Say "Produtos Inativos ->" Size 049,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 094, 227 CheckBox oCheckBox21 Var lCheckBx21 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 108, 004 Say "Roteiros ->" Size 027,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 108, 094 CheckBox oCheckBox8 Var lCheckBx8 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg
	oCheckBox8:Disable()

	@ 108, 138 Say "Dias N„o ⁄teis ->" Size 043,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 108, 227 CheckBox oCheckBox22 Var lCheckBx22 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 122, 138 Say "Ano/Mes Dias Nao Uteis ->" Size 067,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 122, 224 MsGet oEdit3 Var cEdit3 Picture "9999/99" Size 038,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 123, 004 Say "Litragem ->" Size 028,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 123, 094 CheckBox oCheckBox9 Var lCheckBx9 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 137, 004 Say "Condicao de Pagamento ->" Size 066,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 137, 094 CheckBox oCheckBox10 Var lCheckBx10 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 138, 138 Say "Clientes Excl. Concorrencia ->" Size 072,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 138, 227 CheckBox oCheckBox23 Var lCheckBx23 Prompt "Sim / Nao" Size 034,006 PIXEL OF _oDlg

	@ 151, 004 Say "Contatos ->" Size 029,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 151, 094 CheckBox oCheckBox11 Var lCheckBx11 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 151, 138 Say "Cliente X Concorrencia ->" Size 062,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 151, 227 CheckBox oCheckBox24 Var lCheckBx24 Prompt "Sim / Nao" Size 034,006 PIXEL OF _oDlg

	@ 165, 004 Say "Mensagens ->" Size 035,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 165, 094 CheckBox oCheckBox12 Var lCheckBx12 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 165, 138 Say "Ano / Mes Metas De:" Size 053,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 165, 224 MsGet oEdit4 Var cEdit4 Picture "9999/99" Size 038,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 180, 004 Say "Estados ->" Size 027,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 180, 094 CheckBox oCheckBox13 Var lCheckBx13 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 180, 138 Say "Ano / Mes Metas Ate:" Size 054,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 180, 224 MsGet oEdit5 Var cEdit5 Picture "9999/99" Size 038,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 195, 004 Say "Motivos ->" Size 026,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 195, 094 CheckBox oCheckBox14 Var lCheckBx14 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 195, 138 Say "Taxa de Juros Mes ->" Size 053,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 195, 227 MsGet oEdit6  Var nEdit6  Picture "@E 999.99" Valid(Positivo(nEdit6),If(nEdit6==0, .F., .T.));
		Size 033,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 210, 004 Say "Cons. Saldo Pedido de Compra ->" Size 081,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 210, 094 CheckBox oCheckBox15 Var lCheckBx15 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 210, 138 Say "Taxa de Multa Mes ->" Size 053,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 210, 229 MsGet oEdit7 Var nEdit7  Picture "@E 999.99" Valid(Positivo(nEdit7),If(nEdit7==0, .F., .T.));
		Size 033,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 226, 004 Say "Descricao Lista ->" Size 044,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 226, 094 CheckBox oCheckBox16 Var lCheckBx16 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 226, 138 Say "Metas Vendas de Produtos ->" Size 072,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 226, 227 CheckBox oCheckBox25 Var lCheckBx25 Prompt "Sim / Nao" Size 034,006 PIXEL OF _oDlg

	@ 051, 271 Say "Historico de Vendas De ->" Size 064,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 051, 350 MsGet oEdit13 Var dEdit13 Picture "@D" Valid(naoVazio(dEdit13)) Size 041, 008 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 066, 271 Say "Historico de Vendas Ate ->" Size 065,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 066, 350 MsGet oEdit14 Var dEdit14 Picture "@D" Valid(naoVazio(dEdit14)) Size 041, 008 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 081,271 Say "Envia para o FTP?" Size 046,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 081,360 CheckBox oCheckBox27 Var lCheckBx27 Prompt "Sim / N„o" Size 035,008 PIXEL OF _oDlg

	@ 094,272 Say "Gera Estoque Adicional?" Size 060,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 094,361 CheckBox oCheckBox28 Var lCheckBx28 Prompt "Sim / N„o" Size 035,008 PIXEL OF _oDlg

//define se sera todos ou uma rota definida
	DEFINE SBUTTON FROM 208,298 TYPE 2 ENABLE OF _oDlg ACTION (_lRet:=.F.,_oDlg:End()) //Cancelar
	DEFINE SBUTTON FROM 208,343 TYPE 1 ENABLE OF _oDlg ACTION (_lRet:=.T.,_oDlg:End()) //Ok

	ACTIVATE MSDIALOG _oDlg CENTERED

Return(_lRet)

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Funcao que apresenta janela para a informacao         ≥
//≥das datas para geraÁ„o de produto para os vendedores  ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function _GeraProd(_d1,_d2)

	Local _oDlg
	Local oEdit1
	Local oEdit2

	DEFINE MSDIALOG _oDlg TITLE "Data de Referencia para Produtos" FROM 321,372 TO 463,642 PIXEL
	@ 008,018 Say "Data Inicial" Size 028,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 025,018 Say "Data Final" Size 026,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 008,049 MsGet oEdit1 Var _d1 Picture "@D" Valid(naoVazio(_d1)) Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 024,049 MsGet oEdit2 Var _d2 Picture "@D" Valid(naoVazio(_d2)) Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 056,029 Button "OK" Size 037,012 Action(_oDlg:End()) PIXEL OF _oDlg
	ACTIVATE MSDIALOG _oDlg CENTERED

Return

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Funcao para validacao dos componentes da tela≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function _VldTela(cComboBx2, _oDlg, cEdit12, oEdit12)

	If cComboBx2 == "Rota Especifica"
		oEdit12:Disable()
		_oDlg:Refresh()
		@ 162, 283 Say "Especifica ->"                   Size 032,008 COLOR CLR_RED PIXEL OF _oDlg
		@ 161, 320 MsGet oEdit12 Var cEdit12 F3 "SA3" ;
			Valid(naovazio(cEdit12),ExistCpo("SA3",cEdit12)) Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	Else
		oEdit12:Disable()
	EndIf

Return

//Conservadoras
Static Function expLocal()
	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := fCreate(_sLocDef+'LOCAL.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT DISTINCT ZZ9_COD, ZZ9_DESCRI "
	_sQuery += "FROM "+RetSqlName("ZZ9")+" ZZ9 "
	_sQuery += "  WHERE ZZ9.ZZ9_FILIAL   = '"+xfilial("ZZ9")+"' "
	_sQuery += "  AND ZZ9.D_E_L_E_T_  = '' "
	_sQuery += " ORDER BY ZZ9.ZZ9_COD "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Processando Local. Conservadoras ..." +(cTmpAlias)->ZZ9_COD )

		sLin := PADR((cTmpAlias)->ZZ9_COD,3) //Codigo do Local
		sLin += PADR((cTmpAlias)->ZZ9_DESCRI,40) //Descricao do Local
		sLin += CRLF                                   //Quebra de linha e retorno

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return
