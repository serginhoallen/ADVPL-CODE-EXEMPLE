#Include "rwmake.ch"

User Function IPS001()

//Ultimas alteracoes em 14/12/17-   Incluir mensagem da nota de entrada nos dados adicionais da nota- Copia do programa
//                                  na pasta copias  anteriores- PAOLA   XMenNota
// Ultima Alteracao em 15.01.08   - Ao inves de informar de iniciar na posicao 46 nas mensagens de lacre e laudo a segunda linha deveria
//                                  ser na 46 .
// Ultima Alteracao em 03.03.08   - Na impressao quando o mesmo produto tem mais de um item o valor unitario esta duplicando, efetuarei o acerto hoje. PAOLA
// Ultima Alteracao em 09.03.09   - Na impressao da nota,imprimir a descricao do pedido de vendas ao inves do cadastro do produto

Private xCLASFIS     := {}
Private xOpcional    := {}
Private nContItem    := 0
Private nContJK      := 0
Private	 nForms       := 0
Private	 nDuplForms   := 0
Private nVezes       := 0
Private ImpDup       := .T.
Private nUltimo      := 0
Private nFolhas      := 0
Private aServicos    := {} // Servicos
Private nScan        := 0
Private nServicos    := 0
Private nXX          := 0
Private nMercServ    := 0
Private cDescServico := ""
Private cPedItem     := ""

// Fim Variaveis MultIformulario

SetPrvt("CBTXT,CBCONT,NORDEM,ALFA,Z,M")
SetPrvt("TAMANHO,LIMITE,TITULO,CDESC1,CDESC2,CDESC3")
SetPrvt("CNATUREZA,ARETURN,NOMEPROG,CPERG,NLASTKEY,LCONTINUA")
SetPrvt("NLIN,WNREL,NTAMNF,CSTRING,CPEDANT,NLININI")
SetPrvt("XNUM_NF,XSERIE,XEMISSAO,XTOT_FAT,XLOJA,XFRETE")
SetPrvt("XSEGURO,XBASE_ICMS,XBASE_IPI,XVALOR_ICMS,XICMS_RET,XVALOR_IPI")
SetPrvt("XVALOR_MERC,XNUM_DUPLIC,XCOND_PAG,XPBRUTO,XPLIQUI,XTIPO")
SetPrvt("XESPECIE,XVOLUME,XC5_VOLUME,XVEND1,XVALORDESC,CPEDATU,CITEMATU")
SetPrvt("XPED_VEND,XITEM_PED,XNUM_NFDV,XPREF_DV,XICMS,XCOD_PRO")
SetPrvt("XQTD_PRO,XPRE_UNI,XPRE_TAB,XIPI,XVAL_IPI,XDESC")
SetPrvt("XVAL_DESC,XVAL_MERC,XTES,XCFITEM,XICMSOL,XICM_PROD")
SetPrvt("XDESC_ZFM,XPESO_PRO,XPESO_UNIT,XDESCRICAO,XUNID_PRO,XCOD_TRIB")
SetPrvt("XMEN_TRIB,XCOD_FIS,XCLAS_FIS,XMEN_POS,XISS,XTIPO_PRO")
SetPrvt("XLUCRO,XCLFISCAL,XPESO_LIQ,XGRUPO,XLOCPAD,")
SetPrvt("I,NPELEM,_CLASFIS,NPTESTE,XPESO_LIQUID,XLOCALIZA")
SetPrvt("XPED,XPESO_BRUTO,XP_LIQ_PED,XCLIENTE,XTIPO_CLI,XCOD_MENS,XTES_FIS,XTES_NOT")
SetPrvt("XMENSAGEM,XTPFRETE,XCONDPAG,XCOD_VEND,XDESC_NF,XMSGNF")
SetPrvt("XDESC_PAG,XPED_CLI,XDESC_PRO,XPED_REP,J,W_QTDENT")
SetPrvt("W_CHAB2,W_RECC6,XCOD_CLI,XNOME_CLI,XEND_CLI,XBAIRRO")
SetPrvt("XCEP_CLI,XCOB_CLI,XREC_CLI,XMUN_CLI,XEST_CLI,XCGC_CLI")
SetPrvt("XINSC_CLI,XTRAN_CLI,XTEL_CLI,XFAX_CLI,XSUFRAMA,XCALCSUF")
SetPrvt("XENDENT,XMUNENT,XUFENT,XCEPENT,ZFRANCA,XVENDEDOR")
SetPrvt("XBSICMRET,XNOME_TRANSP,XEND_TRANSP,XMUN_TRANSP,XEST_TRANSP,XVIA_TRANSP,xIE_TRANSP")
SetPrvt("XCGC_TRANSP,XTEL_TRANSP,XPARC_DUP,XVENC_DUP,XVALOR_DUP,XDUPLICATAS")
SetPrvt("XNATUREZA,XMSGCF,N,XFORNECE,XNFORI,XPEDIDO")
SetPrvt("XPESOPROD,XFAX,NOPC,CCOR,NTAMDET,XB_ICMS_SOL")
SetPrvt("XV_ICMS_SOL,MITEM,L1,L2,T,AC_MERC,cL3,cL4,cL5")
SetPrvt("AC_QUAN,AC_ISS,AC_MERC2,AC_QUAN2,AC_ISS2,NCONT")
SetPrvt("NCOL,NTAMOBS,XMENSAGEMM,NAJUSTE,BB,ECI,XTIP_CON")
SetPrvt("VEZ,CMENISO,zMensagem,zMSGNF,xVALCSLL,xVALPIS,xVALCOFI,XTESMEN,")


/*Parametros
mv_par01             // Da Nota Fiscal
mv_par02             // Ate a Nota Fiscal
mv_par03             // Da Serie
mv_par04             // Nota Fiscal de Entrada/Saida
Mv_Par05             // Cliente/Fornecedor
*/

CbTxt  		:= CbCont := cDesc2 := cNatureza := ""
nOrdem 		:= nLin := Alfa := Z := M := nLastKey := 0
tamanho		:= "M"
limite 		:= 225
titulo 		:= PadC("Nota Fiscal - Nfiscal",74)
cDesc1 		:= PadC("Este programa ira emitir a Nota Fiscal de Entrada/Saida",74)
cDesc3 		:= PadC("da Nfiscal",74)
aReturn  	:= { "Especial", 1,"Administracao", 1, 2, 1,"",1 }
nomeprog 	:= "nfiscal"
cPerg    	:= PADR("IPS001",10)
lContinua	:= .T.
wnrel    	:= "IPS001"
nTamNf      := 75 // Tamanho do Formulario de Nota Fiscal(em Linhas) - Apenas Informativo
cString     := "SF2"

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.T.)

If nLastKey == 27
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
EndIf

VerImp()

Processa({|| RptDetail()})

Return

/*
-------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------
*/

Static Function RptDetail()

If mv_par04 == 2
	DbSelectArea("SF2")                // * Cabecalho da Nota Fiscal Saida
	DbSetOrder(1)
	DbSeek(xFilial("SF2")+mv_par01+mv_par03,.t.)
	DbSelectArea("SD2")                // * Itens de Venda da Nota Fiscal
	DbSetOrder(3)
	DbSeek(xFilial("SD2")+mv_par01+mv_par03)
	cPedant := SD2->D2_PEDIDO
Else
	DbSelectArea("SF1")                // * Cabecalho da Nota Fiscal Entrada
	DbSetOrder(1)
	DbSeek(xFilial("SF1")+mv_par01+mv_par03,.t.)
	DbSelectArea("SD1")                // * Itens da Nota Fiscal de Entrada
	DbSetOrder(3)
EndIf
// Inicializa  regua de impressao
ProcRegua(1 + (Val(mv_par02)-Val(mv_par01)))

