#Include "RWMake.ch"
#Include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#Include "Fileio.ch"

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB905EST
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Gera aqruivo de controle de estoque para a Fidelize
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA: 05/01/2016                             
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
//  Programador  | Data   | Motivo da Alteracao                         
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
//
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------

User Function FB905EST()
	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		//ConOut("##Iniciando processo de geração de arquivo Fidelize de estoque - FB905EST")
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' MODULO 'EST'  TABLES 'SB1,SB2,SA2,SZA'
		
		CriaArq()
		
		//ConOut("##Processo terminado com sucesso - FB905EST")
	Else	
		Processa({|| CriaArq() },"Criando arquivos de Estoque de Produtos...")
		MsgInfo("Arquivo gerado com sucesso!", "Exportação")
	EndIf
	
	
Return

Static Function CriaArq()
	Local cCGC	:= AllTrim(SM0->M0_CGC) 
	Local cArq	:= "\Integracao\Upload\PRODUTO_" + AllTrim(SM0->M0_CGC) + "_MSD.PRD"
	Local cEnter:= CHR(13) + CHR(10) 
	
	Local aProd		:= {}
	
	Local cDados	:= ""
	Local cQuery	:= ""
	Local cEstqDis	:= ""
	Local cPreco	:= ""
	
	Local nSldPrd	:= 0
	Local nCont		:= 2
	
	Local oArqRet := FCreate(cArq, 0, , .F. )
	
	cQuery := " SELECT * " + cEnter
	cQuery += " FROM " + RetSQLName("SB1") + " SB1 " + cEnter
	cQuery += " INNER JOIN " + RetSQLName("SA2") + " SA2 " + cEnter
	cQuery += "    ON SB1.B1_MCODF = SA2.A2_COD "
	cQuery += " WHERE SB1.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += "   AND SA2.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += "   AND SB1.B1_FILIAL = '" + xFilial("SB1") + "' " + cEnter
	cQuery += "   AND SA2.A2_FILIAL = '" + xFilial("SA2") + "' " + cEnter
	cQuery += "   AND SB1.B1_MPUBLIC = '2' " + cEnter
	cQuery += "   AND SA2.A2_MFIDEL =  '1' " + cEnter
	
	MemoWrite("C:\Temp\FB905EST.txt", cQuery)
	
	TcQuery cQuery New Alias "QRYSB1"
	QRYSB1->(dbGoTop())
	
	// Cabeçalho do arquivo
	cDados := "1;" + cCGC + cEnter
	FWrite(oArqRet, cDados)
	
	While ! QRYSB1->(EoF())
		nCont++
		
		cEAN := AllTrim(QRYSB1->B1_CODBAR)
		 
		cPreco := fBuscaPMC(cEAN)
		dbSelectArea("SB2")
		SB2->(dbSetOrder(1))
		
		If SB2->(MsSeek( xFilial("SB2") + QRYSB1->B1_COD + QRYSB1->B1_LOCPAD ))
			nSldPrd := SaldoSb2(,.T.,) // Passando .T., irá trazer a quantidade Disponível e não Saldo Atual.     
			
			If !Empty(QRYSB1->B1_EDICONV)
				nSldPrd := nSldPrd / QRYSB1->B1_EDICONV
			EndIf
		Endif
		
		// Itens do arquivo
		cDados := "2;" + cEAN + ";" + cPreco + ";" + STRTRAN( AllTrim( Transform(nSldPrd, "@E 99999999.99" ) ), ",", "." )  + ";" + ";" + cEnter
		FWrite(oArqRet, cDados)
		
		QRYSB1->(dbSkip())
	EndDo
	
	// Totalizador do arquivo
	cDados :=  "9;" + cValToChar(nCont)
	FWrite(oArqRet, cDados)

	FClose(oArqRet)
	
Return

Static Function fBuscaPMC(cCodEAN)
	Local cItem		:= ""
	Local cRet 		:= ""
	Local cQuery 	:= ""
	
	Local aVet		:= {}
	Local cEnter 	:= CHR(13) + CHR(10)

	cQuery := " SELECT ZA_VALPF " + cEnter
	cQuery += " FROM SZA010 " + cEnter
	cQuery += " WHERE ZA_FILIAL + ZA_EAN  = '" + xFilial("SZA") + cCodEAN + "' " + cEnter
	cQuery += "   AND ZA_PERCENT = '18' " + cEnter
	
	aVet := U_Qry2Array(cQuery)
	
	If Len(aVet) > 0 
		cRet := STRTRAN( AllTrim( Transform(aVet[1][1], "@E 99999999.99" ) ), ",", "." )
	Else
		cItem += cCodEAN + cEnter
		
		MemoWrite("C:\temp\EANPMC.txt", cItem)  
	EndIf
Return cRet
