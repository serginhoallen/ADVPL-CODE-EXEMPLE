#INCLUDE "rwmake.ch"
#Include "tbiconn.ch"

#DEFINE _sEnter  CHR(13)+CHR(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MA030ROT  º Autor ³ Jose Vergani       º Data ³  12/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada que adiciona rotinas ao aRotina do cadas- º±±
±±º          ³ tro de clientes                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Diwibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MA030ROT()

Local _aRotAdic := {} 
Local _cUser := UPPER(ALLTRIM(SUBSTR(cUsername,1,15)))                             

aAdd(_aRotAdic, { OemToAnsi("Transf Litros" )     ,"U_ML_TRALIT" ,0,3, 0} )  
// 20190905 - Trocado para o menu da tabela de preço
//aAdd(_aRotAdic, { OemToAnsi("Troca Tab.Preco" )     ,"U_DW_TABPRECO" ,0,3, 0} )
aAdd(_aRotAdic, { OemToAnsi("Imp.Lista Tab.Preco" ) ,"U_DW_LITABPRE" ,0,3, 0} )   

aAdd(_aRotAdic, { OemToAnsi("Troca Rota" ) ,"U_DW_VENMUNI" ,0,3, 0} )

If _cUser $ GETMV("ML_ALTCOND")
	aAdd(_aRotAdic, { OemToAnsi("Alt. Cond Pag" )     ,"U_DW_ALTCOND" ,0,3, 0} )

Endif

If _cUser $ GETMV("DW_ALTLATI")
	aAdd(_aRotAdic, { OemToAnsi("Alt. Coordenadas" )     ,"U_DW_ALTLATI" ,0,3, 0} )
Endif

//20200928 - Marchi - Atualizar Status B2B
If FWCodEmp() = "01"
	If _cUser $ UPPER(GETMV("DW_B2BFIN"))
		aAdd(_aRotAdic, { OemToAnsi("Envia Status ao B2B" )     ,"U_DW_B2BFIN" ,0,3, 0} )
	Endif
EndIf

Return(_aRotAdic)
                    


User Function DW_ALTCOND() 
                          
Local _cCond := SA1->A1_COND 
Local _cTit   := SA1->A1_TITPROT
Local _dDtTit := SA1->A1_DTULTIT
Local _cBol   := SA1->A1_BOLETO
Local _cFazcob:= SA1->A1_FAZCOB
Local _cMsg   := SA1->A1_MSGNOTA
Local _cLimCre:= SA1->A1_LC
Local _cRisco := SA1->A1_RISCO
Local _cEmail := SA1->A1_EMAIL

Local _lOk   := .F.

	@ 150,001 to 420,350 DIALOG oDlg TITLE 'Altera Condição Pagamento'
	@ 010,010 SAY SA1->A1_NOME
	@ 025,010 SAY "Condição: "
	@ 025,050 Get _cCond size 40,50 F3 "SE4"
	@ 035,010 SAY "Tit Protest: "
	@ 035,050 Get _cTit size 40,50  Picture "@E 999"
	@ 045,010 SAY "Ult.Protesto: "
	@ 045,050 Get _dDtTit Picture "@D" size 40,50
	@ 055,010 SAY "Boleto: "
	@ 055,050 Get _cBol size 40,50
	@ 065,010 SAY "Cobra Boleto: "
	@ 065,050 Get _cFazcob size 40,50
	@ 075,010 SAY "Msg P/Nota: "
	@ 075,050 Get _cMsg size 100,50
	@ 085,010 SAY "Limite de Crédito: "
	@ 085,050 Get _cLimCre size 100,50	
	@ 095,010 SAY "Risco: "
	@ 095,050 Get _cRisco size 100,50
	@ 105,010 SAY "Email: "
	@ 105,050 Get _cEmail size 100,50	

	@ 115,050 BUTTON "Ok"        SIZE 040,010 ACTION (_lOK:=.T., oDlg:End())
	@ 115,100 BUTTON "Cancela"   SIZE 040,010 ACTION oDlg:End()
	ACTIVATE DIALOG oDlg CENTERED
                   