// NF DE SAIDA
If mv_par04 == 2
	DbSelectArea("SF2")
	Do While !eof() .and. SF2->F2_DOC >= mv_par01 .and. SF2->F2_DOC <= mv_par02 .and. lContinua
		If SF2->F2_SERIE # mv_par03     // Se a Serie do Arquivo for DIferente
			DbSkip()                    // do Parametro Informado !!!
			Loop
		EndIf
		nLinIni :=nLin                         // Linha Inicial da Impressao
		// Inicio de Levantamento dos Dados da Nota Fiscal
		// Cabecalho da Nota Fiscal
		xNUM_NF     :=SF2->F2_DOC             // Numero
		xSERIE      :=SF2->F2_SERIE           // Serie
		xEMISSAO    :=SF2->F2_EMISSAO         // Data de Emissao
		xTOT_FAT    :=SF2->F2_VALFAT          // Valor Total da Fatura
		If xTOT_FAT == 0
			xTOT_FAT := SF2->F2_VALMERC+SF2->F2_VALIPI+SF2->F2_SEGURO+SF2->F2_FRETE
		EndIf
		xCLIENTE    :=SF2->F2_CLIENTE         // Codigo do Cliente
		xLOJA       :=SF2->F2_LOJA            // Loja do Cliente
		xFRETE      :=SF2->F2_FRETE           // Frete
		xSEGURO     :=SF2->F2_SEGURO          // Seguro
		xBASE_ICMS  :=SF2->F2_BASEICM         // Base   do ICMS
		xBASE_IPI   :=SF2->F2_BASEIPI         // Base   do IPI
		xVALOR_ICMS :=SF2->F2_VALICM          // Valor  do ICMS
		xBSICMRET   :=SF2->F2_BRICMS          // BASE   do ICMS Retido
		xICMS_RET   :=SF2->F2_ICMSRET         // Valor  do ICMS Retido
		xVALOR_IPI  :=SF2->F2_VALIPI          // Valor  do IPI
		xVALOR_MERC :=SF2->F2_VALMERC         // Valor  da Mercadoria
		xNUM_DUPLIC :=SF2->F2_DUPL            // Numero da Duplicata
		xCOND_PAG   :=SF2->F2_COND            // Condicao de Pagamento
		xPBRUTO     :=SF2->F2_PBRUTO          // Peso Bruto
		xPLIQUI     :=SF2->F2_PLIQUI          // Peso Liquido
		xQtde       :=0   // quantidade total da nf
		xTIPO       :=SF2->F2_TIPO            // Tipo do Cliente
		xESPECIE    :=SF2->F2_ESPECI1         // Especie 1 no Pedido
		xVOLUME     :=SF2->F2_VOLUME1         // Volume 1 no Pedido
		xVEND1      :=SF2->F2_VEND1           // Cod. do vendedor
		xVALORDESC  :=SF2->F2_DESCONT         // Desconto Total (ZF Manaus + Descontos Normais)
		xVALCSLL    :=SF2->F2_VALCSLL         // CSLL  -08/03/04 CFE MP 135
		xVALPIS     :=SF2->F2_VALPIS          // PIS
		xVALCOFI    :=SF2->F2_VALCOFI         // COFINS
		
		// Variaveis para controle de nf multIformulario
		
		nContItem := 0
		nContJK   := 0
		nForms    := 0
		
		// Fim Variaveis para controle de nf multIformulario
		
		DbSelectArea("SB1")                     // * Desc. Generica do Produto
		DbSetOrder(1)
		DbSelectArea("SD2")                   // * Itens de Venda da N.F.
		DbSetOrder(3)
		DbSeek(xFilial("SD2")+xNUM_NF+xSERIE)
		cPedAtu := SD2->D2_PEDIDO
		cItemAtu := SD2->D2_ITEMPV
		xPED_VEND:={}                         // Numero do Pedido de Venda
		xITEM_PED:={}                         // Numero do Item do Pedido de Venda
		xNUM_NFDV:={}                         // nUMERO QUANDO HOUVER DEVOLUCAO
		xPREF_DV :={}                         // Serie  quando houver devolucao
		xICMS    :={}                         // Porcentagem do ICMS
		xCOD_PRO :={}                         // Codigo  do Produto
		xQTD_PRO :={}                         // Peso/Quantidade do Produto
		xPRE_UNI :={}                         // Preco Unitario de Venda
		xPRE_TAB :={}                         // Preco Unitario de Tabela
		xIPI     :={}                         // Porcentagem do IPI
		xVAL_IPI :={}                         // Valor do IPI
		xDESC    :={}                         // Desconto por Item
		xVAL_DESC:={}                         // Valor do Desconto
		xVAL_MERC:={}                         // Valor da Mercadoria
		xTES     :={}                         // TES
		xCFITEM  :={}                         // ClassIficacao quanto natureza da Operacao
		xICMSOL  :={}                         // Base do ICMS Solidario
		xICM_PROD:={}                         // ICMS do Produto
		xDESC_ZFM:=0                          // DESCONTO TOTAL ZONA FRANCA
		xCLASFIS :={}
		xTES_FIS :={}                         // Contem o Codigo Padrao da Msg do TES
		xTES_NOT :={}                         // Segunda mensagem do cadastro de tes
		xPED     :={}                         // para laudo
		xPesoBrut:=0                         //Peso bruto e liquido do produto
		xPesoLiqu:=0						  //Peso Liquido no produto
		xColeta  :={}                         // Dados da coleta
		xONU     :={}                         // Dados da ONU E CLAIPS
		xClaIps  :={}                         // Dados da CLAsIficacao do produto
		xPlacaE  :={}                         // Placa da entrada- pedido de coleta
		xLoteS   :={}                         // lote na saida
		xConv    :=0                          // conversor DA UNIDADE
		xFator   :=0                          // Fator de conversao
		xMenNota :={}                        // Mensagem na nota da nota de entrada
		
		DO while !eof() .and. SD2->D2_DOC== xNUM_NF .and. SD2->D2_SERIE==xSERIE
			If SD2->D2_SERIE #mv_par03        // Se a Serie do Arquivo for DIferente
				DbSkip()                   // do Parametro Informado !!!
				Loop
			EndIf
			
			SB1->( DbSeek( xFilial() + SD2->D2_COD ) )
			
			nContItem += 1   //Numero de itens na nota
			
			AAdd(xPED_VEND ,SD2->D2_PEDIDO)
			AAdd(xITEM_PED ,SD2->D2_ITEMPV)
			AAdd(xNUM_NFDV ,IIf(Empty(SD2->D2_NFORI),"",SD2->D2_NFORI))
			AAdd(xPREF_DV  ,SD2->D2_SERIORI)
			AAdd(xICMS     ,IIf(Empty(SD2->D2_PICM),0,SD2->D2_PICM))
			
			// VerIfica se tem mais de um produto com o mesmo codigo
			npos:= ascan(xCOD_PRO,SD2->D2_COD)
			
			If nPos>0
				
				DbSelectArea("ZZD")//VerIfica se o cliente tem outra unidade de medida especial -ZZD
				
				DbSetOrder(1)
				If DbSeek(xFilial("ZZD")+ xCLIente+xLoja+SB1->B1_COD)
					If ZZD->ZZD_TIPCONV = "M"
						xQTD_PRO[nPos]+=((SD2->D2_QUANT * ZZD->ZZD_CONV))     // Guarda as quant. da NF
						xPRE_UNI[nPOS]:=(SD2->D2_PRCVEN / ZZD->ZZD_CONV)
					Else
						xQTD_PRO[nPos]+=((SD2->D2_QUANT / ZZD->ZZD_CONV))
						xPRE_UNI[nPOS]:=(SD2->D2_PRCVEN * ZZD->ZZD_CONV)
					EndIf
					xConv:=ZZD->ZZD_TIPCONV
					xFator:=ZZD->ZZD_CONV
				Else
					xQTD_PRO[nPOS]+=SD2->D2_QUANT     // Guarda as quant. da NF
					xPRE_UNI[nPOS]:=SD2->D2_PRCVEN
					xPRE_TAB[nPOS]:=SD2->D2_PRUNIT
					
				EndIf
				
				//xPRE_UNI[nPOS]+=SD2->D2_PRCVEN
				//xPRE_TAB[nPOS]+=SD2->D2_PRUNIT
				xVAL_IPI[nPOS]+=SD2->D2_VALIPI
				xDESC[nPOS]+=SD2->D2_DESC
				XVAL_MERC[nPOS]+=SD2->D2_TOTAL+SD2->D2_DESCZFR
				
			Else
				
				AAdd(xCOD_PRO  ,SD2->D2_COD)
				DbSelectArea("ZZD")//VerIfica se o cliente tem outra unidade de medida especial -ZZD
				DbSetOrder(1)
				If DbSeek(xFilial("ZZD")+ xCLIente+xLoja+SB1->B1_COD)
					If ZZD->ZZD_TIPCONV = "M"
						AAdd(xQTD_PRO  ,((SD2->D2_QUANT * ZZD->ZZD_CONV)))     // Guarda as quant. da NF
						AAdd(xPRE_UNI  ,(SD2->D2_PRCVEN / ZZD->ZZD_CONV))
						AAdd(xPRE_TAB  ,(SD2->D2_PRUNIT / ZZD->ZZD_CONV))
					Else
						AAdd(xQTD_PRO  ,(SD2->D2_QUANT / ZZD->ZZD_CONV))     // Guarda as quant. da NF
						AAdd(xPRE_UNI  ,(SD2->D2_PRCVEN * ZZD->ZZD_CONV))
						AAdd(xPRE_TAB  ,(SD2->D2_PRUNIT * ZZD->ZZD_CONV))
					EndIf
					xConv:=ZZD->ZZD_TIPCONV
					xFator:=ZZD->ZZD_CONV
				Else
					AAdd(xQTD_PRO  ,SD2->D2_QUANT)     // Guarda as quant. da NF
					AAdd(xPRE_TAB  ,SD2->D2_PRUNIT)
					AAdd(xPRE_UNI  ,SD2->D2_PRCVEN)
					//AAdd(xVAL_MERC ,(SD2->D2_TOTAL+SD2->D2_DESCZFR))
				EndIf
				
				AAdd(xIPI      ,IIf(Empty(SD2->D2_IPI),0,SD2->D2_IPI))
				AAdd(xVAL_IPI  ,SD2->D2_VALIPI)
				AAdd(xDESC     ,SD2->D2_DESC)
				AAdd(xVAL_MERC ,(SD2->D2_TOTAL+SD2->D2_DESCZFR))
				
			EndIf
			
			If ascan(xTES      ,SD2->D2_TES)==0
				AAdd(xTES      ,SD2->D2_TES)
			EndIf
			
			DbSelectArea("SF4")                   // Tipos de Entrada e Saida
			DbSetOrder(1)
			DbSeek(xFilial()+xTES[1])
			xNATUREZA:=SF4->F4_TXTIPS
			
			SB1->( DbSeek(xFilial("SB1") + SD2->D2_COD))
			AAdd(xCLASFIS ,SB1->B1_ORIGEM+SF4->F4_SITTRIB )

			AAdd(xCFITEM   ,SD2->D2_CF)
			AAdd(xICM_PROD ,IIf(Empty(SD2->D2_PICM),0,SD2->D2_PICM))
			AAdd(xLoteS   ,AllTrim(SD2->D2_LOTECTL)) //Lote de saida
			
			xDESC_ZFM := xDESC_ZFM + SD2->D2_DESCZFR
			If Empty(xPBruto)
				xPBruto += (SD2->D2_QUANT *SB1->B1_PesBru)                          //Peso bruto e liquido do produto
				xPLiqui += (SD2->D2_QUANT *SB1->B1_Peso   )   					  //Peso Liquido no produto
			EndIf
			xQtde   += SD2->D2_QUANT
			
			DbSelectArea("SD2")                   // * Itens de Venda da N.F.
			DbSkip()
			
		EndDo
		
		DbSelectArea("SB1")                     // * Desc. Generica do Produto
		DbSetOrder(1)
		xPESO_PRO:={}                           // Peso Liquido
		xPESO_UNIT :={}                         // Peso Unitario do Produto
		xDESCRICAO :={}                         // Descricao do Produto
		xUNID_PRO:={}                           // Unidade do Produto
		//		xCOD_TRIB:={}                           // Codigo de Tributacao
		xMEN_TRIB:={}                           // Mensagens de Tributacao
		xCOD_FIS :={}                           // Cogigo Fiscal
		
		//---------------
		// Carrega a tabela Z1 do SX5
		xCLAS_FIS:={}                           // ClassIficacao Fiscal
		
		xMEN_POS :={}                           // Mensagem da Posicao IPI
		xISS     :={}                           // Aliquota de ISS
		xTIPO_PRO:={}                           // Tipo do Produto
		xLUCRO   :={}                           // Margem de Lucro p/ ICMS Solidario
		xCLFISCAL   :={}
		xPESO_LIQ := 0
		xGRUPO    := {}                         // Grupo de Produtos
		xLOCPAD   := {}                         // Local Padrao do Produto
		xPESO_LIQUID:=0                                 // Peso Liquido da Nota Fiscal
		XTIP_CON:=0								//Tipo de conversao da unidade, caso o cliente tenha alguma em especial- ZZD
		
		For I:=1 to Len(xCOD_PRO)
			SB1->( DbSeek(xFilial("SB1") + xCOD_PRO[I] ))
			AAdd(xPESO_PRO ,SB1->B1_PESO * xQTD_PRO[I])
			xPESO_LIQ  := xPESO_LIQ + (SB1->B1_PESO * xQTD_PRO[I])
			AAdd(xPESO_UNIT , SB1->B1_PESO)
			// VerIfica se o cliente tem uma unidade especIfica para imprimir
			// temos uma tabela ZZD para cadastrar este tipo de situacao.
			DbSelectArea("ZZD")
			DbSetOrder(1)
			If DbSeek(xFilial("ZZD")+ 	xCLIente+xLoja+SB1->B1_COD)
				AAdd(xUNID_PRO ,ZZD->ZZD_UN)
				//XTIP_CON
			Else
				AAdd(xUNID_PRO ,SB1->B1_UM)
			EndIf
			//AAdd(xDESCRICAO ,SB1->B1_DESC) 
			AAdd(xONU       ,SB1->B1_NUMONU)
			AAdd(xCLAIPS    ,SB1->B1_CLAIPS)
			
			//			AAdd(xCOD_TRIB ,SB1->B1_ORIGEM) // Substituido pelo xCLASFIS - João Mattos 24/01/2005
			AAdd(xGRUPO, SB1->B1_GRUPO)
			AAdd(xLOCPAD, SB1->B1_LOCPAD)
			If ascan(xMEN_TRIB, SB1->B1_ORIGEM)==0
				AAdd(xMEN_TRIB ,SB1->B1_ORIGEM)
			EndIf
			
			npElem := (ascan(xCLAS_FIS,trim(SB1->B1_POSIPI)))
			
			If !Empty((SB1->B1_POSIPI))
				If npElem == 0
					AAdd(xCLAS_FIS  ,SB1->B1_POSIPI)
				EndIf
			EndIf

			npElem := (ascan(xCLAS_FIS,trim(SB1->B1_POSIPI)))

			DO CASE
				CASE npElem == 1
					_CLASFIS := "001"
				CASE npElem == 2
					_CLASFIS := "002"
				CASE npElem == 3
					_CLASFIS := "003"
				CASE npElem == 4
					_CLASFIS := "004"
				CASE npElem == 5
					_CLASFIS := "005"
				CASE npElem == 6
					_CLASFIS := "006"
				CASE npElem == 7
					_CLASFIS := "006"
				CASE npElem == 8
					_CLASFIS := "008"
				CASE npElem == 9
					_CLASFIS := "009"
				CASE npElem == 10
					_CLASFIS := "010"
				CASE npElem == 11
					_CLASFIS := "011"
				CASE npElem == 12
					_CLASFIS := "012"
			ENDCASE
			If npElem == 0
				AAdd(xCLFISCAL  ,"  " )
			Else
				AAdd(xCLFISCAL,_CLASFIS)
			EndIf
			
			//	Atualizar clasIficacao fiscal do produto
			If Empty(SB1->B1_EX_NBM)
				npElem := ascan(xCOD_FIS,AllTrim(SB1->B1_POSIPI))
				If npElem == 0
					AAdd(xCOD_FIS  ,SB1->B1_POSIPI)
				EndIf
			EndIf

			If SB1->B1_ALIQISS > 0
				AAdd(xISS ,SB1->B1_ALIQISS)
			EndIf
			AAdd(xTIPO_PRO ,SB1->B1_TIPO)
			AAdd(xLUCRO    ,SB1->B1_PICMRET)
			
			// Calculo do Peso Liquido da Nota Fiscal
			
		Next
		xPESO_LIQUID:=0                                 // Peso Liquido da Nota Fiscal
		DbSelectArea("SC5")                            // * Pedidos de Venda
		DbSetOrder(1)
		xPED        :={}
		xPESO_BRUTO :=0
		xP_LIQ_PED  :=0
		For I:=1 to Len(xPED_VEND)
			DbSeek(xFilial()+xPED_VEND[I])
			If ascan(xPED,xPED_VEND[I])==0
				DbSeek(xFilial()+xPED_VEND[I])
				xCLIENTE    := SC5->C5_CLIENTE            	// Codigo do Cliente
				xTIPO_CLI   := SC5->C5_TIPOCLI            	// Tipo de Cliente
				DbSelectArea("SM4")
				DbSetOrder(1)
				DbSeek(xFilial("SM4")+ SC5->c5_MENPAD)
				XC5_VOLUME  := SC5->C5_VOLUME1
				xCOD_MENS   := AllTrim(SM4->M4_FORMULA)             	// Codigo da Mensagem Padrao
				xMENSAGEM   := AllTrim(SC5->C5_MENNOTA)   	// Mensagem para a Nota Fiscal
				xTPFRETE    :=SC5->C5_TPFRETE            	// Tipo de Entrega
				xCONDPAG    :=SC5->C5_CONDPAG            	// Condicao de Pagamento
				xPESO_BRUTO :=xPESO_BRUTO+ SC5->C5_PBRUTO // Peso Bruto
				xP_LIQ_PED  :=xP_LIQ_PED + SC5->C5_PESOL  // Peso Liquido
				xCOD_VEND:= {SC5->C5_VEND1,;             	// Codigo do Vendedor 1
				SC5->C5_VEND2,;           		// Codigo do Vendedor 2
				SC5->C5_VEND3,;            	// Codigo do Vendedor 3
				SC5->C5_VEND4,;             	// Codigo do Vendedor 4
				SC5->C5_VEND5}              	// Codigo do Vendedor 5
				xDESC_NF := {SC5->C5_DESC1,;             	// Desconto Global 1
				SC5->C5_DESC2,;           		// Desconto Global 2
				SC5->C5_DESC3,;           		// Desconto Global 3
				SC5->C5_DESC4}            		// Desconto Global 4
				//xMSGNF   :=  SC5->C5_MSGNF
				AAdd(xPED,xPED_VEND[I])
			EndIf

		Next
		// Pesquisa da Condicao de Pagto
		DbSelectArea("SE4")                    // Condicao de Pagamento
		DbSetOrder(1)
		DbSeek(xFilial("SE4")+xCONDPAG)
		xDESC_PAG := SE4->E4_DESCRI
		DbSelectArea("SC6")                    // Itens de Pedido de Venda
		DbSetOrder(1)
		xPED_CLI :={}                          // Numero de Pedido
		xDESC_PRO:={}                          // Descricao aux do produto
		xPED_REP :={}                          // PEDIDO DO REPRESENTANTE
		xOpcional:={}                          // Opcionais do Pedido de Venda ( Joao Mattos 17/03/03 )
		J:=Len(xPED_VEND)
		cPedItem := ""
		For I:=1 to J
		    //Pode existir mesmo pedido + item na liberacao de pedidos, por isso verificar se ja passou por este pedido + item
		    //Joao Mattos - 03/07/2008
		    //Pela analise e debug que foi feito o pedido e item ficam na ordem.
			If xPED_VEND[I]+xITEM_PED[I] <> cPedItem
				DbSeek(xFilial()+xPED_VEND[I]+xITEM_PED[I])
				AAdd(xPED_CLI ,SC6->C6_PEDCLI)
				AAdd(xOpcional,SC6->C6_OPC)
				//AAdd(xDESC_PRO,SC6->C6_DESCRI)
				AAdd(xVAL_DESC,SC6->C6_VALDESC)
				AAdd(xDESCRICAO ,AllTrim(SC6->C6_DESCRI))
				cPedItem := xPED_VEND[I]+xITEM_PED[I]
			EndIf				
			// Impressao da descricao dos opcionais
			
		Next
		
		If xTIPO=='N' .OR. xTIPO=='C' .OR. xTIPO=='P' .OR. xTIPO=='I' .OR. xTIPO=='S' .OR. xTIPO=='T' .OR. xTIPO=='O'
			DbSelectArea("SA1")                // * Cadastro de Clientes
			DbSetOrder(1)
			DbSeek(xFilial()+xCLIENTE+xLOJA)
			xCOD_CLI :=SA1->A1_COD             // Codigo do Cliente
			xNOME_CLI:=SA1->A1_NOME            // Nome
			xEND_CLI :=SA1->A1_END             // Endereco
			xBAIRRO  :=SA1->A1_BAIRRO          // Bairro
			xCEP_CLI :=SA1->A1_CEP             // CEP
			xREC_CLI :=SA1->A1_ENDENT          // Endereco de Entrega
			xMUN_CLI :=SA1->A1_MUN             // Municipio
			xEST_CLI :=SA1->A1_EST             // Estado
			xCGC_CLI :=SA1->A1_CGC             // CGC
			xINSC_CLI:=SA1->A1_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA1->A1_TRANSP          // Transportadora
			xTEL_CLI :=SA1->A1_TEL             // Telefone
			xFAX_CLI :=SA1->A1_FAX             // Fax
			xSUFRAMA :=SA1->A1_SUFRAMA         // Codigo Suframa
			xCALCSUF :=SA1->A1_CALCSUF         // Calcula Suframa
			xCOB_CLI :=SA1->A1_ENDCOB          // Endereco de Cobranca
			xMUNCON  :=SA1->A1_MUNC
			xESTCON  :=SA1->A1_ESTC
			xCEP     :=SA1->A1_CEPC
			xPort    :=SA1->A1_BCO1   // BANCO DO CLIENTE
			
			// Alteracao p/ Calculo de Suframa
			If !Empty(xSUFRAMA) .and. xCALCSUF =="S"
				If XTIPO == 'D' .OR. XTIPO == 'B'
					zFranca := .F.
				Else
					zFranca := .T.
				EndIf
			Else
				zfranca:= .F.
			EndIf
			
		Else
			zFranca:=.F.
			DbSelectArea("SA2")                // Cadastro de Fornecedores
			DbSetOrder(1)
			DbSeek(xFilial()+xCLIENTE+xLOJA)
			xCOD_CLI :=SA2->A2_COD             // Codigo do Fornecedor
			xNOME_CLI:=SA2->A2_NOME            // Nome Fornecedor
			xEND_CLI :=SA2->A2_END             // Endereco
			xBAIRRO  :=SA2->A2_BAIRRO          // Bairro
			xCEP_CLI :=SA2->A2_CEP             // CEP
			xCOB_CLI :=""                      // Endereco de Cobranca
			xREC_CLI :=""                      // Endereco de Entrega
			xMUN_CLI :=SA2->A2_MUN             // Municipio
			xEST_CLI :=SA2->A2_EST             // Estado
			xCGC_CLI :=SA2->A2_CGC             // CGC
			xINSC_CLI:=SA2->A2_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA2->A2_TRANSP          // Transportadora
			xTEL_CLI :=SA2->A2_TEL             // Telefone
			xFAX_CLI :=SA2->A2_FAX             // Fax
			xCOB_CLI :=""                    // Endereco de Cobranca
			xMUNCON  :=""
			xESTCON  :=""
			xCEP     :=""
			xPort    :=""
		EndIf
		DbSelectArea("SA3")                  // Cadastro de Vendedores
		DbSetOrder(1)
		xVENDEDOR:={}                        // Nome do Vendedor
		I:=1
		J:=Len(xCOD_VEND)
		For I:=1 to J
			DbSeek(xFilial()+xCOD_VEND[I])
			AAdd(xVENDEDOR,SA3->A3_NREDUZ)
		Next
		
		DbSelectArea("SA4")                     // Transportadoras
		DbSetOrder(1)
		DbSeek(xFilial()+SF2->F2_TRANSP)
		xNOME_TRANSP :=SA4->A4_NOME           // Nome Transportadora
		xEND_TRANSP  :=SA4->A4_END            // Endereco
		xMUN_TRANSP  :=SA4->A4_MUN            // Municipio
		xEST_TRANSP  :=SA4->A4_EST            // Estado
		xVIA_TRANSP  :=SA4->A4_VIA            // Via de Transporte
		xCGC_TRANSP  :=SA4->A4_CGC            // CGC
		xTEL_TRANSP  :=SA4->A4_TEL            // Fone
		xIE_TRANSP   :=SA4->A4_INSEST         // Insc Estadual
		DbSelectArea("SE1")                   // * Contas a Receber
		DbSetOrder(1)
		xPARC_DUP  :={}                       // Parcela
		xVENC_DUP  :={}                       // Vencimento
		xVALOR_DUP :={}                       // Valor
		xDUPLICATAS:=IIf(DbSeek(xFilial()+xSERIE+xNUM_DUPLIC,.T.),.T.,.F.) // Flag p/Impressao de Duplicatas
		DO While !eof() .and. SE1->E1_NUM==xNUM_DUPLIC .and. xDUPLICATAS==.T.
			If !("NF" $ SE1->E1_TIPO)
				DbSkip()
				Loop
			EndIf
			AAdd(xPARC_DUP ,SE1->E1_PARCELA)
			AAdd(xVENC_DUP ,SE1->E1_VENCTO)
			AAdd(xVALOR_DUP,SE1->E1_VALOR )
			DbSkip()
		EndDo
		//DbSelectArea("SF4")                   // Tipos de Entrada e Saida
		//DbSetOrder(1)
		//DbSeek(xFilial()+xTES[1])
		//xNATUREZA:=SF4->F4_TXTIPS
		
		For nTES := 1 To Len(xTES)
			DbSeek(xFilial("SF4")+xTES[nTES])
			AAdd(xTES_FIS,SF4->F4_TXTNOTA) // mensagem do tes
			AAdd(xTES_NOT,SF4->F4_TXTNOT2) // mensagem do tes2
		Next
		
		// Monta a String da Nat.Oper.NF
		
		xMSGCF := ""
		For N := 1 to LEN(xCFITEM)
			If AllTrim(xCFITEM[n]) $ xMSGCF
				*OK
			Else
				xMSGCF := xMSGCF + AllTrim(xCFITEM[n])+"/"
			EndIf
		Next N

		// DIVIDE O NUMERO DE ITENS DA NF PELA QUANTIDADE DE ITENS QUE SERVEM NA NF
		nForms  := Int ( ( nContItem / 14 ) + .99 )

		// Divide o numero de parcelas da duplicata por 6 
		nNumParc    := Len(xPARC_DUP)
		nDuplForms  := Int ( ( nNumParc / 6 ) + .99 )
		
		// Verifica qual qtde eh maior para informar o numero de paginas a serem usadas
		nUltimo := Max(nForms,nDuplForms)  ///NUMERO DE FOLHAS
		
		********************************************************************************************
		Imprime()  ///Funcao que faz a impressao da NF
		********************************************************************************************
		
		IncProc()
		nLin:=0
		DbSelectArea("SF2")
		DbSkip()                      // passa para a proxima Nota Fiscal
	EndDo

