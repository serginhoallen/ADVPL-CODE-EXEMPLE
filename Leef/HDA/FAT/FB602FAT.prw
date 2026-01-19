#include "totvs.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "fileio.CH"
#INCLUDE "FWPrintSetup.ch"

//MATA415

#DEFINE DMPAPER_A4 9
#DEFINE MAXMENLIN  140                                              // Maximo de caracteres por linha de dados adicionais - Obs
#DEFINE MAXMENLIN1 58                                               // Maximo de caracteres por linha de dados adicionais - Desc
#DEFINE MAXMENLIN2 40                                               // Maximo de caracteres por linha de dados adicionais - Nome Empresa
#DEFINE MAXMENLIN3 15                                               // Maximo de caracteres por linha de dados adicionais - Cod Produto
#DEFINE MAXPRODPAG 6                                                // Maximo de produtos por pagina
#DEFINE MAXTAMCOD  10                                               // Maximo de caracteres por linha de Codigo do Produto
#DEFINE MAXTAMPRD  55                                               // Maximo de caracteres por linha de Descricao do Produto
#DEFINE MAXTAMOBS  160                                              // Maximo de caracteres por linha de observacao
#DEFINE LIMITE1PRD 43                                               // Maximo de produtos por pagina
#DEFINE LIMITE2PRD 49                                               // Maximo de produtos por pagina


