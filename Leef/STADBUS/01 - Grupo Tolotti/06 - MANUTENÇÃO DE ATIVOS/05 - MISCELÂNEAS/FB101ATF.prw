#INCLUDE "RWMAKE.CH"
#include "protheus.ch"
#include 'totvs.ch'

/*/{Protheus.doc} FB101ATF
Tela de cadastro da tabela SZF - Amarração Rotas / Contratos.
@author Bruno Silva - TRS
@since 22/08/2016
@version 1.0
@table SZF,SX3,ST9,DA4,ST9,SX1
/*/
User Function FB101ATF()

	Private cCadastro := "Controle de Saída, Coleta e Pesagem"
	Private cAlias := "SZF" 
	Private aRotina := { }
	AADD (aRotina, {"Pesquisar" , "AxPesqui",0,1})
	AADD (aRotina, {"Visualizar" ,"U_101ATF(2)",0,2})
	AADD (aRotina, {"Incluir" , "U_101ATF(3)",0,3})
	AADD (aRotina, {"Alterar" , "U_101ATF(4)",0,4})
	AADD (aRotina, {"Excluir" , "U_101ATF(5)",0,5})
	AADD (aRotina, {"Gerar Medição" , "U_GeraMdATF()",0,5})
	AADD (aRotina, {"Informa Contadores KM" ,"U_InfCont(2)",0,2})
	AADD (aRotina, {"Legenda" , "U_101Leg()",0,6})
	
	Private aCores := {{'EMPTY(SZF->ZF_NUMMED)', 'ENABLE'},;        // sem medicao 
             		   {'!EMPTY(SZF->ZF_NUMMED)' , 'BR_VERMELHO' }}        // com medicao
             	
	dbSelectArea("SZF")
	SZF->(dbSetOrder(1))
	//mBrowse( 6, 1,22 ,75 ,cAlias)
	mBrowse( 6,1,22,75,cAlias,,,,,2,aCores)

Return

// -- Legenda
User Function 101Leg ()       
    aLegenda := {{"BR_VERDE","Em aberto"},;
                 {"BR_VERMELHO","Encerrado"}}                                         
	BrwLegenda("Situação dos registros.","Legenda",aLegenda)
Return