Else
	
	// ****************** NOTA FISCAL DE ENTRADA
	
	// Variaveis para controle de nf multIformulario
	Ac_Merc   := 0
	
	nContItem := 0
	nContJK   := 0
	nForms    := 0
	
	// Fim Variaveis para controle de nf multIformulario
	
	DbSelectArea("SF1")              // Cabecalho da Nota Fiscal Entrada
	DbSeek(xFilial()+mv_par01+mv_par03,.t.)
	Do While !eof() .and. SF1->F1_DOC <= mv_par02 .and. SF1->F1_SERIE == mv_par03 .and. lContinua
		If SF1->F1_SERIE #mv_par03    // Se a Serie do Arquivo for DIferente
			DbSkip()                    // do Parametro Informado !!!
			Loop
		EndIf
		// Inicializa  regua de impressao
		ProcRegua(1 + (Val(mv_par02)-Val(mv_par01)))
		nLinIni:=nLin                         // Linha Inicial da Impressao
		// Inicio de Levantamento dos Dados da Nota Fiscal
		xNUM_NF     :=SF1->F1_DOC             // Numero
		xSERIE      :=SF1->F1_SERIE           // Serie
		xFORNECE    :=SF1->F1_FORNECE         // Cliente/Fornecedor
		xEMISSAO    :=SF1->F1_EMISSAO         // Data de Emissao
		xTOT_FAT    :=SF1->F1_VALBRUT         // Valor Bruto da Compra
		xLOJA       :=SF1->F1_LOJA            // Loja do Cliente
		xFRETE      :=SF1->F1_FRETE           // Frete
		xSEGURO     :=SF1->F1_DESPESA         // Despesa
		xBASE_ICMS  :=SF1->F1_BASEICM         // Base   do ICMS
		xBASE_IPI   :=SF1->F1_BASEIPI         // Base   do IPI
		xBSICMRET   :=SF1->F1_BRICMS          // Base do ICMS Retido
		xVALOR_ICMS :=SF1->F1_VALICM          // Valor  do ICMS
		xICMS_RET   :=SF1->F1_ICMSRET         // Valor  do ICMS Retido
		xVALOR_IPI  :=SF1->F1_VALIPI          // Valor  do IPI
		xVALOR_MERC :=(SF1->F1_VALMERC-SF1->F1_DESCONT)         // Valor  da Mercadoria
		xNUM_DUPLIC :=SF1->F1_DUPL            // Numero da Duplicata
		xCOND_PAG   :=SF1->F1_COND            // Condicao de Pagamento
		xTIPO       :=SF1->F1_TIPO            // Tipo do Cliente
		xNFORI     :=SF1->F1_NFORIG           // NF Original
		xPREF_DV    :=SF1->F1_SERORIG         // Serie Original
		xPBRUTO     := 0
		xPLIQUI     := 0                      // Peso Liquido
		xQtde       :=0
		DbSelectArea("SD1")                   // Itens da N.F. de Compra
		DbSetOrder(1)
		DbSeek(xFilial()+xNUM_NF+xSERIE+xFORNECE+xLOJA)
		
		cPedAtu := SD1->D1_PEDIDO
		cItemAtu:= SD1->D1_ITEMPC
		
		xPEDIDO  :={}                         // Numero do Pedido de Compra
		xITEM_PED:={}                         // Numero do Item do Pedido de Compra
		xNUM_NFDV:={}                         // Numero quando houver devolucao
		xPREF_DV :={}                         // Serie  quando houver devolucao
		xICMS    :={}                         // Porcentagem do ICMS
		xCOD_PRO :={}                         // Codigo  do Produto
		xQTD_PRO :={}                         // Peso/Quantidade do Produto
		xPRE_UNI :={}                         // Preco Unitario de Compra
		xIPI     :={}                         // Porcentagem do IPI
		xPESOPROD:={}                         // Peso do Produto
		xVAL_IPI :={}                         // Valor do IPI
		xDESC    :={}                         // Desconto por Item
		xVAL_DESC:={}                         // Valor do Desconto
		xVAL_MERC:={}                         // Valor da Mercadoria
		xTES     :={}                         // TES
		xCFITEM  :={}                         // ClassIficacao quanto natureza da Operacao
		xICMSOL  :={}                         // Base do ICMS Solidario
		xICM_PROD:={}                         // ICMS do Produto
		xPED_VEND:={}                         // ICMS do Produto
		xCLASFIS := {}
		xTES_FIS :={}                           // Mensagem do tes 1
		xTES_NOT :={}                           // Mensagem do tes numero 2
		xPED     := {}                          //laudo
		xcoleta  := {}                          // coleta
		xONU     :={}                         // Dados da ONU E CLAIPS
		xClaIps  :={}                         // Dados da CLAsIficacao do produto
		xPlacaE  :={}                         // Placa da entrada- pedido de coleta
		xLotes   :={}                         //lote do produto
		xConv    :=0                          // conversor DA UNIDADE
		xFator   :=0                          // Fator de conversao
		xMenNota :={}                          // Mensagem na nota da nota de entrada
		
		Do While !eof() .and. SD1->D1_DOC==xNUM_NF
			If SD1->D1_SERIE #mv_par03          // Se a Serie do Arquivo for DIferente
				DbSkip()                          // do Parametro Informado !!!
				Loop
			EndIf
			
			nContItem += 1   //Numero de itens na nota
			
			AAdd(xPEDIDO   ,SD1->D1_PEDIDO)           // Ordem de Compra
			AAdd(xPED_VEND ,SD1->D1_PEDIDO)           // Ordem de Compra
			AAdd(xITEM_PED ,SD1->D1_ITEMPC)         // Item da O.C.
			AAdd(xNUM_NFDV ,IIf(Empty(SD1->D1_NFORI),"",SD1->D1_NFORI))
			AAdd(xPREF_DV  ,SD1->D1_SERIORI)        // Serie Original
			AAdd(xICMS     ,IIf(Empty(SD1->D1_PICM),0,SD1->D1_PICM))
			AAdd(xCOD_PRO  ,SD1->D1_COD)            // Produto
			AAdd(xQTD_PRO  ,SD1->D1_QUANT)          // Guarda as quant. da NF
			AAdd(xPRE_UNI  ,(SD1->D1_VUNIT-(SD1->D1_VALDESC/SD1->D1_QUANT)))          // Valor Unitario
			AAdd(xIPI      ,SD1->D1_IPI)            // % IPI
			AAdd(xVAL_IPI  ,SD1->D1_VALIPI)         // Valor do IPI
			AAdd(xPESOPROD ,SD1->D1_PESO)           // Peso do Produto
			AAdd(xDESC     ,SD1->D1_DESC)           // % Desconto
			AAdd(xVAL_MERC ,(SD1->D1_TOTAL-SD1->D1_VALDESC))          // Valor Total
			//AAdd(xTES      ,SD1->D1_TES)            // Tipo de Entrada/Saida
			AAdd(xCFITEM   ,SD1->D1_CF)             // Codigo Fiscal
			AAdd(xICM_PROD ,IIf(Empty(SD1->D1_PICM),0,SD1->D1_PICM))
			AAdd(xMenNota  ,SD1->D1_MENNOTA)        // Mensagem na nota da nota de entrada
			
			
			If ascan(xTES      ,SD1->D1_TES)==0
				AAdd(xTES      ,SD1->D1_TES)
			EndIf
			
			
			// transportador
			xNOME_TRANSP :=""
			xEND_TRANSP  :=""
			xMUN_TRANSP  :=""
			xEST_TRANSP  :=""
			xVIA_TRANSP  :=""
			xCGC_TRANSP  :=""
			xTEL_TRANSP  :=""
			xIE_TRANSP	 :=""	
	
			lTem         := .f.      
	
			If !Empty( SD1->D1_PEDIDO )
			
				DbSelectArea("SC7")                     // Transportadoras
				DbSetOrder(1)
				DbSeek(xFilial()+SD1->D1_PEDIDO+ SD1->D1_ITEMPC)
				
				If !Empty( SC7->C7_colera )
					AAdd(xColeta   ,SC7->C7_colera)            // Tipo de Entrada/Saida         
				EndIf
							
				IF !Empty( SC7->C7_placa )
					AAdd(xPlacaE   ,SC7->C7_placa)          // Tipo de Entrada/Saida
				EndIf
			    
				If !Empty(SC7->C7_TRANSP)
					lTem    := .t.
					cTransp := SC7->C7_TRANSP
				EndIf

			Else
			    ** Busca da NFE  
				If !Empty( SF1->F1_CERTIF ) .And. Len( xColeta) == 0
					AAdd(xColeta , SF1->F1_CERTIF )            // Tipo de Entrada/Saida         
				EndIf
							
				IF !Empty( SF1->F1_PLACA ) .And. Len( xPlacaE ) == 0
					AAdd(xPlacaE , SF1->F1_PLACA )          // Tipo de Entrada/Saida
				EndIf
			    
				If !Empty(SF1->F1_TRANSP)
					lTem    := .t.
					cTransp := SF1->F1_TRANSP
				EndIf
			     
			EndIf
                
			If Len( xColeta) <= 0
				AAdd(xColeta , "" ) 
   			EndIf

			If Len( xPLACAE) <= 0
				AAdd(xPLACAE , "" ) 
   			EndIf

	 		If lTem 
					
				// transportadora da entrada coleta
				DbSelectArea("SA4")                     // Transportadoras
				DbSetOrder(1)
				DbSeek(xFilial("SA4")+cTransp)
            
				xNOME_TRANSP := SA4->A4_NOME           // Nome Transportadora
				xEND_TRANSP  := SA4->A4_END            // Endereco
				xMUN_TRANSP  := SA4->A4_MUN            // Municipio
				xEST_TRANSP  := SA4->A4_EST            // Estado
				xVIA_TRANSP  := SA4->A4_VIA            // Via de Transporte
				xCGC_TRANSP  := SA4->A4_CGC            // CGC
				xTEL_TRANSP  := SA4->A4_TEL            // Fone
				xIE_TRANSP   := SA4->A4_INSEST         // Insc Estadual
				
			EndIf

			
			DbSelectArea("SB1")                     // Produto
			DbSetOrder(1)
			DbSeek(xFilial("SB1")+SD1->D1_COD )
			
			//AAdd(xCLASFIS ,SB1->B1_ORIGEM + SD1->D1_CLASFIS )
				
			AAdd(xCLASFIS ,SD1->D1_CLASFIS ) //DESATIVADO POR FERNANDO -> 24/03/09
			
			xPBruto += (SD1->D1_QUANT *SB1->B1_PesBru)                          //Peso bruto e liquido do produto
			xPLiqui += (SD1->D1_QUANT *SB1->B1_Peso   )   					  //Peso Liquido no produto
			xQtde    += SD1->D1_QUANT
			DbSelectArea("SD1")                       // * Desc. Generica do Produto
			DbSkip()
		EndDo              
		
		//DIVIDE O NUMERO DE ITENS DA NF PELA QUANTIDADE DE ITENS QUE SERVEM NA NF
		nForms  := Int ( ( nContItem / 20 ) + .99 )

		DbSelectArea("SB1")                       // * Desc. Generica do Produto
		DbSetOrder(1)
		xUNID_PRO  :={}                           // Unidade do Produto
		xDESC_PRO  :={}                           // Descricao do Produto
		xMEN_POS   :={}                           // Mensagem da Posicao IPI
		xDESCRICAO :={}                           // Descricao do Produto
		//		xCOD_TRIB  :={}                           // Codigo de Tributacao // Substituido pelo xCLASFIS - João Mattos 24/01/2005
		xMEN_TRIB  :={}                           // Mensagens de Tributacao
		xCOD_FIS   :={}                           // Cogigo Fiscal
		xCLAS_FIS  :={}                           // ClassIficacao Fiscal
		xISS       :={}                           // Aliquota de ISS
		xTIPO_PRO  :={}                           // Tipo do Produto
		xLUCRO     :={}                           // Margem de Lucro p/ ICMS Solidario
		xCLFISCAL  :={}
		xSUFRAMA   :=""
		xCALCSUF   :=""
		xGRUPO     := {}                         // Grupo de Produtos
		xLOCPAD    := {}                         // Local Padrao do Produto
		xISS       :={}                           // Aliquota de ISS
		
		I:=1
		For I:=1 to Len(xCOD_PRO)
			DbSeek(xFilial()+xCOD_PRO[I])
			DbSelectArea("SB1")
			AAdd(xDESC_PRO ,SB1->B1_DESC)
			AAdd(xUNID_PRO ,SB1->B1_UM)
			//			AAdd(xCOD_TRIB ,SB1->B1_ORIGEM) // Substituido pelo xCLASFIS - João Mattos 24/01/2005
			AAdd(xGRUPO, SB1->B1_GRUPO)
			AAdd(xLOCPAD, SB1->B1_LOCPAD)
			If Ascan(xMEN_TRIB, SB1->B1_ORIGEM)==0
				AAdd(xMEN_TRIB ,SB1->B1_ORIGEM)
			EndIf
			AAdd(xDESCRICAO ,SB1->B1_DESC)
			AAdd(xMEN_POS  ,SB1->B1_POSIPI)
			If SB1->B1_ALIQISS > 0
				AAdd(xISS,SB1->B1_ALIQISS)
			EndIf
			AAdd(xTIPO_PRO ,SB1->B1_TIPO)
			AAdd(xLUCRO    ,SB1->B1_PICMRET)
			AAdd(xISS      ,SB1->B1_ALIQISS)
			
			npElem := (ascan(xCOD_FIS,trim(SB1->B1_POSIPI)))
			
			If !Empty((SB1->B1_POSIPI))
				If npElem == 0
					AAdd(xCOD_FIS ,SB1->B1_POSIPI)
					npElem := LEN(xCOD_FIS) 
				EndIf
			EndIf
			

			
			DO CASE
				CASE npElem == 1
					_CLASFIS := "001"
				CASE npElem == 2
					_CLASFIS := "002"
				CASE npElem == 3
					_CLASFIS := "003"
				CASE npElem == 4
					_CLASFIS := "004"
				CASE npElem == 5
					_CLASFIS := "005"
				CASE npElem == 6
					_CLASFIS := "006"
				CASE npElem == 7
					_CLASFIS := "006"
				CASE npElem == 8
					_CLASFIS := "008"
				CASE npElem == 9
					_CLASFIS := "009"
				CASE npElem == 10
					_CLASFIS := "010"
				CASE npElem == 11
					_CLASFIS := "011"
				CASE npElem == 12
					_CLASFIS := "012"
			ENDCASE
			If npElem == 0
				AAdd(xCLFISCAL  ,"  " )
			Else
				AAdd(xCLFISCAL,_CLASFIS)
			EndIf
			
			
			
		Next
		
		// Pesquisa da Condicao de Pagto
		DbSelectArea("SE4")
		DbSetOrder(1)
		DbSeek(xFilial("SE4")+xCOND_PAG)
		xDESC_PAG := SE4->E4_DESCRI
		If xTIPO == "D"  .Or. xTIPO == "B"
			DbSelectArea("SA1")                // Cadastro de Clientes
			DbSetOrder(1)
			DbSeek(xFilial()+xFORNECE+xLOJA)
			xCOD_CLI :=SA1->A1_COD             // Codigo do Cliente
			xNOME_CLI:=SA1->A1_NOME            // Nome
			xEND_CLI :=SA1->A1_END             // Endereco
			xBAIRRO  :=SA1->A1_BAIRRO          // Bairro
			xCEP_CLI :=SA1->A1_CEP             // CEP
			xCOB_CLI :=SA1->A1_ENDCOB          // Endereco de Cobranca
			xREC_CLI :=SA1->A1_ENDENT          // Endereco de Entrega
			xMUN_CLI :=SA1->A1_MUN             // Municipio
			xEST_CLI :=SA1->A1_EST             // Estado
			xCGC_CLI :=SA1->A1_CGC             // CGC
			xINSC_CLI:=SA1->A1_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA1->A1_TRANSP          // Transportadora
			xTEL_CLI :=SA1->A1_TEL             // Telefone
			xFAX_CLI :=SA1->A1_FAX             // Fax
			xENDENT  :=SA1->A1_ENDENT
			xCOB_CLI :=SA1->A1_ENDCOB          // Endereco de Cobranca
			xMUNCON  :=SA1->A1_MUNC
			xESTCON  :=SA1->A1_ESTC
			xCEP     :=SA1->A1_CEPC
			xCOB_CLI :=SA1->A1_ENDCOB          // Endereco de Cobranca
			xMUNCON  :=SA1->A1_MUNC
			xESTCON  :=SA1->A1_ESTC
			xCEP     :=SA1->A1_CEPC
			xPort    :=SA1->A1_BCO1   // BANCO DO CLIENTE
		Else
			DbSelectArea("SA2")                   // Cadastro de Fornecedores
			DbSetOrder(1)
			DbSeek(xFilial()+xFORNECE+xLOJA)
			xCOD_CLI :=SA2->A2_COD                // Codigo do Cliente
			xNOME_CLI:=SA2->A2_NOME               // Nome
			xEND_CLI :=SA2->A2_END                // Endereco
			xBAIRRO  :=SA2->A2_BAIRRO             // Bairro
			xCEP_CLI :=SA2->A2_CEP                // CEP
			xCOB_CLI :=""                         // Endereco de Cobranca
			xREC_CLI :=""                         // Endereco de Entrega
			xMUN_CLI :=SA2->A2_MUN                // Municipio
			xEST_CLI :=SA2->A2_EST                // Estado
			xCGC_CLI :=SA2->A2_CGC                // CGC
			xINSC_CLI:=SA2->A2_INSCR              // Inscricao estadual
			xTRAN_CLI:=SA2->A2_TRANSP             // Transportadora
			xTEL_CLI :=SA2->A2_TEL                // Telefone
			xFAX     :=SA2->A2_FAX                // Fax
			xCOB_CLI :=""          // Endereco de Cobranca
			xMUNCON  :=""
			xESTCON  :=""
			xCEP     :=""
			xPort    :=""
			
		EndIf
		DbSelectArea("SE1")                     // Contas a Receber
		DbSetOrder(1)
		xPARC_DUP  :={}                         // Parcela
		xVENC_DUP  :={}                         // Vencimento
		xVALOR_DUP :={}                         // Valor
		xDUPLICATAS:=IIf(DbSeek(xFilial()+xSERIE+xNUM_DUPLIC,.T.),.T.,.F.) // Flag p/Impressao de Duplicatas
		Do while !eof() .and. SE1->E1_NUM==xNUM_DUPLIC .and. xDUPLICATAS==.T.
			AAdd(xPARC_DUP ,SE1->E1_PARCELA)
			AAdd(xVENC_DUP ,SE1->E1_VENCTO)
			AAdd(xVALOR_DUP,SE1->E1_VALOR)
			DbSkip()
		EndDo
		DbSelectArea("SF4")                   // Tipos de Entrada e Saida
		DbSetOrder(1)
		DbSeek(xFilial()+xTES[1])
		xNATUREZA:=SF4->F4_TXTIPS              // Natureza da Operacao
		
		DbSelectArea("SF4")                   // Tipos de Entrada e Saida
		DbSetOrder(1)
		DbSeek(xFilial()+xTES[1])
		xNATUREZA:=SF4->F4_TXTIPS
		
		For nTES := 1 To Len(xTES)
			DbSeek(xFilial("SF4")+xTES[nTES])
			AAdd(xTES_FIS,SF4->F4_TXTNOTA) // * Codigo p/ as mensagens fiscais
			AAdd(xTES_NOT,SF4->F4_TXTNOT2) // * Codigo p/ as mensagens fiscais
		Next
		
		xTPFRETE     :=" "           					// Tipo de Frete
		xVOLUME      := 0            					// Volume
		xESPECIE     :=" "           					// Especie
		xPESO_LIQ    := 0            					// Peso Liquido
		xPESO_BRUTO  := 0            					// Peso Bruto
		xMENSAGEM    :=" "           					// Mensagem da Nota
		xPESO_LIQUID :=" "
		// mensagem padrao
		
		DbSelectArea("SM4")
		DbSetOrder(1)
		DbSeek(xFilial("SM4")+ "001")
		xCOD_MENS   := AllTrim(SM4->M4_FORMULA)             	// Codigo da Mensagem Padrao
		
		// Monta a String da Nat.Oper.NF
		xMSGCF := ""
		For N := 1 to LEN(xCFITEM)
			If AllTrim(xCFITEM[n]) $ xMSGCF
				*OK
			Else
				xMSGCF := xMSGCF + AllTrim(xCFITEM[n])+"/"
			EndIf
		Next N
		
		********************************************************************************************
		Imprime()  ///Funcao que faz a impressao da NF ENTRADA
		********************************************************************************************
		
		IncProc()
		nLin:=0
		DbSelectArea("SF1")
		DbSkip()       // Passa para a proxima Nota Fiscal
	EndDo
