#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "MsObject.ch"
#Include "RwMake.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AM51001NFSE

Função genérica para impressão de boleto para a filial 51001

@author    Joaquim Novaes Jr
@version   12
@since     20/04/2021
@obs        Atualização 2023.05.24. Eurai Rapelli - #101653 - VERIFICACAO DE OBSERVACOES
@obs        Atualização 2023.07.11. Eurai Rapelli - #103881 - analise fonte AMFATA02
@obs        Atualização 2023.07.14. Eurai Rapelli - #104046 - DEV - apoio error log
@obs        Atualização 2023.11.09. Eurai Rapelli - #108473 - Erro nao gera nem o boleto e nem a nota
@obs        Atualização 2023.12.26. Anderson Fernandes - #109270  - Correc?a?o da impressa?o da Nota Fiscal de Servic?o 
/*/
//------------------------------------------------------------------------------------------

User Function AM51001NFSE(cDirPdf,cFilePDF,oNFSe,cErro)
Local nColIni := 0, nColFim := 0
Local nLinFim := 0
Local nPula := 30
Local nI := 0, nL := 0
Local cData := "", cHora := ""
Local cPrefNFSe := "Pref_" + ALLTRIM(cFilAnt) + ".JPG"
Local cLogEmp := "LgEmp_"+ ALLTRIM(cFilAnt) + ".JPG"
Local cNro_Subst := ""
Local aMes := {"JAN","FEV","MAR","ABR","MAI","JUN","JUL","AGO","SET","OUT","NOV","DEZ"}
Local cCompentencia := ""
Local nMes := 0
Local cAno := ""
Local cEmail_Prest := AllTrim(SuperGetMv("AM_MAILDAN",.F.,""))
Local aDiscri := {}
Local nJ := 0
Local cAlias := GetNextAlias()
Local cQuery := ""
Local cDescServ := ""

Local lIsBlind 		:= IsBlind() .OR. Type('__LocalDriver') == 'U'
	

Private nLin        := 0
Private oFont09b    := TFont():New("Arial Black", 09, 09, , .T., , , , .T., .F.)
Private oFont10a    := TFont():New("Arial"      , 10, 10, , .F., , , , .T., .F.)
Private oFont10b    := TFont():New("Arial Black", 10, 10, , .T., , , , .T., .F.)
Private oFont12a    := TFont():New("Arial"      , 12, 12, , .F., , , , .T., .F.)
Private oFont12b    := TFont():New("Arial Black", 12, 12, , .T., , , , .T., .F.)
Private oFont14b    := TFont():New("Arial"      , 14, 14, , .T., , , , .T., .F.)
Private oFont16b    := TFont():New("Arial"      , 16, 16, , .T., , , , .T., .F.)
Private oFont20b    := TFont():New("Arial"      , 20, 20, , .T., , , , .T., .F.)

Default cErro 		:= ""

Begin Sequence

If !File(cPrefNFSe) .or. !File(cLogEmp)
	cErro	:= Alltrim(SF2->F2_DOC)+'-'+Alltrim(SF2->F2_SERIE) + ' -> Não foi encontrado o brasão da prefeitura para impressão da NFSe. ' + cPrefNFSe + ' e o ' + cLogEmp
	Break
EndIf

cFilePDF := 'NFSE_'+ALLTRIM(SF2->F2_NFELETR)+"_"+DtoS(dDataBase)+StrTran(Time(), ":", "")+".pdf" 
If File(cDirPDF + cFilePDF)
	Ferase(cDirPDF + cFilePDF)
EndIf

oPdf := LibPdfObj():newLibPdfObj(cFilePDF, cDirPdf)
oPrint := oPdf:getFwMsPrinter()	
oPrint:SetResolution(72)
oPrint:SetPortrait()
oPrint:SetPaperSize(DMPAPER_A4)
oPrint:SetMargin(40,40,40,40)

//cFilePDF := cDirPDF + 'NFSE_'+ALLTRIM(SF2->F2_NFELETR)+"_"+DtoS(dDataBase)+StrTran(Time(), ":", "")+".pdf" 
cFilePDF := cDirPDF + cFilePDF

nColFim := oPrint:nHorzRes() - 100 
nLinFim := oPrint:nVertRes() - 268

oPrint:StartPage()
nLin := nPula*2

oPrint:Box( nLin, nColIni+50, nLin+(nPula*12), nColFim-50 )
oPrint:Line(nLin, nColFim-750, nLin+(nPula*12), nColFim-750) //Vertical
//oPrint:Line(nLin, nColFim-400, nLin+(nPula*12), nColFim-400) //Vertical
oPrint:Line(nLin+(nPula*4), nColFim-750, nLin+(nPula*4), nColFim-50) //Horizontal
oPrint:Line(nLin+(nPula*8), nColIni+50, nLin+(nPula*8), nColFim-50) //Horizontal
oPrint:Line(nLin+(nPula*10)-15, nColFim-750, nLin+(nPula*10)-15, nColFim-50) //Horizontal

oPrint:SayBitmap(nLin+(nPula),nColIni+80,cPrefNFSe,220,190)
oPrint:Say(nLin+(nPula*2),nColIni+0520,"PREFEITURA DO MUNICÍPIO DE ",oFont20b)
oPrint:Say(nLin+(nPula*4),nColIni+0520,AllTrim(oNFSe:_RPS:_PRESTADOR:_CIDADE:TEXT),oFont20b)
oPrint:Say(nLin+(nPula*5.5),nColIni+0620,"SECRETARIA MUNICIPAL DA FAZENDA"	,oFont14b)
oPrint:Say(nLin+(nPula*7),nColIni+0470,"NOTA FISCAL DE SERVIÇOS ELETRÔNICA - NFS-e"	,oFont16b)

oPrint:Say(nLin+(nPula),nColFim-745,"Número da Nota"	,oFont10a)
oPrint:Say(nLin+(nPula*3.5),nColFim-735,SF2->F2_NFELETR	,oFont12b)

oPrint:Say(nLin+(nPula*5),nColFim-745,"Data e Hora de Emissão"	,oFont10a)
cData := Dtoc(Stod(StrTran(SubStr(AllTrim(oNFSe:_RPS:_IDENTIFICACAO:_DTHREMISSAO:TEXT),1,10),"-","")))
cHora := AllTrim(SubStr(AllTrim(oNFSe:_RPS:_IDENTIFICACAO:_DTHREMISSAO:TEXT),12))
oPrint:Say(nLin+(nPula*7.5),nColFim-735,cData+" "+cHora	,oFont12b)

//oPrint:Say(nLin+(nPula*9),nColFim-745,"Código de Verificação"	,oFont10a)
oPrint:Say(nLin+(nPula*10.5),nColFim-745,"Código de Verificação"	,oFont10a)
cCodigo_Ver := SF2->F2_CODNFE
oPrint:Say(nLin+(nPula*11.5),nColFim-735,cCodigo_Ver	,oFont12b)

oPrint:Say(nLin+(nPula*10.5),nColIni+520,"Nota Fiscal Originada do RPS: "+SF2->F2_DOC+" - Série: "+SF2->F2_SERIE	,oFont14b)

oPrint:Say(nLin+(nPula),nColFim-395,"Nº da Substituída"	,oFont10a)

//Fco. C. Dantas - 07/07/2021 - Nro Subst  
// cNro_Subst := "TESTE" //Aguardando confirmação
cNro_Subst := "" //Aguardando confirmação

oPrint:Say(nLin+(nPula*3.5),nColFim-385,cNro_Subst	,oFont12b)

oPrint:Say(nLin+(nPula*5),nColFim-395,"Competência"	,oFont10a)
nMes := Month(Ctod(cData))
cAno := SubStr(cData,7)
cCompentencia := aMes[nMes]+"/"+cAno //Aguardando confirmação
oPrint:Say(nLin+(nPula*7.5),nColFim-385,cCompentencia	,oFont12b)

//oPrint:Say(nLin+(nPula*9),nColFim-395,"Data Prestação de Serviço"	,oFont10a)
oPrint:Say(nLin+(nPula*9),nColFim-745,"Data Prestação de Serviço"	,oFont10a)
oPrint:Say(nLin+(nPula*9),nColFim-395,cData	,oFont12b)

nLin += (nPula*12)

oPrint:Box( nLin, nColIni+50, nLin+(nPula*10), nColFim-50 )

oPrint:Say(nLin+(nPula),850,"PRESTADOR DE SERVIÇOS", oFont14b)

oPrint:SayBitmap(nLin+(nPula*2.5),nColIni+70,cLogEmp,210,190)

oPrint:Say(nLin+(nPula*2.5),nColIni+350,"CPF/CNPJ:", oFont10a)
cCnpj := AllTrim(oNFSe:_RPS:_PRESTADOR:_CPFCNPJ:TEXT)
cCnpj := SubStr(cCnpj,1,2)+'.'+SubStr(cCnpj,3,3)+'.'+SubStr(cCnpj,6,3)+'/'+SubStr(cCnpj,9,4)+'-'+SubStr(cCnpj,13)
oPrint:Say(nLin+(nPula*2.5),nColIni+500,cCnpj, oFont12b)
oPrint:Say(nLin+(nPula*2.5),nColIni+1050,"Inscrição Municipal:", oFont10a)
oPrint:Say(nLin+(nPula*2.5),nColIni+1300,AllTrim(oNFSe:_RPS:_PRESTADOR:_INSCMUN:TEXT), oFont12b)

oPrint:Say(nLin+(nPula*4),nColIni+350,"Nome/Razão Social:", oFont10a)
oPrint:Say(nLin+(nPula*4),nColIni+600,AllTrim(oNFSe:_RPS:_PRESTADOR:_RAZAO:TEXT), oFont12b)

oPrint:Say(nLin+(nPula*5.5),nColIni+350,"Endereço:"	,oFont10a)
cEndereco := AllTrim(oNFSe:_RPS:_PRESTADOR:_LOGRADOURO:TEXT)+', '
cEndereco += IIF(AllTrim(oNFSe:_RPS:_PRESTADOR:_NUMEND:TEXT) <> 'SN','No ','')+AllTrim(oNFSe:_RPS:_PRESTADOR:_NUMEND:TEXT)
If Type("oNFSe:_RPS:_PRESTADOR:_COMPLEEND:TEXT") <> 'U'
	cEndereco += IIF(!Empty(AllTrim(oNFSe:_RPS:_PRESTADOR:_COMPLEEND:TEXT)),' - ','')+AllTrim(oNFSe:_RPS:_PRESTADOR:_COMPLEEND:TEXT)
EndIf
cEndereco += IIF(!Empty(AllTrim(oNFSe:_RPS:_PRESTADOR:_BAIRRO:TEXT)),' - BAIRRO ','')+AllTrim(oNFSe:_RPS:_PRESTADOR:_BAIRRO:TEXT)
oPrint:Say(nLin+(nPula*5.5),nColIni+500,cEndereco	,oFont12b)
cCEP := AllTrim(oNFSe:_RPS:_PRESTADOR:_CEP:TEXT)
cCEP := SubStr(cCEP,1,5)+'-'+SubStr(cCEP,6)
oPrint:Say(nLin+(nPula*6.5),nColIni+500,'CEP: '+cCEP	,oFont12b)

oPrint:Say(nLin+(nPula*8),nColIni+350,"Município:"	,oFont10a)
oPrint:Say(nLin+(nPula*8),nColIni+500,AllTrim(oNFSe:_RPS:_PRESTADOR:_CIDADE:TEXT)	,oFont12b)
oPrint:Say(nLin+(nPula*8),nColIni+1100,"UF:"	,oFont10a)
oPrint:Say(nLin+(nPula*8),nColIni+1150,AllTrim(oNFSe:_RPS:_PRESTADOR:_UF:TEXT)	,oFont12b)
oPrint:Say(nLin+(nPula*8),nColIni+1550,"Telefone:"	,oFont10a)
oPrint:Say(nLin+(nPula*8),nColIni+1690,"("+AllTrim(oNFSe:_RPS:_PRESTADOR:_DDD:TEXT)+") "+AllTrim(oNFSe:_RPS:_PRESTADOR:_TELEFONE:TEXT)	,oFont12b)

oPrint:Say(nLin+(nPula*9.5),nColIni+350,"E-mail:"	,oFont10a)
oPrint:Say(nLin+(nPula*9.5),nColIni+450,cEmail_Prest	,oFont12b)

nLin += (nPula*10)

oPrint:Box( nLin, nColIni+50, nLin+(nPula*7), nColFim-50 )
oPrint:Say(nLin+(nPula),860,"TOMADOR DE SERVIÇOS"	,oFont14b)
oPrint:Say(nLin+(nPula*2.5),nColIni+60,"Nome/Razão Social:"	,oFont10a)
oPrint:Say(nLin+(nPula*2.5),nColIni+310,AllTrim(oNFSe:_RPS:_TOMADOR:_RAZAO:TEXT)	,oFont12b)

oPrint:Say(nLin+(nPula*3.5),nColIni+60,"CPF/CNPJ:"	,oFont10a)
cCnpj := AllTrim(oNFSe:_RPS:_TOMADOR:_CPFCNPJ:TEXT)
cCnpj := SubStr(cCnpj,1,2)+'.'+SubStr(cCnpj,3,3)+'.'+SubStr(cCnpj,6,3)+'/'+SubStr(cCnpj,9,4)+'-'+SubStr(cCnpj,13)
oPrint:Say(nLin+(nPula*3.5),nColIni+210,cCnpj	,oFont12b)
oPrint:Say(nLin+(nPula*3.5),nColIni+760,"Inscrição Municipal:"	,oFont10a)
oPrint:Say(nLin+(nPula*3.5),nColIni+1000,IIF(Empty(AllTrim(oNFSe:_RPS:_TOMADOR:_INSCMUN:TEXT)),StrZero(0,9),AllTrim(oNFSe:_RPS:_TOMADOR:_INSCMUN:TEXT))	,oFont12b)

oPrint:Say(nLin+(nPula*4.5),nColIni+60,"Endereço:"	,oFont10a)
cEndereco := AllTrim(oNFSe:_RPS:_TOMADOR:_LOGRADOURO:TEXT)+', '
cEndereco += IIF(AllTrim(oNFSe:_RPS:_TOMADOR:_NUMEND:TEXT) <> 'SN','No ','')+AllTrim(oNFSe:_RPS:_TOMADOR:_NUMEND:TEXT)
cEndereco += IIF(!Empty(AllTrim(oNFSe:_RPS:_TOMADOR:_BAIRRO:TEXT)),' - BAIRRO ','')+AllTrim(oNFSe:_RPS:_TOMADOR:_BAIRRO:TEXT)
oPrint:Say(nLin+(nPula*4.5),nColIni+210,cEndereco	,oFont12b)
cCEP := AllTrim(oNFSe:_RPS:_TOMADOR:_CEP:TEXT)
cCEP := SubStr(cCEP,1,5)+'-'+SubStr(cCEP,6)
oPrint:Say(nLin+(nPula*5.5),nColIni+210,'CEP: '+cCEP	,oFont12b)

// Fco. C. Dantas - 07/07/2021
oPrint:Say(nLin+(nPula*5.5),nColIni+1800,"Telefone:"	,oFont10a)
oPrint:Say(nLin+(nPula*5.5),nColIni+1920,"("+AllTrim(oNFSe:_RPS:_TOMADOR:_DDD:TEXT)+") "+AllTrim(oNFSe:_RPS:_TOMADOR:_TELEFONE:TEXT)	,oFont12b)


oPrint:Say(nLin+(nPula*6.5),nColIni+60,"Município:"	,oFont10a)
oPrint:Say(nLin+(nPula*6.5),nColIni+210,AllTrim(oNFSe:_RPS:_TOMADOR:_CIDADE:TEXT)	,oFont12b)
oPrint:Say(nLin+(nPula*6.5),nColIni+780,"UF:"	,oFont10a)
oPrint:Say(nLin+(nPula*6.5),nColIni+830,AllTrim(oNFSe:_RPS:_TOMADOR:_UF:TEXT)	,oFont12b)
oPrint:Say(nLin+(nPula*6.5),nColIni+950,"E-mail:"	,oFont10a)
cEmail_Cli := AllTrim(oNFSe:_RPS:_TOMADOR:_EMAIL:TEXT)
If At(";",cEmail_Cli) > 0 
	cEmail_Cli := SubStr(cEmail_Cli,1,At(";",cEmail_Cli)-1)
EndIf	
oPrint:Say(nLin+(nPula*6.5),nColIni+1050,cEmail_Cli	,oFont12b)

// Fco. C. Dantas - 07/07/2021 - Colocado acima
//oPrint:Say(nLin+(nPula*6.5),nColIni+1800,"Telefone:"	,oFont10a)
//oPrint:Say(nLin+(nPula*6.5),nColIni+1920,"("+AllTrim(oNFSe:_RPS:_TOMADOR:_DDD:TEXT)+") "+AllTrim(oNFSe:_RPS:_TOMADOR:_TELEFONE:TEXT)	,oFont12b)

nLin += (nPula*7)

//oPrint:Box( nLin, nColIni+50, nLin+(nPula*9), nColFim-50 )
//oPrint:Say(nLin+(nPula),830,"DISCRIMINAÇÃO DOS SERVIÇOS"	,oFont14b)

//oPrint:Say(nLin+(nPula*2.5),nColIni+60,"Descrição:"	,oFont10b)


// Fco. C. Dantas - 07/07/2021 - Descricao dos serviços
/* 
cDescServ := AllTrim(oNFSe:_RPS:_INFCOMPL:_DESCRICAO:TEXT)
nLinhas := MlCount(AllTrim(oNFSe:_RPS:_INFCOMPL:_DESCRICAO:TEXT),120)
For nI := 1 To nLinhas
	oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+230,MemoLine(AllTrim(oNFSe:_RPS:_INFCOMPL:_DESCRICAO:TEXT),120,nI)	,oFont12a)
Next nI
*/