If _lOk
	RecLock("SA1")
		SA1->A1_COND    := _cCond			
		SA1->A1_TITPROT := _cTit
		SA1->A1_DTULTIT := _dDtTit
		SA1->A1_BOLETO  := _cBol
		SA1->A1_FAZCOB  := _cFazcob
		SA1->A1_MSGNOTA := _cMsg   
		SA1->A1_LC := _cLimCre  
		SA1->A1_RISCO := _cRisco  				
		SA1->A1_EMAIL := _cEmail 
	MsUnLock()  
	
	//20200116 - Altera condição na regra de desconto
	_sCont := GetNextAlias()
	cQuery := "SELECT ACO_CODREG "
	cQuery += " FROM " + RetSqlName("ACO") + " ACO "
	cQuery += " where ACO.D_E_L_E_T_ = '' "
	cQuery += " and ACO_CODCLI = '" + SA1->A1_COD + "'"
	cQuery += " and ACO_LOJA = '" + SA1->A1_LOJA + "'"
		
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), _sCont,.F.,.F.)
	
	While !(_sCont) -> (eof ())	
	
		Dbselectarea("ACO")
		dbSetOrder(1)
		
		iF DbSeek(xFilial("ACO")+(_sCont)->ACO_CODREG)
			RecLock("ACO",.F.)
			// Diogo pediu para não atualizar mais a condição de pagto
			//ACO->ACO_CONDPG := _cCond 
			MsUnLock()
		EndIf
		
		(_sCont)->(DbSkip())
	EndDo	
	
	(_sCont) -> (dbclosearea ())
	
Endif  

Return

User Function DW_ALTLATI
                  
                          
Local _nLati := SA1->A1_DLATI 
Local _nLong := SA1->A1_DLONG 

Local _lOk   := .F.

	@ 100,001 to 250,320 DIALOG oDlg TITLE 'Altera Coordenadas'
	@ 010,010 SAY SA1->A1_NOME
	@ 025,010 SAY "Latitude: "
	@ 025,050 Get _nLati size 50,50 Picture "@E 999.99999999"
	@ 040,010 SAY "Longitude: "
	@ 040,050 Get _nLong size 50,50 Picture "@E 999.99999999"
	@ 055,050 BUTTON "Ok"        SIZE 040,010 ACTION (_lOK:=.T., oDlg:End())
	@ 055,100 BUTTON "Cancela"	SIZE 040,010 ACTION oDlg:End()
	ACTIVATE DIALOG oDlg CENTERED
                   
If _lOk
	RecLock("SA1",.F.)
		SA1->A1_DLATI := _nLati
		SA1->A1_DLONG := _nLong
	MsUnLock()  
Endif  

Return




// 20190905 - Trocado para o menu da tabela de preço
/*User Function DW_TABPRECO()
                  
Local _cDe := Space(TamSx3("A1_TABELA")[1])
Local _cPara := Space(TamSx3("A1_TABELA")[1])

Local _lOk   := .F.

@ 100,001 to 250,320 DIALOG oDlg TITLE 'Troca de Tabela'
@ 025,010 SAY "De: "
@ 025,050 Get _cDe size 50,50  F3 "DA0"
@ 040,010 SAY "Para: "
@ 040,050 Get _cPara size 50,50 F3 "DA0" 
@ 055,050 BUTTON "Ok"        SIZE 040,010 ACTION (_lOK:=.T., oDlg:End())
@ 055,100 BUTTON "Cancela"	SIZE 040,010 ACTION oDlg:End()
ACTIVATE DIALOG oDlg CENTERED
                   
If _lOk .and. MsgYesNo("Trocar a tabela de preços dos clientes "+_cDe+ " para "+_cPara+" ?","Altera Tabela")

	TCSqlExec("update "+RetSqlName("SA1")+" set A1_TABELA = '"+_cPara+"' where D_E_L_E_T_ = ' ' and A1_TABELA = '"+_cDe+"'")
	
Endif  

Return*/


User Function DW_VENMUNI()
                  
Local _cMun := Space(TamSx3("A1_COD_MUN")[1])
Local _cVen := Space(TamSx3("A1_VEND")[1])
Local _cRotei := Space(TamSx3("DA6_PERCUR")[1])
Local cQuery := ""
Local _lOk   := .F.
Local nx := 0

@ 100,001 to 280,320 DIALOG oDlg TITLE 'Troca de Vendedor(Rota) para o Município'
@ 025,010 SAY "Municipio: "
@ 025,050 Get _cMun size 50,50  F3 "CC2"
@ 040,010 SAY "Vendedor: "
@ 040,050 Get _cVen size 50,50 F3 "SA3" 
@ 055,010 SAY "Roteiro: "
@ 055,050 Get _cRotei size 50,50 F3 "DA6" 
@ 070,050 BUTTON "Ok"        SIZE 040,010 ACTION (_lOK:=.T., oDlg:End())
@ 070,100 BUTTON "Cancela"	SIZE 040,010 ACTION oDlg:End()
ACTIVATE DIALOG oDlg CENTERED
                   