EndIf
//                      FIM DA IMPRESSAO

// Fechamento do Programa da Nota Fiscal
DbSelectArea("SF2")
Retindex("SF2")
DbSelectArea("SF1")
Retindex("SF1")
DbSelectArea("SD2")
Retindex("SD2")
DbSelectArea("SD1")
Retindex("SD1")
Set Device To Screen

SetPgEject(.F.)

If aReturn[5] == 1
	Set Printer TO
	DbCommitAll()
	OurSpool(wnrel)
EndIf

MS_FLUSH()

Return


/*
-------------------------------------------------------------------------------------------
Funcoes EspecIficas
-------------------------------------------------------------------------------------------
*/

Static Function VerImp()

nLin := nLinIni := 0   // Contador de Linhas
If aReturn[5]==2
	SetPrc(0,0)
	lPronto := .T.
	If !MsgBox('Formulario esta posicionado ?')
		Return
	Else
		@ nLin, 000 PSay " "
	EndIf
EndIf

Return

/*
-------------------------------------------------------------------------------------------
Impressao de Linhas de Detalhe da Nota Fiscal
-------------------------------------------------------------------------------------------
*/

Static Function IMPDET()

nTamDet     := 5     //07  //Tamanho da Area de Detalhe
nTamProd    := 5
I           := 1
J           := 1
xB_ICMS_SOL := 0    // Base  do ICMS Solidario
xV_ICMS_SOL := 0    // Valor do ICMS Solidario
nVezes      := 0
//nFolhas     := 0