//Fco. C. Dantas - 07/07/2021 - Procura duplicatas
aDupl := {}
lDescIss		:= SuperGetMV("MV_DESCISS",,.F.) //Informa ao sistema se o ISS devera ser descontado do valor do titulo financeiro caso o cliente for responsável pelo recolhimento.
lTpabiss		:= SuperGetMV("MV_TPABISS",,"2") == "1"//Se parâmetro igual a 1 indica se será efetuado um desconto na duplicata quando o cliente recolhe ISS se igual a 2 será gerado um titulo de abatimento.
lRuleDescISS  := lDescIss .And. lTpabiss
If !Empty(SF2->F2_DUPL)
	cMV_LJTPNFE := SuperGetMV("MV_LJTPNFE", ," ")
	cValLiqB	:= SuperGetMv("MV_BR10925", ,"2")
	cLJTPNFE := (StrTran(cMV_LJTPNFE,","," ','"))+" "
	cWhere := cLJTPNFE
	cAliasSE1 := GetNextAlias()
	BeginSql Alias cAliasSE1
		COLUMN E1_VENCORI AS DATE
		SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_VENCORI,E1_VALOR,E1_VLCRUZ,E1_ORIGEM,E1_PIS,E1_COFINS,E1_CSLL,E1_INSS,E1_VLRREAL,E1_IRRF,E1_ISS
		FROM %Table:SE1% SE1
		WHERE SE1.E1_FILIAL = %xFilial:SE1% AND
		SE1.E1_PREFIXO = %Exp:SF2->F2_PREFIXO% AND
		SE1.E1_NUM = %Exp:SF2->F2_DUPL% AND
		((SE1.E1_TIPO = %Exp:MVNOTAFIS%) OR (SE1.E1_TIPO = 'DP ' ) OR
		((SE1.E1_ORIGEM IN ('LOJA701','FATA701','LOJA010')) AND SE1.E1_TIPO IN (%Exp:cWhere%))) AND
		SE1.%NotDel%
		ORDER BY %Order:SE1%
	EndSql

	While !Eof() .And. xFilial("SE1") == (cAliasSE1)->E1_FILIAL .And. SF2->F2_PREFIXO == (cAliasSE1)->E1_PREFIXO .And. SF2->F2_DOC == (cAliasSE1)->E1_NUM
		If (cAliasSE1)->E1_TIPO = MVNOTAFIS .OR. (cAliasSE1)->E1_TIPO = 'DP' .OR. ((Alltrim((cAliasSE1)->E1_ORIGEM) $ 'LOJA701|FATA701|LOJA010') .AND. (cAliasSE1)->E1_TIPO $ cWhere)
			//Alterado a busca do valor da Fatura do campo E1_VLCURZ para E1_VLRREAL,
			//devido a titulos com desconto da TAXA do Cartão de Créito que não devem
			//ser repassados para o XML e DANFE.
			nValDupl := IIF((cAliasSE1)->E1_VLRREAL > 0,(cAliasSE1)->E1_VLRREAL,(cAliasSE1)->E1_VLCRUZ)
			If cValLiqB == "2" // 1 Baixa - 2 Emissao
				//Neste caso não subtraio o valor do INSS do titulo. //DSERTSS1-9986
				If SM0->M0_PRODRUR $ "1|2|F|J" .And. aDest[20] == "F" //A1_TIPOCLI == Pessoa Fisica //Nota Fiscal de SAIDA de Produtor de RURAL
					aadd(aDupl,{(cAliasSE1)->E1_PREFIXO+(cAliasSE1)->E1_NUM+(cAliasSE1)->E1_PARCELA,(cAliasSE1)->E1_VENCORI;
					,(nValDupl-(cAliasSE1)->E1_PIS-(cAliasSE1)->E1_COFINS-(cAliasSE1)->E1_CSLL)-(cAliasSE1)->E1_IRRF- IIF(!lRuleDescISS, (cAliasSE1)->E1_ISS, 0)})
				Else
					aadd(aDupl,{(cAliasSE1)->E1_PREFIXO+(cAliasSE1)->E1_NUM+(cAliasSE1)->E1_PARCELA,(cAliasSE1)->E1_VENCORI;
					,(nValDupl-(cAliasSE1)->E1_PIS-(cAliasSE1)->E1_COFINS-(cAliasSE1)->E1_CSLL-(cAliasSE1)->E1_INSS)-(cAliasSE1)->E1_IRRF- IIF(!lRuleDescISS, (cAliasSE1)->E1_ISS, 0)})
				EndIf
			Else
				aadd(aDupl,{(cAliasSE1)->E1_PREFIXO+(cAliasSE1)->E1_NUM+(cAliasSE1)->E1_PARCELA,(cAliasSE1)->E1_VENCORI,nValDupl})
			EndIf
		EndIf
		dbSelectArea(cAliasSE1)
		dbSkip()
	EndDo
	dbSelectArea(cAliasSE1)
	dbCloseArea()
