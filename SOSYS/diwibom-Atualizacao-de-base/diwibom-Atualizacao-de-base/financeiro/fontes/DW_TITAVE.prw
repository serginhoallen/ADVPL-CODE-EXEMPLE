#Include 'Protheus.ch'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOTVS.CH"    

User Function DW_TITAVE(_aCli)

	Local aSays    := {}
	Local aButtons := {}
	Local nOpca    := 0
	Local lPerg     := .F.
	Private aClientes := aClone(_aCli)

	If Empty(aClientes) //20181009
		cPerg    := "DW_TITAVE "
		ValidPerg()

		Pergunte(cPerg, .F. )

		AADD(aSays,"                                                                         ")
		AADD(aSays,"  Este programa tem com objetivo enviar para os clientes, informações   ")
		AADD(aSays,"  dos títulos em aberto, que vão vencer em 2 dias.") //Desconta apenas sabado e domingo, solicitado pela Janete
		cCadastro := "Workflow de Titulos a Vencer em 2 dias"

		AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
		AADD(aButtons, { 1,.T.,{|| nOpca := If( lPerg .Or. Pergunte(cPerg,.T.), 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
		AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

		FormBatch( cCadastro, aSays, aButtons )

		If nOpca == 1
			EnvMail(.F.)
		Endif
	Else
		EnvMail(.F.)
	Endif

Return .T.

USER Function DW_TIT2VEN()

	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00" tables "SA1","SE1"

	cPerg    := "DW_TITAVE "	
	ValidPerg()
	Pergunte(cPerg,.F. )//se em modo automático, carrega perguntas
	EnvMail(.T.)

	RESET ENVIRONMENT

Return


Static Function EnvMail(lBat)

	
	//Data atual + 2 dias desconsiderando sabado e domingo
	dData := dDataBase + 2
	
	If dow(dData)== 1 //domingo
		dData += 2
	ElseIf dow(dData)== 7 //sabado
	    dData += 2
	EndIf

	cAliasTMP := GetNextAlias()

	//_sQuery += " AND E1_TIPO IN "+ FormatIN(alltrim(mv_par03),";")

	_sQuery := " SELECT E1_CLIENTE, A1_NREDUZ, A1_NOME, A1_EMAIL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_VENCREA, E1_VALOR, E1_SALDO "
	_sQuery += " FROM " + RetSQLName ("SE1") + " SE1, " + RetSQLName ("SA1") + " SA1 "
	_sQuery += " WHERE SE1.D_E_L_E_T_ = '' "
	_sQuery += " AND SA1.D_E_L_E_T_ = '' "
	_sQuery += " AND A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA"
	_sQuery += " AND E1_SALDO > 0 "
	_sQuery += " AND SE1.E1_BOLIMP = 'S' "
	_sQuery += " AND SE1.E1_DTEMAIL = '' "
	_sQuery += " AND E1_VENCREA > E1_EMISSAO "
	_sQuery += " AND E1_CLIENTE BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
	_sQuery += " AND E1_VENCREA BETWEEN '" + DtoS(dDataBase) + "' AND '" + DtoS(dData) + "'"
	_sQuery += " ORDER BY E1_PREFIXO, E1_NUM " 
	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasTMP, .F., .T.)
	dbselectarea(cAliasTMP)
	dbgotop()

	_cCliente := " "
	_count := 0
	_cEmail := ""
	//Loop para mandar para o setor financeiro com um extrato de títulos a vencer
	Do While (cAliasTMP)->(!Eof()) 

		If _cCliente <>  (cAliasTMP)->E1_CLIENTE
			//primeira execução
			_cCliente :=  (cAliasTMP)->E1_CLIENTE		
	
			_cEmail   :=  Alltrim((cAliasTMP)->A1_EMAIL)
	
			oProcess := Nil
			oProcess := TWFProcess():New( "TITULOS", "TITULOS A VENCER" )
			oProcess:NewTask("Titulos", "\workflow\fontes\titnve2.html") 
			oProcess:cSubject := "Títulos a vencer - Diwibom"
			oHtml :=oProcess:oHTML
	
			oHtml:ValByName( "xemails", "financeiro@diwibom.com.br")
			oHtml:ValByName( "xtel"   , "(054) 3218 3321  -  (054) 99118 5503")
			oHtml:ValByName( "xFormula", " ")
		Endif	                    

		AAdd( (oHtml:ValByName( "p.titulo"    )), (cAliasTMP)->(E1_PREFIXO+E1_NUM+E1_PARCELA))
		AAdd( (oHtml:ValByName( "p.nomecli"   )), Alltrim((cAliasTMP)->A1_NOME) )
		AAdd( (oHtml:ValByName( "p.vencimento")), Dtoc(STOD((cAliasTMP)->E1_VENCREA)) )
		AAdd( (oHtml:ValByName( "p.valor"     )), Transform((cAliasTMP)->(E1_SALDO),PesqPict("SE1","E1_VALOR")))

		DbSelectArea("SE1")
		DbSetOrder(1) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		If Dbseek(xFilial("SE1")+(cAliasTMP)->E1_PREFIXO+(cAliasTMP)->E1_NUM+(cAliasTMP)->E1_PARCELA+(cAliasTMP)->E1_TIPO)
			reclock("SE1",.F.)
			SE1->E1_DTEMAIL := ddatabase
			MsUnlock()
		Endif		

		(cAliasTMP)->(DbSkip())    
		
		if (cAliasTMP)->(Eof()) .or. _cCliente <> (cAliasTMP)->E1_CLIENTE
			_count += 1
			
			oProcess:cFromName:= "Diwibom - Título a vencer."
			oProcess:cFromAddr:= "diwibom@diwibom.com.br"
	
			oProcess:cTo    := _cEmail
			oProcess:Start()
	
			oProcess:Free()  
		Endif	       

		if _count >= 40
			sleep(65000) //65 segundos
			_count := 0
		endif      

	Enddo
	
	DbCloseArea(cAliasTMP)
	
	//Envia extrato de títulos a vencer para o financeiro.
		
	cAliasTMP := GetNextAlias()
	
	_sQuery := " SELECT E1_CLIENTE, A1_NREDUZ, A1_NOME, A1_EMAIL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_VENCREA, E1_VALOR, E1_SALDO "
	_sQuery += " FROM " + RetSQLName ("SE1") + " SE1, " + RetSQLName ("SA1") + " SA1 "
	_sQuery += " WHERE SE1.D_E_L_E_T_ = '' "
	_sQuery += " AND SA1.D_E_L_E_T_ = '' "
	_sQuery += " AND A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA"
	_sQuery += " AND E1_SALDO > 0 "
	_sQuery += " AND SE1.E1_BOLIMP = 'S' "
	_sQuery += " AND SE1.E1_DTEMAIL = '" +  DtoS(ddatabase) + "'"
	_sQuery += " AND E1_VENCREA > E1_EMISSAO "
	_sQuery += " AND E1_CLIENTE BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
	_sQuery += " AND E1_VENCREA BETWEEN '" + DtoS(dDataBase) + "' AND '" + DtoS(dData) + "'"
	_sQuery += " ORDER BY E1_PREFIXO, E1_NUM " 
	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasTMP, .F., .T.)
	dbselectarea(cAliasTMP)
	dbgotop()

	oProcess2 := Nil
	oProcess2 := TWFProcess():New( "TITULOS", "TITULOS A VENCER" )
	oProcess2:NewTask("Titulos", "\workflow\fontes\titnve2.html") 
	oProcess2:cSubject := "Títulos a vencer - Diwibom"
	oHtml2 :=oProcess2:oHTML
	
	dbselectarea(cAliasTMP)
	dbgotop()
	
	Do While (cAliasTMP)->(!Eof())
		
		AAdd( (oHtml2:ValByName( "p.titulo"    )), (cAliasTMP)->(E1_PREFIXO+E1_NUM+E1_PARCELA))
		AAdd( (oHtml2:ValByName( "p.nomecli"   )), Alltrim((cAliasTMP)->A1_NOME) )
		AAdd( (oHtml2:ValByName( "p.vencimento")), Dtoc(STOD((cAliasTMP)->E1_VENCREA)) )
		AAdd( (oHtml2:ValByName( "p.valor"     )), Transform((cAliasTMP)->(E1_SALDO),PesqPict("SE1","E1_VALOR")))                    

		(cAliasTMP)->(DbSkip())
	End do


	oProcess2:cFromName:= "Diwibom - Título a vencer."
	oProcess2:cFromAddr:= "diwibom@diwibom.com.br"

	oProcess2:cTo    := "financeiro@diwibom.com.br;janete@diwibom.com.br"
	oProcess2:Start()

	oProcess2:Free()

	DbCloseArea(cAliasTMP)

	// Fim loop extrato
	
	
	// Envia extrato de títulos que entraram em negativação (5 dias uteis vencidos)
	
	
	cAliasTMP := GetNextAlias()

	dDatVenc := ddatabase 
	
	U_SomDiaUt(5) 
	
	_sQuery := " SELECT E1_CLIENTE, A1_NREDUZ, A1_NOME, A1_EMAIL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_VENCREA, E1_VALOR, E1_SALDO "
	_sQuery += " FROM " + RetSQLName ("SE1") + " SE1, " + RetSQLName ("SA1") + " SA1 "
	_sQuery += " WHERE SE1.D_E_L_E_T_ = '' "
	_sQuery += " AND SA1.D_E_L_E_T_ = '' "
	_sQuery += " AND A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA"
	_sQuery += " AND E1_SALDO > 0 "
	_sQuery += " AND SE1.E1_BOLIMP = 'S' "
	_sQuery += " AND E1_VENCREA <  '" +  DtoS(dDatVenc) + "'"
	_sQuery += " AND E1_CLIENTE BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
	_sQuery += " ORDER BY E1_PREFIXO, E1_NUM " 
	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasTMP, .F., .T.)
	dbselectarea(cAliasTMP)
	dbgotop()

	oProcess2 := Nil
	oProcess2 := TWFProcess():New( "TITULOS", "TITULOS EM NEGATIVAÇÃO (+ DE 5 DIAS UTEIS VENCIDOS)" )
	oProcess2:NewTask("Titulos", "\workflow\fontes\titnve3.html") 
	oProcess2:cSubject := "Títulos vencidos (+ de 5 DIAS UTEIS) - Diwibom"
	oHtml2 :=oProcess2:oHTML
	
	dbselectarea(cAliasTMP)
	dbgotop()
	
	Do While (cAliasTMP)->(!Eof())
		
		AAdd( (oHtml2:ValByName( "p.titulo"    )), (cAliasTMP)->(E1_PREFIXO+E1_NUM+E1_PARCELA))
		AAdd( (oHtml2:ValByName( "p.nomecli"   )), Alltrim((cAliasTMP)->A1_NOME) )
		AAdd( (oHtml2:ValByName( "p.vencimento")), Dtoc(STOD((cAliasTMP)->E1_VENCREA)) )
		AAdd( (oHtml2:ValByName( "p.valor"     )), Transform((cAliasTMP)->(E1_SALDO),PesqPict("SE1","E1_VALOR")))                    

		(cAliasTMP)->(DbSkip())
	Enddo

	oProcess2:cFromName:= "Diwibom - Título a vencer."
	oProcess2:cFromAddr:= "diwibom@diwibom.com.br"

	oProcess2:cTo    := "financeiro@diwibom.com.br;janete@diwibom.com.br"
	oProcess2:Start()

	oProcess2:Free()

	DbCloseArea(cAliasTMP)
	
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
	//AADD(aRegs,{cPerg,"03","Considerar tipos      ?","","","mv_ch3","C",20,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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

///
Return(.T.)


User function SomDiaUt(nDias)

nSomaDias := nDias

For nCont:=1 to nDias
     dDatVenc := ddatabase - nCont
     If dow(dDatVenc)== 1 //domingo
          nSomaDias += 1
     ElseIf dow(dDatVenc)== 7 //sabado
          nSomaDias += 1
     EndIf
Next

dDatVenc := ddatabase - nSomaDias

Return dDatVenc