If _lOk .and. (Empty(_cMun) .or. Empty(_cVen)  )

	MsgAlert("Informa todos os campara realizar a alteração.","Campos em branco")
	
Elseif  _lOk .and. MsgYesNo("Trocar os clientes do Município "+_cMun+ " para a rota "+_cVen+" ?","Alterar Clientes")

	
	//alterar clientes - ROTA ANTIGA E ROTA ANTIGA 2
	TCSqlExec("update "+RetSqlName("SA1")+" set A1_BCO4 = A1_TELEX where D_E_L_E_T_ = ' ' and A1_COD_MUN = '"+_cMun+"'")
	TCSqlExec("update "+RetSqlName("SA1")+" set A1_TELEX = A1_VEND where D_E_L_E_T_ = ' ' and A1_COD_MUN = '"+_cMun+"'")

	//alterar clientes
	TCSqlExec("update "+RetSqlName("SA1")+" set A1_VEND = '"+_cVen+"' where D_E_L_E_T_ = ' ' and A1_COD_MUN = '"+_cMun+"'")
	
	If !Empty(_cRotei)
	
		cQuery := "SELECT DA7.R_E_C_N_O_ RECNO, DA7.DA7_PERCUR, DA7.DA7_ROTA, DA7.DA7_SEQUEN, DA7.DA7_CLIENT , DA7.DA7_LOJA "
		cQuery += " FROM "+RetSqlName("DA7")+" DA7 ,"+RetSqlName("SA1")+" SA1 " 
		cQuery += "	WHERE DA7_FILIAL = '"+xFilial("DA7")+"' " 
		cQuery += " AND DA7.D_E_L_E_T_ = '' "
		cQuery += " AND SA1.D_E_L_E_T_ = '' "
		cQuery += " AND SA1.A1_COD = DA7.DA7_CLIENT "
	    cQuery += " AND SA1.A1_LOJA = DA7.DA7_LOJA "
	    cQuery += " AND SA1.A1_COD_MUN = '"+_cMun+"' "
		cQuery += " ORDER BY DA7_PERCUR, DA7_SEQUEN, DA7_CLIENT "
			
		DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), "TRB",.F.,.F.)
		
		//verifica ultima sequencia
		_cQuery := "SELECT MAX(DA7_SEQUEN) DA7_SEQUEN "
		_cQuery += " FROM "+RetSqlName("DA7")+" DA7  "
		_cQuery += "	WHERE DA7_FILIAL     = '"+xFilial("DA7")+"' " 
		_cQuery += " AND DA7.D_E_L_E_T_ = '' "
		_cQuery += " AND DA7.DA7_PERCUR  = '"+_cRotei+"' "
		_cQuery += " AND DA7.DA7_ROTA  = '"+_cRotei+"' "
		
		_aRetQry = U_Qry2Array (_cQuery)
		_cSequenc := Soma1(_aRetQry[1][1]) // proximo numero
		
		//Incluir na sequencia informaada
		_aDelete := {}
		
		While !TRB->(eof ())
			
			aADD(_aDelete, TRB->RECNO )
			
			DbSelectArea("DA7")
			Reclock("DA7",.T.)
			DA7->DA7_FILIAL := xFilial("DA7")
			DA7->DA7_PERCUR :=  _cRotei
			DA7->DA7_ROTA   := _cRotei
			DA7->DA7_SEQUEN := _cSequenc
			DA7->DA7_CLIENT := TRB->DA7_CLIENT
			DA7->DA7_LOJA   := TRB->DA7_LOJA
			MsUnlock()  
			
			_cSequenc := Soma1(_cSequenc)
			
			TRB->(DbSkip())
		Enddo
		
	
		//Limpar clientes alterados na roteirização
		For nx := 1 to len(_aDelete)
		
			DbSelectArea("DA7")
			DA7->(DbGoto(_aDelete[nx]))
			reclock("DA7",.F.)
			DbDelete()
			MsUnlock()
			
		Next
		
		
		TRB->(DbCloseArea())
	Endif
	
	if Empty(_cRotei)
		MsgAlert("Alteração realizada! Apenas os clientes foram aterados.","Concluido")
	Else
		MsgAlert("Alteração realizada!.","Concluido")
	Endif
	
Endif  

Return