Else
	aDupl := {}
EndIf

nLin_Aux := 2040

oPrint:Box( nLin, nColIni+50, nLin_Aux, nColFim-50 )
oPrint:Say(nLin+(nPula),830,"DISCRIMINAÇÃO DOS SERVIÇOS"	,oFont14b)

oPrint:Say(nLin+(nPula*2.5),nColIni+60,"Descrição:"	,oFont10b)

nLin_Aux := nLin+(nPula*2.5)

IF VALTYPE(oNFSe:_RPS:_SERVICOS:_SERVICO) == "A"		//Se tiver mais de um servico 

	// Fco. C. dantas - 07/07/2021 - DUPLICATAS
	cDups := ""
	If Len(aDupl)>0 .And. !Empty(aDupl[1])
		nS := Len(aDupl)
		For nI := 1 To nS
			cDups += aDupl[nI][01]+"-"+Dtoc(aDupl[nI][02])+"-"+Transform(aDupl[nI][03],PesqPict("SE1","E1_SALDO"))+If(nI<nS,"-"," ")
		Next nI
	EndIf

	nLinhas := 0 
	aServico := aClone(oNFSe:_RPS:_SERVICOS:_SERVICO)
	nS := LEN(aServico)
	FOR nL := 1 TO nS
		aDiscri := StrToKArr2(AllTrim(aServico[nL]:_DISCR:TEXT),Chr(10))
		For nJ := 1 To Len(aDiscri)
			cDesc := aDiscri[nJ]
			nLinhas := MlCount(AllTrim(cDesc),120)
			For nI := 1 To nLinhas
				//oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+230, MemoLine(AllTrim(aServico[nL]:_DISCR:TEXT),120,nI)	,oFont09b)
				oPrint:Say(nLin_Aux,nColIni+230, MemoLine(AllTrim(cDesc),120,nI)	,oFont09b)
				nLin_Aux += nPula
			Next nI
		Next nJ
		//nLin += nPula
	Next nl

	//Atualização 2023.05.24. Eurai Rapelli - #101653 - VERIFICACAO DE OBSERVACOES
	// aDiscri := StrToKArr2(AllTrim(cDups),Chr(10))
	// For nJ := 1 To Len(aDiscri)
	// 	cDesc 	:= aDiscri[nJ]
	// 	nLinhas := MlCount(AllTrim(cDesc),120)
	// 	For nI := 1 To nLinhas
	// 		//oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+230, MemoLine(AllTrim(aServico[nL]:_DISCR:TEXT),120,nI)	,oFont09b)
	// 		oPrint:Say(nLin_Aux,nColIni+230, MemoLine(AllTrim(cDesc),120,nI)	,oFont09b)
	// 		nLin_Aux += nPula
	// 	Next nI
	// Next nJ