//@ 000,000 PSay CHR(27) + CHR(15) // Comprime Carcteres (17 por Polegada)
//@ 000,000 PSay CHR(27) + CHR(48) // Comprime Linhas (1/8 de Polegada)

//@ 086, 000 psay CHR(27)+CHR(18) // Descompacta
//@ 086, 000 psay CHR(27)+CHR(50) // Descompacta

//@ nLin, 000 PSay Chr(15)   // Comprimi

For I := 1 to Len(xCOD_PRO)
	
	If xTIPO == "P"
		@ nLin, 126  PSay xIPI[I]                   Picture"99"
		@ nLin, 127  PSay xVAL_IPI[I]               Picture"@E 9,999.99"
		L2 := SPACE(45)
	Else
		@ nLin, 003  PSay xCOD_PRO[I]
		@ nLin, 016 PSay xDESCRICAO[I]
		//@ nLin, 064  PSay xCOD_FIS[I]
		@ nLin, 063  PSay xCLFISCAL[I]
		// nLin, 067  PSay xCOD_TRIB[I] //
		@ nLin, 068  PSay xCLASFIS[I]  // Código da Situação Tributária
		@ nLin, 074  PSay xUNID_PRO[I]
		@ nLin, 077  PSay xQTD_PRO[I]               Picture"@E 999999.999"
		//If !Empty(xSuframa)
		//	@ nLin, 085  PSay (xVAL_MERC[I]/xQTD_PRO[I]) Picture"@E@Z 999,999.99"
		//Else
		@ nLin, 087  PSay xPRE_UNI[I]            Picture"@E 999,999.999"
		//EndIf
		@ nLin, 102  PSay xVAL_MERC[I]              Picture"@E 999,999,999.99"
		@ nLin, 122 PSay xICM_PROD[I]              Picture"99"
		@ nLin, 126  PSay xIPI[I]                   Picture"99"
		@ nLin, 128  PSay xVAL_IPI[I]               Picture"@E 99,999.99"
	EndIf
	J += 1
	nLin += 1
	
	If Empty(AllTrim(L2))
		* OK! A DESCRICAO COUBE EM UMA LINHA.
	Else
		@ nLin, 019  PSay L2
		nLin += 1
	EndIf
	
	If Empty(AllTrim(cL3))
		* OK! A DESCRICAO COUBE EM DUAS LINHAS
	Else
		@ nLin, 019  PSay cL3
		nLin += 1
	EndIf
	
	If Empty(AllTrim(cL4))
		* OK! A DESCRICAO COUBE EM TRES LINHAS
	Else
		@ nLin, 019  PSay cL4
		nLin += 1
	EndIf
	
	If Empty(AllTrim(cL5))
		* OK! A DESCRICAO COUBE EM QUATRO LINHAS
	Else
		@ nLin, 019  PSay cL5
		nLin += 1
	EndIf
	
	*---> A cada 20 itens preencher o rodape com *** e reemprime o
	*     cabecalho antes de voltar para os itens seguintes
	*     5 linhas no corpo da nota
	
	nVezes ++
	
	If nVezes == 14 .and. nUltimo > 1
		
		If nFolhas == nUltimo
			// Eh a ultima nota a imprimir
			Mensagens() // imprime mensagens no corpo da nota
		Else
			ImpRodape()
			CabNotaFiscal()
		EndIf
		