/*
Importa lista em .csv com relação de código de cliente e tabela ao qual deve ser alterada.
*/
User Function DW_LITABPRE()
                  
Local _cErros := ""
Local _cFim   :=  CHR(13)+CHR(10)

	cFile:= cGetFile("Arquivos CSV (*.CSV) |*csv|", "Seleção de Arquivo" , 0 , "SERVIDOR\" , .T. , )
	
	IF Empty(cFile)
		Return
	Endif
	
	Processa({|| ImpList(cFile) ,"Importando planilha..."})

Return


Static Function ImpList(cFile)
  
	FT_FUSE(cFile)
	CursorWait()   
	ProcRegua(FT_FLASTREC())
	
	
	FT_FGOTOP()
	
	_Lin1 := 1
	While !FT_FEOF()
	    
		IncProc()
		cLinha := FT_FReadLN()
		
		If !Empty(cLinha)
			//if _Lin1 <> 1
				_Ret := IncProd(STRTOKARR(cLinha, ';'))
				If !Empty(_Ret)
					_cErros += _Ret + _cFim	
				Endif      
			//endif
			_Lin1 :=2
		Endif	
		FT_FSKIP()
	End
	FT_FUSE()
	
	CursorArrow()

Return

Static Function IncProd(aLinha)
	
	//cod,tabela 
	
	vazio:=Empty(aLinha)
	
	if vazio==.T.
		Return
	endif
	
	nQntCol:=len(aLinha)
	
	if nQntCol == 4
		
		_sCodCLi := PADL(Alltrim(aLinha[1]),6,"0")
		_cNovaTab	 := aLinha[4]
					
		Incproc("Analisando... "+_sCodCLi)
			
		
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1") + _sCodCLi ) 
		If found() 
			RecLock("SA1",.F.)
				SA1->A1_TABELA := _cNovaTab
			MsUnlock()	
		endif
	
	Endif
Return

//20200929 - Marchi - Integração Update Customer - B2B
User Function DW_B2BFIN()	
	
	If SA1->A1_B2B == '1'

		//Calcula o limite de crédito disponível
		_nSldPedAb := U_RetSdPdv(SA1->A1_COD,SA1->A1_LOJA)
			
		_nLimCred := SA1->A1_LC - (SA1->A1_SALDUP + _nSldPedAb)
		
		If _nLimCred <= 1 .Or. Alltrim(SA1->A1_MSBLQL) == '1' // 1 = Inativo
			_nLimCred := 0
		EndIf

		If MsgYesNo("Será enviado os seguintes dados do cliente ao B2B:" + _sEnter+;
						"Status: "+IIF(Alltrim(SA1->A1_MSBLQL) == '1',"REPROVADO","APROVADO") +_sEnter+;
						"Tabela de preço: "+Alltrim(SA1->A1_TABELA) +_sEnter+;
						"Limite de Crédito: "+CValToChar(_nLimCred) +_sEnter +_sEnter+;
						"Confirma o Envio?", "Confirma envio?")

				DbSelectArea("PA1")
				DbSetOrder(1)
				If DbSeek(xFilial("PA1") + SA1->A1_COD + SA1->A1_LOJA)
					bInsert := .F. //Altera
					_dDataCad := PA1->PA1_DTCAD
				Else
					bInsert := .T. //Insere
					_dDataCad := Date()
				EndIf

				If SA1->A1_MSBLQL == "1"
					_sStatus := "RPV"
				Else
					_sStatus := "APV"
				Endif

				RecLock("PA1", bInsert)
					PA1->PA1_FILIAL := xFilial("PA1")
					PA1->PA1_COD    := SA1->A1_COD
					PA1->PA1_LOJA   := SA1->A1_LOJA
					PA1->PA1_STATOK := _sStatus
					PA1->PA1_VLRLC  := _nLimCred
					PA1->PA1_CADOK  := "S"
					PA1->PA1_FINOK  := "S"
					PA1->PA1_DTCAD  := _dDataCad
				MsUnlock()

			Processa({|| U_DWPB2B07(Alltrim(SA1->A1_COD),Alltrim(SA1->A1_LOJA), SA1->A1_LC, Alltrim(SA1->A1_MSBLQL))}, "Enviando e-status...")

		Else
			MsgStop("Processo abortado pelo usuário", "Processo Abortado")
		EndIf
	Else
		MsgAlert('Cliente não está cadastrado como "Utiliza B2B" = 1- Sim. Verifique o cadastro.' , "Não Utiliza B2B")
	EndIf	

	
	
Return 