Else

	// Fco. C. dantas - 07/07/2021 - DUPLICATAS
	cDups := ""
	If Len(aDupl)>0 .And. !Empty(aDupl[1])
		nS := Len(aDupl)
		cDups += "("
		For nI := 1 To nS
			cDups += Alltrim(aDupl[nI][01])+"-"+Dtoc(aDupl[nI][02])+"-"+Alltrim( Transform(aDupl[nI][03],PesqPict("SE1","E1_SALDO")) ) + If(nI<nS,"-"," ")
		Next nI
		cDups += ")"
	EndIf

	cDesc := AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_DISCR:TEXT)
	cDesc += cDups
	aDiscri := StrToKArr2(cDesc,Chr(10))
	For nJ := 1 To Len(aDiscri)
		cDesc := aDiscri[nJ]
		nLinhas := MlCount(cDesc,120)
		For nI := 1 To nLinhas
			//oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+230, MemoLine(cDesc,120,nI)	,oFont09b)
			oPrint:Say(nLin_Aux,nColIni+230, MemoLine(cDesc,120,nI)	,oFont09b)
			nLin_Aux += nPula
		Next nI
	Next nJ

	//Atualização 2023.05.24. Eurai Rapelli - #101653 - VERIFICACAO DE OBSERVACOES
	aDiscri := StrToKArr2(AllTrim(cDups),Chr(10))
	// For nJ := 1 To Len(aDiscri)
	// 	cDesc 	:= aDiscri[nJ]
	// 	nLinhas := MlCount(AllTrim(cDesc),120)
	// 	For nI := 1 To nLinhas
	// 		//oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+230, MemoLine(AllTrim(aServico[nL]:_DISCR:TEXT),120,nI)	,oFont09b)
	// 		oPrint:Say(nLin_Aux,nColIni+230, MemoLine(AllTrim(cDesc),120,nI)	,oFont09b)
	// 		nLin_Aux += nPula
	// 	Next nI
	// Next nJ
