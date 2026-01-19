#include 'totvs.ch'
#include 'colors.ch'
#DEFINE OPINC		1
#DEFINE OPALT		2
#DEFINE OPCOP		3
#DEFINE OPDEL		4

/*/{Protheus.doc} MT120FIM
Programa responsavel por enviar email com os dados do PC ao fornecedor
@author Jan Ravier
@since 14/02/2021
@type function
/*/
user function EMailPCBN(cPedido,cFornece,cLoja,cContato,cNota)

	local aPedCom  := {}
	local aMail    := {}
	local cNomeEmp := fwEmpName(cEmpAnt)
	local cNomeFil := alltrim(FWFilialName())
	local cTit     := ''
	local cBody    := ''
	local lRet     := .t.
	Local cMAILCC  := Alltrim( SuperGetMV("LF_BNCC", ," ") ) /* Email para com Cópia*/
	Local cMAILCCO := Alltrim( SuperGetMV("LF_BNCCO", ," ") ) /* Email para com Cópia Oculta*/


	aMail := {allTrim(posicione('SA2', 1, xFilial('SA2') + cFornece + cLoja, 'A2_EMAIL'))}
	// Alert(aMail[1])
	if !(empty(aMail[1]))
//		Alert(aMail[1])
		aAreaBkp:= SC7->(getArea())
		dbSelectArea('SC7')
		dbSetOrder(1)
		if dbSeek(xFilial('SC7') + cPedido)
			aAdd(aPedCom,cPedido)
			aAdd(aPedCom,allTrim(posicione('SA2', 1, xFilial('SA2') + cFornece + cLoja, 'A2_NOME') + ' - ' + allTrim(cFornece) + '/' + cLoja))
			aAdd(aPedCom,cNomeEmp + ' - ' + cNomeFil)
			aAdd(aPedCom,allTrim(cContato))
			aAdd(aPedCom,"*** PEDIDO DE BENEFICIAMENTO *** "+allTrim(SC7->C7_OBS))
			aAdd(aPedCom,{})   //6
			aAdd(aPedCom,cNota)
			aAdd(aPedCom,SC7->C7_COND+" "+posicione("SE4",1,xFilial("SE4")+SC7->C7_COND,"E4_DESCRI"))  //8
			while SC7->C7_NUM == cPedido
				aAdd(aPedCom[6],{;
					SC7->C7_ITEM,;
					SC7->C7_PRODUTO,;
					posicione('SB1', 1, xFilial('SB1') + SC7->C7_PRODUTO, 'B1_DESC'),;
					SC7->C7_UM,;
					SC7->C7_QUANT,;
					SC7->C7_PRECO,;
					SC7->C7_TOTAL,;
					dtoc(SC7->C7_DATPRF);
					})
				dbSelectArea('SC7')
				dbSkip()
			enddo
		else
			lRet := .F.
		endif
		restArea(aAreaBkp)
		cTit  := cNomeEmp + ' - ' + cNomeFil + ' - Pedidos de Compra ' + ' ' + aPedCom[1] + ' Beneficiamento'
		cBody := A120GMailBN(aPedCom,1)
		cArqPdf := PDFPcbn(aPedCom)
		if !(File(cArqPdf))
			lRet := .F.
			msgStop('Arquivo PDF não foi gerado -> ' + cArqPdf, 'Atenção')
		endif

		if !empty(cBody)
	        /* U_HTM2PDF(cBody,'PedCompra')*/
			aNerr:={}
					/*
					cNomArq 	:= 'PedCompra.pdf'
					cArqLoc 	:= 'c:/temp/' + cNomArq
					cArqSrv 	:= '\spool\'
					cpyT2S(cArqLoc,cArqSrv,.T.)
					aadd(aNerr,cArqSrv+cNomArq)
					*/
			aadd(aNerr,cArqPdf)
			if !U_SLMAIL(aMail[1],cMAILCC,cMAILCCO,cTit,aNerr,cBody,'compras@agshidraulicos.com.br')
				lRet := .F.
				msgStop('Falha ao enviar E-Mail para ' + aMail[1], 'Atenção')
			endif
		else
			msgStop('Falha ao Gerar O Corpo do Email(CBody) ', 'Atenção')
			lRet := .F.
		endif

	else
		lRet := .F.
	endif
