#Include 'Totvs.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ECOC400  ³ Autor ³ Manoel M              ³ Data ³23/12/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consultas Parcelas a Medir                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ECOC400()                                                  ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function ECOC400()

	Local aArea    := GetArea()
	Local aAreaSX3 := SX3->(GetArea())
	Local cPerg    := "ECOC400"
//	Local cQuery   := ""
	Local lOk      := .T.
	Local oBrowse  := Nil
	Local aColunas := {}
//	Local dDtRef   := Ctod('  /  /  ')
	Local nJ       := 0
	Private cEol     :=Chr(13)+Chr(10)

	Private _cAliasCNF := GetNextAlias()
	Private _cArqTrab  := Nil
	Private _aCampos   := {}
	Private aRotina    := MenuDef()

	Public _a_WorkLog := {} // 

	A020SX1( cPerg )

	If !Pergunte( cPerg, .T. )
		Return
	End
	aSeek:={} 
	
	MsgRun( OemToAnsi("Aguarde. Selecionando contratos..."),"Processando",{ || lOk := A020MEDIC( cPerg )  })

		If lOk
		
			//instancia a classe
			oBrowse := FWMBrowse():New()
			//FWMBrowse():SetUseFilter(.t.)   
			oBrowse:SetUseFilter(.t.)   
			//FWMBrowse():SetUseCaseFilter(.t.)
			oBrowse:SetSeek(, aSeek )
			
			//descrição do browse
			oBrowse:SetDescription('Installments to measure')
			
			//tabela temporaria
			oBrowse:SetAlias(_cAliasCNF)
		
			//define as colunas para o browse 
			//aAdd( aColunas, { "Empresa", "EMPRESA","C",2,0, 3 } )     
   
			For nJ := 1 to Len(_aCampos)
				DbSelectArea("SX3")
				DbSetOrder(2)
				If MsSeek( _aCampos[nJ][1] )
					cLabel  :=SX3->X3_TITULO
					cPict020:=SX3->X3_PICTURE
					If _aCampos[nJ][1]=='CNA_LOJACL'
						cLabel:='Empresa'
					End
					If _aCampos[nJ][1]=='CN9_MUN'
						cLabel:='Invoice'
					End
					aAdd( aColunas, { cLabel, _aCampos[nJ][1], _aCampos[nJ][2], _aCampos[nJ][3], _aCampos[nJ][4], cPict020 } )     
				End

				
			Next nJ
			
			//seta as colunas para o browse
			oBrowse:SetFields(aColunas)

			//define as legendas
			oBrowse:AddLegend('Empty(CN9_MUN)' ,"GREEN" ,"Legenda Verde")
			oBrowse:AddLegend('!Empty(CN9_MUN)',"RED" ,"Legenda Vermelha")
			
			//abre o browse
			oBrowse:Activate()

			CloseBrowse()	

			DbSelectArea(_cAliasCNF)
			DbCloseArea()
			FErase(_cArqTrab + GetDbExtension())  // Deletando o arquivo
			FErase(_cArqTrab + OrdBagExt())       // Deletando índice
		Else
		
			Aviso(	"Atenção", "Nenhuma Medição prevista para esta data.", {"Ok"}, 3 )
		EndIf

	RestArea ( aAreaSX3 )
	RestArea ( aArea )
	