EndIf

nLin := 2040
//Fco. C. Dantas - 07/07/2021 
//nLin += (nPula*9)
//nLin += (nPula*(9-nLinhas))

oPrint:Box( nLin, nColIni+50, nLin+(nPula*9), nColFim-50 )
//oPrint:Line(nLin, nColIni+220, nLin+(nPula*27), nColIni+220) //Vertical
oPrint:Line(nLin, nColIni+1490, nLin+(nPula*9), nColIni+1490) //Vertical
oPrint:Line(nLin, nColIni+1670, nLin+(nPula*9), nColIni+1670) //Vertical
oPrint:Line(nLin, nColIni+1940, nLin+(nPula*9), nColIni+1940) //Vertical
//oPrint:Say(nLin+(nPula),60,"Tributável"	,oFont09b)
oPrint:Say(nLin+(nPula),60,"Item"	,oFont09b)
oPrint:Say(nLin+(nPula),1500,"Qtde"	,oFont09b)
oPrint:Say(nLin+(nPula),1680,"Unitário R$"	,oFont09b)
oPrint:Say(nLin+(nPula),1950,"Total R$"	,oFont09b)

nISSDed := 0
nISSBC  := 0
cCnae   := ""

IF VALTYPE(oNFSe:_RPS:_SERVICOS:_SERVICO) == "A"		//Se tiver mais de um servico 
	aServico := aClone(oNFSe:_RPS:_SERVICOS:_SERVICO)
	FOR nL := 1 TO LEN(aServico)
		nISSDed += VAL(aServico[nL]:_VALDEDU:TEXT)
		nISSBC  += VAL(aServico[nL]:_BASECALC:TEXT) 
		nLinhas := MlCount(AllTrim(aServico[nL]:_DISCR:TEXT),100)
		For nI := 1 To nLinhas
			If nI == 1
				// Fco. C. Dantas - 07/07/2021 
				// oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+60,aServico[nL]:_CODIGO:TEXT + " - " + MemoLine(AllTrim(aServico[nL]:_DISCR:TEXT),100,nI)	,oFont09b)
				/*
				FWGetSX5 ( < cTable >, [ cKey ] ,[cIdiom]) 
				aContent := FWGetSX5( "E3" )
				Vetor com os dados do SX5com: [1]FILIAL [2]TABELA [3]CHAVE [4]DESCRICAO
				*/
				cQuery := "SELECT TOP(1) X5_TABELA X5TABELA, X5_CHAVE X5CHAVE,"
                cQuery += " X5_DESCRI X5DESCRI, X5_DESCSPA X5DESCSPA, X5_DESCENG X5DESCENG"
				cQuery += " FROM "+RetSqlName("SX5")+" SX5"
				cQuery += " WHERE"
				cQuery += " X5_FILIAL = '"+xFilial("SX5")+"' AND"
				cQuery += " X5_TABELA = 'ZD' AND"
				cQuery += " X5_CHAVE = '"+aServico[nL]:_CODIGO:TEXT+"' AND"
				cQuery += " SX5.D_E_L_E_T_ = ''"
				dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
				If !(cAlias)->(Eof()) .AND. !Empty((cAlias)->X5DESCRI)
					cDescServ := AllTrim((cAlias)->X5DESCRI)
					If !Empty((cAlias)->X5DESCSPA)
						cDescServ += " "+AllTrim((cAlias)->X5DESCSPA)
					EndIf
					If !Empty((cAlias)->X5DESCENG)
						cDescServ += " "+AllTrim((cAlias)->X5DESCENG)
					EndIf
				Else
					aDESCR := FWGetSX5("60", aServico[nL]:_CODIGO:TEXT, "pt-br")
					cDescServ := aDESCR[1,4]
				EndIf
				(cAlias)->(dbCloseArea())
				oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+60,aServico[nL]:_CODIGO:TEXT + " - " + MemoLine(AllTrim(cDescServ),100,nI)	,oFont09b)
				oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1500,Transform(Val(AllTrim(aServico[nL]:_QUANT:TEXT)),"@E 9,999.99")	,oFont09b)
				oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1680,Transform(Val(AllTrim(aServico[nL]:_VALUNIT:TEXT)),"@E 9,999,999.99")	,oFont09b)
				oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1950,Transform(Val(AllTrim(aServico[nL]:_VALTOTAL:TEXT)),"@E 999,999,999.99")	,oFont09b)
				cCnae := aServico[nL]:_CNAE:TEXT
			Else
				aDESCR := FWGetSX5("60", aServico[nL]:_CODIGO:TEXT, "pt-br")
				oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+60,MemoLine(AllTrim(ADESCR[1][4]),100,nI)	,oFont09b)
			EndIf
		Next nI
		nLin += nPula
	Next
	nLin += nPula*(9-Len(aServico))
