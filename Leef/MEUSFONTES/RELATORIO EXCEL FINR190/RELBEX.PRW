#Include "FINR190.ch"
#Include "Protheus.ch"
#Include "Dbstruct.ch"


USER FUNCTION RELBEX(aRelat ,aTotais, oReport,cTotText,nI)

	Local aInf        := AClone(aRelat)
	Local aArea       := GetArea()
	Local cQuery      := ""
	Local cParc       := ""
	Local nCount      := 1
	Local nCount2     := 1
	Local nSum        := 0
	Local nSubtot     := 0
	Local oFWMsExcel
	Local oExcel
	Local aResp2      := aClone(cTotText)
	Local aPerg       := {}
	Local cArquivo    := GetTempPath()+'zTstExc1.xml'
	Local cEmpresa    := SM0->M0_CODIGO
	Local cFil        := alltrim(SM0->M0_FILIAL)
	Local cNat        := ""
	Local cPref       := ""
	Local cTab        := "05"
	Local SSOX        := GetNextAlias()
//	Local cArea       := GetArea()
	oFWMsExcel := FWMSExcel():New()

	oFWMsExcel:SetFontSize(9)
	oFWMsExcel:SetFont("Arial")
	oFWMsExcel:AddworkSheet("Aba Baixa",.T.)
//=====================================================  Criando a Tabela E AS COLUNAS ==========================================================================================================
	oFWMsExcel:AddTable("Aba Baixa","FINR190")
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Empresa",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Filial",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Prf",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Natureza",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Desc.Natureza",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","TP",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Desc.TP",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Numero",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Parecela",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Cod.Carteira",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Desc.Carteira",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Portado",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Desc.Port",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Cod.Cliente",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Nome Fant.",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Razão Soc.",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","CNPJ.",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","DT.Emissao",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Vencimento",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Venc.Real",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Valor Titulo",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Valor Pago",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Saldo Devedor",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","DT Pgto",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","DT Baixa",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Juros",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Cartorio",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Jur/Cart.",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Desconto",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Vlr Acessorio",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Imposto",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Vlr.Baixado",1,1,.F.)