//		nFolhas ++

		nVezes := 0
		
	EndIf
	
Next

Do While .T.
	If nFolhas <= nUltimo
		If nFolhas == nUltimo
			// Eh a ultima nota a imprimir
			Mensagens() // imprime mensagens no corpo da nota
//			CabNotaFiscal()
			Exit
		Else
			ImpRodape()
			CabNotaFiscal()
		EndIf
//		nFolhas++
	Else
		Exit
	EndIf
EndDo

ImpDup := .T. //

Return

/*
-------------------------------------------------------------------------------------------
Impressao de Array com as ClassIficacoes Fiscais
-------------------------------------------------------------------------------------------
*/

Static Function CLASFIS()

nLin := nLin +1
xClafis:=""
For nCont := 1 to Len(xCOD_FIS)
	xClaFis:=xClaFis+ " " +AllTrim(xCOD_FIS[nCont]) + ","
Next

If !Empty(xClafis)
	xClafis:="ClassIficacao Fiscal:" +xClafis
	If !Empty(Upper(SubStr(xClafis,1,nTamObs)))
		@ nLin, 003 PSay Upper(SubStr(xClafis,1,nTamObs))
		nLin += 1
	EndIf
	If !Empty(Upper(SubStr(xClafis,45,nTamObs)))
		@ nLin, 003 PSay Upper(SubStr(xClafis,45,nTamObs))
		nLin += 1
	EndIf
	If !Empty(Upper(SubStr(xClafis,91,nTamObs)))
		@ nLin, 003 PSay Upper(SubStr(xClafis,91,nTamObs))
		nLin += 1
	EndIf
	
	If !Empty(Upper(SubStr(xClafis,137,nTamObs)))
		@ nLin, 003 PSay Upper(SubStr(xClafis,137,nTamObs))
		nLin += 1
	EndIf
	
	
EndIf

Return

/*
-------------------------------------------------------------------------------------------
Impressao Mensagem Padrao da Nota Fiscal
-------------------------------------------------------------------------------------------
*/

Static Function IMPMENP()

// iMPRESSAO DE LAcRES
xLaudo:=""
xLacre:=""
xIpsOnu:=""
xIpsCla:=""
xLoteSS	:=""
nTamObs:=45

For I:=1 to Len(xPED)
	DbSelectArea("SC5")
	DbSetOrder(1)
	If (DbSeek(xFilial("SC5")+xPED[I]))
		If !Empty(Sc5->c5_laudo)
			xLaudo:= "Laudo:" + AllTrim(Sc5->c5_laudo) + " D: "+ AllTrim(Transform(SC5->C5_Densida,"@E 99.9999"))  + " L20C."+ AllTrim(Transform(sc5->c5_leigrau,"@E 999,999.9999"))+;
			" F " + AllTrim(Transform(sc5->c5_FATORR,"@E 99.99999"))+ " T " +AllTrim(SC5->C5_Tempera) + " AFE " + AllTrim(SC5->c5_aferica) + " L.AMB "+ AllTrim(Transform(sc5->c5_leiAMBI,"@E 99,999,999.999"))
		EndIf
	EndIf
NEXT

//Mensagens do laudo

If !Empty(xLaudo)
	If !Empty(Upper(SubStr(xLaudo,1,nTamObs)))
		@ nLin, 016 PSay Upper(SubStr(xLaudo,1,nTamObs))
		nLin += 1
	EndIf
	If !Empty(Upper(SubStr(xLaudo,46,nTamObs)))
		@ nLin, 016 PSay Upper(SubStr(xLaudo,46,nTamObs))
		nLin += 1
	EndIf
	If !Empty(Upper(SubStr(xLaudo,92,nTamObs)))
		@ nLin, 016 PSay Upper(SubStr(xlaudo,92,nTamObs))
		nLin += 1
	EndIf
	
	If !Empty(Upper(SubStr(xLaudo,138,nTamObs)))
		@ nLin, 016 PSay Upper(SubStr(xlaudo,138,nTamObs))
		nLin += 1
	EndIf
	
	If !Empty(Upper(SubStr(xLaudo,184,nTamObs)))
		@ nLin, 016 PSay Upper(SubStr(xlaudo,184,nTamObs))
		nLin += 1
	EndIf
	
	If !Empty(Upper(SubStr(xLaudo,229,nTamObs)))
		@ nLin, 016 PSay Upper(SubStr(xlaudo,229,nTamObs))
		nLin += 1
	EndIf
	
EndIf

// mensagem dos lacres

If mv_par04 == 2
	For I:=1 to Len(xPED)
		DbSelectArea("ZZ4")
		DbSetOrder(1)
		If (DbSeek(xFilial("ZZ4")+xPED[I]))
			xLacre:="LACRES        "
			Do While !Eof().and. ZZ4_NUM = AllTrim(xPED[I])
				xLacre:=xLacre + space(1) + AllTrim(zz4->ZZ4_LACRE)
				DbSelectArea("ZZ4")
				DbSkip()
			EndDo
		EndIf
	Next
	
	//ESTE BLOCO DE IMPRESSAO DE LACRES FOI ALTERADO POR DENIS
	//NELE EU RECONFIGUREI O TAMANHO DE "xLacre,1,nTamObs", PARA SALTAR DE 45 EM 45
	//DA MANEIRA ANTERIOR ESTAVA CORTANDO ALGUNS DIGITOS DOS LACRES
	//O PROGRAMA ORIGINAL ESTÁ EM BACKUP_040408_ANTES DA ALTERACAO DENIS_IPS001B
	If !Empty(xLacre)
		If !Empty(Upper(SubStr(xLacre,1,nTamObs)))
			//alert(Upper(SubStr(xLacre,1,nTamObs)))
			@ nLin, 016 PSay Upper(SubStr(xLacre,1,nTamObs))
			nLin += 1
		EndIf
		If !Empty(Upper(SubStr(xLacre,46,nTamObs)))
			//alert(Upper(SubStr(xLacre,46,nTamObs)))
			@ nLin, 016 PSay Upper(SubStr(xLacre,46,nTamObs))
			nLin += 1
		EndIf
		If !Empty(Upper(SubStr(xLacre,91,nTamObs)))
			//alert(Upper(SubStr(xLacre,91,nTamObs)))
			@ nLin, 016 PSay Upper(SubStr(xlacre,91,nTamObs))
			nLin += 1
		EndIf
		
		If !Empty(Upper(SubStr(xLacre,136,nTamObs)))
			//alert(Upper(SubStr(xLacre,136,nTamObs)))
			@ nLin, 016 PSay Upper(SubStr(xlacre,136,nTamObs))
			nLin += 1
		EndIf
		
		If !Empty(Upper(SubStr(xLacre,181,nTamObs)))
			//alert(Upper(SubStr(xLacre,181,nTamObs)))
			@ nLin, 016 PSay Upper(SubStr(xlacre,181,nTamObs))
			nLin += 1
		EndIf
		
		If !Empty(Upper(SubStr(xLacre,226,nTamObs)))
			//alert(Upper(SubStr(xLacre,226,nTamObs)))
			@ nLin, 016 PSay Upper(SubStr(xlacre,226,nTamObs))
			nLin += 1
		EndIf
		
	EndIf
	