Else
	nISSDed += VAL(oNFSe:_RPS:_SERVICOS:_SERVICO:_VALDEDU:TEXT)
	nISSBC  += VAL(oNFSe:_RPS:_SERVICOS:_SERVICO:_BASECALC:TEXT) 
	cCnae := oNFSe:_RPS:_SERVICOS:_SERVICO:_CNAE:TEXT
	nLinhas := MlCount(AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_DISCR:TEXT),90)
	For nI := 1 To nLinhas
		If nI == 1
			// Fco. C. Dantas - 07/07/2021 
			//oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+60,oNFSe:_RPS:_SERVICOS:_SERVICO:_CODIGO:TEXT + " - " + MemoLine(AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_DISCR:TEXT),100,nI)	,oFont09b)
			/*
			FWGetSX5 ( < cTable >, [ cKey ] ,[cIdiom]) 
			aContent := FWGetSX5( "E3" )
			Vetor com os dados do SX5com: [1]FILIAL [2]TABELA [3]CHAVE [4]DESCRICAO
			*/
            cQuery := "SELECT TOP(1) X5_TABELA X5TABELA, X5_CHAVE X5CHAVE,"
            cQuery += " X5_DESCRI X5DESCRI, X5_DESCSPA X5DESCSPA, X5_DESCENG X5DESCENG"
			cQuery += " FROM "+RetSqlName("SX5")+" SX5"
			cQuery += " WHERE"
			cQuery += " X5_FILIAL = '"+xFilial("SX5")+"' AND"
			cQuery += " X5_TABELA = 'ZD' AND"
			cQuery += " X5_CHAVE = '"+oNFSe:_RPS:_SERVICOS:_SERVICO:_CODIGO:TEXT+"' AND"
			cQuery += " SX5.D_E_L_E_T_ = ''"
			dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
			If !(cAlias)->(Eof()) .AND. !Empty((cAlias)->X5DESCRI)
				cDescServ := AllTrim((cAlias)->X5DESCRI)
				If !Empty((cAlias)->X5DESCSPA)
					cDescServ += " "+AllTrim((cAlias)->X5DESCSPA)
				EndIf
				If !Empty((cAlias)->X5DESCENG)
					cDescServ += " "+AllTrim((cAlias)->X5DESCENG)
				EndIf
			Else
				aDESCR := FWGetSX5("60", oNFSe:_RPS:_SERVICOS:_SERVICO:_CODIGO:TEXT, "pt-br")
				If Empty(aDESCR)
					cErro	:= 'Não encontrado o código de serviço [' + oNFSe:_RPS:_SERVICOS:_SERVICO:_CODIGO:TEXT + '] na tabela [60] da SX5. Busca realizada primeiro na tabela [ZD] da SX5 (Conferir cadastro [ZD] e depois [60])'
					Break
				ElseIf Len(aDESCR[01]) < 4
					cErro	:= 'Não encontrado o código de serviço [' + oNFSe:_RPS:_SERVICOS:_SERVICO:_CODIGO:TEXT + '] na tabela [60] da SX5. Busca realizada primeiro na tabela [ZD] da SX5 (Conferir cadastro [ZD] e depois [60]) Retorno inválido ' + VarInfo( 'aDESCR: ', aDESCR, , .F. )
				Else
					cDescServ := aDESCR[1,4]
				Endif 
			EndIf
			(cAlias)->(dbCloseArea())
			
			oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+60, oNFSe:_RPS:_SERVICOS:_SERVICO:_CODIGO:TEXT + " - " + MemoLine(AllTrim(cDescServ),90,nI)	,oFont09b)
			oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1500,Transform(Val(AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_QUANT:TEXT)),"@E 9,999.99")	,oFont09b)
			oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1680,Transform(Val(AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_VALUNIT:TEXT)),"@E 9,999,999.99")	,oFont09b)
			oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1950,Transform(Val(AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_VALTOTAL:TEXT)),"@E 999,999,999.99")	,oFont09b)
		Else
			//aDESCR := FWGetSX5("60", oNFSe:_RPS:_SERVICOS:_SERVICO:_CODIGO:TEXT, "pt-br")
			oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+60,MemoLine(AllTrim(cDescServ),90,nI)	,oFont09b)
		EndIf
	Next nI
	nLin += (nPula*9)
