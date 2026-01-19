#include "protheus.ch"
#include "rwmake.ch"
#Include "FWPrintSetup.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "ERROR.CH"
#include "TOPCONN.CH"
#Include "RPTDEF.ch"
#include "Fileio.ch"

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)

/*/{Protheus.doc} CFFATR03
Função Relatório de impressão de Notas Cajamar
@author Henrique Martins - HDThink Consultoria
@since 26/10/2024
@version 1.0
    @example
    u_CFFATR03()
/*/

User Function CFFATR03()

	Local cArquivo	:= ""
	local cArqLocal := ""
	Local cQuery    := ""
	Local cLogo     := "\SYSTEM\Logopref.png"
	Local cCli		:= ""
	Local cIMCli	:= ""
	Local cEndCli	:= ""
	Local cBairrCli	:= ""
	Local cCepCli	:= ""
	Local cMunCli	:= ""
	Local cUFCli	:= ""
	Local nLinIni		:= 125
	Local nColIni		:= 110
	Local nColFim		:= 2110
	Local nLinFim		:= 3030
	Local cAlias    := GetNextAlias()
	Local nMaximo  := 140
	Local nAtual   := 1
	Local _cCodServ := ""
	Local aDados   := {}
	Local aDados2  := {}

	Private nAte		:= 0
	Private nMarks		:= 0
	Private cFile		:= ""
	Private _aEmpMigr  	:= {} 									//array de retorno com as empresas escolhidas
	Private _aTitulos  	:= {}
	Private _nCont	   	:= 1
	Private oPrint
	Private oQrCode
	Private aFatEnv		:= {}
	Private cPasta      := "c:\temp\"
	Private cNomFile    := ""
	Private cPerg	  := "CFFATR03"

	IF (pergunte(cPerg,.T.))

		cQuery := " SELECT D2_EMISSAO AS EMISSAO, " + STR_PULA
		cQuery += " F2_NFELETR AS NOTAFISCAL, " + STR_PULA
		cQuery += " F2_DOC AS NOTARPS, " + STR_PULA
		cQuery += " F2_SERIE AS SERIE, " + STR_PULA
		cQuery += " F2_CLIENTE AS CLIENTE, " + STR_PULA
		cQuery += " F2_LOJA AS LOJACLI, " + STR_PULA
		cQuery += " F2_EMINFE AS DTNFE,
		cQuery += " F2_HORNFE AS HORANFE, " + STR_PULA
		cQuery += " F2_CODNFE AS CODNFE, " + STR_PULA
		cQuery += " F2_MUNPRES AS MUNPRES, " + STR_PULA
		cQuery += " D2_CODISS AS COD_ISS, " + STR_PULA
		cQuery += " D2_ALIQISS AS ALIQISS, " + STR_PULA
		cQuery += " F2_VALISS AS VLRISS, " + STR_PULA
		cQuery += " F2_BASEISS AS BASEISS, " + STR_PULA
		cQuery += " F2_VALINSS AS VALINSS, " + STR_PULA
		cQuery += " F2_VALCSLL AS VALCSL, " + STR_PULA
		cQuery += " F2_VALCOFI AS VALCOFI, " + STR_PULA
		cQuery += " F2_VALPIS AS VALPIS, " + STR_PULA
		cQuery += " F2_VALIRRF AS VALIRRF, " + STR_PULA
		cQuery += " D2_PEDIDO AS PEDIDO,  " + STR_PULA
		cQuery += " D2_VALBRUT AS VALORNF, " + STR_PULA
		cQuery += " (F2_VALINSS + F2_VALCSLL + F2_VALCOFI + F2_VALPIS + F2_VALIRRF) AS VLRDEDUCOES, " + STR_PULA
		cQuery += " A1_COD,  " + STR_PULA
		cQuery += " A1_LOJA, " + STR_PULA
		cQuery += " A1_NOME,  " + STR_PULA
		cQuery += " A1_CGC,  " + STR_PULA
		cQuery += " A1_INSCRM,  " + STR_PULA
		cQuery += " A1_END,  " + STR_PULA
		cQuery += " A1_BAIRRO,  " + STR_PULA
		cQuery += " A1_CEP,  " + STR_PULA
		cQuery += " A1_MUN,  " + STR_PULA
		cQuery += " A1_EST,  " + STR_PULA
		cQuery += " C5_DESCMUN AS DESC_MUNIC,  " + STR_PULA
		cQuery += " C5_ESTPRES AS EST_MUNIC,  " + STR_PULA
		cQuery += " C5_DATA1 AS VENCIMENTO, " + STR_PULA
		cQuery += " ISNULL(CAST(CAST(C5_ZZOBS AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS CONTRATO  " + STR_PULA
		cQuery += " FROM "+ RetSqlName("SD2") +" SD2 " + STR_PULA
		cQuery += "LEFT JOIN "+ RetSqlName("SF2") +" SF2 "  + STR_PULA
		cQuery += " 	ON F2_FILIAL = D2_FILIAL " + STR_PULA
		cQuery += " 	AND F2_DOC = D2_DOC  " + STR_PULA
		cQuery += " 	AND F2_SERIE = D2_SERIE  " + STR_PULA
		cQuery += " 	AND D2_CLIENTE = F2_CLIENTE  " + STR_PULA
		cQuery += " 	AND D2_LOJA = F2_LOJA  " + STR_PULA
		cQuery += " 	AND SF2.D_E_L_E_T_ <> '*'  " + STR_PULA
		cQuery += "LEFT JOIN "+ RetSqlName("SC5") +" SC5 "  + STR_PULA
		cQuery += " 	ON C5_FILIAL = D2_FILIAL " + STR_PULA
		cQuery += " 	AND C5_NUM = D2_PEDIDO  " + STR_PULA
		cQuery += " 	AND SC5.D_E_L_E_T_ <> '*'  " + STR_PULA
		cQuery += "LEFT JOIN "+ RetSqlName("SA1") +" SA1 "  + STR_PULA
		cQuery += " 	ON A1_COD = D2_CLIENTE " + STR_PULA
		cQuery += " 	AND A1_LOJA = D2_LOJA  " + STR_PULA
		cQuery += " 	AND SA1.D_E_L_E_T_ <> '*'  " + STR_PULA
		cQuery += "WHERE D2_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + STR_PULA
		cQuery += "AND D2_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' " + STR_PULA
		cQuery += "AND SF2.F2_NFELETR BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'  " + STR_PULA
		cQuery += "AND SD2.D2_SERIE BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'  " + STR_PULA
		cQuery += "AND SD2.D_E_L_E_T_ <> '*' " + STR_PULA


		Iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
		(cAlias)->(dbGoTop())

		While (cAlias)->(!EoF())

			If Empty(Alltrim((cAlias)->CODNFE))

				MsgAlert("Nota fiscal não transmitida para a Prefeitura: "+Alltrim((cAlias)->NOTARPS) ,"CFFATR03")

			Else

				cCli		:= (cAlias)->A1_NOME
				cIMCli		:= IIF(Empty(Alltrim((cAlias)->A1_INSCRM)) .or. Alltrim((cAlias)->A1_INSCRM) $ 'X'," ",Alltrim((cAlias)->A1_INSCRM))
				cEndCli		:= ALLTRIM((cAlias)->A1_END)
				cBairrCli	:= (cAlias)->A1_BAIRRO
				cCepCli		:= (cAlias)->A1_CEP
				cMunCli		:= (cAlias)->A1_MUN
				cUFCli		:= (cAlias)->A1_EST
				cCNPJCli    := Transform(Alltrim((cAlias)->A1_CGC),"@R 99.999.999/9999-99")

				DbSelectArea("SF2")
				DbSetOrder(1)
				DbSeek(xFilial("SF2")+(cAlias)->NOTARPS+(cAlias)->SERIE+(cAlias)->CLIENTE+(cAlias)->LOJACLI)

				/*
				DO CASE
				CASE Alltrim((cAlias)->A1_CGC) == '36619747001575'
					cNomFile := '01'+SUBSTR(Alltrim((cAlias)->A1_CGC),9,4)+'.NF'+Alltrim(str(val((cAlias)->NOTAFISCAL)))+'.ONDACOM'
				CASE Alltrim((cAlias)->A1_CGC) == '36619747000684'
					cNomFile := '01'+SUBSTR(Alltrim((cAlias)->A1_CGC),9,4)+'.NF'+Alltrim(str(val((cAlias)->NOTAFISCAL)))+'.ONDACOM'
				CASE Alltrim((cAlias)->A1_CGC) == '36619747000927'
					cNomFile := '01'+SUBSTR(Alltrim((cAlias)->A1_CGC),9,4)+'.NF'+Alltrim(str(val((cAlias)->NOTAFISCAL)))+'.ONDACOM'
				CASE Alltrim((cAlias)->A1_CGC) == '36619747000412'
					cNomFile := '01'+SUBSTR(Alltrim((cAlias)->A1_CGC),9,4)+'.NF'+Alltrim(str(val((cAlias)->NOTAFISCAL)))+'.ONDACOM'
				CASE Alltrim((cAlias)->A1_CGC) == '36619747001907'
					cNomFile := '01'+SUBSTR(Alltrim((cAlias)->A1_CGC),9,4)+'.NF'+Alltrim(str(val((cAlias)->NOTAFISCAL)))+'.ONDACOM'
				CASE Alltrim((cAlias)->A1_CGC) == '36619747001737'
					cNomFile := '01'+SUBSTR(Alltrim((cAlias)->A1_CGC),9,4)+'.NF'+Alltrim(str(val((cAlias)->NOTAFISCAL)))+'.ONDACOM'
				CASE Alltrim((cAlias)->A1_CGC) == '36619747001818'
					cNomFile := '01'+SUBSTR(Alltrim((cAlias)->A1_CGC),9,4)+'.NF'+Alltrim(str(val((cAlias)->NOTAFISCAL)))+'.ONDACOM'
				CASE Alltrim((cAlias)->A1_CGC) == '36619747000501'
					cNomFile := '01'+SUBSTR(Alltrim((cAlias)->A1_CGC),9,4)+'.NF'+Alltrim(str(val((cAlias)->NOTAFISCAL)))+'.ONDACOM'
				CASE Alltrim((cAlias)->A1_CGC) == '36619747003195'
					cNomFile := '010024.NF'+Alltrim(str(val((cAlias)->NOTAFISCAL)))+'.ONDACOM'
				OTHERWISE
					cNomFile := Alltrim(str(val((cAlias)->NOTAFISCAL)))
				ENDCASE
				*/
				cNomFile := Alltrim(str(val((cAlias)->NOTAFISCAL)))

				cPasta := IIF(SUBSTR(Alltrim(MV_PAR09),-1)=='\',Alltrim(MV_PAR09),Alltrim(MV_PAR09)+'\')

				lAdjustToLegacy := .T.
				lDisableSetup  := .T.

				//oPrinter := FWMSPrinter():New(cArquivo, IMP_PDF, lAdjustToLegacy,cLocal, lDisableSetup, , , ,.F., , ,.F., )
				oPrint := FWMSPrinter():New(cNomFile, IMP_SPOOL, lAdjustToLegacy,cPasta, lDisableSetup,NIL, NIL, "PDF", .T., NIL, NIL, .F.)

				oPrint:cPathPDF := cPasta
				oPrint:SetPortrait()
				oPrint:setPaperSize(9)

				oFont09 	:= TFont():New("Arial",10,09,,.F.,,,,.T.,.F.)	//Normal s/negrito
				oFont10 	:= TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)	//Normal s/negrito
				oFont10n	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)	//Negrito
				oFont11     := TFont():New("Arial",10,11,,.F.,,,,.T.,.F.)	//Normal s/negrito
				oFont13	    := TFont():New("Arial",10,13,,.F.,,,,.T.,.F.)	//Normal s/negrito
				oFont13n	:= TFont():New("Arial",10,13,,.T.,,,,.F.,.F.)	//Negrito
				oFont14	    := TFont():New("Arial",10,14,,.F.,,,,.T.,.F.)	//Normal s/negrito
				oFont14n	:= TFont():New("Arial",10,14,,.T.,,,,.F.,.F.)	//Negrito
				oFont12 	:= TFont():New("Arial",10,12,,.F.,,,,.T.,.F.)	//Normal s/negrito
				oFont12n	:= TFont():New("Arial",10,12,,.T.,,,,.T.,.F.)	//Negrito
				oFont16	    := TFont():New("Arial",10,16,,.F.,,,,.T.,.F.)	//Normal s/negrito
				oFont16n	:= TFont():New("Arial",10,16,,.T.,,,,.F.,.F.)	//Negrito

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Box no tamanho do RPS³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oPrint:Line(nLinIni,nColIni,nLinIni,nColFim)
				oPrint:Line(nLinIni,nColIni,nLinFim,nColIni)
				oPrint:Line(nLinIni,nColFim,nLinFim,nColFim)
				oPrint:Line(nLinFim,nColIni,nLinFim,nColFim)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Dados da prefeitura de cajamar³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//cLogo := FisxLogo("1")
				//oPrint:SayBitmap(375,nColIni+10,cLogo,400,090) // o arquivo com o logo deve estar abaixo do rootpath (mp8\system)
				oPrint:SayBitmap(145,120,cLogo,250,250) // ALTERADO POR MICHEL MESQUITA PARA CORREÇÃO DO FORMATO GRAFICO DO LOGO, ACIMA LINHA ANTERIOR
				oPrint:Line(nLinIni,1600,400,1600)
				//oPrint:Line(233,1800,233,nColFim)
				//oPrint:Line(413,1800,413,nColFim)
				oPrint:Line(400,nColIni,400,nColFim)
				oPrint:Say(230,560,Padr(Alltrim("PREFEITURA DO MUNÍCIPIO DE CAJAMAR"),60),oFont13n) // IMPRESSÃO DO CABEÇALHO DA RPS DO KIT - PUXANDO ENDEREÇO DE COBRANÇA
				oPrint:Say(290,450,Padr(Alltrim("SECRETARIA MUNICIPAL DE FAZENDA E GESTÃO ESTRATÉGICA"),60),oFont13) // IMPRESSÃO DO CABEÇALHO DA RPS DO KIT - PUXANDO ENDEREÇO DE COBRANÇA
				oPrint:Say(350,580,Padr(Alltrim("NOTA FISCAL ELETRÔNICA DE SERVIÇOS"),60),oFont13)
				//oPrint:Say(220,850,PADR(Alltrim(SM0->M0_NOMECOM),40),oFont16) // IMPRESSÃO DO CABEÇALHO DA RPS DO KIT - PUXANDO ENDEREÇO DE COBRANÇA
				//oPrint:Say(260,850,PADR(Alltrim(SM0->M0_ENDCOB),50),oFont16) // IMPRESSÃO DO CABEÇALHO DA RPS DO KIT - PUXANDO ENDEREÇO DE COBRANÇA
				//oPrint:Say(300,850,PADR(Alltrim(Alltrim(SM0->M0_BAIRCOB) + " - " + Transform(SM0->M0_CEPCOB,"@R 99.999-999")),50),oFont16) // IMPRESSÃO DO CABEÇALHO DA RPS DO KIT - PUXANDO ENDEREÇO DE COBRANÇA
				//oPrint:Say(340,850,PADR(Alltrim(SM0->M0_CIDCOB) + " - " + Alltrim(SM0->M0_ESTCOB),50),oFont16) // IMPRESSÃO DO CABEÇALHO DA RPS DO KIT - PUXANDO ENDEREÇO DE COBRANÇA
				//oPrint:Say(380,850,PADR(Alltrim(STR0013) + Alltrim(SM0->M0_TEL),50),oFont16) // IMPRESSÃO DO CABEÇALHO DA RPS DO KIT - PUXANDO ENDEREÇO DE COBRANÇA // Telefone:
				//oPrint:Say(420,850,PADR(Alltrim(STR0014) + Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),50),oFont16) // IMPRESSÃO DO CABEÇALHO DA RPS DO KIT - PUXANDO ENDEREÇO DE COBRANÇA // C.N.P.J.::
				//oPrint:Say(460,850,PADR(Alltrim(STR0015) + Alltrim(SM0->M0_INSC),50),oFont16) // IMPRESSÃO DO CABEÇALHO DA RPS DO KIT - PUXANDO ENDEREÇO DE COBRANÇA // I.E.:

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Informacoes sobre a emissao do RPS³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oPrint:Say(170,1700,"NÚMERO DA NOTA",oFont14n) // "Número/Série RPS"
				oPrint:Say(210,1690,PadC(Alltrim((cAlias)->NOTAFISCAL),30),oFont13)
				oPrint:Say(250,1640,"DATA/HORA DA EMISSÃO",oFont14n) // "Data Emissão"
				oPrint:Say(290,1680,PadC(DTOC(STOD((cAlias)->DTNFE)) + ' ' +Alltrim((cAlias)->HORANFE),30),oFont13)
				oPrint:Say(340,1640,"CÓDIGO DE VERIFICAÇÃO",oFont14n) // "Hora Emissão"
				oPrint:Say(380,1680,PadC(Alltrim((cAlias)->CODNFE),30),oFont13)
				//oPrint:Say(555,1830,"11:00",oFont10)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//Prestador de Serviços³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oPrint:Say(440,nColIni+200,PadR(Alltrim("PRESTADOR DE SERVIÇOS"),75),oFont13n) // "DADOS DO DESTINATÁRIO"
				oPrint:Say(510,310,"CPF/CNPJ:",oFont13)
				oPrint:Say(550,310,"Inscrição Municipal:",oFont13)
				oPrint:Say(590,310,"Nome/Razão Social:",oFont13)
				oPrint:Say(630,310,"Endereço:",oFont13)
				oPrint:Say(670,310,"Município:",oFont13)
				oPrint:Say(710,310,"Telefone:",oFont13)
				oPrint:Say(510,750,Transform(Alltrim(SM0->M0_CGC),"@R 99.999.999/9999-99"),oFont13)
				oPrint:Say(550,750,Alltrim(SM0->M0_INSCM),oFont13)
				oPrint:Say(590,750,Alltrim(SM0->M0_NOMECOM),oFont13)
				oPrint:Say(630,750,Alltrim(SM0->M0_ENDCOB)+' - '+ Alltrim(SM0->M0_BAIRCOB) + ' - CEP: ' +Transform(SM0->M0_CEPCOB,"@R 99.999-999"),oFont13)
				oPrint:Say(670,750,Alltrim(SM0->M0_CIDCOB)+' - '+Alltrim(SM0->M0_ESTCOB),oFont13)
				oPrint:Say(710,750,'('+Substr(Alltrim(SM0->M0_TEL),1,3)+')'+Substr(Alltrim(SM0->M0_TEL),4,5)+'-'+Substr(Alltrim(SM0->M0_TEL),9,4),oFont13)
				oPrint:Line(740,nColIni,740,nColFim)


				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tomador de Serviços³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oPrint:Say(780,nColIni+200,PadR(Alltrim("TOMADOR DE SERVIÇOS"),75),oFont13n) // "DADOS DO DESTINATÁRIO"
				oPrint:Say(850,310,"CPF/CNPJ:",oFont13)
				oPrint:Say(890,310,"Inscrição Municipal:",oFont13)
				oPrint:Say(930,310,"Nome/Razão Social:",oFont13)
				oPrint:Say(970,310,"Endereço:",oFont13)
				oPrint:Say(1010,310,"Município:",oFont13)
				oPrint:Say(850,750,Alltrim(cCNPJCli),oFont13)
				oPrint:Say(890,750,Alltrim(cIMCli),oFont13)
				oPrint:Say(930,750,Alltrim(cCli),oFont13)
				oPrint:Say(970,750,Alltrim(cEndCli)+' - '+Alltrim(cBairrCli) + ' - CEP: ' +Transform(cCepCli,"@R 99.999-999"),oFont13)
				oPrint:Say(1010,750,Alltrim(cMunCli)+' - '+Alltrim(cUFCli),oFont13)
				oPrint:Line(1040,nColIni,1040,nColFim)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Discriminacao dos Servicos ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oPrint:Say(1100,700,PadL(Alltrim("DESCRIÇÃO DOS SERVIÇOS"),50),oFont13n) // "DISCRIMINAÇÃO DOS SERVIÇOS"
				nLinha	:= 1130

				//Agora será utilizado nossa zMemoToA, que quebra além dos -Enters-, qualquer expressão procurada, como por exemplo ';' (o que difere ela da função padrão MemoLine)
				aDados := u_zMemoToA(Alltrim((cAlias)->CONTRATO), nMaximo, , .T.)

				//Percorrendo as linhas geradas
				For nAtual := 1 To Len(aDados)
					oPrint:Say(nLinha, 120, aDados[nAtual], oFont09)
					nLinha 	:= nLinha + 30
				Next

				//oPrint:Say(nLinha,120,Alltrim((cAlias)->CONTRATO),oFont10)
            /*
			For nY := 1 to Len(aPrintServ)
				If nY > 15
					Exit
				Endif
				oPrint:Say(nLinha,070,Alltrim(aPrintServ[nY]),oFont10)
				nLinha 	:= nLinha + 40
			Next 2250
            */ 
				oPrint:Line(2140,nColIni,2140,nColFim)
				oPrint:Say(2180,nColIni-50,PadC(Alltrim("PIS (R$)"),50),oFont13n) // "PIS"
				oPrint:Say(2220,nColIni-50,PadC(Alltrim(Transform((cAlias)->VALPIS, "@E 999,999,999.99" )),50),oFont13n) // "PIS"
				oPrint:Say(2180,nColIni+350,Padl(Alltrim("COFINS (R$)"),30),oFont13n) // "COFINS"
				oPrint:Say(2220,nColIni+350,Padl(Alltrim(Transform((cAlias)->VALCOFI, "@E 999,999,999.99" )),30),oFont13n) // "COFINS"
				oPrint:Say(2180,nColIni+750,Padl(Alltrim("CSLL (R$)"),30),oFont13n) // "CSLL"
				oPrint:Say(2220,nColIni+750,Padl(Alltrim(Transform((cAlias)->VALCSL, "@E 999,999,999.99" )),30),oFont13n) // "CSLL"
				oPrint:Say(2180,nColIni+1150,Padl(Alltrim("IRRF (R$)"),30),oFont13n) // "IRRF"
				oPrint:Say(2220,nColIni+1150,Padl(Alltrim(Transform((cAlias)->VALIRRF, "@E 999,999,999.99" )),30),oFont13n) // "IRRF"
				oPrint:Say(2180,nColIni+1550,Padl(Alltrim("INSS (R$)"),30),oFont13n) // "INSS"
				oPrint:Say(2220,nColIni+1550,Padl(Alltrim(Transform((cAlias)->VALINSS, "@E 999,999,999.99" )),30),oFont13n) // "INSS"

				oPrint:Line(2240,nColIni,2240,nColFim)
				oPrint:Say(2290,700,PadL(Alltrim("VALOR TOTAL DA NOTA = R$ " + Alltrim(Transform((cAlias)->VALORNF,    "@E 999,999,999.99"    ))),50),oFont13n) // "valor total"

				oPrint:Line(2320,nColIni,2320,nColFim)
				oPrint:Say(2360,120,"CÓDIGO DO SERVIÇO",oFont13n) // "COD SERVICO"
				If Alltrim((cAlias)->COD_ISS) == "3101"
					_cCodServ := "3101 Serviços técnicos em edificações, eletrônica, eletrotécnica, mecânica, telecomunicações e congêneres"
				ElseIf Alltrim((cAlias)->COD_ISS) == "701"
					_cCodServ := "701 Engenharia, agronomia, agrimensura, arquitetura, geologia, urbanismo, paisagismo e congêneres"
				ElseIf Alltrim((cAlias)->COD_ISS) == "703"
					_cCodServ  := "703 Elaboração de planos diretores, estudos de viabilidade, estudos organizacionais e outros, relacionados com obras e serviços de engenharia, elaboração de anteprojetos, projetos básicos e projetos executivos para trabalhos de engenharia"
				ElseIf Alltrim((cAlias)->COD_ISS) == "702"
					_cCodServ  := "702 Execução, por administração, empreitada ou subempreitada, de obras de construção civil, hidráulica ou elétrica e de outras obras semelhantes e de outras obras semelhantes, inclusive sondagem, perfuração de poços, escavação, drenagem e irrigação, terraplanagem, pavimentação, concretagem"
				ElseIf Alltrim((cAlias)->COD_ISS) == "1401"
					_cCodServ  := "1401 Lubrificação, limpeza, lustração, revisão, carga e recarga ,conserto, restauração, blindagem, manutenção e conservação de máquinas, veículos, aparelhos, equipamentos, motores, elevadores ou de qualquer objeto (exceto peças e partes empregadas, que ficam suj"
				EndIf

				//oPrint:Say(2110,120,_cCodServ,oFont13) // "COD SERVICO"

				//Agora será utilizado nossa zMemoToA, que quebra além dos -Enters-, qualquer expressão procurada, como por exemplo ';' (o que difere ela da função padrão MemoLine)
				aDados2 := u_zMemoToA(Alltrim(_cCodServ), 130, , .T.)
				nLinha := 2400
				//Percorrendo as linhas geradas
				For nAtual := 1 To Len(aDados2)
					oPrint:Say(nLinha, 120, aDados2[nAtual], oFont12)
					nLinha 	:= nLinha + 40
				Next

				oPrint:Line(2520,nColIni,2520,nColFim)
				oPrint:Say(2560,nColIni-20,PadC(Alltrim("VALOR TOTAL DAS DEDUÇÕES (R$)"),50),oFont13n) // "VALOR DEDUCOES"
				oPrint:Say(2600,nColIni-20,PadL(Alltrim(Transform((cAlias)->VLRDEDUCOES, "@E 999,999,999.99" )),50),oFont13) // "VALOR DEDUCOES"
				oPrint:Say(2560,nColIni+450,PadL(Alltrim("BASE DE CÁLCULO (R$)"),60),oFont13n) // "VALOR DEDUCOES"
				oPrint:Say(2600,nColIni+450,PadL(Alltrim(Transform((cAlias)->BASEISS, "@E 999,999,999.99" )),60),oFont13) // "VALOR DEDUCOES"
				oPrint:Say(2560,nColIni+850,PadL(Alltrim("ALÍQUOTA (%)"),60),oFont13n) // "VALOR DEDUCOES"
				oPrint:Say(2600,nColIni+850,PadL(Alltrim(strtran(Transform((cAlias)->ALIQISS, "99.99" ),'.',',')),60),oFont13) // "VALOR DEDUCOES"
				oPrint:Say(2560,nColIni+1250,PadL(Alltrim("VALOR DO ISS (R$)"),60),oFont13n) // "VALOR DEDUCOES"
				oPrint:Say(2600,nColIni+1250,PadL(Alltrim(Transform((cAlias)->VLRISS, "@E 999,999,999.99" )),60),oFont13) // "VALOR DEDUCOES"

				nLinha := 2600

				oPrint:Line(nLinha+=20,nColIni,nLinha+=20,nColFim)
				oPrint:Say(nLinha+=40,nColIni+300,PadC(Alltrim("OUTRAS INFORMAÇÕES"),50),oFont13n) // "OUTRAS"
				oPrint:Say(nLinha+=40,120,"Nota Fiscal Eletrônica de Serviços instítuida pelos Decretos n. 3.964/09 e n. 4.527/11.",oFont13)
				oPrint:Say(nLinha+=40,120,"Esta nota fiscal eletrônica foi emitida conforme regime: AUTOLANCADO ",oFont13) // "COD SERVICO"
				oPrint:Say(nLinha+=40,120,"O ISS desta NFSe é devido em outro município, fixo, isento ou imune. ",oFont13) // "COD SERVICO"
				oPrint:Say(nLinha+=40,120,"Esta nota fiscal eletrônica refere-se ao RPS "+ Alltrim(str(val(SF2->F2_DOC))),oFont13) // "COD SERVICO"
				oPrint:Say(nLinha+=40,120,"O serviço desta NFSe foi prestado no município de "+UPPER(ALLTRIM((cAlias)->DESC_MUNIC))+".",oFont13) // "COD SERVICO"
				oPrint:Say(nLinha+=40,120,"Consulta de autenticidade da NFSe: www.geisweb.com.br/cajamar/publico",oFont13) // "COD SERVICO"

				//Cria o objeto FwQrCode
				//oQrCode := FwQrCode():New({25,25,200,200},oDlg,cCodigo)
				oPrint:QrCode(3010,1650,"https://geisweb.com.br/cajamar/nfse/php/nfe00101em.php?nrnfe="+Alltrim((cAlias)->NOTAFISCAL)+"&doc="+Alltrim(Alltrim(SM0->M0_CGC))+"&val="+Alltrim((cAlias)->CODNFE)+"", 100)

				oPrint:EndPage()

				oPrint:print()

				cArquivo  := ""
				cArqLocal := ""

				//Sidnei 11/03/2020  - Chamado 7461
				cArquivo  := cPasta + cNomFile+".rel"
				//cArqLocal := cArquivo

				//cPasta := "\pdf_temp\"

				//If !ExistDir( cPasta )
				//	MakeDir( cPasta )
				//EndIf

				//Sidnei Lima - 11/03/2020 - Chamado 7461
				//CpyT2S(cArquivo, cPasta, .T. )//Devido o AttachFile não funcionar em diretório Local //VALIDADO

				//Sidnei Lima - 11/03/2020 - Chamado 7461
				//cArquivo := cPasta+cNomFile+".pdf"

				//Sidnei Lima - 11/03/2020 - Chamado 7461
				FERASE(cArquivo)
				frename(cPasta + cNomFile+".pdf", cPasta + UPPER(cNomFile)+".pdf",NIL,.F.)
				//fErase(cArqLocal)

				//cPasta := "c:\temp\"

				aFatEnv := {}

			EndIf

			(cAlias)->(DbSkip())

		EndDo

	EndIf