/*/{Protheus.doc} FB602FAT
Impressão de Orçamento de Venda.
@type function
@author Bruno Silva
@since 12/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB602FAT()

	Local nCont  := 1
	Local cEnt := CHR(13) + CHR(10)	
	Private _oBrush  := TBrush():New( "" , ( 204 + ( 204 * 256 ) + ( 204 * 65536 ) )     )
	Private _nTotal  := 0
	Private _nPag    := 0
	Private _nPagTot := 0
	Private _nAlqIcm := 0
	Private _nValIcm := 0
	Private _nAlqIPI := 0
	Private _nTotIcm := 0
	Private _nTotGer := 0
	Private _nTotIpi := 0
	Private _nTotQtd := 0
	Private nVlUniCIPI := 0
	Private nVlTotCIPI := 0
	Private cObs  := ""
	Private	cTransp := ""
	Private	cFonTrans :=	""	
	Private	cContat := ""
	Private	cLei := ""
	Private cFrete
	Private cValOrg


	//dbSelectArea("SCJ")
	//SCJ->(dbSetOrder(1))
	//SCJ->(dbSeek(xFilial("SCJ") + "000023"))

	// So pode imprimir orcamenos Liberados ou Aprovados
	If ! SCJ->CJ_XSTATU $ "1.4"
		MsgAlert("Este orçamento não pode ser impresso pois encontra-se "+ IIF(SCJ->CJ_XSTATU=="2","Bloquado.","Reprovado."),"ATENÇÃO")
		Return
	EndIf
	
	cQuery := " SELECT " + cEnt
	
	cQuery += "		CJ_XTRANP,CJ_XMENPOR,CJ_XCODCNT, CJ_XNOMCNT, CJ_XTPFRET, "// CJ_XOBSORC, CK_SCODFAB, " + cEnt

	cQuery += "		CJ_NUM,CJ_EMISSAO,CJ_VALIDA,CJ_FRETE,CJ_XVEND1,CJ_CONDPAG,A1_END AS ENDER, " + cEnt 
	cQuery += "    	A1_BAIRRO AS BAIRRO ,A1_MUN AS MUN,A1_EST AS EST,A1_CEP AS CEP,A1_NOME AS NOME,A1_INSCR AS INSCR, A1_CGC AS CGC,A1_TEL AS TEL, " + cEnt
	cQuery += "		A1_DDD AS DDD,A1_TIPO AS TIPO,A1_COD AS COD,A1_LOJA AS LOJA, 'SA1' AS CLIENTE, " + cEnt
	cQuery += "			       CK_ITEM,CK_NUM,CK_DESCRI, CK_PRODUTO, CK_QTDVEN, CK_PRCVEN, CK_VALOR, CK_ENTREG,CK_TES, " + cEnt
	cQuery += "				   B1_DESC, B1_POSIPI,B1_UM,B1_IPI " + cEnt
//	cQuery += "				   A4_NOME, A4_DDD,A4_TEL,A4_SCONTRA " + cEnt
	cQuery += "			FROM "+ RetSqlName("SCJ") +" SCJ " + cEnt
	cQuery += "						INNER JOIN "+ RetSqlName("SCK") + " SCK ON SCK.CK_FILIAL = SCJ.CJ_FILIAL  " + cEnt
	cQuery += "									  AND SCK.CK_NUM = SCJ.CJ_NUM " + cEnt
	cQuery += "						INNER JOIN "+ RetSqlName("SA1") + " SA1 ON SA1.A1_COD = SCJ.CJ_CLIENTE " + cEnt
	cQuery += "									  AND SA1.A1_LOJA = SCJ.CJ_LOJA " + cEnt
	cQuery += "						INNER JOIN "+ RetSqlName("SB1") + " SB1 ON SB1.B1_COD = SCK.CK_PRODUTO " + cEnt
//	cQuery += "						INNER JOIN "+ RetSqlName("SA4") + " SA4 ON SA4.A4_COD = SCJ.CJ_XTRANSP " + cEnt
	cQuery += "			WHERE SCJ.CJ_FILIAL = '" + xFilial("SCJ") + "' "  + cEnt
	cQuery += "				  AND SCJ.D_E_L_E_T_ <> '*' " + cEnt
	cQuery += "				  AND SB1.D_E_L_E_T_ <> '*' " + cEnt
	cQuery += "				  AND SCK.D_E_L_E_T_ <> '*' " + cEnt
	cQuery += "				  AND SA1.D_E_L_E_T_ <> '*' " + cEnt
	cQuery += "				  AND SCJ.CJ_CLIENTE <> '' " + cEnt
	cQuery += "				  AND SCJ.CJ_PROSPE = '' " + cEnt
	cQuery += "				  AND SCJ.CJ_NUM = '"+ SCJ->CJ_NUM +"' " + cEnt
		
	cQuery += "		UNION " + cEnt

		
	cQuery += "		SELECT " + cEnt
	cQuery += "		CJ_XTRANP,CJ_XMENPOR,CJ_XCODCNT, CJ_XNOMCNT, CJ_XTPFRET, "// CJ_XOBSORC, CK_SCODFAB, " + cEnt
	cQuery += "		 CJ_NUM,CJ_EMISSAO,CJ_VALIDA,CJ_FRETE,CJ_XVEND1,CJ_CONDPAG,US_END AS ENDER, " + cEnt
	cQuery += "		US_BAIRRO AS BAIRRO,US_MUN AS MUN ,US_EST AS EST,US_CEP AS CEP, US_NOME AS NOME,US_INSCR AS INSCR,  US_CGC AS CGC,US_TEL AS TEL, " + cEnt
	cQuery += "		US_DDD AS DDD, US_TIPO AS TIPO,US_COD AS COD, US_LOJA AS LOJA, 'SUS' AS CLIENTE, " + cEnt
	cQuery += "				   CK_ITEM,CK_NUM,CK_DESCRI, CK_PRODUTO, CK_QTDVEN, CK_PRCVEN, CK_VALOR, CK_ENTREG , CK_TES,  " + cEnt
	cQuery += "				   B1_DESC, B1_POSIPI,B1_UM,B1_IPI " + cEnt
//	cQuery += "				   A4_NOME, A4_DDD,A4_TEL,A4_SCONTRA " + cEnt
	cQuery += "			FROM "+ RetSqlName("SCJ") +" SCJ " + cEnt
	cQuery += "						INNER JOIN "+ RetSqlName("SCK") + " SCK ON SCK.CK_FILIAL = SCJ.CJ_FILIAL  " + cEnt
	cQuery += "									  AND SCK.CK_NUM = SCJ.CJ_NUM " + cEnt
	cQuery += "						INNER JOIN "+ RetSqlName("SUS") + " SUS ON SUS.US_COD = SCJ.CJ_PROSPE " + cEnt
	cQuery += "									  AND SUS.US_LOJA = SCJ.CJ_LOJPRO " + cEnt
	cQuery += "						INNER JOIN "+ RetSqlName("SB1") + " SB1 ON SB1.B1_COD = SCK.CK_PRODUTO " + cEnt
//	cQuery += "						INNER JOIN "+ RetSqlName("SA4") + " SA4 ON SA4.A4_COD = SCJ.CJ_STRANSP " + cEnt
	cQuery += "			WHERE SCJ.CJ_FILIAL = '" + xFilial("SCJ") + "' "  + cEnt
	cQuery += "				  AND SCJ.D_E_L_E_T_ <> '*' " + cEnt
	cQuery += "				  AND SB1.D_E_L_E_T_ <> '*' " + cEnt
	cQuery += "				  AND SCK.D_E_L_E_T_ <> '*' " + cEnt
	cQuery += "				  AND SUS.D_E_L_E_T_ <> '*' " + cEnt
	cQuery += "			      AND SCJ.CJ_PROSPE <> '' " + cEnt
	cQuery += "				  AND SCJ.CJ_CLIENTE = '' " + cEnt
	cQuery += "			      AND SCJ.CJ_PROSPE = '' " + cEnt
	cQuery += "				  AND SCJ.CJ_CLIENTE <> '' " + cEnt
	cQuery += "				  AND SCJ.CJ_NUM = '"+ SCJ->CJ_NUM +"' " + cEnt		

	//Alert(SCJ->CJ_NUM)
	memowrite("c:\temp\FB602FAT.txt",cQuery)	
		
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)

	dbSelectArea("TRB")

	ProcRegua(TRB->(RecCount()))
	TRB->(dbGoTop())

	//U_ShowTRB("TRB")

	oFont06N := TFont():New( "Arial",, 06,,.T.)
	oFont06  := TFont():New( "Arial",, 06,,.F.)
	oFont07N := TFont():New( "Arial",, 07,,.T.)
	oFont07  := TFont():New( "Arial",, 07,,.F.)
	oFont08N := TFont():New( "Arial",, 08,,.T.)
	oFont08  := TFont():New( "Arial",, 08,,.F.)
	oFont11N := TFont():New( "Arial",, 11,,.T.)
	
	//Validacoes de setup
	//oRelat := FWMSPrinter():New("Orcamento_Venda_"+ SCJ->CJ_NUM +"_" + cUserName,,.F.,,.T.)
	oRelat := FWMSPrinter():New("Orcamento_Venda_"+ SCJ->CJ_NUM ,IMP_PDF,.F., ,.T.)
	oRelat:SetResolution(72)
	oRelat:SetLandscape()
	oRelat:SetPaperSize(9)
	oRelat:SetMargin(02,02,02,02)
	oRelat:SetFont(oFont06)
	//oRelat:SetUp()	
	oRelat:SetPaperSize(9)
	//oRelat:cPathPDF := "C:\TEMP\Orcamento_Venda_+ SCJ->CJ_NUM"+".PDF"
			
	If TRB->(Eof())
		Alert('Sem informacoes para serem impressas!')
		TRB->(dbCloseArea())
		Return
	EndIf
		
	While !TRB->(EoF())
		cNumero := TRB->CJ_NUM
		
		_nPagTot := 1
		_nPag    := 1
		ImpCabec()
					
		ImpDados()
		
		ImpProd()
		
		MaFisIni(TRB->COD,;								// 1-Codigo Cliente/Fornecedor
		TRB->LOJA,;										// 2-Loja do Cliente/Fornecedor
		"C",;											// 3-C:Cliente , F:Fornecedor
		"N",;											// 4-Tipo da NF
		TRB->TIPO,;										// 5-Tipo do Cliente/Fornecedor
		Nil,;											// 6-Relacao de Impostos que suportados no arquivo
		Nil,;											// 7-Tipo de complemento
		Nil,;											// 8-Permite Incluir Impostos no Rodape .T./.F.
		Nil,;											// 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
		"MATA461",;										// 10-Nome da rotina que esta utilizando a funcao
		Nil,;											// 11-Tipo de documento
		Nil,;  											// 12-Especie do documento
		IIF(TRB->CLIENTE == 'SUS',TRB->COD+TRB->LOJA,""))      // 13- Codigo e Loja do Prospect
	
		
		While TRB->CJ_NUM == cNumero
		 
			MaFisAdd(TRB->CK_PRODUTO,;    // 1-Codigo do Produto ( Obrigatorio )
			TRB->CK_TES,;     // 2-Codigo do TES ( Opcional )
			TRB->CK_QTDVEN,;   // 3-Quantidade ( Obrigatorio )
			TRB->CK_PRCVEN,;     // 4-Preco Unitario ( Obrigatorio )
			0,;  // 5-Valor do Desconto ( Opcional )
			"",;       // 6-Numero da NF Original ( Devolucao/Benef )
			"",;    // 7-Serie da NF Original ( Devolucao/Benef )
			0,;   // 8-RecNo da NF Original no arq SD1/SD2
			0,;     // 9-Valor do Frete do Item ( Opcional )
			0,;     // 10-Valor da Despesa do item ( Opcional )
			0,;     // 11-Valor do Seguro do item ( Opcional )
			0,;     // 12-Valor do Frete Autonomo ( Opcional )
			TRB->CK_VALOR ,;// 13-Valor da Mercadoria ( Obrigatorio )
			0)     // 14-Valor da Embalagem ( Opiconal )
		
			_nAlqIcm := MaFisRet(nCont,"IT_ALIQICM" )
			_nValIcm := MaFisRet(nCont,"IT_VALICM"  ) // Valor do ICMS do item da Nota Fiscal
			_nAlqIPI := MaFisRet(nCont,"IT_ALIQIPI" )
			_nValIPI := MaFisRet(nCont,"IT_VALIPI"  ) // Valor do ICMS do item da Nota Fiscal			
								
			ImpItem(nCont)
			_nTotal += TRB->CK_VALOR
			nCont++
						
			cObs  := StrTran(ALLTRIM(SCJ->CJ_XOBSORC),CHR(13)+ CHR(10)," ")
			//alert(cObs)
			cTransp := TRB->CJ_XTRANP 
			cLei := TRB->CJ_XMENPOR		
			TRB->(dbSkip())	
		EndDo
		
		ImpRoda()
		MaFisEnd()
		oRelat:EndPage()	
		_nTotal := 0
		nCont   := 1
		TRB->(dbSkip())

	EndDo
		
	
	oRelat:EndPage()
	oRelat:Preview()
	
	TRB->(dbCloseArea())

Return


Static Function ImpCabec()

	Local cLogo :=  "logoorc.jpg"//FisxLogo("1")

	oRelat:StartPage()

	//box pagina inteira(duplo para deixar a linha mais grossa)
	oRelat:Box(30,20,580,835)
	oRelat:Box(31,21,579,834)
	
	//box logo
	oRelat:Box(31 ,21 ,100,250)
	//logo
	oRelat:SayBitmap(45,26,cLogo,200,50)
	
	//box dados empresa
	oRelat:Box(31 ,230,100,550)
	
	//Dados Empresa
	cEmp  := AllTrim(SM0->M0_NOMECOM)
	oRelat:SayAlign( 33,  230 ,"Empresa: ", oFont08N,60 , 14,, 1, 0 )	
	oRelat:SayAlign( 33,  290 ,cEmp , oFont08,200 , 14,, 0, 0 )
	
	cEnd  := AllTrim(SM0->M0_ENDENT)
	oRelat:SayAlign( 45,  230 ,"Endereco: ", oFont08N,60 , 14,, 1, 0 )	
	oRelat:SayAlign( 45,  290 ,cEnd, oFont08,150 , 14,, 0, 0 )
	
	cBair := AllTrim(SM0->M0_BAIRENT)
	oRelat:SayAlign( 57,  230 ,"Bairro: ", oFont08N,60 , 14,, 1, 0 )
	oRelat:SayAlign( 57,  290 ,cBair, oFont08,80 , 14,, 0, 0 )
	
	cCep  := Transform(AllTrim(SM0->M0_CEPENT),"@R 99999-999")
 	oRelat:SayAlign( 69,  230 ,"Cep: ", oFont08N,60 , 14,, 1, 0 )	
 	oRelat:SayAlign( 69,  290 ,cCep, oFont08,80 , 14,, 0, 0 )
	
	cCnpj := cValToChar(Transform(AllTrim(SM0->M0_CGC),"@R 99.999.999/9999-99"))
 	oRelat:SayAlign( 81,  230 ,"CNPJ: ", oFont08N,60 , 14,, 1, 0 )
 	oRelat:SayAlign( 81,  290 ,cCnpj, oFont08,80 , 14,, 0, 0 )

	cFone := Transform(StrTran(cValToChar(SM0->M0_TEL),"-",""),"@R (99) 9999-9999")
 	oRelat:SayAlign( 69,  370 ,"Fone: ", oFont08N,60 , 14,, 1, 0 )
 	oRelat:SayAlign( 69,  430 ,cFone, oFont08,120 , 14,, 0, 0 )

	cCida := AllTrim(SM0->M0_CIDENT) + " - " + AllTrim(SM0->M0_ESTENT)
 	oRelat:SayAlign( 57,  370 ,"Cidade: ", oFont08N,60 , 14,, 1, 0 )
 	oRelat:SayAlign( 57,  430 ,cCida, oFont08,100 , 14,, 0, 0 )

	cInsE := AllTrim(SM0->M0_INSC)
 	oRelat:SayAlign( 81,  370 ,"Insc. Estadual: ", oFont08N,60 , 14,, 1, 0 )	
 	oRelat:SayAlign( 81,  430 ,cInsE, oFont08,100 , 14,, 0, 0 )

	//box dados orcamento
	oRelat:Box(31 ,530,100,834)
	//Dados Orcamento
	cOrca  := AllTrim(TRB->CJ_NUM)
	oRelat:SayAlign( 33,  550 ,"Orçamento Venda Nr: ", oFont08N,80 , 14,, 1, 0 )	
	oRelat:SayAlign( 33,  630 ,cOrca , oFont08,80 , 14,, 0, 0 )
	
	oRelat:SayAlign( 33,  700 ,"Orçamento Origem: ", oFont08N,80 , 14,, 1, 0 )	
	oRelat:SayAlign( 33,  780 ,Alltrim(SCJ->CJ_COTCLI) , oFont08,80 , 14,, 0, 0 )		
		
	cEmis  := DtoC(StoD(TRB->CJ_EMISSAO))
	oRelat:SayAlign( 45,  550 ,"Emissão: ", oFont08N,80 , 14,, 1, 0 )
	oRelat:SayAlign( 45,  630 ,cEmis , oFont08,80 , 14,, 0, 0 )	

	cVald  := DtoC(StoD(TRB->CJ_VALIDA))
	oRelat:SayAlign( 57,  550 ,"Orçamento Válido Até: ", oFont08N,80 , 14,, 1, 0 )	
	oRelat:SayAlign( 57,  630 ,cVald , oFont08,80 , 14,, 0, 0 )	
	
	cLoEnt := AllTrim(TRB->ENDER) + " - " + AllTrim(TRB->BAIRRO)
	oRelat:SayAlign( 69,  550 ,"Local de Entrega: ", oFont08N,80 , 14,, 1, 0 )	
	oRelat:SayAlign( 69,  630 ,cLoEnt , oFont08,100 , 14,, 0, 0 )	
	
	cCidEn := AllTrim(TRB->MUN)
	oRelat:SayAlign( 81,  550 ,"Cidade: ", oFont08N,80 , 14,, 1, 0 )	
	oRelat:SayAlign( 81,  630 ,cCidEn , oFont08,100 , 14,, 0, 0 )	
	
	cUfEn  := AllTrim(TRB->EST)
	oRelat:SayAlign( 69,  730 ,"UF: ", oFont08N,60 , 14,, 1, 0 )	
	oRelat:SayAlign( 69,  790 ,cUfEn , oFont08,80 , 14,, 0, 0 )	
	
	cCepEn := Transform(AllTrim(TRB->CEP),"@R 99999-999")
	oRelat:SayAlign( 81,  730 ,"CEP: ", oFont08N,60 , 14,, 1, 0 )	
	oRelat:SayAlign( 81,  790 ,cCepEn , oFont08,80 , 14,, 0, 0 )	
	//box cinza ap
	oRelat:FillRect({101, 22, 110, 833}, _oBrush)

Return


Static Function ImpDados()

	//box Clientes
	oRelat:Box(106,21,175,520)		
	//dados Cliente
	
	cCliente := AllTrim(TRB->NOME) 
	oRelat:SayAlign( 106,  21 ,"Cliente: ", oFont08N,60 , 14,, 1, 0 )	
	oRelat:SayAlign( 106,  81 ,cCliente , oFont08,210 , 14,, 0, 0 )	

	cCnpjCli := cValToChar(Transform(AllTrim(TRB->CGC),"@R 99.999.999/9999-99"))
	oRelat:SayAlign( 118,  21 ,"CNPJ: ", oFont08N,60 , 14,, 1, 0 )	
	oRelat:SayAlign( 118,  81 ,cCnpjCli , oFont08,80 , 14,, 0, 0 )	

	cEndCli  := AllTrim(TRB->ENDER)
	oRelat:SayAlign( 130,  21 ,"Endereço: ", oFont08N,60 , 14,, 1, 0 )	
	oRelat:SayAlign( 130,  81 ,cEndCli , oFont08,210 , 14,, 0, 0 )	

	cCidCli  := AllTrim(TRB->MUN)
	oRelat:SayAlign( 142,  21 ,"Cidade: ", oFont08N,60 , 14,, 1, 0 )	
	oRelat:SayAlign( 142,  81 ,cCidCli , oFont08,80 , 14,, 0, 0 )	
				
	cFone    := "(" + AllTrim(cValToChar(TRB->DDD)) + ") - " + cValToChar(Transform(AllTrim(TRB->TEL),"@R 9999-9999"))
	oRelat:SayAlign( 154,  21 ,"Fone: ", oFont08N,60 , 14,, 1, 0 )	
	oRelat:SayAlign( 154,  81 ,cFone , oFont08,80 , 14,, 0, 0 )	

	cContato := "Contato"//AllTrim(fBuscaCPO("SU5",1, xFilial("SU5") + TRB->CJ_XCODCNT, "U5_CONTAT" ))
	oRelat:SayAlign( 106,  300 ,"Contato Cliente: ", oFont08N,80 , 14,, 1, 0 )	
	oRelat:SayAlign( 106,  380 ,cContato , oFont08,80 , 14,, 0, 0 )	

	cIE      := AllTrim(TRB->INSCR)
	oRelat:SayAlign( 118,  300 ,"IE: ", oFont08N,80 , 14,, 1, 0 )	
	oRelat:SayAlign( 118,  380 ,cIE , oFont08,80 , 14,, 0, 0 )	

	cBairro  := AllTrim(TRB->BAIRRO)
	oRelat:SayAlign( 130,  300 ,"Bairro: ", oFont08N,80 , 14,, 1, 0 )	
	oRelat:SayAlign( 130,  380 ,cBairro , oFont08,80 , 14,, 0, 0 )	

	cUF      := AllTrim(TRB->EST)
	oRelat:SayAlign( 142,  300 ,"Estado: ", oFont08N,40 , 14,, 1, 0 )	
	oRelat:SayAlign( 142,  340 ,cUF , oFont08,40 , 14,, 0, 0 )	

	cCep     := AllTrim(TRB->CEP)
	oRelat:SayAlign( 142,  340 ,"CEP: ", oFont08N,40 , 14,, 1, 0 )	
	oRelat:SayAlign( 142,  380 ,cCep , oFont08,40 , 14,, 0, 0 )	

	cEmail   := AllTrim(fBuscaCPO("SU5",1, xFilial("SU5") + TRB->CJ_XCODCNT, "U5_EMAIL" ))
	oRelat:SayAlign( 154,  300 ,"E-mail: ", oFont08N,80 , 14,, 1, 0 )	
	oRelat:SayAlign( 154,  380 ,cEmail , oFont08,120 , 14,, 0, 0 )	
	
	//box pagamento
	oRelat:Box(106,500,175,834)			
	//dados Pagamento
	SE4->(dbSetOrder(1))
	SE4->(MsSeek(xFilial("SE4")+TRB->CJ_CONDPAG))
	cPagam := AllTrim(SE4->E4_DESCRI)
	oRelat:SayAlign( 106,  500 ,"Pagamento:", oFont08N,50 , 14,, 0, 0 )	
	oRelat:SayAlign( 106,  550 ,cPagam , oFont08,80 , 14,, 0, 0 )

	cFrete := TRB->CJ_XTPFRET
	
	oRelat:SayAlign( 118,  500 ,"Frete: ", oFont08N,50 , 14,, 1, 0 )	
	oRelat:SayAlign( 118,  550 ,tipoFrete(cFrete) , oFont08,80 , 14,, 0, 0 )
	cValOrg := TRB->CJ_FRETE 	
	cValFr := "R$ " + Transform(TRB->CJ_FRETE,"@E 999,999.99")
		
	oRelat:SayAlign( 130,  500 ,"Valor Frete: ", oFont08N,50 , 14,, 1, 0 )	
	oRelat:SayAlign( 130,  550 ,cValFr , oFont08,80 , 14,, 0, 0 )	
		
	//box vendedor
	oRelat:Box(106,660,175,834)			
	//dados Vendedor
	oRelat:SayAlign( 106,  660 ,"Vendedor: ", oFont08N,40 , 14,, 1, 0 )	
	oRelat:SayAlign( 118,  660 ,"Fone: ", oFont08N,40 , 14,, 1, 0 )	
	oRelat:SayAlign( 130,  660 ,"E-mail: ", oFont08N,40 , 14,, 1, 0 )	
		
	SA3->(dbSetOrder(1))
	If SA3->(MsSeek(xFilial("SA3")+TRB->CJ_XVEND1))
		cVend    := AllTrim(SA3->A3_NOME)
		oRelat:SayAlign( 106,  700 ,cVend , oFont08,120 , 14,, 0, 0 )	
			
		cVenFone := "(" + AllTrim(cValToChar(SA3->A3_DDDTEL)) + ") - " + cValToChar(Transform(AllTrim(SA3->A3_TEL),"@R 9999-9999"))
		oRelat:SayAlign( 118,  700 ,cVenFone , oFont08,120 , 14,, 0, 0 )	
		
		cVenMail := AllTrim(SA3->A3_EMAIL)
		oRelat:SayAlign( 130,  700 ,cVenMail , oFont08,120 , 14,, 0, 0 )	
	EndIf
	
	cAssina  := " __________________________"
	oRelat:SayAlign( 160,  665 ,"Assinatura: ", oFont08N,40 , 14,, 1, 0 )	
	oRelat:SayAlign( 160,  705 ,cAssina , oFont08,120 , 14,, 0, 0 )		
	
	//box cinza ap dados clientes/vendedor/pagm
	oRelat:FillRect({176, 22, 186, 833}, _oBrush)	
	
Return


Static Function ImpProd()

	//linha separacao cabeçalho/informacoes
	oRelat:Line(189,21, 189,834) 

	//box produtos(12 colunas - 11 box's)
	// Item
	oRelat:Box(181,21 ,450,834)	
	
	// Codigo	
	oRelat:Box(181,40 ,450,834)
	
	// Descricao			
	oRelat:Box(181,180,450,834)
	oRelat:Box(181,180,450,834)
	
	//NCM
	oRelat:Box(181,430,450,834)
	
	// Quant	
	//oRelat:Box(181,440,450,834)
	oRelat:Box(181,475,450,834)
	
	// Preço Unit.			
	//oRelat:Box(181,500,450,834)
	oRelat:Box(181,515,450,834)
	
	// Total s/ IPI			
	//oRelat:Box(181,550,450,834)		
	oRelat:Box(181,570,450,834)
	
	// % IPI	
	//oRelat:Box(181,600,450,834)
	oRelat:Box(181,615,450,834)
	
	// Val Unit c/ IPI		
	//oRelat:Box(181,650,450,834)
	oRelat:Box(181,670,450,834)
	
	// Val Tot c/ IPI.
	//oRelat:Box(181,690,450,834)
	oRelat:Box(181,720,450,834)
	
	// % ICMS
	//oRelat:Box(181,740,450,834)
	oRelat:Box(181,785,450,834)
					
	// Total Geral R$
	// oRelat:Box(181,795,450,834)	
	//oRelat:Box(181,780,450,834)

	// linha separacao cabecalho/informacoes
	oRelat:Line(195,21, 195,834) 
	
	// titulos
 	oRelat:SayAlign( 183,  21  ,"Item"              , oFont08N,19 , 14,, 2, 0 )
 	oRelat:SayAlign( 183,  40  ,"Código"            , oFont08N,70 , 14,, 2, 0 ) 	
 	oRelat:SayAlign( 183,  180 ,"Descrição Produto" , oFont08N,300, 14,, 2, 0 ) 	 	
 	oRelat:SayAlign( 183,  430 ,"N.C.M."            , oFont08N,50 , 14,, 2, 0 )
 	oRelat:SayAlign( 183,  475 ,"Quant."            , oFont08N,45 , 14,, 2, 0 )
 	oRelat:SayAlign( 183,  515 ,"Preço Unit."       , oFont08N,55 , 14,, 2, 0 )
 	oRelat:SayAlign( 183,  570 ,"Total s/ IPI"      , oFont08N,50 , 14,, 2, 0 )
 	oRelat:SayAlign( 183,  615 ,"% IPI"             , oFont08N,50 , 14,, 2, 0 )
 	oRelat:SayAlign( 183,  670 ,"Val Unit c/ IPI"   , oFont08N,50 , 14,, 2, 0 )
 	oRelat:SayAlign( 183,  720 ,"Val Tot c/ IPI"    , oFont08N,60 , 14,, 2, 0 )
 	oRelat:SayAlign( 183,  785 ,"% ICMS"            , oFont08N,45 , 14,, 2, 0 )
 	 	
 	//oRelat:SayAlign( 181,  780 ,"Total c/ Imp. R$"     , oFont08N,55 , 14,, 2, 0 )		
		
Return

Static Function ImpItem(nCont)
	
	Local _cCodigo
	Local nLinha := nCont * 15
	Local nI	
	Local cDesc   := AllTrim(TRB->CK_DESCRI)	
	Local aDesc := {}
	Local cNCM 
	
	aAdd(aDesc,SubStr(cDesc,1,60) )
	If ! Empty(SubStr(cDesc,61))
		aAdd(aDesc,SubStr(cDesc,61) )
	EndIf
	
	For nI := 1 To Len(aDesc)	
				
		If nI == 2		
			//nLinha += 7
			//cDesc   := AllTrim(TRB->CK_DESCRI)		
 			oRelat:SayAlign( 184 + nLinha+7,  180 ,aDesc[nI], oFont06,300 , 14,, 0, 0 )
 		Else	
					
			//dados Produtos
			cItem   := AllTrim(TRB->CK_ITEM)
	 		oRelat:SayAlign( 184 + nLinha,  21 ,cItem, oFont07,19 , 14,, 2, 0 )	
	 		
	 		oRelat:SayAlign( 184 + nLinha,  180 ,aDesc[nI], oFont06,300 , 14,, 0, 0 )
			
			_cCodigo := AllTrim(TRB->CK_PRODUTO)			
	 		oRelat:SayAlign( 184 + nLinha,  40 ,_cCodigo, oFont07,150, 14,, 0, 0 ) 		
	 		 		 		
	 		//( < nRow>, < nCol>, < cText>, [ oFont], [ nWidth], [ nHeigth], [ nClrText], [ nAlignHorz], [ nAlignVert ] )					 		
	 		oRelat:SayAlign( 184 + nLinha,  180 ,aDesc[nI], oFont06,300 , 14,, 0, 0 )		 	
	 		
	 		cQuant  := Alltrim(Transform(TRB->CK_QTDVEN,"@E 999,999.99"))
	 		oRelat:SayAlign( 184 + nLinha,  475 ,cQuant, oFont07,50 , 14,, 2, 0 )
	 		
	 		cNCM := Alltrim(TRB->B1_POSIPI)
	 		oRelat:SayAlign( 184 + nLinha,  430 ,cNCM, oFont07,55 , 14,, 2, 0 )
	 		
	 		// Preço Unit.
	 		cPrcVen := Alltrim(Transform(TRB->CK_PRCVEN,"@E 999,999,999.99"))
	 		oRelat:SayAlign( 184 + nLinha,  515 ,cPrcVen, oFont07,65 , 14,, 2, 0 )
	 		
	 		// Total s/ IPI
	 		cTotSIPI := Alltrim(Transform(TRB->CK_VALOR,"@E 999,999,999.99"))		
	 		oRelat:SayAlign( 184 + nLinha,  570 ,cTotSIPI, oFont07,55 , 14,, 2, 0 )
	 		
	 		//% IPI
	 		cIPI    := Alltrim(Transform(_nAlqIPI,"@E 99.99"))
	 		oRelat:SayAlign( 184 + nLinha,  615 ,cIPI, oFont07,60 , 14,, 2, 0 )
	 		
	 		// Val Unit c/ IPI
	 		cValIPI    := Alltrim(Transform(TRB->CK_PRCVEN+_nValIPI,"@E 999,999,999.99"))
	 		oRelat:SayAlign( 184 + nLinha,  670 ,cValIPI, oFont07,60 , 14,, 2, 0 )
	 		
	 		//Val Tot c/ IPI
	 		cValCIPI    := Alltrim(Transform(TRB->CK_VALOR + _nValIPI,"@E 999,999,999.99"))
	 		oRelat:SayAlign( 184 + nLinha,  720 ,cValCIPI, oFont07,75 , 14,, 2, 0 )
	 		
	 		// % ICMS
	 		cICMS    := Alltrim(Transform(_nAlqIcm,"@E 99.99"))
	 		oRelat:SayAlign( 184 + nLinha,  785 ,cICMS, oFont07,55 , 14,, 2, 0 )
	 		
	 		//cTotCImp  := Alltrim(Transform(TRB->CK_VALOR + _nValIcm + _nValIPI,"@E 999,999,999.99"))
	 		//cTotCImp  := Alltrim(Transform(TRB->CK_VALOR + _nValIPI,"@E 999,999,999.99"))
	 		//oRelat:SayAlign( 184 + nLinha,  780 ,cTotCImp, oFont07,60 , 14,, 2, 0 )	 	
	 		
	 		_nTotQtd   += TRB->CK_QTDVEN	 			 	
	 		nVlUniCIPI += TRB->CK_PRCVEN + _nValIPI
	 		nVlTotCIPI += TRB->CK_VALOR + _nValIPI

 		EndIf
 	Next nI
 	
 	If nCont > 1
 		oRelat:Line(184 +nLinha,21, 184 +nLinha,834,1)
 	EndIf 

Return


Static Function ImpRoda()

	Local aRet := {}
	Local nAument := 0
	Local i	
	Local cTotQtd	 			  		
	Local cTotUnIPI
	Local cTotTotIPI
	Local nX
	Local nObs	
	Local aParObs
	Local aObs
	Local aNCM
	
	Local aParams := {}
	
	//box Transportador e total / observacao
	oRelat:Box(450,21,540,834)
					 										
	oRelat:SayAlign( 452,  415 ,"Totais: ", oFont08N,50 , 14,, 1, 0 )
		
	//If cFrete == 'C'
		//_nTotal += cValOrg
	//EndIf
	
	oRelat:Box(450,475,466,515)	
	cTotQtd := Alltrim(Transform(_nTotQtd,"@E 999,999,999,999.99"))
	oRelat:SayAlign( 454,  475 , cTotQtd , oFont07,50 , 14,, 2, 0 ) 
	
	oRelat:Box(450,670,466,770)
	cTotUnIPI := Alltrim(Transform(nVlUniCIPI,"@E 999,999,999,999.99"))
	oRelat:SayAlign( 454,  670 , cTotUnIPI , oFont07,65 , 14,, 2, 0 )
	
	oRelat:Box(450,720,466,785)
	cTotTotIPI := Alltrim(Transform(nVlTotCIPI,"@E 999,999,999,999.99"))
	oRelat:SayAlign( 454,  720 , cTotTotIPI , oFont07N,75 , 14,, 2, 0 )
	
	/*	
	// Impressão das informações de NCM
	aNCM := Separa(Alltrim(GetMv("FB_ORCOBS0")),";")
	nLin := 455
	For nX := 1 To Len(aNCM)		
		If ! Empty(aNCM[nX])			
			oRelat:SayAlign( nLin,  33 ,aNCM[nX], oFont08,719 , 14,, 0, 0 )	
			nLin += 9			
		EndIf		
	Next nX	
	*/
						
	aAdd(aParams,Alltrim(GetMv("FB_ORCOBS1")))
	aAdd(aParams,Alltrim(GetMv("FB_ORCOBS2")))
	aAdd(aParams,Alltrim(GetMv("FB_ORCOBS3")))
	aAdd(aParams,Alltrim(GetMv("FB_ORCOBS4")))
	aAdd(aParams,Alltrim(GetMv("FB_ORCOBS5")))
	aAdd(aParams,Alltrim(GetMv("FB_ORCOBS6")))
	
	// Imprime parametros das informações fixas
	nLin := 470
	For nX := 1 To Len(aParams)		
		If ! Empty(aParams[nX])
			aParObs := fQuebraMSG("- "+ aParams[nX], 210)	
			For nObs := 1 To Len(aParObs)
				oRelat:SayAlign( nLin,  28 ,aParObs[nObs], oFont08,719 , 14,, 0, 0 )	
				nLin += 9
			Next	nObs
		EndIf		
	Next nX	
		
	oRelat:Say( 550,  25 ,"Observacões: ", oFont08N,60 , 14,, 0, 0 )
	oRelat:Say( 550,  81 , SubStr(cObs,1,200), oFont08)
	
	/*
	aRet := _MSG(cObs,300)
	oRelat:Say( 540,  21 ,"Observacões: ", oFont08N,60 , 14,, 0, 0 )	
	For i := 1 to Len(aRet)
		If i <= 2
			nAument := 12 * i
			oRelat:Say( 528 + nAument,  81 , aRet[i] , oFont08)	
		EndIf	
	Next
	*/
		
	oRelat:Line(563,21, 563,834) 

	/*
	If !Vazio(cLei)
		cLei := SUBSTR(Formula(cLei),0,300)
		oRelat:SayAlign( 564,  21 ,"* " + cLei, oFont08N,719 , 14,, 0, 0 )	
	EndIf		
	*/	
	
	oRelat:SayAlign( 564,  21 ,"Transportador: ", oFont08N,80 , 14,, 1, 0 )		
	oRelat:SayAlign( 564,  221 ,"Fone: ", oFont08N,80 , 14,, 1, 0 )
	//oRelat:SayAlign( 564,  421 ,"Contato: ", oFont08N,60 , 14,, 1, 0 )	
	SA4->(dbSetOrder(1))
	
	If SA4->(MsSeek(xFilial("SA4")+cTransp))		
		cTranspN   := AllTrim(SA4->A4_NOME)
		oRelat:SayAlign( 564,  101 ,cTranspN , oFont08,120 , 14,, 0, 0 )

		cFonTrans := "(" + AllTrim(cValToChar(SA4->A4_DDD)) + ") - " + cValToChar(Transform(AllTrim(SA4->A4_TEL),"@R 9999-9999"))
		oRelat:SayAlign( 564,  301 ,cFonTrans , oFont08,120 , 14,, 0, 0 )		
	EndIf
	
	oRelat:SayAlign( 582, 780 ,"Página "+ cValToChar(_nPag) +" de "+ cValToChar(_nPagTot) +" ." , oFont08N,60 , 14,, 0, 0 )	
	