EndIf

// Dados da clasIficacao do produto e ONU

If mv_par04 == 2
	
	For I:=1 to Len(xOnu)
		xIpsOnu:=xIpsOnu + space(1)+ xOnu[i]
	Next
	
	If !Empty(xIpsOnu)
		n += 1
		@ nLin, 016 PSay "Cl. ONU " +xIpsOnu
	EndIf
	
	For I:=1 to Len(xClaIps)
		xIpsCla:=xIpsCla + space(1) + xClaIps[i]
	Next
	
	If !Empty(xIpsCla)
		nLin += 1
		@ nLin, 016 PSay "Clas.Prod." +xIpscla
	EndIf
EndIf

// lote do pedido de saida
For I:=1 to Len(xLotes)
	xLoteSS:=xLoteSS + space(1) + xLoteS[i]
Next
If !Empty(xLoteSS)
	nLin += 1
	@ nLin, 016 PSay "Lote(s)" +xLoteSS
EndIf


nCol:= 03
Nlin:= 57

//mensagem fixa da nota

If !Empty(xCod_MENS)
	
	If !Empty(Upper(SubStr(xCOD_Mens,1,140)))
		@ nLin, 003 PSay Upper(SubStr(xCod_Mens,1,140))
		nLin += 1
	EndIf
	If !Empty(Upper(SubStr(xCod_mens,141,140)))
		@ nLin, 003 PSay Upper(SubStr(xCod_mens,141,140))
		nLin += 1
	EndIf
	
EndIf

Return

/*
-------------------------------------------------------------------------------------------
Impressao Mensagem no Campo Observacao
-------------------------------------------------------------------------------------------
*/

Static Function MENSOBS()

nTamObs := 70
nCol    := 03
nLin    := 73

If mv_par04 == 2
	Xpedidos:=""
	xVend   :=""
	@ nLin, nCol PSAY "Pedido "
	@ nLin, 15 PSAY "Vendedor "
	@ nLin, 50 PSAY "Cobranca"
	nLin := nLin + 1
	For I:=1 to Len(xPED)
		xpedidos:=xPedidos+AllTrim(xPED[I]) + " "
	Next
	
	@ nLin, nCol PSAY xpedidos
	For I:=1 to Len(xVENDEDOR)
		xVend:=xvend + left(AllTrim(xVENDEDOR[I]),15) + " "
	Next
	
	@ nLin, 15 PSAY xVend
	@ nLin, 50 PSAY AllTrim(xDesc_pag)
	nLin := nLin + 1
	@ nLin, nCol PSAY "END.COB:"+left(xcOB_cli,15) + "-"+ AllTrim(xMUNCON)+ "-" + AllTrim(xESTCON)+ "-" + AllTrim(xCEP)
	nLin := nLin + 1
	@ nLin, nCol PSAY "Portador:"+ AllTrim(xPort)
	
EndIf


// motoristA do pedido d vendas
For I:=1 to Len(xPED)
	DbSelectArea("SC5")
	DbSetOrder(1)
	If (DbSeek(xFilial("SC5")+xPED[I]))
		nlin += 1
		@ nLin, nCol PSay "Motorista:" + left(SC5->C5_MOTORIS,30) + Space(5) + "RG " +SC5->C5_RG
		nlin += 1
		@ nLin, nCol PSay "Placa:" + SC5->C5_Placa1 + "-" + sc5->c5_placa2
		nlin += 1
		@ nLin, nCol PSay "Crv:" + SC5->C5_CRV
	EndIf
NEXT

If !Empty(Upper(SubStr(xMENSAGEM,1,nTamObs)))
	nLin += 1
	@ nLin, nCol PSay Upper(SubStr(xMENSAGEM,1,nTamObs))
EndIf

If !Empty(Upper(SubStr(xMENSAGEM,71,nTamObs)))
	nLin += 1
	@ nLin, nCol PSay Upper(SubStr(xMENSAGEM,71,nTamObs))
EndIf

If !Empty(Upper(SubStr(xMENSAGEM,141,nTamObs)))
	nLin += 1
	@ nLin, nCol PSay Upper(SubStr(xMENSAGEM,141,nTamObs))
EndIf

If !Empty(Upper(SubStr(xMENSAGEM,211,nTamObs)))
	nLin += 1
	@ nLin, nCol PSay Upper(SubStr(xMENSAGEM,211,nTamObs))
EndIf


For I:=1 to len(xTes_fis)
	zMSGNF   := xTES_FIS[I]      //Mensagem do tes para impressao na nf -08/03/04
	zMENSAGEMM := ""
	
	If !Empty(zmsgnf)
		For N := 1 to MLCOUNT(zMSGNF)
			If !Empty(AllTrim(MEMOLINE(zMSGNF,70,N)))
				zMENSAGEMM += AllTrim(MEMOLINE(zMSGNF,100,N)) + space(1)
			EndIf
		Next N
	EndIf
	
	If !Empty(Upper(SubStr(zMENSAGEMM,1,nTamObs)))
		nLin += 1
		@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,1,nTamObs))
	EndIf
	
	If !Empty(Upper(SubStr(zMENSAGEMM,71,nTamObs)))
		nlin += 1
		@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,71,nTamObs))
	EndIf
	
	If !Empty(Upper(SubStr(zMENSAGEMM,141,nTamObs)))
		nlin += 1
		@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,141,nTamObs))
	EndIf
	
	If !Empty(Upper(SubStr(zMENSAGEMM,211,nTamObs)))
		nlin += 1
		@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,211,nTamObs))
	EndIf
	
	If !Empty(Upper(SubStr(zMENSAGEMM,281,nTamObs)))
		nlin += 1
		@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,281,nTamObs))
	EndIf
	
	If !Empty(Upper(SubStr(zMENSAGEMM,351,nTamObs)))
		nlin += 1
		@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,351,nTamObs))
	EndIf
	
	If !Empty(Upper(SubStr(zMENSAGEMM,421,nTamObs)))
		nlin += 1
		@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,421,nTamObs))
	EndIf
	
Next

// Mensagem 2 do cadastro de TES

For I:=1 to Len(xTES_NOT)
	zMSGNF   := xTES_NOT[I]      //Mensagem do tes para impressao na nf -08/03/04
	zMENSAGEMM := ""
	
	If !Empty(zmsgnf)
		For N := 1 to MLCOUNT(zMSGNF)
			If !Empty(AllTrim(MEMOLINE(zMSGNF,70,N)))
				zMENSAGEMM += AllTrim(MEMOLINE(zMSGNF,100,N)) + space(1)
			EndIf
		Next N
	EndIf
	If !Empty(zMensagemm)
		If !Empty(Upper(SubStr(zMENSAGEMM,1,nTamObs)))
			nLin += 1
			@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,1,nTamObs))
			
		EndIf
	EndIf
	
	If !Empty(zMensagemm)
		If !Empty(Upper(SubStr(zMENSAGEMM,71,nTamObs)))
			nlin += 1
			@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,71,nTamObs))
			
		EndIf
	EndIf
	
	If !Empty(zMensagemm)
		If !Empty(Upper(SubStr(zMENSAGEMM,141,nTamObs)))
			nlin += 1
			@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,141,nTamObs))
			
		EndIf
	EndIf
	
	If !Empty(zMensagemm)
		If !Empty(Upper(SubStr(zMENSAGEMM,211,nTamObs)))
			nlin += 1
			@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,211,nTamObs))
			
		EndIf
	EndIf
	
	If !Empty(zMensagemm)
		If !Empty(Upper(SubStr(zMENSAGEMM,281,nTamObs)))
			nlin += 1
			@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,281,nTamObs))
			
		EndIf
	EndIf
	
	If !Empty(zMensagemm)
		If !Empty(Upper(SubStr(zMENSAGEMM,351,nTamObs)))
			nlin += 1
			@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,351,nTamObs))
			
		EndIf
	EndIf
	
	If !Empty(zMensagemm)
		If !Empty(Upper(SubStr(zMENSAGEMM,421,nTamObs)))
			nlin += 1
			@ nLin, nCol PSay Upper(SubStr(zMENSAGEMM,421,nTamObs))
		EndIf
	EndIf
	
	
Next

// dAdos da coleta nota de entrada

For I:=1 to Len(xColeta)
	If !Empty(xColeta)
		If !Empty(Substr(xColeta[I],1,50))
			nLin += 1
			@ nLin, nCol  PSay "CertIficados:" + Substr(xColeta[I],1,50)
		EndIf
		If !Empty(Substr(xColeta[I],51,50))
			nLin += 1
			@ nLin, ncol  PSay Substr(xColeta[I],51,50)
		EndIf
		If !Empty(Substr(xColeta[I],101,50))
			nLin += 1
			@ nLin, ncol  PSay Substr(xColeta[I],101,50)
		EndIf
		If !Empty(Substr(xColeta[I],151,50))
			nLin += 1
			@ nLin, ncol  PSay Substr(xColeta[I],151,50)
		EndIf
		
		If !Empty(Substr(xColeta[I],201,50))
			nLin += 1
			@ nLin, ncol  PSay Substr(xColeta[I],201,50)
		EndIf
		If !Empty(Substr(xColeta[I],251,50))
			nLin += 1
			@ nLin, ncol  PSay Substr(xColeta[I],251,50)
		EndIf
		If !Empty(Substr(xColeta[I],301,50))
			nLin += 1
			@ nLin, ncol  PSay Substr(xColeta[I],301,50)
		EndIf
		If !Empty(Substr(xColeta[I],351,50))
			nLin += 1
			@ nLin, ncol  PSay Substr(xColeta[I],351,50)
		EndIf
	EndIf
	
Next

// Mensagem para a nota de entrada

