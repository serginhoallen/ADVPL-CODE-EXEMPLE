#Include 'Protheus.ch'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"  

User Function DW_TITVE(_aCli)

	Local aSays    := {}
	Local aButtons := {}
	Local nOpca    := 0
	Local lPerg     := .F.
	Private aClientes := aClone(_aCli) //20181009

	If Empty(aClientes) //20181009
		cPerg    := "DW_TITVE  "
		ValidPerg()

		Pergunte(cPerg, .F. )

		AADD(aSays,"                                                                         ")
		AADD(aSays,"  Este programa tem com objetivo enviar para os clientes, informações   ")
		AADD(aSays,"  dos títulos em aberto com a Diwibom.                                  ")
		cCadastro := "Workflow de Titulos a Vencer"

		AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
		AADD(aButtons, { 1,.T.,{|| nOpca := If( lPerg .Or. Pergunte(cPerg,.T.), 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
		AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

		FormBatch( cCadastro, aSays, aButtons )


		If nOpca == 1
			Processa({||EnvMail(.F.)})
		Endif
	Else
		EnvMail(.F.)
	Endif


Return


USER Function DW_TITAUTO()

	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00" tables "SA1","SE1"

	cPerg    := "DW_TITVE  "	
	ValidPerg()
	Pergunte(cPerg,.F. )//se em modo automático, carrega perguntas
	_cProxExe := Alltrim(GetMV("DW_TITVEN")) 
	if DDATABASE >= STOD(_cProxExe) 
		EnvMail(.T.)
	Else
		ConOut("DW_TITAUTO não foi executado devido ao parametro DW_TITVEN")
	Endif

	RESET ENVIRONMENT

Return


Static Function EnvMail(lBat)

	/*
	SELECT E1_CLIENTE, A1_NREDUZ, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_VENCREA, E1_VALOR,
	E1_SALDO, E1_PORTADO, E1_CONTA, E1_AGEDEP, E1_VEND1, DATEDIFF(DD, E1_VENCREA, GETDATE()) AS DIAS
	FROM SE1010 SE1, SA1010 SA1
	WHERE SE1.D_E_L_E_T_ = ''
	AND SA1.D_E_L_E_T_ = ''
	AND A1_COD = E1_CLIENTE
	AND E1_SALDO > 0
	AND E1_TIPO = 'NF '
	ORDER BY E1_CLIENTE, E1_LOJA, E1_PREFIXO, E1_NUM, E1_PARCELA */

	//Carrega informações dos títulos
	_cddAtraz := alltrim(Str(1))     
	_cDATA    := " GETDATE()"
	cAliasTMP := GetNextAlias() //20181009

	_sQuery := " SELECT E1_CLIENTE, A1_NREDUZ, A1_NOME, A1_EMAIL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_VENCREA, E1_VALOR, "
	_sQuery += " E1_SALDO, E1_PORTADO, E1_CONTA, E1_AGEDEP, E1_VEND1, DATEDIFF(DD, E1_VENCREA, "+_cDATA+") as DIAS"
	_sQuery += " FROM " + RetSQLName ("SE1") + " SE1, " + RetSQLName ("SA1") + " SA1 "
	_sQuery += " WHERE SE1.D_E_L_E_T_ = '' "
	_sQuery += " AND SA1.D_E_L_E_T_ = '' "
	_sQuery += " AND A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA"
	_sQuery += " AND E1_SALDO > 0 "
	If Empty(aClientes) //20181009
		_sQuery += " AND SA1.A1_BOLETO = 'S' "
		_sQuery += " AND E1_CLIENTE BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
		_sQuery += " AND E1_TIPO IN "+ FormatIN(alltrim(mv_par03),";")
	Else
		_sQuery	+= " AND E1_CLIENTE IN ("
		For i:=1 to len(aClientes)		
			_sQuery	+= "'"+ AllTrim(aClientes[i][1]) + "'"
			If i < len(aClientes)
				_sQuery	+= ", "
			EndIf
		Next i		
		_sQuery	+= ") "
		_sQuery += " AND E1_TIPO IN ('NF ','CH ','DP ') " 
	EndIf	
	_sQuery += " AND DATEDIFF(DD, E1_VENCREA, "+_cDATA+") > " + _cddAtraz + " "
	_sQuery += " ORDER BY E1_CLIENTE, E1_LOJA, E1_PREFIXO, E1_NUM, E1_PARCELA "


	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasTMP, .F., .T.)
	dbselectarea(cAliasTMP)
	dbgotop()

	oProcess := Nil
	oProcess := TWFProcess():New( "TITULOS", "TITULOS A VENCES" )
	If Empty(aClientes)
		oProcess:NewTask("Titulos", "\workflow\fontes\titnvencDiwi.html")
		oProcess:cSubject := "Títulos Pendentes - Diwibom - Extrato"
	Else
		oProcess:NewTask("Titulos", "\workflow\fontes\titnvencDiwiPed.html")
		oProcess:cSubject := "Diwibom - Pedidos para Análise Financeira"
	EndIf 
	
	oHtml :=oProcess:oHTML
	
	//Loop para mandar para o setor financeiro com um extrato de títulos a vencer
	Do While (cAliasTMP)->(!Eof())

		AAdd( (oHtml:ValByName( "p.codcli"    )), Alltrim((cAliasTMP)->E1_CLIENTE) )
		AAdd( (oHtml:ValByName( "p.nomecli"   )), Alltrim((cAliasTMP)->A1_NREDUZ) )
		If !Empty(aClientes) //20181018
			If aScan(aClientes, {|x| AllTrim(x[1])== (cAliasTMP)->E1_CLIENTE }) > 0
				nPosaCli := aScan(_aCli, {|x| AllTrim(x[1])== (cAliasTMP)->E1_CLIENTE})	
				oHtml:ValByName( "xrota", Alltrim(Posicione('SC5',1,xFilial('SC5') + aClientes[nPosaCli][2],'C5_VEND1')))				
				AAdd( (oHtml:ValByName( "p.pedido"     )), aClientes[nPosaCli][2]  )
			EndIf
		EndIf
		AAdd( (oHtml:ValByName( "p.email"     )), Alltrim((cAliasTMP)->A1_EMAIL)  )
		AAdd( (oHtml:ValByName( "p.titulo"    )), (cAliasTMP)->(E1_PREFIXO+E1_NUM+E1_PARCELA))
		AAdd( (oHtml:ValByName( "p.vencimento")), Dtoc(STOD((cAliasTMP)->E1_VENCREA)) )
		AAdd( (oHtml:ValByName( "p.valor"     )), Transform((cAliasTMP)->(E1_SALDO),PesqPict("SE1","E1_VALOR")))
		AAdd( (oHtml:ValByName( "p.dias"      )), IIF((cAliasTMP)->DIAS > 0,  Transform((cAliasTMP)->DIAS, "@E 9999"), " ") )
		AAdd( (oHtml:ValByName( "p.banco"     )), FBuscaCpo("SA6",1,xFilial("SA6")+(cAliasTMP)->(E1_PORTADO+E1_AGEDEP+E1_CONTA), "A6_NOME"))
		AAdd( (oHtml:ValByName( "p.status"    )), "Em Aberto" )                       

		(cAliasTMP)->(DbSkip())
	End do


	If Empty(aClientes) //20181009
		oHtml:ValByName( "xemails", alltrim(mv_par07))
	EndIf
	oHtml:ValByName( "xtel"   , alltrim(mv_par06))
	If Empty(aClientes) //20181009
		If !Empty(mv_par04)
			oHtml:ValByName( "xFormula", Alltrim(Formula(mv_par04)))
		Else
			oHtml:ValByName( "xFormula", " ")
		EndIf
	Else
		oHtml:ValByName( "xFormula", " ")
	Endif

	//Envia para o financeiro o extrato
	If Empty(aClientes) //20181018
		oProcess:cFromName:= "Diwibom - Financeiro - Extrato"
	Else
		oProcess:cFromName:= "Diwibom - Pedidos"
	EndIf
	oProcess:cFromAddr:= Alltrim(mv_par07)

	If Empty(aClientes) //20181009
		oProcess:cTo      := Alltrim(mv_par05) //+ ";tiago@dwtti.com.br" // mv-par05 - tem o e-mail do parametro
	Else
		oProcess:cTo      := "financeiro@diwibom.com.br;financeiro01@diwibom.com.br"
	EndIf

	oProcess:Start()
	oProcess:Free()

	If Empty(aClientes) //20181009	
		//Reinicia processo, enviado para cada cliente        
		dbselectarea(cAliasTMP)
		dbgotop()
	
		_cCliente := " " 
		_cEmail   := ""
		//20130506 - CIPNET - bloqueio por uma hora de contas com mais de 50 emails por min
		_count := 0
	
	
		//Loop para mandar para o setor financeiro com um extrato de títulos a vencer
		Do While (cAliasTMP)->(!Eof())
	
	
			If _cCliente <>  (cAliasTMP)->E1_CLIENTE
				//primeira execução
				_cCliente :=  (cAliasTMP)->E1_CLIENTE			
				_cEmail   :=  Alltrim((cAliasTMP)->A1_EMAIL)
	
				oProcess := Nil
				oProcess := TWFProcess():New( "TITULOS", "TITULOS A VENCER" )
				oProcess:NewTask("Titulos", "\workflow\fontes\titnvencCli.html") 
				oProcess:cSubject := "Títulos Pendentes - Diwibom"
				oHtml :=oProcess:oHTML
	
				oHtml:ValByName( "xemails", alltrim(mv_par07))
				oHtml:ValByName( "xtel"   , alltrim(mv_par06))
				If !Empty(mv_par04)
					oHtml:ValByName( "xFormula", Alltrim(Formula(mv_par04)))
				Else
					oHtml:ValByName( "xFormula", " ")
				Endif                    
	
			Endif
	
			AAdd( (oHtml:ValByName( "p.titulo"    )), (cAliasTMP)->(E1_PREFIXO+E1_NUM+E1_PARCELA))
			AAdd( (oHtml:ValByName( "p.nomecli"   )), Alltrim((cAliasTMP)->A1_NOME) )// 20130606
			AAdd( (oHtml:ValByName( "p.vencimento")), Dtoc(STOD((cAliasTMP)->E1_VENCREA)) )
			AAdd( (oHtml:ValByName( "p.valor"     )), Transform((cAliasTMP)->(E1_SALDO),PesqPict("SE1","E1_VALOR")))
			AAdd( (oHtml:ValByName( "p.dias"      )), IIF((cAliasTMP)->DIAS > 0,  Transform((cAliasTMP)->DIAS, "@E 9999"), " ") )
			AAdd( (oHtml:ValByName( "p.banco"     )), FBuscaCpo("SA6",1,xFilial("SA6")+(cAliasTMP)->(E1_PORTADO+E1_AGEDEP+E1_CONTA), "A6_NOME"))
			AAdd( (oHtml:ValByName( "p.status"    )), "Em Aberto" )                       
	
			(cAliasTMP)->(DbSkip())                 
	
			if (cAliasTMP)->(Eof()) .or. _cCliente <> (cAliasTMP)->E1_CLIENTE
				//Envia para o financeiro o extrato
				_count += 1
				oProcess:cFromName:= "Diwibom - Financeiro"
				oProcess:cFromAddr:= Alltrim(mv_par07)
	
				oProcess:cTo    := _cEmail //_cEmail   // _cEmail tem o e-mail do cliente
	
				//			oProcess:cTo    := "tiago.gregoletto@gmail.com"
				//			oProcess:cCCO    := alltrim(mv_par05) + ";tiago@dwtti.com.br;"
	
				oProcess:Start()
				//			oProcess:cFromAddr:= ""
				oProcess:Free()
	
			Endif	                 
			if _count >= 40
				sleep(65000) //65 segundos
				_count := 0
			endif                        
	
			if _count >= 10
				//		   exit
			endif
		End do
	EndIf
	DbCloseArea(cAliasTMP)

Return



User Function DW_PARTITVEN()

	/*
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±³Descricao ³ Alteração de dados no parâmetro de fechamento fiscal  ³±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	*/

	Local _dDtAtu  := STOD(GetMV("DW_TITVEN"))
	Local _dDtFech := _dDtAtu


	@ 000, 000 TO 140, 310 DIALOG oDlg TITLE  "Data de Liberação do WF de Titulos Vencidos"
	@ 006, 060 Say "Conteúdo Atual"
	@ 016, 060 GET _dDtAtu   Picture "@!"  SIZE 040, 11 WHEN .F.
	@ 030, 060 Say "Proxima Execução"
	@ 039, 060 GET _dDtFech  Picture "@!"  SIZE 040, 11
	@ 55, 65 BMPBUTTON TYPE 1 ACTION oDlg:END()

	ACTIVATE DIALOG oDlg CENTERED 

	If !Empty(_dDtFech)
		PutMV("DW_TITVEN", DtoS(_dDtFech))
	Endif

Return         




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
	cAlias := Alias()
	aRegs  := {}

	//          Grupo/Ordem/Pergunta             /PE/PI/Variavel/Tip/T/D/P/GSC/Vl/Var01
	AADD(aRegs,{cPerg,"01","Da Cliente            ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(aRegs,{cPerg,"02","Até Cliente           ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(aRegs,{cPerg,"03","Considerar tipos      ?","","","mv_ch3","C",20,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"04","Mensagem              ?","","","mv_ch4","C",03,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SM4",""})
	AADD(aRegs,{cPerg,"05","E-mail Financeiro     ?","","","mv_ch5","C",90,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"06","Telefone Financeiro   ?","","","mv_ch6","C",15,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"07","E-mail Retorno        ?","","","mv_ch7","C",30,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})


	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next

	DbSelectArea(cAlias)
	Return


Return(.T.)