
#Include "Protheus.ch"
#Include "TBICONN.CH"
#Include "TOPCONN.CH"
#include "fileio.ch"
#include "tryexception.ch"
#DEFINE nPosCCotacao            1
#DEFINE nPosCComprador          2
#DEFINE nPosCCondicao_Pagamento 3
#DEFINE nPosDInicio_Cotacao     4
#DEFINE nPosDFim_Cotacao        5
#DEFINE nPosDValidade_Preco     6
#DEFINE nPosDEntrega            7
#DEFINE nPosDFiliais            8
#DEFINE nPosDCotacao            9
#DEFINE nPosNUsuario            10
#DEFINE nPosDObservacao         11
#DEFINE nPosaProdutos           12

#DEFINE nPos_aPrdIdSintese      1
#DEFINE nPos_aPrdCdComprador    2
#DEFINE nPos_aPrdDsComprador    3
#DEFINE nPos_aPrdUnComprador    4
#DEFINE nPos_aPrdComplementar   5
#DEFINE nPos_aPrdQtdTotal       6



//  aMedPdCt - Array (a posicao 12) 
//     1   xId_Produto_Sintese,    
//     2   xCd_Produto_Comprador,
//     3   xDs_Produto_Comprador,
//     4   xDs_Unidade_Compra,
//     5   xDs_Complementar,
//     6   xQt_Produto_Total})

//----------------------------
//FS103WS - Leef Assis - Usando somente uma array passada.
//FS103WS - MedLive - Felipe, baseado no
//FB103WS - TRS - Alisson R. Teles - Data ?03/06/15
//Download de cotações.
//Manutenção e otimizações
//Leef - Assis 03/2023
//----------------------------

// 			aMedCota:={}
// 			For nCot:=1 to Len(aChildren)
// 				xVCd_Cotacao              :=aCota[nPosCCotacao,3]               // 1
// 				xVCd_Comprador            :=aCota[nPosCComprador,3]             // 2
// 				xVCd_Condicao_Pagamento   :=aCota[nPosCCondicao_Pagamento,3]    // 3
// 				xVDt_Inicio_Cotacao       :=aCota[nPosDInicio_Cotacao,3]        // 4
// 				xVDt_Fim_Cotacao          :=aCota[nPosDFim_Cotacao,3]           // 5
// 				xVDt_Validade_Preco       :=aCota[nPosDValidade_Preco,3]        // 6
// 				xVDs_Entrega              :=aCota[nPosDEntrega,3]               // 7
// 				xVDs_Filiais              :=aCota[nPosDFiliais,3]               // 8
// 				xVDs_Cotacao              :=aCota[nPosDCotacao,3]               // 9
// 				xVNm_Usuario              :=aCota[nPosNUsuario,3]               // 10
// 				xVDs_Observacao           :=aCota[nPosDObservacao,3]            // 11
// 				aMedPdCt:={}
// 				For nPrdCot:= 1 to len(aPrdCot)
// 					xId_Produto_Sintese     :=aItemCot[1,3]
// 					xCd_Produto_Comprador   :=aItemCot[2,3]
// 					xDs_Produto_Comprador   :=aItemCot[3,3]
// 					xDs_Unidade_Compra      :=aItemCot[4,3]
// 					xDs_Complementar        :=aItemCot[5,3]
// 					xQt_Produto_Total       :=aItemCot[6,3]
// 					aadd(aMedPdCt,{xId_Produto_Sintese,xCd_Produto_Comprador,xDs_Produto_Comprador,xDs_Unidade_Compra,xDs_Complementar,xQt_Produto_Total})
// 				Next
// 				AADD(aMedCota,{xVCd_Cotacao,xVCd_Comprador,xVCd_Condicao_Pagamento,xVDt_Inicio_Cotacao,;
//                                 1            2              3                       4
//                  xVDt_Fim_Cotacao,xVDt_Validade_Preco,xVDs_Entrega,;
//                      5                6                   7 
// 					xVDs_Filiais,xVDs_Cotacao,xVNm_Usuario,xVDs_Observacao,aMedPdCt})
//                      8            9            10               11          12 