For I:=1 to Len(xMenNota)
	If !Empty(xMenNota)
		If !Empty(Substr(xMenNota[I],1,50))
			nLin += 1
			@ nLin, nCol  PSay Substr(xMenNota[I],1,50)
		EndIf
		If !Empty(Substr(xMenNota[I],51,50))
			nLin += 1
			@ nLin, ncol  PSay Substr(xMenNota[I],51,50)
		EndIf
		If !Empty(Substr(xMenNota[I],101,50))
			nLin += 1
			@ nLin, ncol  PSay Substr(xMenNota[I],101,50)
		EndIf
		If !Empty(Substr(xMenNota[I],151,50))
			nLin += 1
			@ nLin, ncol  PSay Substr(xMenNota[I],151,50)
		EndIf
	EndIf
Next

Clasfis()  // ClassIficacao fiscal

Return

/*
-------------------------------------------------------------------------------------------
Impressao Parcelamento das Duplicacatas
-------------------------------------------------------------------------------------------
*/

Static Function DUPLIC()

Local nCol     := 5
Local nAjuste  := 0
Local nParc    := 0
Local nDuplIni := ((nFolhas*6)-5)
Local xDuplFin :=  (nFolhas*6)
Local nDuplFin := Min(xDuplFin,Len(xPARC_DUP))

/*
Alert(nUltimo)
Alert(nFolhas)
Alert(nDuplIni)
Alert(nDuplFin)
Alert(Len(xVALOR_DUP))
*/

For BB := nDuplIni To nDuplFin
	nParc++
	If xDUPLICATAS == .T. .and. BB <= Len(xVALOR_DUP)
		@ nLin, nCol + nAjuste      PSay xNUM_DUPLIC + " " + xPARC_DUP[BB]
		@ nLin, nCol + 25 + nAjuste PSay xVALOR_DUP[BB] Picture("@E 999,999,999.99")
		@ nLin, nCol + 50 + nAjuste PSay xVENC_DUP[BB]
		nAjuste += 70
	EndIf
	If nParc == 2 .or. nParc == 4
		nLin    += 1
		nCol    := 5
		nAjuste :=0
	EndIf
	// ira imprimir somente 6 duplicatas por pagina
	If nParc > 6
		Exit
	EndIf
Next

//ImpDup := .F. // Ira imprimir as duplicatas somente na primeira nota fiscal

Return

/*
-------------------------------------------------------------------------------------------
Imprime a Nota Fiscal de Entrada e de Saida
-------------------------------------------------------------------------------------------
*/

Static Function Imprime()

nFolhas := 0

CabNotaFiscal()

If xTIPO # "I"
	ImpDet()     // Detalhe da NF - Produtos
EndIf

// Calculo dos Impostos
Impmenp()

If xTIPO #"I"
	If xTIPO == "P"
		@ 61, 097  PSay xVALOR_IPI  Picture "@E 999,999,999.99"  // Valor do IPI
		@ 61, 125  PSay xTOT_FAT    Picture "@E 999,999,999.99"  // Valor Total NF
	Else
		@ 61, 008  PSay xBASE_ICMS  Picture "@E 999,999,999.99"  // Base do ICMS
		@ 61, 033  PSay xVALOR_ICMS Picture "@E 999,999,999.99"  // Valor do ICMS
		@ 61, 061  PSay xBSICMRET   Picture "@E 999,999,999.99"  // Base ICMS Ret.
		@ 61, 086  PSay xICMS_RET   Picture "@E 999,999,999.99"  // Valor  ICMS Ret.
		nValMerc :=  xVALOR_MERC
		@ 61, 115  PSay nValMerc    Picture "@E 999,999,999.99"  // Valor Tot. Prod.
		@ 63, 012  PSay xFRETE      Picture "@E 999,999,999.99"  // Valor do Frete
		@ 63, 035  PSay xSEGURO     Picture "@E 999,999,999.99"  // Valor Seguro
		@ 63, 092  PSay xVALOR_IPI  Picture "@E 999,999,999.99"  // Valor do IPI
		@ 63, 115  PSay xTOT_FAT    Picture "@E 999,999,999.99"  // Valor Total NF
	EndIf
	// Impressao Dados da Transportadora
	If xTIPO == "P"
		// NAO IMPRIME DADOS TRANSPORTADORA
	Else
		@ 66, 005  PSay xNOME_TRANSP                       // Nome da Transport.
		If xTPFRETE == 'C'                                 // Frete por conta do
			@ 66, 089 PSay "1"                             // Emitente (1)
		Else                                               //     ou
			@ 66, 089 PSay "2"                             // Destinatario (2)
		EndIf          
		
		
		// Nota de entrada
		If MV_PAR04 = 1
			For I:=1 to Len(xPlacaE)
				@ 66,097 PSay  XPlaCAe[i]
			Next
		Else
			For I:=1 to Len(xPED)
				DbSelectArea("SC5")
				DbSetOrder(1)
				If (DbSeek(xFilial("SC5")+xPED_VEND[I]))
					@ 66,097 PSay  Sc5->c5_placa                                             // Res para Numero
				EndIf
			Next
		EndIf
		
		@ 66, 109 PSay xEST_TRANSP           // U.F.
		If !Empty(xCGC_TRANSP)               // Se C.G.C. Transportador nao for Vazio
			@ 66, 117 PSay xCGC_TRANSP Picture "@R 99.999.999/9999-99"
		EndIf
		
		@ 68, 005 PSay xEND_TRANSP                          // Endereco Transp.
		@ 68, 083 PSay xMUN_TRANSP                          // Municipio
		@ 68, 109 PSay xEST_TRANSP                          // U.F.
		@ 68 ,115 PSay ALLTRIM(xIE_TRANSP)                  // Reservado p/Insc. Estad.
		
		If !Empty(xC5_VOLUME)
			@ 70, 005 PSay xC5_VOLUME    Picture "@E@Z 999,999.9999"             // Quant. Volumes
		Else
			If !Empty(xConv)
				If xConv = "M"
					@ 70, 005 PSay (xQtde * xFator)    Picture "@E@Z 999,999.9999"             // Quant. Volumes
				Else
					@ 70, 005 PSay (xQtde / xFator)    Picture "@E@Z 999,999.9999"             // Quant. Volumes
				EndIf
			Else
				@ 70, 005 PSay xQtde    Picture "@E@Z 999,999.9999"             // Quant. Volumes
			EndIf
		EndIf
		@ 70, 085 PSay xNUM_NF  Picture "@!"                          // Especie
		@ 70,105 PSay xPBRUTO    Picture"@E@Z 999,999.99"          // Res para Peso
		@ 70, 125 PSay xPLIQUI     Picture"@E@Z 999,999.99"          // Res para Peso Liquido
		MensObs()
	EndIf
	
EndIf

Return .t.

/*
-------------------------------------------------------------------------------------------
Impressao No. da NF, independente numero de linhas
-------------------------------------------------------------------------------------------
*/

Static Function NUMERANF()

If nLin == 60
	//	@ 60, 130 PSay xNUM_NF
EndIf

Return .t.

/*
-------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------
*/

Static Function CabNotaFiscal()

nfolhas++

SetPrc(0,0)

@ 000,000 PSay CHR(27) + CHR(15) // Comprime Carcteres (17 por Polegada)
@ 000,000 PSay CHR(27) + CHR(48) // Comprime Linhas (1/8 de Polegada)

@ 08, 127 PSay xNUM_NF   // Numero da Nota Fiscal

@ Prow()+2 ,000 PSay " "

@ 13, 131 PSay xNUM_NF   // Numero da Nota Fiscal

If mv_par04 == 1
	@ 17, 110 PSay "X"
	@ 17, 110 PSay "X"
Else
	@ 17, 095 PSay "X"	// NF SAIDA
	@ 17, 095 PSay "X"	// NF SAIDA
EndIf

@ 23, 004 PSay AllTrim(xNATUREZA)                  // Texto da Natureza de Operacao
@ 23, 050 PSay SubStr(xMSGCF,1,LEN(xMSGCF)-1)      // Codigo da Natureza de Operacao
If AllTrim(xEST_CLI) $ "SC"
	@ 23, 072 PSay "251927300"      // Codigo da Natureza de Operacao                                 // U.F.
EndIf

If AllTrim(xEST_CLI) $ "SP"
	@ 23, 072 PSay "821000708117"      // Codigo da Natureza de Operacao                                 // U.F.
EndIf

// Impressao dos Dados do Cliente
@ 26, 005 PSay SUBSTR(xNOME_CLI,1,65)            //Nome do Cliente
@ 26, 070 PSay "["+xCOD_CLI+"] "                //Nome do Cliente

If !Empty(xCGC_CLI)                   // Se o C.G.C. do Cli/Forn nao for Vazio
	@ 26, 095 PSay xCGC_CLI Picture "@R 99.999.999/9999-99"
Else
	@ 26, 095 PSay " "   // Caso seja vazio
EndIf

@ 26, 127 PSay xEMISSAO              										// Data da Emissao do Documento
@ 28, 005 PSay xEND_CLI                                 // Endereco
@ 28, 080 PSay xBAIRRO                                 // Bairro
@ 28, 105 PSay xCEP_CLI Picture "@R 99999-999"           // CEP
@ 28, 135 PSay " "                                      // Reservado  p/Data Saida/Entrada
@ 30, 005 PSay xMUN_CLI                                 // Municipio
@ 30, 060 PSay xTEL_CLI                                 // Telefone/FAX
@ 30, 084 PSay xEST_CLI                                 // U.F.
@ 30, 098 PSay xINSC_CLI                                // Insc. Estadual
@ 30, 135 PSay " "                                      // Reservado p/Hora da Saida

If mv_par04 == 2
	
	nLin := 33
	BB   := 1
	nCol := 10
	
	If ImpDup
		DUPLIC()	// Impressao da Fatura/Duplicata - Ira imprimir somente no primeiro formulario.
	EndIf
	
EndIf

// Dados dos Produtos Vendidos
nLin := 39

Return Nil

/*
-------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------
*/

Static Function ImpRodape()

Local nX := nLin

nLin += ( 55 - nX )

If nLin <> 55
	
	nLin := 55 // este eh o limite para comecar a imprimir os asteriscos
	
EndIf

@ 061, 012  PSay "***.***.***,**" // base icms
@ 061, 038  PSay "***.***.***,**" // valor icms
@ 061, 067  PSay "***.***.***,**" // base st
@ 061, 097  PSay "***.***.***,**" // icms st
@ 061, 120  PSay "***.***.***,**" // valor mercadoria

nLin += 2

@ 063, 012  PSay "***.***.***,**" // valor do frete
@ 063, 038  PSay "***.***.***,**" // valor do seguro
@ 063, 067  PSay "***.***.***,**" // outras despesas acessorias
@ 063, 097  PSay "***.***.***,**" // valor total do Ipi
@ 063, 120  PSay "A transportar" // valor total da nota fiscal

@ 075, 005  PSay "Valores transportados para pagina seguinte.."
@ Prow()+21 ,000 PSay " "
SetPrc(0,0)                                // (Zera o Formulario)

Return Nil

/*
-------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------
*/

Static Function Mensagens()

nLin ++

If Len(xNUM_NFDV) > 0  .and. !Empty(xNUM_NFDV[1])
	@ nLin, 006 PSay "Nota Fiscal Original No." + "  " + xNUM_NFDV[1] + "  " + xPREF_DV[1]
	nLin += 1
EndIf

Return

/*
-------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------
*/