//========================================================= RESGATANDO E ACRESCENTANDO AS INFORMAÇÕES ===========================================================================================================================================================

	For nCount := 1 To len(aInf)
		cParc := AllTrim(SE5->E5_PARCELA)
		cPref := AllTrim(aInf[nCount][1])
		cCli  := AllTrim(aInf[nCount][5])
		nValor:= aInf[nCount][11]
		nBco  := AllTrim(aInf[nCount][18])
		dVencr:= Alltrim(DTOS(aInf[nCount][8]))
		cNat  := AllTrim(aInf[nCount][7])
		cNat  := Alltrim(STRTRAN(cNat,".",""))
		cDNat := Alltrim(Posicione("SED",1,xFilial("SED")+cNat,"ED_DESCRIC"))

		cQuery := "SELECT E1_NUM, E1_VALOR,E1_SITUACA,E1_SALDO,E1_NUMBCO,E5_BANCO,E5_DTDISPO,E5_VLMULTA,E1_NATUREZ,E1_PEDIDO,E1_CLIENTE,E1_LOJA,E1_DTFATUR,E1_EMISSAO,E1_VENCREA,E1_VENCTO,E1_SALDO,E1_BAIXA,E1_PORTADO,A6_NOME,A6_NREDUZ,E1_JUROS"
		cQuery += " FROM "+retsqlname("SE1")+" SE1"
		cQuery += " INNER JOIN " +retsqlname("SE5") +" ON (E5_NUMERO = E1_NUM AND E5_CLIFOR = E1_CLIENTE )"
		cQuery += " INNER JOIN " +retsqlname("SA6") +" ON (A6_COD = E1_PORTADO )"
		cQuery += " WHERE E1_CLIENTE ='"+cCli+"'"
		cQuery += " AND E1_PREFIXO='"+cPref+"'"
		cQuery += " AND E1_VALOR='"+cValtoChar(nValor)+"'"
		cQuery += " AND E5_BANCO='"+nBco+"'"
		cQuery += " AND E1_VENCTO='"+dVencr+"'"
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),SSOX,.T.,.T.)
		DBSELECTAREA(SSOX)
		dbgotop()

		cCarto   := Alltrim((SSOX)->E5_VLMULTA)
		cCoCarte := AllTrim((SSOX)->E1_SITUACA)
		dVenc    := AllTrim((SSOX)->E1_VENCTO)
		cPortado := AllTrim((SSOX)->E1_PORTADO)
		dEmit    := STOD((SSOX)->E1_EMISSAO)
		cClien   := AllTrim((SSOX)->E1_CLIENTE)
		cLoja    := AllTrim((SSOX)->E1_LOJA)
		dTPgto   := AllTrim(DTOC(aInf[nCount][25]))
		dBaix    := AllTrim((SSOX)->E5_DTDISPO)
		nValor   := (SSOX)->E1_VALOR
		nPago    := (SSOX)->E1_SALDO
		nDeve    := nValor - nPago
		nPed     := AllTrim((SSOX)->E1_PEDIDO)
		nValAc   := Alltrim(Posicione("SC5",1,xFilial("SC5")+nPed,"C5_DESPESA"))
		cCarte   := Alltrim(Posicione("FRV",1,xFilial("FRV")+cCoCarte,"FRV_DESCRI"))
		cNocli   := Alltrim(Posicione("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NOME"))
		cNoFant  := Alltrim(Posicione("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NREDUZ"))
		cCNPJCl  := Alltrim(Posicione("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_CGC"))
		cCNPJCl  := Alltrim(Transform(cCNPJCl,  "@R 99.999.999/9999-99"))
		cType    := aInf[nCount,4]
		cDscType := Alltrim(Posicione("SX5",1,xFilial("SX5")+cTab+cType,"X5_DESCRI"))
		dVencr   := STOD(dVencr)
		dVenc    := STOD(dVenc)
		dVencr   := DTOC(dVencr)
		dVenc    := DTOC(dVenc)
		dEmit    := DTOC(dEmit)
		dBaix    := STOD(dBaix)
		dBaix    := DTOC(dBaix)
		nJur     := (SSOX)->E1_JUROS
		cDesPort := (SSOX)->A6_NOME
		DBCLOSEArea()
		//                                      Empresa   fil      Prf              Nat       Desc.Nat     TP               Desc.Tipo    Numero            Parecela      Cod.Carteira   Desc.Careitra          Portado     Desc.Portado       Cod.Cliente    NomeFant     Cli/For    CNPJ      Emissao        Vencim          VencRea            Vlr.Tit          Pago     Devedor    Dt.Pgt    DT.Baixa      Juros      Cartorio       Juros/cart         Desconto        Vlr.Ac     Imposto            Vlr.baixado
		oFWMsExcel:AddRow("Aba Baixa","FINR190",{cEmpresa,cFil,aInf[nCount,1],aInf[nCount,7],  cDNat,    aInf[nCount,4],    cDscType,  aInf[nCount,2],   aInf[nCount,3], cCoCarte ,        cCarte   ,         cPortado,      cDesPort   ,    aInf[nCount,5], cNoFant   ,  cNocli,  cCNPJCl,     dEmit ,      dVenc,         dVencr,       aInf[nCount,11] ,      nPago,    nDeve ,    dTPgto ,    dBaix,      nJur  ,     cCarto    , aInf[nCount,15], aInf[nCount,14],   nValAc,  aInf[nCount,16] ,   aInf[nCount,17]},1,4,.T.)

	Next