// Rotina Modelo2
User Function 101ATF(nOpc)
	Local i
	Local lRet
	Local lFound
	
	//+-----------------------------------------------+
	//¦ Montando aHeader para a Getdados              ¦
	//+-----------------------------------------------+
	dbSelectArea("SX3")
	dbSetOrder(1)
	dbSeek("SZF")
	nUsado:=0
	aHeader:={}
	While !Eof() .And. (x3_arquivo == "SZF")
	    IF X3USO(x3_usado) .AND. cNivel >= x3_nivel    
		    If ! Alltrim(x3_campo) $ "ZF_ROTA.ZF_FROTA.ZF_DATA.ZF_MOTORI.ZF_NOMEMOT"
		   
		        nUsado:=nUsado+1
		        AADD(aHeader,{ TRIM(x3_titulo), x3_campo ,;
		           x3_picture,x3_tamanho,x3_decimal, ,;
		           x3_usado,;
		           x3_tipo, x3_arquivo, x3_context } )
		           
		    Endif
		Endif	    
	    dbSkip()
	EndDo    
	
	//+-----------------------------------------------+
	//¦ Montando aCols para a GetDados               ¦
	//+-----------------------------------------------+
	
	aCols:={}
	 //M->Z4_NUM := SZ4->Z4_NUM
	 //M->Z4_SOLICIT :=SZ4->Z4_SOLICIT
	 //M->Z4_EMISSAO := SZ4->Z4_EMISSAO
	         
	M->ZF_FROTA  := SZF->ZF_FROTA
	M->ZF_DATA   := SZF->ZF_DATA
	M->ZF_MOTORI := SZF->ZF_MOTORI
	M->ZF_NOMEMOT   := SZF->ZF_NOMEMOT
	M->ZF_ROTA   := SZF->ZF_ROTA
		
	dbSelectArea("SZF")
	SZF->(dbSetOrder(1))  // ZF_FILIAL + ZF_ROTA + ZF_FROTA + ZF_MOTORI + DTOS(ZF_DATA) + ZF_ITEMROT
	
	If nOpc == 3 // Inclusão
		AAdd (aCols, Array (Len(aHeader) + 1))
	    aCols[1,1] := "0001" // Item
	    For i := 2 to Len (aHeader)
	    	aCols[1,i] := Criavar(aHeader[i,2])
	    Next
	    aCols[1,Len(aHeader) +1] := .F.
	Else   // Alteração, Exclusao ou Visualização                     
	    If SZF->(dbSeek(xFilial("SZF") + M->ZF_ROTA + M->ZF_FROTA + M->ZF_MOTORI + DTOS(M->ZF_DATA)))
	    	While ! SZF->(EOF()) .And. SZF->(ZF_FILIAL + ZF_ROTA + ZF_FROTA + ZF_MOTORI + DTOS(ZF_DATA)) == xFilial("SZF") + M->ZF_ROTA + M->ZF_FROTA + M->ZF_MOTORI + DTOS(M->ZF_DATA)
	    		AAdd (aCols, Array (Len(aHeader) + 1))                   	
				For i := 1 To Len(aHeader)			
	   				If aHeader [i,10] == "R"
	    				aCols[Len(aCols),i] := FieldGet(FieldPos(aHeader[i,2]))
	    			Else
	       				aCols[Len(aCols),1] := CriaVar(aHeader[i,2], .T.)
	    			EndIf
	    			aCols[Len(aCols),Len(aHeader)+1] := .F.
				Next	    		   
	        	SZF->(dbSkip())
	    	EndDo
	    Endif    	  
	Endif        
	
	//+----------------------------------------------+
	//¦ Variaveis do Cabecalho do Modelo 2           ¦
	//+----------------------------------------------+
	If nOpc == 3 // Inclusão		
		cFrota   := Criavar("ZF_FROTA")
		dData    := Criavar("ZF_DATA")
		cMotora  := Criavar("ZF_MOTORI")
		cNomMoto  := Criavar("ZF_NOMEMOT")		
		cRotaSet := Criavar("ZF_ROTA")
	Else
		cFrota   := M->ZF_FROTA
		dData    := M->ZF_DATA
		cMotora  := M->ZF_MOTORI
		cNomMoto := M->ZF_NOMEMOT
		cRotaSet := M->ZF_ROTA	
	EndIf
	
	//+----------------------------------------------+
	//¦ Variaveis do Rodape do Modelo 2
	//+----------------------------------------------+
	
	//nLinGetD:=0
	
	//cItem := SZ4->Z4_ITEM
	//cProduto   := SZ4->Z4_PRODUTO
	//cDescr   :=SZ4->Z4_DESCRI
	
	//+----------------------------------------------+
	//¦ Titulo da Janela                             ¦
	//+----------------------------------------------+ 
	
	cTitulo := cCadastro       
	
	//+----------------------------------------------+
	//¦ Array com descricao dos campos do Cabecalho ¦
	//+----------------------------------------------+
	
	//aC := {cVariavel, {nLin, nCol}, cTitulo, cPicture, Funçao_valida, F3, IEditavel}
	aC:={}
	//	Alterado por Dario Jr em 17/04/2019, motivo: Filtrar consulta padrão (F3) de Bens, apenas para veículos. De:
	//AADD(aC,{"cFrota"   , {18,10 } , "Frota","@!", "U_ZFFrota(cFrota)" ,"ST9" ,})
	//	Para:
	AADD(aC,{"cFrota"   , {18,10 } , "Frota","@!", "U_ZFFrota(cFrota)" ,"ST9VEI" ,})
	AADD(aC,{"dData"    , {18,130} , "Data",,,,})
	AADD(aC,{"cMotora"  , {18,200} , "Motorista","@!", "U_ZFNOME(cMotora)" ,"DA4",})
	AADD(aC,{"cNomMoto" , {18,270} , "Nome","@!", , ,.F.})
	AADD(aC,{"cRotaSet" , {35,10 } , "Rota","@!",,"SZE",IIF(nOpc == 3,.T.,.F.)})
	
	//+-------------------------------------------------+
	//¦ Array com descricao dos campos do Rodape        ¦
	//+-------------------------------------------------+
	
	aR:={}
	
	//AADD(aR,{"cItem" ,{100,10} ,"Item","@!", ,"SZ4",})
	//AADD(aR,{"cProduto"    ,{20,80},"Produto","@!",,,})
	//AADD(aR,{"cDescr"    ,{20,300} ,"Descricao",,,,})
	
	
	//+------------------------------------------------+
	//¦ Array com coordenadas da GetDados no modelo2   ¦
	//+------------------------------------------------+

	   aGetdados:={80,5,90,315}
	
	//+----------------------------------------------+
	//¦ Chamada da Modelo2                           ¦
	//+----------------------------------------------+
	//lRet = .t. se confirmou
	//lRet = .f. se cancelou
	
	//	Alterado por Dario Jr em 17/04/2019. Motivo: Maximizar a tela de inclusão de registros. DE:
	//lRet := Modelo2(cTitulo,aC,aR,aGetdados, nOpc ,"U_ValAtf(1)","U_ValAtf(2)", , ,"+ZF_ITEMROT" )
	//	Para:
	lRet := Modelo2(cTitulo,aC,aR,aGetdados, nOpc ,"U_ValAtf(1)","U_ValAtf(2)", , ,"+ZF_ITEMROT",,,,.T. ) 
	//Modelo2 ( cTitulo [ aC ] [ aR ] [ aGd ] [ nOp ] [ cLinhaOk ] [ cTudoOk ]aGetsD [ bF4 ] [ cIniCpos ] [ nMax ] [ aCordW ] [ lDelGetD ] [ lMaximazed ] [ aButtons ] )
	      
	If lRet
		dbSelectArea("SZF")
		SZF->(dbSetOrder(1)) // ZF_FILIAL + ZF_ROTA + ZF_FROTA + ZF_MOTORI + DTOS(ZF_DATA) + ZF_ITEMROT
		For i := 1 To Len(aCols)	
			lFound := .F.				
			If nOpc == 3 .Or. nOpc == 4 // Inclusão /Alteração
				If SZF->(dbSeek(xFilial("SZF") + cRotaSet + cFrota + cMotora + dTOS(dData) + aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_ITEMROT" })] ))			
					RecLock("SZF",  .F.)
					lFound := .T.
				Else	
					RecLock("SZF",  .T.)					
				EndIf					
				If ! aCols[i,Len(aHeader)+1] // Não Deletou a linha
					SZF->ZF_FILIAL := xFilial("SZF")			
					SZF->ZF_ITEMROT := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_ITEMROT" })]
					SZF->ZF_ROTA    := cRotaSet
					SZF->ZF_FROTA   := cFrota
					SZF->ZF_DATA    := dData
					SZF->ZF_MOTORI  := cMotora
					SZF->ZF_NOMEMOT := cNomMoto
					SZF->ZF_TPMOV   := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_TPMOV" })]
					SZF->ZF_DESCMOV := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_DESCMOV" })]
					SZF->ZF_CARGA   := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_CARGA" })]
					SZF->ZF_HRINI   := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_HRINI" })]
					SZF->ZF_KMINI   := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_KMINI" })]
					SZF->ZF_HRFIM   := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_HRFIM" })]
					SZF->ZF_HRTOT   := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_HRTOT" })]
					SZF->ZF_KMFIM   := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_KMFIM" })]
					SZF->ZF_KMTOT   := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_KMTOT" })]
					SZF->ZF_PSBRU   := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_PSBRU" })]
					SZF->ZF_PSLIQ   := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_PSLIQ" })]
					SZF->ZF_TARA    := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_TARA" })]
					SZF->ZF_TICKET  := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_TICKET" })]
					SZF->ZF_FLAG    := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_FLAG" })]
					SZF->ZF_INFCONT := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_INFCONT" })]
					SZF->ZF_VIRADA  := aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_VIRADA" })]
					//	Alterado em 17/04/2019 por Dario Jr. Motivo: Registrar Centro de Custos. De: "". Para:
					SZF->ZF_CCUSTO  := Posicione( "ST9",1,xFilial("ST9") + cFrota,"T9_CCUSTO" )	
						
				ElseIf lFound
					dbDelete()
				EndIf	
				msUnlock()				
			ElseIf nOpc == 5 // Exclusao	
				If SZF->(dbSeek(xFilial("SZF") + cRotaSet + cFrota + cMotora + dTOS(dData) + aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_ITEMROT" })] ))			
				//If SZF->(dbSeek(xFilial("SZF") + cRotaSet + aCols[i,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_ITEMROT" })] ))
					RecLock("SZF", .F.)
			 		dbDelete()
					msUnlock()
				EndIf						
			EndIf			
		Next						
	EndIf
       
Return

// -- Vaida e preenche nome do motorista
User Function ZFNOME(cMotora)
	Local lRet := .F.
	cNomMoto := Posicione("DA4",1,xFilial("DA4") + cMotora, "DA4_NOME" )	
	If Empty(cNomMoto)
		MsgAlert("Código do motorista não encontrato.", "Atenção")	
		lRet := .F.
	Else	
		lRet := .T.
	EndIf	
Return lRet

User Function ZFFrota(cFrota)
	Local lRet := .F.
	dbSelectArea("ST9")
	ST9->(dbSetOrder(1))
	If ST9->(dbSeek(xFilial("ST9") + cFrota ))
		lRet := .T.
	Else	
		MsgAlert("Código da frota não encontrato.", "Atenção")	
		lRet := .F.
	EndIf	
Return lRet

//-- Valida linha e OK
User Function ValAtf(nOpc)
	Local lValid := .T.	
	Local aArea := GetArea()
	Local nPesLiq
	Local nPesBru
	Local nKmIni
	Local nKmFim
	Local nHrIni
	Local nHrFim
	Local cItem
	
	dbSelectArea("SZF")
	SZF->(dbSetOrder(1))
	
	If nOpc == 1 // Linha
		
		cItem   := aCols[n,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_ITEMROT"})]
		nPesLiq := aCols[n,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_PSLIQ" })]
		nPesBru := aCols[n,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_PSBRU" })]
		nKmIni  := aCols[n,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_KMINI" })]
		nKmFim  := aCols[n,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_KMFIM" })]	
		nHrIni  := aCols[n,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_HRINI" })]
		nHrFim  := aCols[n,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_HRFIM" })]		
		
		If ! aCols[n,Len(aHeader)+1] // Não Deletou a linha 
		
			If ValidLinha(nPesLiq,nPesBru,nKmIni,nKmFim,nHrIni,nHrFim,cItem)
				lValid := .T.
			Else
				lValid := .F.
			EndIf	
		EndIf
				
	Else // Valida Tudo Ok
	
		For nI := 1 To Len(aCols)
			If ! aCols[nI,Len(aHeader)+1] // Não Deletou a linha 
				cItem   := aCols[nI,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_ITEMROT" })]
				nPesLiq := aCols[nI,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_PSLIQ" })]
				nPesBru := aCols[nI,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_PSBRU" })]
				nKmIni  := aCols[nI,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_KMINI" })]
				nKmFim  := aCols[nI,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_KMFIM" })]	
				nHrIni  := aCols[nI,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_HRINI" })]
				nHrFim  := aCols[nI,aScan(aHeader,{|x| Alltrim(x[02]) == "ZF_HRFIM" })]
								
				If ValidLinha(nPesLiq,nPesBru,nKmIni,nKmFim,nHrIni,nHrFim,cItem)
					lValid := .T.
				Else
					lValid := .F.
				EndIf
			EndIf		
		Next
	
		If INCLUI .and. SZF->(dbSeek(xFilial("SZF") + cRotaSet))
			//MsgAlert("A Rota/Setor " + cRotaSet + " já está cadastrada.")
			//lValid := .F.
		EndIf
			
	EndIf
	
	RestArea(aArea)	
Return lValid

// -- Funcao que valida dados da linha
Static Function ValidLinha(nPesLiq,nPesBru,nKmIni,nKmFim,nHrIni,nHrFim,cItem)
	Local lOk := .F.

	// Valida se a Hora final eh maior qua a hora inicial	
	If nHrIni < nHrFim
		lOk := .T.
	Else		
		MsgAlert("A Hora Inicial deve ser menor que a Hora Final. Verifique o item "+ cItem + ".")
		lOk := .F.
	EndIf 
	
	// Valida se pelo menos o peso ou km foi preenchido corretamente
	If lOk								
		If nPesLiq > 0 .Or. nPesBru > 0 .Or. (nKmFim - nKmIni > 0)	
			lOk := .T.
		Else
			MsgAlert("Algum campo obrigatório não foi preenchido (Peso ou Km Inicial / Km Final). Verifique o item "+cItem + ".")
			lOk := .F.
		EndIf
	EndIf	

Return lOk

//-- Rotina para geração da Medição de Contratos
User Function GeraMdATF()
	If SZF->ZF_FLAG == '2'
		MsgAlert("Medição já gerada para esta Rota/Setor.")
	Else	
		Processa( {|| MedATF() }, "Aguarde", "Processando...",.F.)
	EndIf		
Return

//-- Gera a mediçao
Static Function MedATF()	
	Local aCabCN120  := {} //-- Cabecalho para rotina automatica CNTA120
	Local aItemCN120 := {} //-- Itens para rotina automatica CNTA120	
		
	Local cCompet	 := ""
	Local cNumMed := CriaVar("CND_NUMMED")		
	Local lEnd := .F.
	Local lContinua := .F.
	Local c := {}
	//Local cCtrDef := Posicione("SZE",1,xFilial("SZE")+ SZF->ZF_ROTA ) // Contrato informado na SZE	
	Private cPerg := PADR("FB101ATF", Len(SX1->X1_GRUPO), " ")
	ValidPerg()
	
	dbSelectarea("CN9")
	CN9->(dbSetOrder(2)) // CN9_FILIAL + CN9_NUMERO + CN9_REVISA
	dbSelectarea("CNA")
	CNA->(dbSetOrder(1)) // CNA_FILIAL+CNA_CONTRA+CNA_REVISA+CNA_NUMERO
	dbSelectarea("CNB")
	CNB->(dbSetOrder(3)) // CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO+CNB_PRODUT
	
	dbSelectarea("SZE")
	SZF->(dbSetOrder(1)) // ZE_FILIAL + ZE_CODROTA
	
	While ! lEnd	
		If SZE->(dbSeek(xFilial("SZE") + SZF->ZF_ROTA ))		
			U_GravaSX1(cPerg, "01", SZE->ZE_CODCONT)
		EndIf
		If Pergunte(cPerg,.T.)
			lContinua := .T.

			// MV_PAR01: Contrato
			// MV_PAR02: Revisao
			// MV_PAR03: Planilha
			// MV_PAR04: Produto
			// MV_PAR05: Data de
			// MV_PAR06: Data Ate			
			// MV_PAR07: Tipo Medição
			// MV_PAR08: Competecia						
		
			// Posicione no contrato
			CN9->(dbSetOrder(1))
			If ! CN9->(dbSeek(xFilial("CN9") + MV_PAR01 + MV_PAR02))
				MsgAlert("Contrato não encontrado!","Atenção")
				lContinua := .F.
			Else
				If CN9->CN9_SITUAC != '05' // Busca o vigente
					MsgAlert("O Contrato deve estar com o status Vigente para gerar Medições.","Atenção")
					lContinua := .F.
				EndIf					
			EndIf						
			
			// Posicione no planilha do contrato
			If ! CNA->(dbSeek(xFilial("CNA") + CN9->CN9_NUMERO + CN9->CN9_REVISA + MV_PAR03 )) .and. lContinua
				MsgAlert("Planilha não encontrada!")
				lContinua := .F.
			EndIf			
			// Posicione no Item da planilha
			CNB->(dbSetOrder(3)) // CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO+CNB_PRODUT
			If ! CNB->(dbSeek(xFilial("CNB") + CNA->(CNA_CONTRA + CNA_REVISA + CNA_NUMERO)+ MV_PAR04)) .and. lContinua
				MsgAlert("Produto não encontrado!")
				lContinua := .F.
			EndIf	
			
			If lContinua

				aAdd(aCabCN120,{"CND_CONTRA",CN9->CN9_NUMERO,NIL})
				aAdd(aCabCN120,{"CND_REVISA",CN9->CN9_REVISA,NIL})
				aAdd(aCabCN120,{"CND_COMPET",MV_PAR08 ,NIL}) // ??
				aAdd(aCabCN120,{"CND_NUMERO",CNA->CNA_NUMERO ,NIL})
				aAdd(aCabCN120,{"CND_NUMMED",cNumMed,NIL})
				aAdd(aCabCN120,{"CND_PARCEL","01",NIL})
				aAdd(aCabCN120,{"CND_MOEDA",1,NIL})
				aAdd(aCabCN120,{"CND_OBS","Medição gerada automaticamente." + MSMM(CN9->CN9_CODOBJ),NIL}) //Medição gerada automaticamente a partir da inclusão do pedido de venda número ###.
				aAdd(aCabCN120,{"CND_SERVIC","1",NIL})
				
				aDadItMed := GeraTotMed(MV_PAR05, MV_PAR06, MV_PAR07) // Retorna a Quantidade em Peso ou KM			
								
				aAdd(aItemCN120,{})
				aAdd(aItemCN120[Len(aItemCN120)],{"CNE_ITEM"	, "001",NIL})
				aAdd(aItemCN120[Len(aItemCN120)],{"CNE_PRODUT"	, CNB->CNB_PRODUT,NIL})
				aAdd(aItemCN120[Len(aItemCN120)],{"CNE_QUANT"	, aDadItMed[1]  ,NIL})		
				aAdd(aItemCN120[Len(aItemCN120)],{"CNE_VLUNIT"	, CNB->CNB_VLUNIT,NIL})
				aAdd(aItemCN120[Len(aItemCN120)],{"CNE_DTENT"	, ddatabase,NIL})
				aAdd(aItemCN120[Len(aItemCN120)],{"CNE_TS"   	, Alltrim(GetMv("MV_SMEDTES")) ,NIL})				
				
				If aDadItMed[1] == 0
					MsgAlert("Não há itens aptos a gerar medição no período informado. "+ CHR(13) + CHR(10)+;
					" Verifique os tipos de movimentos configurados nos parâmetros MV_SMEDIPE e MV_SMEDIKM.", "Atenção")										
				Else
					Processa( {|| GrvMed(aCabCN120,aItemCN120, cNumMed,MV_PAR07) }, "Aguarde", "Gerando Medição...",.F.)	
					lEnd := .T.
				EndIf	
			EndIf
		Else
			lEnd := .T.	
		EndIf	
	EndDo		
Return

//-- Gera e Encerra a medição
Static Function GrvMed(aCab,aItens,cNumMed,nTpMed)
	Local aArea := GetArea()
	If Type("lMsErroAuto") # "L"
		PRIVATE lMsErroAuto := .F.
	Else
		lMsErroAuto := .F.
	EndIf
	//-- Gera a medicao
	MsExecAuto({|a,b,c|,CNTA120(a,b,c)},aCab,aItens,3)	
	//-- Encerra a medicao
	If !lMsErroAuto
		MsExecAuto({|a,b,c|,CNTA120(a,b,c)},aCab,aItens,6)
	Else
		//RollBackSX8()
	EndIf

	If lMsErroAuto		
		MostraErro()		
	Else			
		MsgInfo("Pedido número "+ Alltrim(CND->CND_PEDIDO) +" gerado com sucesso! ")		
		AtuaCNF(cNumMed,nTpMed)
		If MsgYesNo("Deseja atualizar os contadores de KM do Bem "+ Alltrim(SZF->ZF_FROTA)+"?")
			U_InfCont()
		EndIf	
	EndIf
		
	RestArea(aArea)
Return

// -- Atualiza contadores de KM dos bens
User Function InfCont()
	Processa( {|| _InfCont() }, "Aguarde", "Atualizando Contadores...",.F.)
Return

Static Function _InfCont()
	//Alert(xFilial("SZF"))	
	//Alert(SZF->ZF_FROTA)	
	Local cTpMovs := Alltrim(GetMv("MV_SKMCONT")) // tipos de movimentos que geram contadores de KM
	Local cQry
	Local cTpLan // Tipo do lancamento: "C"=Normal; "V"=Virada
	cAliasTmp := GetNextAlias()
	
	// Valida o preenchimento da Frota
	If Empty(SZF->ZF_FROTA)
		MsgAlert("O código da frota não foi informado. Verifique o cadastro.","Atenção") 
		Return
	EndIf
	
	// Valida se o bem é controlado por contador
	If Posicione("ST9",1,SZF->(ZF_FILIAL + ZF_FROTA),"T9_TEMCONT") != "S" //If st9->t9_temcont <> 'S'	
   		MsgAlert("O bem "+ Alltrim(SZF->ZF_FROTA) +" não é controlado por contador.","Atenção") 
   		Return
	Endif
	
	cQry := " SELECT * "      
 	cQry += " FROM "+ RetSQLName("SZF") +" SZF "
 	cQry += " WHERE SZF.D_E_L_E_T_ = '' " 
 	cQry += " AND ZF_FILIAL = '" + xFilial("SZF") + "' " 
 	//cQry += " AND ZF_TPMOV = '04' 
 	cQry += " AND ZF_ROTA = '"+ SZF->ZF_ROTA +"' "
 	cQry += " AND ZF_FROTA = '"+ SZF->ZF_FROTA +"' "
 	cQry += " AND ZF_MOTORI = '"+ SZF->ZF_MOTORI +"' "
 	cQry += " AND ZF_DATA = '"+ dtos(SZF->ZF_DATA) +"' " 	 
 	cQry += " AND ZF_INFCONT <> 'S' 
 	
 	MemoWrite("C:\temp\SZF.txt", cQry)
 	
 	dbUseArea(.T., "TOPCONN", TcGenQry( ,,cQry ), cAliasTmp, .F., .T.)
 	dbSelectArea("SZF")
 	SZF->(dbSetOrder(1))
 	(cAliasTmp)->(dbGoTop())
 	
 	If (cAliasTmp)->(EOF())
 		MsgAlert("Não foram localizados itens aptos para atualização de contadores.","Atenção")
 	EndIf
 	 	
 	While ! (cAliasTmp)->(EOF())
 		If (cAliasTmp)->ZF_TPMOV $ cTpMovs 		
 			cTpLan := IIF((cAliasTmp)->ZF_VIRADA == "S","V","C") 			
 			If U__fInfCont((cAliasTmp)->ZF_FROTA, Stod((cAliasTmp)->ZF_DATA), (cAliasTmp)->ZF_KMFIM, (cAliasTmp)->ZF_HRFIM,1,Nil,.F.,cTpLan) 		 			
	 			If SZF->(dbSeek((cAliasTmp)->(ZF_FILIAL + ZF_ROTA + ZF_FROTA + ZF_MOTORI + ZF_DATA + ZF_ITEMROT))) .and.; 			 
	 			   Posicione("ST9",1,(cAliasTmp)->(ZF_FILIAL + ZF_FROTA),"T9_POSCONT") == (cAliasTmp)->ZF_KMFIM // Se atualizou o contador 			   
	 				RecLock("SZF",.F.)
	 				SZF->ZF_INFCONT := "S"
	 				MsUnlock() 				 				
	 			EndIf	 				
 			EndIf 			
 		EndIf
 		(cAliasTmp)->(dbSkip())
 	EndDo
 	(cAliasTmp)->(dbCloseArea())
		
Return

	//NGTRETCON(SZF->ZF_FROTA,dDTLEIV,nCONT1V,cHORA1V,1,        ,.T.,"V")
	//NGTRETCON(SZF->ZF_FROTA,dDTLEIV,nCONT1V,cHORA1V,1,vNRCONT1,.T.)
	/*
	±±³Parametros³cBEM     - C¢digo do bem                       - Obrigat¢rio³±±
	±±³          ³dLEIT    - Data da leitura                     - Obrigat¢rio³±±
	±±³          ³nPOSCONT - Valor do contador                   - Obrigat¢rio³±±
	±±³          ³cVHORA   - Hora da leitura                     - Obrigat¢rio³±±
	±±³          ³nTIPOC   - Tipo do contador                    - Obrigat¢rio³±±
	±±³          ³vNREPAC  - Vetor com os elementos nao repassar - Nao Obrig. ³±±
	±±³          ³lGERAUT  - Gera O.S. automatica                - Nao Obrig. ³±±
	±±³          ³cTIPOLAN - Tipo de lancamento                  - Nao Obrig. ³±±
	±±³          ³cFilTroc - Filial de troca de acesso           - Nao Obrig. ³±±
	*/

//-- Fucao que criar registro dos contadores
User Function _fInfCont(cFrota, dData, nKMFim, cHrFim,_nOpc ,cNil ,lOpc , cTpLan)
	Local lGravou := .F.		
	//If NGCHKHISTO(cVBEM,dVDATA,nVPOSCONT,cHORA,nTIPOC,nVITEM,lGETVAR,cFilTroc,cCombus)	
	If NGCHKHISTO(cFrota,dData,nKMFim,cHrFim,1, ,.T.,,)
 		xRet := NGTRETCON(cFrota,dData,nKMFim, cHrFim,_nOpc,cNil,lOpc,cTpLan)
 		lGravou := .T.
 	Else 		
 		lGravou := .F.	
 	EndIf	 	 	 
 	//Alert(xRet) 	
Return lGravou

//-- Atuaiza competencia
User Function 001Comp(cContra, cRevisa, cPlan)
	Local cQry
	Local aRet
	Local cEnt := CHR(13) + CHR(10)	
	
	cQry := " SELECT TOP 1 CNF_COMPET " + cEnt
	cQry += " FROM " + RetSQLName("CNF") + " CNF " + cEnt
	cQry += " WHERE CNF.D_E_L_E_T_ = '' " + cEnt
	cQry += " AND CNF_FILIAL = '" + xFilial("CNF") + "' " + cEnt
	cQry += " AND CNF_CONTRA = '" + cContra + "' " + cEnt
	cQry += " AND CNF_REVISA = '" + cRevisa + "' " + cEnt	
	cQry += " AND CNF_SALDO > 0 " + cEnt
	cQry += " ORDER BY CNF_NUMERO, CNF_PARCEL   "
	
	MemoWrite("C:\temp\001Comp.txt", cQry)
	
	aRet := U_Qry2Array(cQry)
	If Len(aRet) > 0
		MV_PAR08 := aRet[1,1] 
	EndIf
	
Return

Static Function AtuaCNF(cNumMed, nTpMed)
	Local cQry
	Local cEnt   := CHR(13) + CHR(10)
	Local cTpPes := Alltrim(GetMV("MV_SMEDIPE")) // 04
	Local cTpKm  := Alltrim(GetMV("MV_SMEDIKM")) // 01
	
	cQry := " UPDATE " + RetSQLName("SZF") + " SET " + cEnt
	cQry += "    ZF_FLAG = '2', " + cEnt
	cQry += "    ZF_NUMMED = '"+ cNumMed +"', " + cEnt
	cQry += "    ZF_ITEMMED = '001' " + cEnt
	cQry += "    WHERE D_E_L_E_T_ = '' " + cEnt
	cQry += "    AND ZF_FILIAL = '"+ xFilial("SZF") +"' " + cEnt
	cQry += "    AND ZF_ROTA = '"+ SZF->ZF_ROTA +"'  " + cEnt
	Alert(nTpMed)
	 If nTpMed == 1 // KM
		cQry += " AND ZF_TPMOV = '"+ cTpKm +"' "  + cEnt
		//Alert(cTpKm)
	ElseIf nTpMed == 2 // Peso
		cQry += " AND ZF_TPMOV = '"+ cTpPes +"' "  + cEnt
		//Alert(cTpPes)
	EndIf
	
	MemoWrite("C:\temp\AtuaCNF-UP.txt", cQry)
	
	TCSQLExec (cQry)	
Return

// -- Gera os valores utilizados no itens da medição
// nTpMed: 1=KM, 2=Peso
Static Function GeraTotMed(dDtDe, dDtAte, nTpMed)
	
	Local aDados := {0}		
	Local cQry
	Local cEnt   := CHR(13) + CHR(10)
	Local cTpPes := Alltrim(GetMV("MV_SMEDIPE"))
	Local cTpKm  := Alltrim(GetMV("MV_SMEDIKM"))
	
	cQry := " SELECT " + cEnt
	cQry += "    SUM(ZF_KMFIM - ZF_KMINI) AS KM,  " + cEnt  
	cQry += "    SUM(ZF_PSBRU) AS PESOBRU,  " + cEnt
	cQry += "    SUM(ZF_PSLIQ) AS PESOLIQ  " + cEnt
	cQry += " FROM " + RetSQLName("SZF") + " SZF " + cEnt	
	cQry += " WHERE SZF.D_E_L_E_T_ = '' " + cEnt
	cQry += " AND ZF_FILIAL = '"+ xFilial("SZF") +"' "  + cEnt
	If nTpMed == 1 // KM
		cQry += " AND ZF_TPMOV = '"+ cTpKm+"' "  + cEnt
	ElseIf nTpMed == 2 // Peso
		cQry += " AND ZF_TPMOV = '"+ cTpPes +"' "  + cEnt
	EndIf
	cQry += " AND ZF_DATA BETWEEN '"+ DTOS(dDtDe) +"' AND '"+ DTOS(dDtAte) +"' " + cEnt
	cQry += " AND ZF_ROTA = '"+ SZF->ZF_ROTA +"' "  + cEnt	
	cQry += " AND ZF_FLAG <> 2 " + cEnt // Filtra os itens já processados
	MemoWrite("C:\temp\GeraTotMed.txt", cQry)
	
	aRet := U_Qry2Array(cQry)
	If Len(aRet) > 0
		aDados[1] := IIF(nTpMed == 1,aRet[1,1],aRet[1,2]) 
		//aDados[2] := aRet[1,2]
		//aDados[3] := aRet[1,3]
	EndIf 	
Return aDados

// -- Perguntas SX1
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local _j
	
   //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO                   DEC PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME
	AADD (_aRegs, {cPerg, "01"  , "Contrato "          , "" , "",  "mv_ch1", "C", TamSX3("CN9_NUMERO")[01],  0,    0,  "G", ""  , "mv_par01",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","CN9ATF"    , ""})
	AADD (_aRegs, {cPerg, "02"  , "Revisao "           , "" , "",  "mv_ch2", "C", TamSX3("CN9_REVISA")[01],  0,    0,  "G", ""  , "mv_par02",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , ""})
	AADD (_aRegs, {cPerg, "03"  , "Planilha "          , "" , "",  "mv_ch3", "C", TamSX3("CNA_NUMERO")[01],  0,    0,  "G", ""  , "mv_par03",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","CNAATF"    , ""})				
	AADD (_aRegs, {cPerg, "04"  , "Produto "           , "" , "",  "mv_ch4", "C", TamSX3("CNB_PRODUT")[01],  0,    0,  "G", "U_001Comp(mv_par01,mv_par02,mv_par03)"  , "mv_par04",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","CNBATF"    , ""})
	AADD (_aRegs, {cPerg, "05"  , "Data de "           , "" , "",  "mv_ch5", "D", 8                       ,  0,    0,  "G", ""  , "mv_par05",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "06"  , "Data ate "          , "" , "",  "mv_ch6", "D", 8                       ,  0,    0,  "G", ""  , "mv_par06",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "07"  , "Tipo Medição "      , "" , "",  "mv_ch7", "C", 1                       ,  0,    0,  "C", ""  , "mv_par07",  "KM" ,  "",   "",  "",  "",    "Peso",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "",""    , ""})			
	AADD (_aRegs, {cPerg, "08"  , "Competencia "       , "" , "",  "mv_ch8", "C", TamSX3("CND_COMPET")[01],  0,    0,  "G", ""  , "mv_par08",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","   "    , ""})
		
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Informe o número do contrato.           ", "                                        ", "                                        "}})
	AADD(_aHelp, {"02", {"Informe a revisão do contrato.          ", "                                        ", "                                        "}})
	AADD(_aHelp, {"03", {"Informe a planilha do contrato.         ", "                                        ", "                                        "}})
	AADD(_aHelp, {"04", {"Informe o código do produto da planilha.", "                                        ", "                                        "}})	
	AADD(_aHelp, {"05", {"Informe a data inicial.                 ", "                                        ", "                                        "}})
	AADD(_aHelp, {"06", {"Informe a data final.                   ", "                                        ", "                                        "}})
	AADD(_aHelp, {"07", {"Selecione o Tipo da Medição. Por KM ou  ", "por Peso.                               ", "                                        "}})
	AADD(_aHelp, {"08", {"Informe a competência no qual o Medição ", "será gerada.                            ", "                                        "}})	

	SX1->(DbSetOrder(1))

	For _i := 1 to Len(_aRegs)		
		Reclock("SX1",!SX1->(MsSeek(cPerg+_aRegs[_i,2])))
		For _j := 1 to FCount()
            //Grava os dados do array nos campos, menos CNT e PRESEL.
			If _j <= Len(_aRegs[_i]) .and. left(fieldname(_j), 6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
				FieldPut(_j,_aRegs[_i,_j])
			Endif
		Next
		MsUnlock()		
	Next
	
	// Gera helps das perguntas
	For i := 1 to Len(_aHelp)
		PutSX1Help ("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next

Return