return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} A120GMailBN()
Gera corpo do e-mail do aviso de Pedido de Compra enviado para o Fornecedor - Beneficiamento (AGS)
@param aPedCom		[1] 		- Pedido de Compra
					[2] 		- Fornecedor/Loja
					[3] 		- Cliente
					[4] 		- Contato 
					[5] 		- Obs C7
					[6][x]		- Itens do Pedido
					[6][x][1]	- Num. Item do Pedido
					[6][x][2]	- C?. Produto
					[6][x][3]	- Descri?o
					[6][x][4]	- Unidade de Medida
					[6][x][5]	- Quantidade
					[6][x][6]	- Valor Unit?io
					[6][x][7]	- Valor Total   
					[6][x][8]	- Data de Entrega 
					[7] 		- Nota+serie
@author Jos?Eul?io / Alterado por Daniel Assis - Leef 2021
@version P12.1.2
/*/
//-------------------------------------------------------------------
Static Function A120GMailBN (aPedCom,nOpMail)
	Local nI		:= 0
	Local cRet		:= ""
	Local cHTMLSrc	:= "\samples\wf\MATA120BN_Mail001.html"
	Local cHTMLDst	:= "\spool\MATA120BN_MTmp001.htm" //Destino deve ser .htm pois o metodo :SaveFile salva somente neste formato.
	Local oHTMLBody	:= Nil
	Local lRet		:= .F.

	If File(cHTMLSrc)
		oHTMLBody:= TWFHTML():New(cHTMLSrc)
		lRet	 := .T.
	EndIf

	If lRet
		Do Case
		Case nOpMail == OPINC
			oHTMLBody:ValByName('cOpera'	,"gerado")
			oHTMLBody:ValByName('cMsgMail'	,"separados e enviados conforme as datas de entrega informadas")
		Case nOpMail == OPALT
			oHTMLBody:ValByName('cOpera'	,"atualizado")
			oHTMLBody:ValByName('cMsgMail'	,"separados e enviados conforme as datas de entrega informadas")
		Case nOpMail == OPCOP
			oHTMLBody:ValByName('cOpera'	,"gerado")
			oHTMLBody:ValByName('cMsgMail'	,"separados e enviados conforme as datas de entrega informadas")
		Case nOpMail == OPDEL
			oHTMLBody:ValByName('cOpera'	,"cancelado")
			oHTMLBody:ValByName('cMsgMail'	,"desconsiderados")
		EndCase
		ntotal:=0
		For nI := 1 to Len(aPedCom[6])
			ntotal+=aPedCom[6][nI][7]
		Next
		cTotPed:="R$ "+Transform(ntotal,"@E 9,999,999.99")

		//- Cabe?lho do informe.
		oHTMLBody:ValByName('cPedCom'	,aPedCom[1])
		oHTMLBody:ValByName('cFornLoja'	,aPedCom[2])
		oHTMLBody:ValByName('cCliente'	,aPedCom[3])
		oHTMLBody:ValByName('cContato'	, aPedCom[4] + '.')
		oHTMLBody:ValByName('cObsSC7'		,aPedCom[5])
		oHTMLBody:ValByName('cNotaFiscal'	,aPedCom[7])
		oHTMLBody:ValByName('cCondPagto'	,aPedCom[8])
		oHTMLBody:ValByName('cValPedido'	,cTotPed)
		//- Detalhamento dos itens
		For nI := 1 to Len(aPedCom[6])
			aADD(oHTMLBody:ValByName('It.cItem')		,aPedCom[6][nI][1])
			aADD(oHTMLBody:ValByName('It.cCod')			,aPedCom[6][nI][2])
			aADD(oHTMLBody:ValByName('It.cDesc')		,aPedCom[6][nI][3])
			aADD(oHTMLBody:ValByName('It.cUM')			,aPedCom[6][nI][4])
			aADD(oHTMLBody:ValByName('It.nQuant')		,Transform(aPedCom[6][nI][5],"999,999"))
			aADD(oHTMLBody:ValByName('It.nVlUnit')		,Transform(aPedCom[6][nI][6],"@E 999,999.99"))
			aADD(oHTMLBody:ValByName('It.nTotal')		,Transform(aPedCom[6][nI][7],"@E 999,999.99"))
			aADD(oHTMLBody:ValByName('It.dDtEntrega')	,aPedCom[6][nI][8])
		Next

		oHTMLBody:SaveFile(cHTMLDst)
		cRet:= MtHTML2Str(cHTMLDst)
		FErase(cHTMLDst)
	EndIf
Return cRet



Static Function PDFPcbn(aPedCom)
	Local nI
	Private oFont10c   := TFont():New("Courier New" ,,10,,.F.,,,,,.F.,.F.)
	Private oFont10n   := TFont():New("Courier New" ,,10,,.T.,,,,,.F.,.F.)
	Private oFont10a   := TFont():New("Arial" ,,11,,.F.,,,,,.F.,.F.)
	Private oFont22    := TFont():New("Arial" ,,22,,.F.,,,,,.F.,.F.)
	Private oFont14    := TFont():New("Arial" ,,14,,.F.,,,,,.F.,.F.)
	Private oFont10    :=  oFont10a
	Private oPrint     := Nil
	Private nLinha     := 30
	Private nColuna    := 48
	Private nJLinha    := 15
	Private li         := 80
	Private cLogoD     := ""
	Private cNomePdf  := 'PC_' + aPedCom[1]  +'_' + FWtimestamp(1)+'.pdf'
	Private cSrvPdf := GetTempPath()  // 'C:\TEMP\'
	Private lLogod := .T.
	if !(ExistDir( cSrvPdf))
		makeDir(cSrvPdf)
	endif
	cLogoD := GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + cFilAnt + ".BMP"
	If !File(cLogoD)
		cLogoD := GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + ".BMP"
		If !File(cLogoD)
			lLogod := .F.
		EndIf
	EndIf
	oPrint := FWMSPrinter():New(cNomePdf, 6,  .F.,      cSrvPdf,          .T.,        ,           ,        ,    .f.,      .F.,    ,     .T.,        )
	// oDanfe := FWMSPrinter():New(cArquivo, IMP_PDF, .F., , .T.)


	oPrint:cPathPDF := cSrvPdf
	oPrint:SetPortrait() //Landscape = Paisagem, Portrait = Retrato
	oPrint:setPaperSize(9) //( 9 = a4 )
	oPrint:lServer  := .F.
	oPrint:lViewPDF := .F.
	nColAtu:=10
	If lLogod
		oPrint:SayBitmap(010,nColAtu,cLogoD,102,94)
	endif
	nLinha += nJLinha
	nLinha += nJLinha
	nLinha += nJLinha
	oPrint:say (nLinha,nColAtu+140 ,'Pedido de Compra - Beneficiamento - Nota Fiscal ' + aPedCom[7] , oFont22 ,, CLR_HBLUE ) // Titulo
	nLinha += nJLinha
	nLinha += nJLinha
	oPrint:say(nLinha ,nColAtu ,aPedCom[4] , oFont14) // Contato
	nLinha += nJLinha
	oPrint:say(nLinha ,nColAtu , 'O Pedido de Compra número ' + aPedCom[1] +' acaba de ser gerado.', oFont14)
	nLinha += nJLinha
	oPrint:say(nLinha ,nColAtu ,' Solicitamos que os itens discriminados abaixo sejam separados e enviados conforme as datas de entrega informadas', oFont14)
	nLinha += nJLinha
	oPrint:line(nLinha ,nColAtu ,nLinha ,1880+nColAtu,CLR_HBLUE ) //Linha Horizontal
	nLinha += nJLinha
	oPrint:say(nLinha ,nColAtu ,'Pedido de Compra : ', oFont14)
	oPrint:say(nLinha ,140 ,aPedCom[1], oFont14)
	nLinha += nJLinha
	oPrint:say(nLinha ,nColAtu ,'Fornecedor : ', oFont14)
	oPrint:say(nLinha ,140 ,aPedCom[2], oFont14)
	nLinha += nJLinha
	oPrint:say(nLinha ,nColAtu ,'Cliente : ', oFont14)
	oPrint:say(nLinha ,140 ,aPedCom[3], oFont14)
	nLinha += nJLinha
	oPrint:say(nLinha ,nColAtu ,'Cond.Pagto: ', oFont14)
	oPrint:say(nLinha ,140 ,aPedCom[8], oFont14)
	ntotal:=0
	For nI := 1 to Len(aPedCom[6])
		ntotal+=aPedCom[6][nI][7]
	Next
	nLinha += nJLinha
	oPrint:say(nLinha ,nColAtu ,'Valor do Pedido : ', oFont14)
	oPrint:say(nLinha ,140 ,"R$ "+Transform(ntotal,"@E 9,999,999.99"), oFont14)

	nLinha += nJLinha
	oPrint:say(nLinha ,nColAtu ,'Observação : ', oFont14)
	oPrint:say(nLinha ,140 ,aPedCom[5], oFont14)
	nLinha += nJLinha

	oPrint:line(nLinha ,nColAtu ,nLinha ,1880+nColAtu,CLR_HBLUE ) //Linha Horizontal
	nLinha += nJLinha
	nColItem:=nColAtu
	oPrint:say(nLinha ,nColItem,'Item', oFont10n)
	nColItem+=(5*8)
	oPrint:say(nLinha ,nColItem,'Produto', oFont10n)
	nColItem+=(10*8)
	oPrint:say(nLinha ,nColItem,'Descrição', oFont10n)
	nColItem+=(30*8)
	oPrint:say(nLinha ,nColItem,'UM', oFont10n)
	nColItem+=(3*8)
	oPrint:say(nLinha ,nColItem,'Quant', oFont10n)
	nColItem+=(6*8)
	oPrint:say(nLinha ,nColItem,'Vl.Unit.', oFont10n)
	nColItem+=(6*8)
	oPrint:say(nLinha ,nColItem,'Total', oFont10n)
	nColItem+=(5*7)+2
	oPrint:say(nLinha ,nColItem,'Dt.Entrega', oFont10n)
	nLinha += nJLinha
	For nI := 1 to Len(aPedCom[6])
		nColItem:=nColAtu
		oPrint:say(nLinha ,nColItem,cValtoChar(aPedCom[6][nI][1]), oFont10n)
		nColItem+=(5*8)
		oPrint:say(nLinha ,nColItem,cValtoChar(aPedCom[6][nI][2]), oFont10n)
		nColItem+=(10*8)
		oPrint:say(nLinha ,nColItem,cValtoChar(aPedCom[6][nI][3]), oFont10n)
		nColItem+=(30*8)
		oPrint:say(nLinha ,nColItem,cValtoChar(aPedCom[6][nI][4]), oFont10n)
		nColItem+=(3*8)
		oPrint:say(nLinha ,nColItem,Transform(aPedCom[6][nI][5],"999,999"), oFont10n)
		nColItem+=(5*8)
		oPrint:say(nLinha ,nColItem,Transform(aPedCom[6][nI][6],"@E 999,999.99"), oFont10n)
		nColItem+=(6*7)
		oPrint:say(nLinha ,nColItem,Transform(aPedCom[6][nI][7],"@E 999,999.99"), oFont10n)
		nColItem+=(6*8)
		oPrint:say(nLinha ,nColItem,cValtoChar(aPedCom[6][nI][8]), oFont10n)
		nLinha += nJLinha
	Next
	oPrint:EndPage()
	oPrint:Print()
	FreeObj(oPrint)
	oPrint := Nil
	// oPrint:Preview() // Visualiza impressao grafica antes de imprimir
	// MS_FLUSH()
	cNomArq 	:=cNomePdf
	cArqLoc 	:= GetTempPath() + cNomArq
	cArqSrv 	:= '\spool\'
	cpyT2S(cArqLoc,cArqSrv,.T.)

Return(cArqSrv+cNomePdf)



