#Include "FINR190.ch"
#Include "Protheus.ch"
#Include "Dbstruct.ch"


USER FUNCTION RELBEX(aRelat ,aTotais, oReport,cTotText,nI)

	Local aInf        := AClone(aRelat)
	Local aArea       := GetArea()
	Local cQuery      := ""
	Local cParc       := ""
	Local nCount      := 1
	Local nSum        := 0
	Local nSubtot     := 0
	Local oFWMsExcel
	Local oExcel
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
	oFWMsExcel:AddworkSheet("Aba Baixa")
//=====================================================  Criando a Tabela E AS COLUNAS ==========================================================================================================
	oFWMsExcel:AddTable("Aba Baixa","FINR190")
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Empresa",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Filial",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Prf",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Numero",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","TP",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Desc.TP",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Parecela",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Natureza",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Desc.Natureza",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Cod.Cliente",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Nome Fant.",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Razão Soc.",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","CNPJ.",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Portado",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Desc.Port",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","DT.Emissao",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Vencimento",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Venc.Real",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Vlr.Original",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Valor Titulo",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Valor Pago",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Saldo Devedor",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","DT Pgto",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","DT Baixa",1,1,.F.)
	oFWMsExcel:AddColumn("Aba Baixa","FINR190","Juros",1,1,.F.)
	//oFWMsExcel:AddColumn("Aba Baixa","FINR190","Cartorio",1,1,.F.)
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

		cQuery := "SELECT E1_NUM, E1_VALOR,E1_SALDO,E1_NUMBCO,E5_BANCO,E1_NATUREZ,E1_PEDIDO,E1_CLIENTE,E1_LOJA,E1_DTFATUR,E1_EMISSAO,E1_VENCREA,E1_VENCTO,E1_SALDO,E1_BAIXA,E1_PORTADO,A6_NOME,A6_NREDUZ,E1_JUROS"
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

		dVenc    := AllTrim((SSOX)->E1_VENCTO)
		cPortado := AllTrim((SSOX)->E1_PORTADO)
		dEmit    := STOD((SSOX)->E1_EMISSAO)
		cClien   := AllTrim((SSOX)->E1_CLIENTE)
		cLoja    := AllTrim((SSOX)->E1_LOJA)
		dTPgto   := AllTrim(DTOC(aInf[nCount][25]))
		dBaix    := AllTrim(DTOC(aInf[nCount][10]))
		nValor   := (SSOX)->E1_VALOR 
		nPago    := (SSOX)->E1_SALDO
		nDeve    := nValor - nPago
		nPed     := AllTrim((SSOX)->E1_PEDIDO)
		nValAc   := Alltrim(Posicione("SC5",1,xFilial("SC5")+nPed,"C5_DESPESA"))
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
		//                                      Empresa   fil    Prf           Numero          TP         Desc.Tipo     Parecela        Nat        Desc.Nat      Cod.Cliente   NomeFant     Cli/For        CNPJ     Portado     Desc.Portado      Emissao      Vencim     VencRea  VLR.oirig     Vlr.Tit    Pago   Devedor    Dt.Pgt    DT.Baixa      Juros          Juros/cat     Desconto    Vlr.Ac         Imposto            Vlr.baixado
		oFWMsExcel:AddRow("Aba Baixa","FINR190",{cEmpresa,cFil,aInf[nCount,1],aInf[nCount,2],aInf[nCount,4],cDscType,aInf[nCount,3],aInf[nCount,7],  cDNat,     aInf[nCount,5], cNoFant   ,aInf[nCount,23],cCNPJCl,cPortado,      cDesPort   ,    dEmit ,      dVenc,     dVencr,  aInf[nCount,11] ,nValor , nPago, nDeve ,    dTPgto ,    dBaix,      nJur  ,   aInf[nCount,15], aInf[nCount,14],  nValAc,  aInf[nCount,16] ,   aInf[nCount,17]},1,4,.T.)

	Next      
//===============================================================      cDesPortdo o arquivo e gerando o xml =======================================================================================================================================================
	oFWMsExcel:Activate()
	oFWMsExcel:GetXMLFile(cArquivo)
//===================================================================== CASO EXCEL NAO INSTALADO  ==========================================================================================================================================================
	If !ApOleClient("MsExcel")
		MsgAlert("MsExcel nao instalado")
		Return (Nil)
	EndIf
//================================================================ Abrindo o excel e abrindo o arquivo xml==================================================================================================================================================
	oExcel := MsExcel():New()               //Abre uma nova conexão com Excel
	oExcel:WorkBooks:Open(cArquivo)         //Abre uma planilha
	oExcel:SetVisible(.T.)                  //Visualiza a planilha
	oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas
	RestArea(aArea)
	alert("Relatorio impresso no Temp")
Return