User Function FS103WS(aCotArr,lAuto)
	Local aTRB     := GetArea()
	Local bError    := ErrorBlock( { |oError| trataErro( oError ) } )
	Local aITCot    := Nil
	Local cError  := ""
	Local cWarning := ""
	Local lGrava    := .T.
	Local cCliente  := ""
	Local cLoja     := ""
	Local cCGC      := ""
	Local cNome     := ""
	Local cTipo     := ""
	Local cStatus   := "1"
	local _ny
	local _nx
	local ca1rauto  :=""
	Local lfufrauto :=alltrim(getmv("LF_UFRAUTO"))  // ufs habilitadas para resposta automatica.
	Private n := 1
	Private lSoma     := .T.
	Private lContinua := .F.
	PRIVATE FILSB1 :=XFILIAL("SB1")
	PRIVATE FILSB5 :=XFILIAL("SB5")
	PRIVATE FILSA1 :=XFILIAL("SA1")
	Private nTsVenc:=getmv("LF_TSVENC")
	Private cTmbrAPICt   :='S'
	default _xDate    := date()
	default _xTime    := time()
	default lAuto     := .T.
	// -- faz parse no xml recebido
	BEGIN SEQUENCE

		dbselectarea("SZ7")
		lTsVenc:=(fieldpos("Z7_TSVENC")>0)
		u_lfconout("Serao tratadas "+alltrim(str(len(aCotArr)))+" cotacoes")
		for _nx:= 1 to len(aCotArr)
			cCodSintese := PADR(allTrim(aCotArr[_nx,nPosCCotacao]),10)
			// -- guarda cgc do possivel cliente
			cCGC :=u_onlyNb(aCotArr[_nx,nPosCComprador])
			cDataFim:=left(aCotArr[_nx,nPosDFim_Cotacao],10)
			cHoraFim:=right(aCotArr[_nx,nPosDFim_Cotacao],8)
			aITCot := aCotArr[_nx,nPosaProdutos]
			if aITCot != Nil
				lGrava := .T.
				//-- codigo de cotacao bionexo
				dbSelectArea("SZ7")
				dbSetorder(3) // FILIAL + CODBION
				if DBSeek( xFilial('SZ7') + cCodSintese+cTmbrAPICt)
					// -- se data e hora diferente entao altera
					lSoma := .F.
					if DTOC(SZ7->Z7_DTVENC) + ALLTRIM(SZ7->Z7_HRVENC) != cDataFim+cHoraFim
						lContinua := rlock()
						RecLock("SZ7", .F.)
						SZ7->Z7_DTVENC := CtoD(cDataFim)
						SZ7->Z7_HRVENC := cHoraFim
						if lTsVenc
							SZ7->Z7_TSVENC := u_TSDTVEN(ctod(cDataFim), cHoraFim, nTsVenc )
						endif
						MsUnlock()
						msUnlockAll()
						u_lfconout("Cotacao (S) "+str(_nx,5,0)+ " : "+cCodSintese+" Atualizada")
					else
						u_lfconout("Cotacao "+str(_nx,5,0)+" : "+cCodSintese+" NAO ATUALIZADA")
					endif
					// -- nao perminte a gravacao pois sera alteracao e nao inclusao de cotacao
					lGrava := .F.
				else
					cCodCot := GetSxeNum("SZ7" ,"Z7_COD")
					lSoma := .T.
				endif
				//
				ca1rauto:=""
				//
				Begin Transaction
					if lGrava
						u_lfconout("Inicio inclusao cotacao Sintese "+cCodSintese+" com numero "+cCodCot)
						// -- posiciona no cadastro de cliente
						dbSelectArea("SA1")
						dbSetOrder(3)
						// -- se nao encontrar em cadastro de cliente procura em cadastro de prospect
						dbselectarea("SA1")
						if ! DBSeek( xFilial("SA1")+ allTrim(cCGC))
							if !u_FB104WS(cCgc,@cCliente,@cLoja)
								u_lfconout("Falhou no FB104WS (return)")
								return
							endif
							dbselectarea("SUS")   // CH 52426 MACHADO 12/03/21 - forca posicionamento e validacao do prospect
							dbsetorder(4)         // filial+cgc
							dbseek(xFilial("SUS")+cCgc)
							if found()
								cCliente := SUS->US_COD
								cLoja    := SUS->US_LOJA
								cCGC     := SUS->US_CGC
								cNome    := SUS->US_NOME
								cTipo    := "P"
								cEstado  := SUS->US_EST
								ca1rauto := "SIM"  // todo prospect tem resposta automatica.
								if empty(cEstado)
									u_lfconout("Prospect com UF em branco CNPJ="+cCgc+" Cotacao="+cCodCot)
								Endif
							else
								u_lfconout("Prospect CNPJ="+cCgc+" Nao localizado Cotacao="+cCodCot)
								return
							endif
						else
							cCliente := SA1->A1_COD
							cLoja    := SA1->A1_LOJA
							cCGC     := SA1->A1_CGC
							cNome    := SA1->A1_NOME
							cTipo    := "C"
							cEstado  := SA1->A1_EST
							ca1rauto := SA1->A1_RAUTO
						endif
						//
						if !empty(lfufrauto)
							ca1rauto := if(cEstado$lfufrauto,"SIM","NAO")  // 30/08/22
						endif
						//
						nFatMin  := 0
						_cTpFrete:= ""
						Z7PRZENTR:= 2  // CH 52426 MACHADO 23/02/21
						// -- rotina de faturamento minimo
						dbselectarea("SZ3")
						if DBSeek(xFilial("SZ3")+ cEstado)
							nFatMin  := SZ3->Z3_VLRMIN
							_cTpFrete:= SZ3->Z3_TPFRETE
							Z7PRZENTR:= SZ3->Z3_PRZENTR
						endIf
						dbSelectArea("SZ7")
						RecLock('SZ7', .T.)   // SZ7
						SZ7->Z7_FILIAL  := xFilial("SZ7")   // machado 07/06/21 08:01
						SZ7->Z7_COD     := cCodCot
						SZ7->Z7_CODBION := cCodSintese     // -- codigo bionexo
						SZ7->Z7_DESBION := aCotArr[_nx,nPosDCotacao]    // -- Titulo Pdc
						SZ7->Z7_DTVENC  := ctod(cDataFim) // -- Data de Vencimento
						SZ7->Z7_HRVENC  := cHoraFim   // -- Hora de Vencimento
						if lTsVenc
							SZ7->Z7_TSVENC  := u_TSDTVEN(ctod(cDataFim), cHoraFim, nTsVenc )
						endif
						SZ7->Z7_TPCLIEN := cTipo
						SZ7->Z7_CLIENTE := cCliente
						SZ7->Z7_LOJA    := cLoja
						SZ7->Z7_UFCLI   := cEstado
						SZ7->Z7_HOSPNOM := ' '//  oCabecalho:_Nome_Hospital:TEXT  // -- Hospital Nome
						SZ7->Z7_HOSCNPJ := cCGC                              // -- Hospital cnpj
						SZ7->Z7_CONTATO := '' // oCabecalho:_Contato:TEXT    // -- Contato
						SZ7->Z7_CODPAG  := '' // oCabecalho:_Id_Forma_Pagamento:TEXT // -- Condicao de pagamento
						SZ7->Z7_DESCPAG := aCotArr[_nx,nPosCCondicao_Pagamento]  // -- Condicao de pagamento
						SZ7->Z7_OBSBIO  := aCotArr[_nx,nPosDObservacao]   // -- Observacao
						SZ7->Z7_TERMO   := ""
						SZ7->Z7_VALIDAD := SZ9->Z9_DVALID
						SZ7->Z7_FATMIN  := nFatMin
						SZ7->Z7_FRETE   := _cTpFrete
						SZ7->Z7_COND    := SZ1->Z1_CODPAG
						SZ7->Z7_PRZENTR := Z7PRZENTR    // CH 51426 MACHADO 23/02/21
						SZ7->Z7_TIMBRE  :=dtos(date())+left(time(),5)+if(isBlind()," S"," M")      //  machado 16/07/19   yyyymmddhh:mm S
						SZ7->Z7_PROMO   :="X"  // marca cotações integradas usando faixa (03/10/19)
						SZ7->Z7_ORIGEM  :=cTmbrAPICt
						MSUnlock()
						// -- varre informacoes de itens
						u_lfconout("SZ7 gravada Cotacao "+sz7->z7_cod)
						if len(aITCot)==0
							u_lfconout("Sem itens pra incluir")
						endif
						niteminc:=0