EndIf

oPrint:Box( nLin, nColIni+50, nLin+(nPula*3), nColFim-50 )
oPrint:Line(nLin, nColIni+490, nLin+(nPula*3), nColIni+490) //Vertical
oPrint:Line(nLin, nColIni+930, nLin+(nPula*3), nColIni+930) //Vertical
oPrint:Line(nLin, nColIni+1370, nLin+(nPula*3), nColIni+1370) //Vertical
oPrint:Line(nLin, nColIni+1810, nLin+(nPula*3), nColIni+1810) //Vertical

oPrint:Say(nLin+(nPula),150,"PIS ("+Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQPIS:TEXT)),"@E 9.9999")+"%)"	,oFont12a)
oPrint:Say(nLin+(nPula),560,"COFINS ("+Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQCOF:TEXT)),"@E 9.9999")+"%)"	,oFont12a)
oPrint:Say(nLin+(nPula),1000,"INSS ("+Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQINSS:TEXT)),"@E 99.9999")+"%)"	,oFont12a)
oPrint:Say(nLin+(nPula),1470,"IR ("+Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQIR:TEXT)),"@E 9.9999")+"%)"	,oFont12a)
oPrint:Say(nLin+(nPula),1870,"CSLL ("+Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQCSLL:TEXT)),"@E 9.9999")+"%)"	,oFont12a)

oPrint:Say(nLin+(nPula*2.5),150,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_PIS:TEXT)),"@E 999,999.99"))	,oFont12b)
oPrint:Say(nLin+(nPula*2.5),560,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_COFINS:TEXT)),"@E 999,999.99"))	,oFont12b)
oPrint:Say(nLin+(nPula*2.5),1000,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_INSS:TEXT)),"@E 999,999.99"))	,oFont12b)
oPrint:Say(nLin+(nPula*2.5),1470,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_IR:TEXT)),"@E 999,999.99"))	,oFont12b)
oPrint:Say(nLin+(nPula*2.5),1870,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_CSLL:TEXT)),"@E 999,999.99"))	,oFont12b)

nLin += (nPula*3)