Return ( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A020MEDIC ³ Autor ³ Joao Mattos           ³ Data ³23/06/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Localiza Medicoes                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A020MEDIC( perguntas )                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01 = perguntas                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL01 = Verdadeiro ou Falso                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A020MEDIC( cPerg )

	Local lReturn    := .f.
	Local cQuery     := ""
	Local aTamSX3    := {}
	Local aInd       := {}
	Local nX         := 0
	Local nS
	Local cAliasTMP  := GetNextAlias()
//	Local _dDtRef    := Ctod( '  /  /  ' )
	Local aAreaSA1   := SA1->( GetArea() )
	Local aAreaSZ3   := SZ3->( GetArea() )
	//Local aWorkLog   := {}
	Local nL
	Local nJ
	Local nE
	//campos que possuem dicionario de dados
	Local aSX3Fields    := {"CNA_LOJACL",'CNF_FILIAL',"CNF_PRUMED","CNA_CLIENT", "A1_NOME","CN9_ACNID", "Z3_DESCRIC","CNF_VLPREV",'CN9_NUMERO','CN9_SALDO','CNF_MAXPAR','CNF_PARCEL','CN9_MOEDA','CN9_MUN','CN1_DESCRI','CN9_SITUAC' }
	
	SA1->( DbSetOrder( 1 ) ) // A1_FILIAL + A1_COD + A1_LOJA
	SZ3->( DbSetOrder( 1 ) ) // Z3_FILIAL + Z3_COD
	
	Pergunte( cPerg, .f. )
	//_dDtRef := MV_PAR01
	
	For nX := 1 to Len(aSX3Fields)
		aTamSX3 := TamSX3(aSX3Fields[nX])
		If Len(aTamSx3)==0
			Alert('Nao encontrei '+aSX3Fields[nX])
			loop
		End      
		aAdd(_aCampos,{aSX3Fields[nX],aTamSX3[3],aTamSX3[1],aTamSX3[2]})
	Next nX

	_cArqTrab := CriaTrab(_aCampos,.T.)   
	
	//crio os indices de pesquisa para todos os campos 
	For nL:=1 to Len(aSX3Fields)
		DbSelectArea("SX3")
		DbSetOrder(2)
		
		If aSX3Fields[nL]=='CNA_LOJACL'
			cLabel:='Empresa'
			nTamanho:=2
			nDecimal:=0	
			cTipoSx3:="C"	     
			cCpoInd :=aSX3Fields[nL]
		eLSEIf aSX3Fields[nL]=='CN9_MUN'
			cLabel:='Invoice'
			nTamanho:=13
			nDecimal:=0	
			cTipoSx3:="C"	
			cCpoInd :=aSX3Fields[nL]			
		Else
			If MsSeek( aSX3Fields[nL] )
				If ! X3_TIPO	$ 'C/D'
					loop
				End 
				cCpoInd :=aSX3Fields[nL]				
				cTipoSx3:=X3_TIPO	
				nTamanho:=X3_TAMANHO
				nDecimal:=X3_DECIMAL	 
				cLabel  :=X3Descric()
			Else
				cLabel:= aSX3Fields[nL] 
				nTamanho:=10
				snDecimal:=0	
				cTipoSx3:="C"	
				cCpoInd :=aSX3Fields[nL]				
			End
        End
			
		aAdd( aInd,  { CriaTrab(Nil,.F.),cCpoInd,cLabel})
		Aadd( aSeek, { cLabel 	        , {{"",cTipoSx3,nTamanho,nDecimal,cLabel,,}} } )	//"Código"
	Next
	
	//aAdd( aInd, { CriaTrab(Nil,.F.),"CNA_LOJACL+DTOS(CNF_PRUMED)"	,"Empresa+Dt.Prev.Medicao"})
	//aAdd( aInd, { CriaTrab(Nil,.F.),"CNA_LOJACL+CNA_CLIENT"			,"Empresa+Cliente"})
	//aAdd( aInd, { CriaTrab(Nil,.F.),"CNA_CLIENT"					,"Cliente"})

	//Aadd( aSeek, { "Dt.Prev.Medição"	, {{"","D",08,0,"Dt Medição",,}} } )	//"Código"
	//Aadd( aSeek, { "Empresa+Dt Medição"	, {{"SM0","C",02,0,"Empresa",,},{"","D",08,0,"Dt Medição",,}} } )	//"Código"
	//Aadd( aSeek, { "Empresa+Cliente"	, {{"SM0","C",02,0,"Codigo",,},{"SA1","C",06,0,"Codigo",,}} } )	//"Código"
	//Aadd( aSeek, { "Cliente"			, {{"SA1","C",06,0,"Codigo",,}} } )	//"Código"
	 

	//Seleciona o arquivo temporário como uma área de trabalho válida e atribui o Alias "ARQTMP"
	dbUseArea(.T.,"DBFCDX",_cArqTrab,_cAliasCNF,.T.,.F.)
  
	//Cria os índices utiliando o comando IndRegua
	For nX	:= 1 to Len(aInd)
		IndRegua(_cAliasCNF,aInd[nX,1],aInd[nX,2],,,OemToAnsi("Criando Índice Temporário..."))
	Next nX       
	
	dbClearIndex()
	
	For nX	:= 1 to Len(aInd)
		DbSetIndex(aInd[nX,1] + OrdBagExt())
	Next nX       
	
	
	aEmp:={"01","02","03","05"}
	
    FOR nE:=1 to Len(aEmp)
    	cEmpQry:=aEmp[nE]
    	
		cQuery += " SELECT '"+cEmpQry+"' EMPRESA, CNF_VLPREV, CNF_SALDO, "  
		For nJ:=1 to Len(aSX3Fields)
			cQuery += aSX3Fields[nJ]+','
		Next
		cQuery +=cEol                            
		cQuery += " ISNULL((SELECT TOP 1 D2_DOC "+cEol
		cQuery += " FROM CND"+cEmpQry+"0 CND,SD2"+cEmpQry+"0 SD2"+cEol
		cQuery += " WHERE CND.D_E_L_E_T_=''"+cEol
		cQuery += " AND CND_CONTRA=CNF_CONTRA"+cEol
		cQuery += " AND CND_REVISA=CNF_REVISA"+cEol
		cQuery += " AND CND_PARCEL=CNF_PARCEL"+cEol
		cQuery += " and SD2.D_E_L_E_T_=''"+cEol
		cQuery += " AND D2_PEDIDO=CND_PEDIDO"+cEol
		cQuery += " AND D2_FILIAL=CND_FILIAL),'  ') INVOICE"+cEol
		cQuery += " ,CNF_FILIAL"+cEol
		cQuery += " FROM CN9"+cEmpQry+"0 CN9 "+cEol
		cQuery += " INNER JOIN CNA"+cEmpQry+"0"+" CNA ON (CNA.CNA_CONTRA=CN9.CN9_NUMERO AND CNA.CNA_REVISA=CN9.CN9_REVISA "+cEol
		cQuery += " 						  AND CNA.CNA_FILIAL=CN9.CN9_FILIAL AND CNA.D_E_L_E_T_<>'*') "     +cEol
		cQuery += " INNER JOIN CNF"+cEmpQry+"0"+" CNF ON (CNA.CNA_CONTRA=CNF.CNF_CONTRA AND CNA.CNA_REVISA=CNF.CNF_REVISA "+cEol
		cQuery += " 						  AND CNA.CNA_FILIAL=CNF.CNF_FILIAL AND CNA.CNA_CRONOG=CNF.CNF_NUMERO " +cEol
		cQuery += " 						  AND CNF.D_E_L_E_T_<>'*')  "+cEol
		cQuery += " INNER JOIN SA1"+cEmpQry+"0"+" SA1 ON (CNA.CNA_CLIENT=SA1.A1_COD "+cEol
		cQuery += " 						  AND CNA.CNA_LOJACL=SA1.A1_LOJA AND SA1.D_E_L_E_T_<>'*') "+cEol
		cQuery += " INNER JOIN SZ3010"+" SZ3 ON (CN9_ACNID=Z3_CODIGO "+cEol
		cQuery += " 						  AND SZ3.D_E_L_E_T_<>'*') "+cEol
		cQuery += " INNER JOIN CN1010"+" CN1 ON (CN1_CODIGO=CN9_TPCTO AND CN1.D_E_L_E_T_<>'*') " +cEol
		cQuery += " WHERE CN9.CN9_NUMERO BETWEEN '"+(MV_PAR07)+"' AND '"+(MV_PAR08)+"'" +cEol
		cQuery += " AND	CN9.CN9_ACNID BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'" +cEol
		cQuery += " AND	CNA_CLIENT BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"+cEol 
		// cQuery += " AND CN9.CN9_FILIAL = '"+xFilial("CN9")+"'" +cEol
		If MV_PAR09==2 //a MEDIR
			cQuery += " AND CN9.CN9_SITUAC ='05' " +cEol
		End
		cQuery += " AND CNF_PRUMED BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "+cEol
		cQuery += " AND CN9.D_E_L_E_T_<>'*' " +cEol
		if nE<len(aEmp)
			cQuery += " UNION ALL "+cEol
		End
	Next
	
	MEMOWRITE("\ECOC400.SQL", cQuery)  
	
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )

	TcSetField(cAliasTMP,"CNF_PRUMED","D",8,0)
	
	While !Eof()                        
	
		If MV_PAR09==1  //MEDIDAS
			IF EMPTY(INVOICE)
				DBSKIP()
				LOOP
			END
		End
		If MV_PAR09==2 // A MEDIR
			IF !EMPTY(INVOICE)
				DBSKIP()
				LOOP
			END
		End
	
		If MV_PAR09==3 //todos
			IF EMPTY(INVOICE) .AND. CN9_SITUAC<>'05' //CONSIDERO COMO A MEDIR SOMENTE SE NÃO TEM INVOICE E SITUACAO=VIGENTE
				DBSKIP()
				LOOP
			END
		End

		// Pesquisa CountID
		SZ3->( MsSeek( xFilial("SZ3") + (cAliasTMP)->CN9_ACNID ) )


		dbSelectArea(_cAliasCNF)
		RecLock(_cAliasCNF,.T.)

		//grava arq temp com dados da query	
		For nS:=1 to Len(aSX3Fields)
			cCampo:=aSX3Fields[nS]
			(_cAliasCNF)->&(cCampo) := (cAliasTMP)->&cCampo
		Next
		  
		//campos especiais com tratamento

		(_cAliasCNF)->CN9_MUN   :=(cAliasTMP)->INVOICE
		(_cAliasCNF)->CNA_LOJACL:=(cAliasTMP)->EMPRESA
		MsUnlock()	

		lReturn   := .t.
		
		dbSelectArea(cAliasTMP)
		dbSkip()
	EndDo
	dbSelectArea(cAliasTMP)
	dbCloseArea()

	RestArea( aAreaSZ3 )
	RestArea( aAreaSA1 )