//  aMedPdCt - Array (a posicao 12) 
//  nPos_aPrdIdSintese      1
//  nPos_aPrdCdComprador    2
//  nPos_aPrdDsComprador    3
//  nPos_aPrdUnComprador    4
//  nPos_aPrdComplementar   5
//  nPos_aPrdQtdTotal       6
						for _nY := 1 to len(aITCot)
							_cProd:= '' // aITCot[_nY,nPos_aPrdCdComprador] // xCd_Produto_Comprador
							_cDesc:= '' // aITCot[_nY,nPos_aPrdDsComprador]    // xDs_Produto_Comprador
							_cUM  := '' // aITCot[_nY,nPos_aPrdUnComprador]    // xDs_Unidade_Compra
							_nQuant:= val(CVALTOCHAR( aITCot[_nY,nPos_aPrdQtdTotal] )) // xQt_Produto_Total
							_nPreco:= 0
							// -- se encontrar classe e subclasse, busca produto senao gera com produto pendente
							if u_getClScl(cCGC, aITCot[_nY,nPos_aPrdCdComprador],cTmbrAPICt)
								_cProd  := ""
								_cDesc  := ""
								_cUM    := ""
								_cClasse    := SZ6->Z6_CLASSE
								_cSubClasse := SZ6->Z6_SUBCLAS
								// -- chama rotina de melhor preco para valor
								if len((_aProd := u_FB107FAT(_cClasse,_cSubClasse,_nQuant,cCgc, cTmbrAPICt )))>0
									//================================
									// Leef - Machado - 30/09/19 - chamado 43228
									// ver tambem fb108fat
									// o fb107fat ja retorna o valor mais baixo dentre os itens da mesma classe do cotado
									// no entando usa a faixa E fixa. A solicitação pede que ofereça o preço de acordo com a faixa do cliente
									// variaveis utilizadas pelo calcvals()
									filsb1    :=xfilial("SB1")
									filsa1    :=xfilial("SA1")
									filz07    :=xfilial("Z07")
									MVESTICM  :=getmv("MV_ESTICM")
									nbPrUniVen:=0
									nBPrEsp   :=0
									cbcodite  :=_aProd[01]
									enter     :=CHR(13)+CHR(10)
									NBQUANTID :=0
									//                    1       2      3     4  5  6  7  8      9          10     11      12      13       14    15          16
									//array de retorno sugerido,minimo,maximo, A ,B ,C ,D ,E , FAIXACLI  , INIFX, anvisa, cforcaa, margem, prcesp, b1_mprcmin, b1_cod
									//                    n       n      n     n  n  n  n  n   A1_CLASVEN    n     n        C       n         n    n           c
									// o calcval() me retorna o preço sugerido para a faixa do cliente.
									aFxPrecos:=u_calcvals(.t., .f., CBCODITE,cCliente,cLoja, cTipo, cEstado)    // ver t11.prw
									_aProd[04]:=afxprecos[1]
									//================================
									_cProd := _aProd[1]
									_cDesc := _aProd[2]
									_cUM   := _aProd[3]
									_nPreco:= _aProd[4]
								else
									cStatus:= "1"
									u_lfconout("FB107FAT retornou ZERO para Classe="+_cClasse+" SubClasse="+_cSubClasse+" CNPJ="+cCgc)
								endif
							else
								u_lfconout("Sem Classe/Sub Classe para CNPJ="+cCGC+" Produto="+aITCot[_nY,nPos_aPrdCdComprador])
								cStatus:= "1"
							endif
							if lGrava
								DBSELECTAREA("SB1")
								DBSETORDER(1)
								DBSEEK(FILSB1+_cProd)
								//
								DBSELECTAREA("SB5")
								DBSETORDER(1)
								DBSEEK(FILSB5+_cProd)
								//
								DBSELECTAREA("SA1")
								DBSETORDER(1)
								DBSEEK(FILSA1+cCliente+cLoja)
								vmplucro:=U_FB904TMK( "FB103WS", "1", 1, _cProd, _nPreco, _nQuant, NIL, Date(), cCliente, cLoja )
								// -- grava tabela ("SZ8")
								IF _nQuant>9999999   // valor maximo do campo 9999999.9999  // 08/06/2022
									u_lfconout(replicate("*",40))
									u_lfconout("ITEM IGNORADO - NAO IMPORTADO PARA SZ8")
									u_lfconout("Codigo....: "+aITCot[_nY,nPos_aPrdCdComprador])
									u_lfconout("Descricao.: "+aITCot[_nY,nPos_aPrdDsComprador])
									u_lfconout("Quantidade: "+aITCot[_nY,nPos_aPrdQtdTotal]   )
									u_lfconout("Classe....: "+_cClasse )
									u_lfconout("SubClasse.: "+_cSubClasse )
									u_lfconout("Cod ML....: "+_cProd)
									u_lfconout("Desc ML...: "+_cDesc)
									u_lfconout(replicate("*",40))
								else
									dbselectarea("SZ8")   //SZ8
									RecLock("SZ8",.T.)
									SZ8->Z8_FILIAL   := xFilial("SZ8")
									SZ8->Z8_COD      := SZ7->Z7_COD  			//-- cod. cotacao
									SZ8->Z8_SEQ      := STRZERO(_nY,TamSX3("Z8_SEQ")[01])
									SZ8->Z8_PRODBIO  := aITCot[_nY,nPos_aPrdIdSintese]   		//-- cod. prod. do comprador (cliente)
									SZ8->Z8_DESCBIO  := aITCot[_nY,nPos_aPrdDsComprador]  			//-- campo MEMO
									SZ8->Z8_PRODOBS :=  aITCot[_nY,nPos_aPrdComplementar]   			//-- campo MEMO
									SZ8->Z8_CODART   := aITCot[_nY,nPos_aPrdCdComprador]
									SZ8->Z8_PROD     := _cProd                  //-- cod. prod. medilar
									SZ8->Z8_DESC     := _cDesc                  //-- descri. prod. medilar
									SZ8->Z8_QUANT    := _nQuant                 //-- quantidade
									SZ8->Z8_PRCUNIT  := _nPreco                 //-- PRECO unitario
									SZ8->Z8_TOTAL    := _nQuant * _nPreco       //-- PRECO total
									SZ8->Z8_UM       := _cUM                    //-- unidade de medida
									SZ8->Z8_UMBIO    := left( aITCot[_nY,nPos_aPrdUnComprador],3)             //-- unidade de medida bionexo
									SZ8->Z8_MARCA    := ''                      // oItem:_Marca_Favorita:TEXT   //-- marca do produto
									SZ8->Z8_MPLUCRO  := vmplucro
									SZ8->Z8_ROBO     := if(ca1rauto=="SIM",SB5->B5_RAUTO,"")
									MSUnlock()
									niteminc:=niteminc+1
								endif
							endIf
						next _nY
						if niteminc==0
							u_lfconout("Inclusao de itens FALHOU para cotacao "+sz7->z7_cod)
						else
							u_lfconout("Inclusao de itens OK para cotacao "+sz7->z7_cod)
						endif
						if lSoma
							ConfirmSX8()
						endif
						// -- grava status da cotacao
						dbselectarea('SZ7')
						RecLock('SZ7',.F.)
						SZ7->Z7_STATUS := "1"  // cStatus   // -- marca cotacao como manual
						SZ7->Z7_IMPORT := "S"
						SZ7->Z7_UPLOAD := "N"
						MsUnlock()
					endif
				End Transaction
			endif
		Next
	END SEQUENCE
	if lAuto
		// -- atualiza com ultima data de execucao
		putMV('MV_SINTM',dToc(_xDate)+';'+_xTime+';'+'00:05:00')
	endif
	ErrorBlock(bError)
	dbselectarea("SZ7")
	dbCloseArea()
	dbselectarea("SZ8")
	dbCloseArea()
	RestArea(aTRB)
Return Nil
//*********************************************
Static Function trataErro(oErro)   // -- funcao de tratamento de erro
	u_lfconout('erro erro erro')
	u_lfconout(oErro:Description)
	DISARMTRANSACTION()
	// -- desfaz codigo automatico
	if lSoma
		ConfirmSX8()
	endif
	lGrava := .F.
	//grvMVTime()
	BREAK
Return Nil
//*********************************************