oPrint:Box( nLin, nColIni+50, nLin+(nPula*2), nColFim-50 )
oPrint:Line(nLin, ((nColFim-50)-(nColIni+50))/2, nLin+(nPula*2), ((nColFim-50)-(nColIni+50))/2) //Vertical
//oPrint:Say(nLin+(nPula*1.5),nColIni+710,"VALOR TOTAL DO SERVIÇO = R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_VALTOTDOC:TEXT)),"@E 999,999,999.99"))	,oFont14b)
oPrint:Say(nLin+(nPula*1.5),nColIni+100,"VALOR TOTAL DO SERVIÇO = R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_VALTOTDOC:TEXT)),"@E 999,999,999.99"))	,oFont14b)
nValLiq := Val(AllTrim(oNFSe:_RPS:_VALORES:_VALTOTDOC:TEXT))
nValLiq -= Val(AllTrim(oNFSe:_RPS:_VALORES:_COFINS:TEXT))
nValLiq -= Val(AllTrim(oNFSe:_RPS:_VALORES:_CSLL:TEXT))
nValLiq -= Val(AllTrim(oNFSe:_RPS:_VALORES:_PIS:TEXT))
nValLiq -= Val(AllTrim(oNFSe:_RPS:_VALORES:_INSS:TEXT))
nValLiq -= Val(AllTrim(oNFSe:_RPS:_VALORES:_IR:TEXT))
nValLiq -= Val(AllTrim(oNFSe:_RPS:_VALORES:_ISSRET:TEXT))
oPrint:Say(nLin+(nPula*1.5),(((nColFim-50)-(nColIni+50))/2)+60,"VALOR TOTAL LÍQUIDO DO SERVIÇO = R$ "+AllTrim(Transform(nValLiq,"@E 999,999,999.99"))	,oFont14b)

nLin += (nPula*2)
/*
oPrint:Box( nLin, nColIni+50, nLin+(nPula*3), nColFim-50 )
oPrint:Line(nLin, nColIni+600, nLin+(nPula*3), nColIni+600) //Vertical
oPrint:Line(nLin, nColIni+1150, nLin+(nPula*3), nColIni+1150) //Vertical
oPrint:Line(nLin, nColIni+1700, nLin+(nPula*3), nColIni+1700) //Vertical
*/

oPrint:Say(nLin+(nPula),nColIni+60,"Dedução do ISSQN:"	,oFont12a)
oPrint:Say(nLin+(nPula),nColIni+610,"Base de Cálculo do ISSQN:"	,oFont12a)
oPrint:Say(nLin+(nPula),nColIni+1160,"Alíquota do ISSQN:"	,oFont12a)
oPrint:Say(nLin+(nPula),nColIni+1710,"ISSQN Devido:"	,oFont12a)

oPrint:Say(nLin+(nPula*2.5),100,"R$ "+AllTrim(Transform(nISSDed,"@E 999,999.99"))	,oFont12b)
oPrint:Say(nLin+(nPula*2.5),650,"R$ "+AllTrim(Transform(nISSBC,"@E 999,999,999.99"))	,oFont12b)
oPrint:Say(nLin+(nPula*2.5),1220,"% "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQISS:TEXT)),"@E 999.99"))	,oFont12b)
oPrint:Say(nLin+(nPula*2.5),1760,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ISSRET:TEXT)),"@E 999,999.99"))	,oFont12b)

nLin += (nPula*3)

oPrint:Box( nLin, nColIni+50, nLin+(nPula*3), nColFim-50 )
oPrint:Say(nLin+(nPula),nColIni+60,"Município da Prestação do Serviço:"	,oFont12a)
oPrint:Say(nLin+(nPula*2.5),100,AllTrim(oNFSe:_RPS:_PRESTACAO:_MUNICIPIO:TEXT)+" - "+AllTrim(oNFSe:_RPS:_PRESTACAO:_UF:TEXT)	,oFont12b)

nLin += (nPula*3)

oPrint:Box( nLin, nColIni+50, nLin+(nPula*8), nColFim-50 )
oPrint:Say(nLin+(nPula),950,"OUTRAS INFORMAÇÕES"	,oFont12b)
oPrint:Say(nLin+(nPula*2.5),nColIni+60,"Mês de Competência da Nota Fiscal: "+SubStr(cData,4)	,oFont12a)
oPrint:Say(nLin+(nPula*2.5),nColIni+1160,"Local da Prestação do Serviço: "+AllTrim(oNFSe:_RPS:_PRESTACAO:_MUNICIPIO:TEXT)	,oFont12a)
oPrint:Say(nLin+(nPula*3.5),nColIni+60,"Recolhimento: "+IIF(AllTrim(oNFSe:_RPS:_IDENTIFICACAO:_TIPORECOLHE:TEXT) == '1','ISS A RECOLHER PELO PRESTADOR','ISS A RECOLHER PELO TOMADOR')	,oFont12a)
//oPrint:Say(nLin+(nPula*3.5),nColIni+1160,"Tributação: TRIBUTÁVEL"	,oFont12a)
//oPrint:Say(nLin+(nPula*4.5),nColIni+60,"RPS "+AllTrim(oNFSe:_RPS:_IDENTIFICACAO:_NUMERORPS:TEXT)+" SÉRIE "+AllTrim(oNFSe:_RPS:_PRESTACAO:_SERIEPREST:TEXT)+", convertido em NFSe EM "+cData	,oFont12a)
oPrint:Say(nLin+(nPula*4.5),nColIni+60,"RPS "+AllTrim(oNFSe:_RPS:_IDENTIFICACAO:_NUMERORPS:TEXT)+" SÉRIE "+AllTrim(oNFSe:_RPS:_IDENTIFICACAO:_SERIERPS:TEXT)+", convertido em NFSe EM "+cData	,oFont12a)
oPrint:Say(nLin+(nPula*5.5),nColIni+60,"CNAE: "+AllTrim(cCnae),oFont12a)
oPrint:Say(nLin+(nPula*5.5),nColIni+1160,"Descrição da Atividade: "	,oFont12a)
nAnoISS := Year(Ctod(cData))
nMesISS := Month(Ctod(cData))+1
If nMesISS > 12
	nMesISS := 1
	nAnoISS += 1
EndIf
cDT_Venc_ISS := "10/"+StrZero(nMesISS,2)+'/'+AllTrim(Str(nAnoISS))
oPrint:Say(nLin+(nPula*6.5),nColIni+60,"Data de vencimento do ISSQN referente à esta NFSe: "+cDT_Venc_ISS	,oFont12a)

oPrint:EndPage()

if oPdf:create()
	cPdf := oPdf:getPdfFile()
endIf

End Sequence


If !Empty(cErro)
	If lIsBlind
		oUDLOGFONTE	:= UDLOGFONTE():New('AM51001NFSE',.F.)
		oUDLOGFONTE:Create()
		oUDLOGFONTE:Write(cErro)
		oUDLOGFONTE:Close()
	Else
		MsgInfo(cErro,'AM51001NFSE')
	Endif
Endif

Return( cErro )