Return


Static Function fQuebraMSG(_cObs,_nTam)
	Local aRet := {}
	Local cMsg := ""		
	Local nPos := 1
	cMsg  := StrTran(ALLTRIM(_cObs),CHR(13)+ CHR(10)," ")	
	
	While ! Empty(_cObs)
		aAdd(aRet,  SubStr(cMsg,nPos,_nTam))
		nPos += _nTam
		_cObs :=  SubStr(cMsg,nPos)
	EndDo
Return aRet

/*
Static Function _MSG(_cObs,_nTam)

	Local _aMsg := {}
	Local _i    := 0

	_cObs := StrTran(_cObs, " ", ";")
	Do While At(";;", _cObs) != 0
		_cObs := StrTran(_cObs, ";;", ";")
	EndDo

	_aObs := {}
	Do While Len(_cObs) > 0
		If At(";", _cObs) != 0
			AADD(_aObs, SubStr(_cObs, 1, At(";", _cObs) -1))
			_cObs := Stuff(_cObs, 1, At(";", _cObs), "")
		Else
			_cObs := ""
		EndIf
	EndDo
	
	_cObs := ""
	For _i := 1 To Len(_aObs)
		If Len(_cObs + cValToChar(_aObs[_i])) > _nTam
			AADD(_aMsg, Padr(_cObs,_nTam))
			_cObs := _aObs[_i] + " "
		Else
			_cObs := _cObs + _aObs[_i] + " "
		EndIf
	Next _i

	If AllTrim(_cObs) != ""
		AADD(_aMsg, Padr(_cObs,_nTam))
	EndIf

Return _aMsg
*/

Static Function tipoFrete(cTipFrete)
	if cTipFrete == "C"
		Return "CIF"
	elseif cTipFrete == "F"
		Return "FOB"
	elseif cTipFrete == "T"
		Return "Por Conta Terceiros"
	elseif cTipFrete == "S"
		Return "Sem Frete"
	endIf
Return "Nenhum"
 