Return ( lReturn )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Joao Mattos           ³ Data ³24/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef()

	Local aRotina := {}

	//aAdd( aRotina, { 		OemToAnsi("Preparar Medição")	, "U_ECOA021( (_cAliasCNF)->CNC_CLIENT, (_cAliasCNF)->CNC_LOJACL, (_cAliasCNF)->CN9_ACNID, (_cAliasCNF)->CNF_PRUMED  )"	, 0 , 2	} )

Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A020SX1   ³ Autor ³ Joao Mattos           ³ Data ³23/06/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Criacao do grupo de perguntas                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A020SX1 (CPERG )                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Grupo de perguntas                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A020SX1( cPerg )

	//If !SX1->( dbSeek( cPerg ) )
	
		aHelpPor := {""}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"01","Measur Date From"," "," ","mv_ch1","D",8,0,0,"G","","","","S","MV_PAR01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

		aHelpPor := {""}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"02","Measur Date Until"," "," ","mv_ch1","D",8,0,0,"G","","","","S","MV_PAR02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		

		//---------------------------------------MV_PAR01--------------------------------------------------
		aHelpPor := {"Cliente From"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"03","Cliente De:"," ","Customer From ","mv_ch1","C",6,0,0,"G","","","","S","MV_PAR03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		
		//---------------------------------------MV_PAR02--------------------------------------------------
		aHelpPor := {"Customer Until"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"04","Customer Until"," ","Customer Until","mv_ch2","C",6,0,0,"G","","","","S","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		
	   	//---------------------------------------MV_PAR03--------------------------------------------------
		aHelpPor := {"Account Id From"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"05","Account Id From"," ","Account Id From","mv_ch3","C",16,0,0,"G","","","","S","MV_PAR05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		
		//---------------------------------------MV_PAR04--------------------------------------------------
		aHelpPor := {"Account Id Until"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"06","Account Id Until"," ","Account Id Until","mv_ch4","C",16,0,0,"G","","","","S","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		

		aHelpPor := {"Contract From"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"07","Contract From"," ","Contract From","mv_ch3","C",15,0,0,"G","","","","S","MV_PAR07","","","","  ","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		
		aHelpPor := {"Contract Until"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"08","Contract Until"," ","Contract Until","mv_ch3","C",15,0,0,"G","","","","S","MV_PAR08","","","","   ","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
		aHelpPor := {"Filtrar somente"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"09","Mostrar Parcelas"," ","Contract Until","mv_ch3","N",1,0,0,"C","","","","S","MV_PAR09","","","","   ","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

//EndIf
Return ( Nil )

