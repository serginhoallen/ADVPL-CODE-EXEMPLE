#Include 'Protheus.ch'
#INCLUDE "TOPCONN.CH"

user function MMENS038

	Local aDados       := ParamIXB[1]
	Local cMensagem := ParamIXB[2]

// Customiza��es da mensagem conforme regra de neg�cio praticada.
	cMensagem := fMontaBody()

Return(cMensagem)




static function fMontaBody()

	Local aAliasCNA := CNA->(GetArea())
	Local aAliasCNB := CNB->(GetArea())
	local nI := 1
	//Local cEoL   := chr(13)+chr(10)

	local cNumFilial := CN9->CN9_FILIAL
	local cNumCont := CN9->CN9_NUMERO
	local cNumRev := CN9->CN9_REVISA
	local cCodObj := CN9->CN9_CODOBJ
	local cDtInicio := iif(vazio(CN9->CN9_DTINIC),"" ,DtoC(CN9->CN9_DTINIC) )
	local cDtFim    := iif(vazio(CN9->CN9_DTFIM),"" ,DtoC(CN9->CN9_DTFIM) )
	local cDtAssin  := iif(vazio(CN9->CN9_ASSINA),"" ,DtoC(CN9->CN9_ASSINA) )  // Dt Assinatura
	local cUMVigen  := IIF(CN9->CN9_UNVIGE == "1","Dias", IIF(CN9->CN9_UNVIGE == "2","Meses", IIF(CN9->CN9_UNVIGE == "3","Anos","Indeterminado")))   // UM. Vigência
	local cVigencia := cValtoChar(CN9->CN9_VIGE)     // Vigência

	local cTpContra := Posicione("CN1",1,xFilial("CN1")+ CN9->CN9_TPCTO,"CN1_DESCRI")    // Descricao Tipo de Contrato
	//local cGrpAprov := CN9->CN9_APROV + " - " + Posicione("SAL",1,xFilial("SAL")+ CN9->CN9_APROV,"AL_DESC")    // Grupo de Aprovação
	local cTipoCtr  := Posicione("CN1",1,xFilial("CN1")+ CN9->CN9_TPCTO,"CN1_ESPCTR")  // Compra ou Vendas
	//local CTipoRev  := CN9->CN9_TIPREV   // Cod Revisao
	//local cDescTpRev:= Posicione("CN0",1,xFilial("CN0")+ CN9->CN9_TIPREV,"CN0_DESCRI") // Desc Revisao

	local aCliFor := {}
	local aPlanilhas := {}
	local cBody := ""

	Local cTitulo   := ""




	cTitulo := "Termino do Contrato"

	DBSelectArea("CNA")
	DBSetOrder(1)
	If DBSeek(xFilial("CNA") + cNumCont + cNumRev)
		//If CNA->(CNA_FILIAL+CNA_CONTRA+CNA_REVISA) == cNumFilial + cNumCont + cNumRev)
		While (CNA->(CNA_FILIAL+CNA_CONTRA+CNA_REVISA) == (cNumFilial + cNumCont + cNumRev))

			If cTipoCtr = "2"
				cCodCliFor := CNA->CNA_CLIENT
				cLojCliFor := CNA->CNA_LOJACL
				cNomCliFor := Posicione("SA1",1,xFilial("SA1")+ CNA->(CNA_CLIENT+CNA_LOJACL),"A1_NREDUZ")
				cCgcCliFor := Posicione("SA1",1,xFilial("SA1")+ CNA->(CNA_CLIENT+CNA_LOJACL),"A1_CGC")
			Else
				cCodCliFor := CNA->CNA_FORNEC
				cLojCliFor := CNA->CNA_LJFORN
				cNomCliFor := Posicione("SA2",1,xFilial("SA2")+ CNA->(CNA_FORNEC +CNA_LJFORN),"A2_NREDUZ")
				cCgcCliFor := Posicione("SA2",1,xFilial("SA2")+ CNA->(CNA_FORNEC +CNA_LJFORN),"A2_CGC")
			EndIf

			AAdd(aCliFor,{cCodCliFor,;          // 1ª Posição - Código do  Cliente ou Fornecedor
			cLojCliFor,;        // 2ª Posição - Loja do  Cliente ou Fornecedor
			cNomCliFor,;        // 3ª Posição - Nome do Cliente ou Fornecedor
			cCgcCliFor,;        // 4ª Posição - CNPJ ou CPF do Cliente ou Fornecedor
			CNA->CNA_NUMERO,;   // 5ª Posição - Codigo Da Planilha
			CNA->CNA_VLTOT,;    // 6ª Posição - Valor Total da Planilha
			CNA->CNA_SALDO})    // 7ª Posição - Saldo da Planilha

			DBSkip()
		End

	EndIf

	DBSelectArea("CNB")
	DBSetOrder(1)
	If DBSeek(xFilial("CNB") + cNumCont + cNumRev)
		//If CNB->(CNB_FILIAL+CNB_CONTRA+CNB_REVISA) == cNumFilial + cNumCont + cNumRev
		While (CNB->(CNB_FILIAL+CNB_CONTRA+CNB_REVISA) == cNumFilial + cNumCont + cNumRev)

			AAdd(aPlanilhas,{CNB->CNB_NUMERO,;   // 1ª Posição -  Código da  Planilha
			CNB->CNB_PRODUT,;   // 2ª Posição -  Código da  Produto da  Planilha
			CNB->CNB_DESCRI,;   // 3ª Posição -  Descrição do  Produto da  Planilha
			CNB->CNB_UM,;       // 4ª Posição -  Unidade de Medida do  Produto da  Planilha
			CNB->CNB_QUANT,;    // 5ª Posição -  Quantidade do  Produto da  Planilha
			CNB->CNB_VLUNIT,;   // 6ª Posição -  Valor Unitário do  Produto da  Planilha
			CNB->CNB_VLTOT})    // 7ª Posição -  Valor Total do  Produto da  Planilha

			DBSkip()
		End

	EndIf

	RestArea(aAliasCNA)
	RestArea(aAliasCNB)

	cBody := "<html> "
	cBody += "<body>"

	cBody += "<style>"
	cBody += "	   #planilhas,#planilhas *,#fornecedores,#fornecedores * {"
	cBody += "        border: 1px solid black;"
	cBody += "        border-collapse: collapse;"
	cBody += "    }"
	cBody += "    #pObjeto{"
	cBody += "        text-align: justify;"
	cBody += "    }"
	cBody += "    th,td {"
	cBody += "        padding: 05px;"
	cBody += "    }"

	cBody += "    th{"
	cBody += "        background-color: lightgray;"
	cBody += "    }"

	cBody += "    #cabecalho {"
	cBody += "        text-align: center;"
	cBody += "    }"
	cBody += "</style>"


	cBody += "<div id='cabecalho' style='text-align: center;'>"
	cBody += "    <b>Aviso Vencimento de Contrato</b>"
	cBody += " 	  <br/>"
	cBody += "    <b>Numero do contrato:"+cNumCont+"</b>"
	cBody += "</div>"
	cBody += "<hr />"
	cBody += "<div>"
	cBody += "    <b>Informacoes do Contrato</b>"
	cBody += "    <table >"
	cBody += "    <tbody>"
	cBody += "        <tr>"
	cBody += "             <td><b>Data de Inicio: </b>"+cDtInicio+"</td>"
	cBody += "             <td><b>Data de Fim: </b>"+cDtFim+"</td>"
	cBody += "             <td><b>Data de Assinatura: </b>"+cDtAssin+"</td>"
	cBody += "        </tr>"
	cBody += "        <tr>"
	//cBody += "             <td><b>Medida de Vigencia: </b>"+cUMVigen+"</td>"
	cBody += "             <td><b>Vigencia: </b>"+alltrim(cVigencia)+" - "+alltrim(cUMVigen)+"</td>"
	cBody += "             <td><b>Tipo de Contrato: </b>"+cTpContra+"</td>"
	cBody += "        </tr>"
	cBody += "    </tbody>"
	cBody += "    </table>"
	cBody += "</div>"

	//Cabecalho fornecedor
	If Len(aCliFor) > 0
		cBody += "<hr/>"
		cBody += "<div>"
		cBody += "    <b>Fornecedores</b>"
		cBody += "    <table id='fornecedores' style=' border: 1px solid black;'>"
		cBody += "        <tr>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Codigo</th>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Loja</th>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Nome</th>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>CNPJ</th>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Planilha</th>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Saldo</th>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Valor Total</th>"
		cBody += "        </tr>"

		//Itens dos fornecedores
		For nI:= 1 to Len( aCliFor)

			cCodForCli :=  aCliFor[nI][1]
			cLojForCli:=  aCliFor[nI][2]
			cNomForCli:=  aCliFor[nI][3]
			cCgcForCli:= AllTrim(Transform( aCliFor[nI][4],PesqPict("SA1","A1_CGC")))
			cPlaForCli:=  aCliFor[nI][5]
			nSaldoPlan:= AllTrim(Transform( aCliFor[nI][6],"@E 999,999,999.99"))
			nVlrTotPla:= AllTrim(Transform( aCliFor[nI][7],"@E 999,999,999.99"))



			cBody += "        <tr>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+cCodForCli+"</td>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+cLojForCli+"</td>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+cNomForCli+"</td>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+cCgcForCli+"</td>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+cPlaForCli+"</td>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+nSaldoPlan+"</td>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+nVlrTotPla+"</td>"
			cBody += "        </tr>"
		next nI

		cBody += "    </table>"
		cBody += "</div>"
	endif

	//Objeto do contrato
	cObjeto := u_fGetObjeto(cNumFilial,cNumCont,cNumRev,cCodObj)

	cBody += "<hr/>"
	cBody += "<div>"
	cBody += "    <b>Objeto</b>"
	cBody += "    <table id='objeto' style=' border: 1px solid black;'>"
	cBody += "        <tr>"
	
	//cBody += "    <p id='pObjeto'>"
	cBody += "             <td style=' border: 1px solid black; text-align: justify;'>"+ cObjeto+"</td>"
	//cBody += "    </p>"
	cBody += "        </tr>"
	cBody += "    </table>"
	cBody += "</div>"

	//Cabecalho Planilhas
	If  Len(aPlanilhas) > 0
		cBody += "<hr/>"
		cBody += "<div>"
		cBody += "    <b>Panilhas</b>"
		cBody += "    <table id='planilhas' style=' border: 1px solid black;'>"
		cBody += "        <tr>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Planilha</th>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Codigo do Produto</th>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Descricao do Produto</th>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Unidade Medida</th>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Quantidade</th>"
		cBody += "             <th style='background-color: lightgray; border: 1px solid black;'>Preco Unitario</th>"
		cBody += "        </tr>"
		//Itens Planilhas
		For nI:= 1 to Len(aPlanilhas)

			cPlanilha:= aPlanilhas[nI][1]
			cCodProd := aPlanilhas[nI][2]
			cDescProd:= aPlanilhas[nI][3]
			cUdProd  := aPlanilhas[nI][4]
			nQtdProd := AllTrim(Transform(aPlanilhas[nI][5],"@E 999,999,999.99"))
			nVlrUnit := AllTrim(Transform(aPlanilhas[nI][6],"@E 999,999,999.99"))



			cBody += "        <tr>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+cPlanilha+"</td>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+cCodProd+" </td>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+cDescProd+" </td>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+cUdProd+"</td>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+nQtdProd+"</td>"
			cBody += "             <td style=' border: 1px solid black; text-align: center;'>"+nVlrUnit+"</td>"
			cBody += "        </tr>"
			cBody += "    </table>"
			cBody += "</div>"
		next nI

	endif



	cBody += "</body>"
	cBody += "</html> "

	cBody := FwNoAccent(cBody)

return cBody