//===================================================================================================================================================================================================================================
	aAdd(aPerg, "Da data de baixa ?"            )                                                                                                                                                                                  //
	aAdd(aPerg, "Ate a data da baixa ?"         )                                                                                                                                                                                  //
	aAdd(aPerg, "Do Banco?"                     )                                                                                                                                                                                  //
	aAdd(aPerg, "Até o Banco?"                  )                                                                                                                                                                                  //
	aAdd(aPerg, "Da Natureza?"                  )                                                                                                                                                                                  //
	aAdd(aPerg, "Ate a Natureza?"               )                                                                                                                                                                                  //
	aAdd(aPerg, "Do Código ?"                   )                                                                                                                                                                                  //
	aAdd(aPerg, "Até o Código ?"                )                                                                                                                                                                                  //
	aAdd(aPerg, "Da data digitacao ?"           )                                                                                                                                                                                  //
	aAdd(aPerg, "Ate data digitacao ?"          )                                                                                                                                                                                  //
	aAdd(aPerg, "Do Movimento ?"                )                                                                                                                                                                                  //
	aAdd(aPerg, "Qual Moeda ?"                  )                                                                                                                                                                                  //
	aAdd(aPerg, "Qual Histórico ?"              )                                                                                                                                                                                  //
	aAdd(aPerg, "Imprime Baixas ?"              )                                                                                                                                                                                  //
	aAdd(aPerg, "Situacoes ?"                   )                                                                                                                                                                                  //
	aAdd(aPerg, "Cons.Mov.Fin. da Baixa ?"      )                                                                                                                                                                                  //
	aAdd(aPerg, "Cons.filiais abaixo ?"         )                                                                                                                                                                                  //
	aAdd(aPerg, "Da Filial ?"                   )                                                                                                                                                                                  //
	aAdd(aPerg, "Ate a Filial ?"                )                                                                                                                                                                                  //
	aAdd(aPerg, "Do Lote ?"                     )                                                                                                                                                                                  //
	aAdd(aPerg, "Ate o Lote ?"                  )                                                                                                                                                                                  //
	aAdd(aPerg, "Da Loja ?"                     )                                                                                                                                                                                  //
	aAdd(aPerg, "Ate a Loja ?"                  )                                                                                                                                                                                  //
	aAdd(aPerg, "NCC Compensados ?"             )                                                                                                                                                                                  //
	aAdd(aPerg, "Outras Moedas ?"               )                                                                                                                                                                                  //
	aAdd(aPerg, "Do prefixo ?"                  )                                                                                                                                                                                  //
	aAdd(aPerg, "Ate o prefixo ?"               )                                                                                                                                                                                  //
	aAdd(aPerg, "Imprimir tipos ?"              )                                                                                                                                                                                  //
	aAdd(aPerg, "Nao imprimir tipos ?"          )                                                                                                                                                                                  //
	aAdd(aPerg, "Imprime Nome ?"                )                                                                                                                                                                                  //
	aAdd(aPerg, "Da data Vencto Tit. ?"         )                                                                                                                                                                                  //
	aAdd(aPerg, "Ate data Vencto Tit. ?"        )                                                                                                                                                                                  //
	aAdd(aPerg, "Da Filial Origem ?"            )                                                                                                                                                                                  //
	aAdd(aPerg, "Até Filial Origem ?"           )                                                                                                                                                                                  //
	aAdd(aPerg, "Imprime Incl. Adiantamentos ?" )                                                                                                                                                                                  //
	aAdd(aPerg, "Imprime Titulos em Carteira ?" )                                                                                                                                                                                  //
	aAdd(aPerg, "Imprime cheque aglutinado ?"   )                                                                                                                                                                                  //
	aAdd(aPerg, "Cons. Nat. Aglutinadas ?"      )                                                                                                                                                                                  //
	aAdd(aPerg, "Filtrar Natureza Por ?"        )                                                                                                                                                                                  //
	aAdd(aPerg, "Seleciona Filiais ?"           )                                                                                                                                                                                  //
	aAdd(aPerg, "Coluna Valor Original ?"       )                                                                                                                                                                                  //
	aAdd(aPerg, "Cons. Bx. por mov. bancaria ?" )                                                                                                                                                                                  //
//===================================================================================================================================================================================================================================
	oFWMsExcel:AddworkSheet("Aba Parametros",.T.)
	oFWMsExcel:AddTable("Aba Parametros","Parametros")
	oFWMsExcel:AddColumn("Aba Parametros","Parametros","Perguntas",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Parametros","Parametros","Resposta",1,1,.F.)

	For nCount2 := 1 To len(aPerg)
		oFWMsExcel:AddRow("Aba Parametros","Parametros",{aPerg[nCount2],aResp2[nCount2]},1,4,.T.)
	next

//==================================================================== cDesPortdo o arquivo e gerando o xml =======================================================================================================================================================
	oFWMsExcel:Activate()
	oFWMsExcel:GetXMLFile(cArquivo)
//===================================================================== CASO EXCEL NAO INSTALADO  =================================================================================================================================================================
	If !ApOleClient("MsExcel")
		MsgAlert("MsExcel nao instalado")
		Return (Nil)
	EndIf
//================================================================ Abrindo o excel e abrindo o arquivo xml=========================================================================================================================================================
	oExcel := MsExcel():New()               //Abre uma nova conexão com Excel
	oExcel:WorkBooks:Open(cArquivo)         //Abre uma planilha
	oExcel:SetVisible(.T.)                  //Visualiza a planilha
	oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas
	RestArea(aArea)
	alert("Relatorio impresso no Temp")
Return