Return


/*/{Protheus.doc} zMemoToA
Função Memo To Array, que quebra um texto em um array conforme número de colunas
@author Atilio
@since 15/08/2014
@version 1.0
    @param cTexto, Caracter, Texto que será quebrado (campo MEMO)
    @param nMaxCol, Numérico, Coluna máxima permitida de caracteres por linha
    @param cQuebra, Caracter, Quebra adicional, forçando a quebra de linha além do enter (por exemplo '<br>')
    @param lTiraBra, Lógico, Define se em toda linha será retirado os espaços em branco (Alltrim)
    @return nMaxLin, Número de linhas do array
    @example
    cCampoMemo := SB1->B1_X_TST
    nCol        := 200
    aDados      := u_zMemoToA(cCampoMemo, nCol)
    @obs Difere da MemoLine(), pois já retorna um Array pronto para impressão
/*/

User Function zMemoToA(cTexto, nMaxCol, cQuebra, lTiraBra)
	Local aArea     := GetArea()
	Local aTexto    := {}
	Local aAux      := {}
	Local nAtu      := 0
	Default cTexto  := ''
	Default nMaxCol := 80
	Default cQuebra := ';'
	Default lTiraBra:= .T.

	//Quebrando o Array, conforme -Enter-
	aAux:= StrTokArr(cTexto,Chr(13))

	//Correndo o Array e retirando o tabulamento
	For nAtu:=1 TO Len(aAux)
		aAux[nAtu]:=StrTran(aAux[nAtu],Chr(10),'')
	Next

	//Correndo as linhas quebradas
	For nAtu:=1 To Len(aAux)

		//Se o tamanho de Texto, for maior que o número de colunas
		If (Len(aAux[nAtu]) > nMaxCol)

			//Enquanto o Tamanho for Maior
			While (Len(aAux[nAtu]) > nMaxCol)
				//Pegando a quebra conforme texto por parâmetro
				nUltPos:=RAt(cQuebra,SubStr(aAux[nAtu],1,nMaxCol))

				//Caso não tenha, a última posição será o último espaço em branco encontrado
				If nUltPos == 0
					nUltPos:=Rat(' ',SubStr(aAux[nAtu],1,nMaxCol))
				EndIf

				//Se não encontrar espaço em branco, a última posição será a coluna máxima
				If(nUltPos==0)
					nUltPos:=nMaxCol
				EndIf

				//Adicionando Parte da Sring (de 1 até a Úlima posição válida)
				aAdd(aTexto,SubStr(aAux[nAtu],1,nUltPos))

				//Quebrando o resto da String
				aAux[nAtu] := SubStr(aAux[nAtu], nUltPos+1, Len(aAux[nAtu]))
			EndDo

			//Adicionando o que sobrou
			aAdd(aTexto,aAux[nAtu])
		Else
			//Se for menor que o Máximo de colunas, adiciona o texto
			aAdd(aTexto,aAux[nAtu])
		EndIf
	Next

	//Se for para tirar os brancos
	If lTiraBra
		//Percorrendo as linhas do texto e aplica o AllTrim
		For nAtu:=1 To Len(aTexto)
			aTexto[nAtu] := Alltrim(aTexto[nAtu])
		Next
	EndIf

	RestArea(aArea)
Return aTexto
