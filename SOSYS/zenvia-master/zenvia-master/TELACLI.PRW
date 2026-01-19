#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWBROWSE.ch"
#INCLUDE "Protheus.ch"

User function TelaCli()
	Local cArqTrb, cIndice1, cIndice2, cIndice3
	Local i
	Private oBrowse
	Private aRotina		:= MenuDef()
	Private cCadastro 	:= "Consultar Clientes Zenvia"
	Private aCampos	:= {}, aSeek := {}, aDados := {}, aValores := {}, aFieFilter := {}
	
	//Array contendo os campos da tabela temporária
	AAdd(aCampos,{"TR_ST"  	, "C" , 01 , 0})
	AAdd(aCampos,{"TR_IDCRM" 	, "C" , 06 , 0})
	AAdd(aCampos,{"TR_IDPRO" 	, "C" , 06 , 0})
	AAdd(aCampos,{"TR_LOJA" 	, "C" , 02 , 0})
	AAdd(aCampos,{"TR_CGC" 	, "C" , 20 , 0})
	AAdd(aCampos,{"TR_NOME" , "C" , 100 , 0})
	AAdd(aCampos,{"TR_NREDUZ" , "C" , 050 , 0})
	AAdd(aCampos,{"TR_EST", "C" , 05 , 0})
	AAdd(aCampos,{"TR_ULTCOM", "C" , 08 , 0})	
	
	
	//Antes de criar a tabela, verificar se a mesma já foi aberta
	If (Select("TRB") <> 0)
		dbSelectArea("TRB")
		TRB->(dbCloseArea ())
	Endif
	
	//Criar tabela temporária
	cArqTrb   := CriaTrab(aCampos,.T.)
	
	//Definir indices da tabela
	cIndice1 := Alltrim(CriaTrab(,.F.))
	cIndice2 := cIndice1
	cIndice3 := cIndice1
	cIndice4 := cIndice1
 
	cIndice1 := Left(cIndice1,5)+Right(cIndice1,2)+"A"
	cIndice2 := Left(cIndice2,5)+Right(cIndice2,2)+"B"
	cIndice3 := Left(cIndice3,5)+Right(cIndice3,2)+"C"
	cIndice4 := Left(cIndice4,5)+Right(cIndice4,2)+"D"
 
	If File(cIndice1+OrdBagExt())
		FErase(cIndice1+OrdBagExt())
	EndIf
 
	If File(cIndice2+OrdBagExt())
		FErase(cIndice2+OrdBagExt())
	EndIf
 
	If File(cIndice3+OrdBagExt())
		FErase(cIndice3+OrdBagExt())
	EndIf
	
	If File(cIndice4+OrdBagExt())
		FErase(cIndice4+OrdBagExt())
	EndIf
	
	//Criar e abrir a tabela
	dbUseArea(.T.,,cArqTrb,"TRB",Nil,.F.)
	
	/*Criar indice*/
	IndRegua("TRB", cIndice1, "TR_IDCRM",,, "Indice ID CRM...")
	IndRegua("TRB", cIndice2, "TR_IDPRO",,, "Indice ID Protheus...")
	IndRegua("TRB", cIndice3, "TR_NOME"	,,, "Indice Nome...")
	IndRegua("TRB", cIndice4, "TR_CGC"	,,, "Indice CPF/CNPJ...")
	dbClearIndex()
	dbSetIndex(cIndice1+OrdBagExt())
	dbSetIndex(cIndice2+OrdBagExt())
	dbSetIndex(cIndice3+OrdBagExt())
	dbSetIndex(cIndice4+OrdBagExt())
	
	/*popular a tabela*/
	
	MsAguarde({|lFim| CarregaCli(@lFim)},"Processamento","Aguarde carregando clientes...")
	

	/*
		
	*/
	
	//aadd(aValores,{"C","000002","USUARIO CONTABILIDADE","USUARIO1","CONTADOR","CONTABILIDADE","user1@user.com","000001"})
	//aadd(aValores,{"R","000004","USUARIO RECURSOS HUMANOS","USUARIO2","ANALISTA","RECURSOS HUMANOS","user2@user.com",""})
	If Len(aValores)>0
	
	Else
		Alert("Nao contem clientes")
		Return	
	EndIf
	
	For i:= 1 to len(aValores)
		If RecLock("TRB",.t.)
			TRB->TR_ST    := aValores[i,1]
			TRB->TR_IDCRM := aValores[i,2]
			TRB->TR_IDPRO := aValores[i,3]
			TRB->TR_LOJA  := aValores[i,4]
			TRB->TR_CGC   := aValores[i,5]
			TRB->TR_NOME  := aValores[i,6]
			TRB->TR_NREDUZ:= aValores[i,7]
			TRB->TR_EST	  := aValores[i,8]
			TRB->TR_ULTCOM:= aValores[i,9]
			MsUnLock()
		Endif
		//nPerReg += nInc
		//Incproc("Carregando Arquivo... "+Str(nPerReg,6,2)+"%")
	Next
	dbSelectArea("TRB")
	TRB->(DbGoTop())
	
 
	//Campos que irão compor o combo de pesquisa na tela principal
	Aadd(aSeek,{"IDCRM"   , {{"","C",06,0, "TR_IDCRM"   ,"@!"}}, 1, .T. } )
	Aadd(aSeek,{"IDPRO", {{"","C",06,0, "TR_IDPRO","@!"}}, 2, .T. } )
	Aadd(aSeek,{"Razao social" , {{"","C",100,0, "TR_NOME" ,"@!"}}, 3, .T. } )
	Aadd(aSeek,{"CPF/CNPJ" , {{"","C",100,0, "TR_CGC" ,"@!"}}, 4, .T. } )
	
	//Campos que irão compor a tela de filtro
	Aadd(aFieFilter,{"TR_IDCRM"	, "ID"   , "C", 06, 0,"@!"})
	Aadd(aFieFilter,{"TR_IDPRO"	, "Login", "C", 06, 0,"@!"})
	Aadd(aFieFilter,{"TR_NOME"	, "Razao social" , "C", 100, 0,"@!"})
	Aadd(aFieFilter,{"TR_CGC"	, "CPF/CNPJ" , "C", 20, 0,"@!"})
	
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias( "TRB" )
	oBrowse:SetDescription( cCadastro )
	oBrowse:SetSeek(.T.,aSeek)
	oBrowse:SetTemporary(.T.)
	oBrowse:SetLocate()
	oBrowse:SetUseFilter(.T.)
	oBrowse:SetDBFFilter(.T.)
	oBrowse:SetFilterDefault( "" ) //Exemplo de como inserir um filtro padrão >>> "TR_ST == 'A'"
	oBrowse:SetFieldFilter(aFieFilter)
	oBrowse:DisableDetails()
	
	//Legenda da grade, é obrigatório carregar antes de montar as colunas
	oBrowse:AddLegend("TR_ST=='2'","GREEN" 	,"Ativo")
	//oBrowse:AddLegend("TR_ST=='C'","BLUE"  	,"Grupo Contábil")
	oBrowse:AddLegend("TR_ST=='1'","RED"  	,"Bloqueado")
	
	//Detalhes das colunas que serão exibidas
	oBrowse:SetColumns(MontaColunas("TR_IDCRM"	,"ID CRM"	,01,"@!",0,06,0))
	oBrowse:SetColumns(MontaColunas("TR_IDPRO"	,"ID Protheus"	,02,"@!",0,06,0))
	oBrowse:SetColumns(MontaColunas("TR_LOJA"	,"Loja"	,03,"@!",0,02,0)) 
	oBrowse:SetColumns(MontaColunas("TR_CGC"	,"CPF/CNPJ"	,04,"@!",0,20,0))
	oBrowse:SetColumns(MontaColunas("TR_NOME"	,"Razao social"		,05,"@!",1,100,0))
	oBrowse:SetColumns(MontaColunas("TR_NREDUZ"	,"Nome fantasia",06,"@!",1,050,0))
	oBrowse:SetColumns(MontaColunas("TR_EST"	,"Estado",07,"@!",1,002,0))
	oBrowse:SetColumns(MontaColunas("TR_ULTCOM"	,"Ultima compra",08,"@!",1,08,0))	
	oBrowse:Activate()
	If !Empty(cArqTrb)
		Ferase(cArqTrb+GetDBExtension())
		Ferase(cArqTrb+OrdBagExt())
		cArqTrb := ""
		TRB->(DbCloseArea())
		delTabTmp('TRB')
    	dbClearAll()
	Endif
    	
return(Nil)

Static Function CarregaCli(lFim)
	nCont:=0
   	IIF( Select('TMPCLI')  !=0, TMPCLI->(DbCLoseArea()  ), )
	
	cliQuery :=	" SELECT SA1.A1_ZENCRM, SA1.A1_COD, SA1.A1_LOJA, SA1.A1_CGC, "
	cliQuery += " SA1.A1_NREDUZ, SA1.A1_NOME, SA1.A1_EST, SA1.A1_ULTCOM, SA1.A1_MSBLQL "
	cliQuery +=	"	FROM " + RetSqlName("SA1") + " SA1 " 
	cliQuery +=	"	WHERE SA1.D_E_L_E_T_ <> '*' "     
	cliQuery +=   "	ORDER BY SA1.A1_ZENCRM	"       
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cliQuery), "TMPCLI", .F., .T.)
	
	While TMPCLI->(!EOF())
		aadd(aValores,{TMPCLI->A1_MSBLQL,TMPCLI->A1_ZENCRM,TMPCLI->A1_COD,TMPCLI->A1_LOJA,TMPCLI->A1_CGC,TMPCLI->A1_NOME,TMPCLI->A1_NREDUZ,TMPCLI->A1_EST,TMPCLI->A1_ULTCOM})
		nCont++
		MsProcTxt("Lendo "+Alltrim(str(nCont)))
		TMPCLI->(dbskip())
	EndDo
	 
   
Return
 
Static Function MontaColunas(cCampo,cTitulo,nArrData,cPicture,nAlign,nSize,nDecimal)
	Local aColumn
	Local bData 	:= {||}
	Default nAlign 	:= 1
	Default nSize 	:= 20
	Default nDecimal:= 0
	Default nArrData:= 0
	
	
	
	If nArrData > 0
		bData := &("{||" + cCampo +"}") //&("{||oBrowse:DataArray[oBrowse:At(),"+STR(nArrData)+"]}")
	EndIf
	
	/* Array da coluna
	[n][01] Título da coluna
	[n][02] Code-Block de carga dos dados
	[n][03] Tipo de dados
	[n][04] Máscara
	[n][05] Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
	[n][06] Tamanho
	[n][07] Decimal
	[n][08] Indica se permite a edição
	[n][09] Code-Block de validação da coluna após a edição
	[n][10] Indica se exibe imagem
	[n][11] Code-Block de execução do duplo clique
	[n][12] Variável a ser utilizada na edição (ReadVar)
	[n][13] Code-Block de execução do clique no header
	[n][14] Indica se a coluna está deletada
	[n][15] Indica se a coluna será exibida nos detalhes do Browse
	[n][16] Opções de carga dos dados (Ex: 1=Sim, 2=Não)
	*/
	aColumn := {cTitulo,bData,,cPicture,nAlign,nSize,nDecimal,.F.,{||.T.},.F.,{||.T.},NIL,{||.T.},.F.,.F.,{}}
Return {aColumn}
 
Static Function MenuDef()
	Local aArea		:= GetArea()
	Local aRotina 	:= {}
	Local aRotina1 := {}
	
	//AADD(aRotina1, {"Consulta Produto"	, "MATC050()"		, 0, 6, 0, Nil })
	//AADD(aRotina1, {"Legenda"			, "U_EXEM992L"		, 0,11, 0, Nil })
	
	//AADD(aRotina, {"Pesquisar"			, "PesqBrw"			, 0, 1, 0, .T. })
	//AADD(aRotina, {"Visualizar"			, "U_TelaFat()"		, 0, 2, 0, .F. })
	
	AADD(aRotina, {"Visualizar"			, "U_TelaFat()"		, 0, 3, 0, Nil })
	//AADD(aRotina, {"Alterar"			, "U_EXEM992I"		, 0, 4, 0, Nil })
	//AADD(aRotina, {"Excluir"			, "U_EXEM992I"		, 0, 5, 3, Nil })
	
	//AADD(aRotina, {"Mais ações..."    	, aRotina1                   , 0, 4, 0, Nil }      )
	
Return( aRotina )      

User Function TelaFat()
	Local aArea		:= GetArea()
	Local cArqTrf, cIndice1, cIndice2, cIndice3
	Local i
	Local cMesRef
	Local cStatus
	Private oBrowse
	Private aRotina		:= MenuDef2()
	Private cCadastro 	:= "Consultar Faturas Zenvia"
	Private aCampos	:= {}, aSeek := {}, aDados := {}, aValores := {}, aFieFilter := {}
	
	If Empty(TRB->TR_IDCRM)
		Return
	EndIf
	
	//Array contendo os campos da tabela temporária
	AAdd(aCampos,{"TF_ST"  	, "C" , 01 , 0})
	AAdd(aCampos,{"TF_FATU" 	, "C" , 10 , 0})
	AAdd(aCampos,{"TF_CONTRA" 	, "C" , 20 , 0})
	AAdd(aCampos,{"TF_NOME" , "C" , 80 , 0})
	AAdd(aCampos,{"TF_PARCEL" 	, "C" , 02 , 0})
	AAdd(aCampos,{"TF_PREFIXO" 	, "C" , 03 , 0})
	AAdd(aCampos,{"TF_TIPO" 	, "C" , 03 , 0})
	AAdd(aCampos,{"TF_VALOR" 	, "C" , 16 , 0})
	AAdd(aCampos,{"TF_VALJR" 	, "C" , 16 , 0})
	AAdd(aCampos,{"TF_VALMT" 	, "C" , 16 , 0})
	AAdd(aCampos,{"TF_EMISSA" 	, "C" , 10 , 0})
	AAdd(aCampos,{"TF_VENCTO" 	, "C" , 10 , 0})
	AAdd(aCampos,{"TF_BORDER" 	, "C" , 06 , 0})
	AAdd(aCampos,{"TF_LOJA" 	, "C" , 02 , 0})
	AAdd(aCampos,{"TF_MESREF" 	, "C" , 10 , 0})
	AAdd(aCampos,{"TF_NFELETR" 	, "C" , 20 , 0})
	
	//Antes de criar a tabela, verificar se a mesma já foi aberta
	If (Select("TRF") <> 0)
		dbSelectArea("TRF")
		TRF->(dbCloseArea ())
	Endif
	
	//Criar tabela temporária
	cArqTrf   := CriaTrab(aCampos,.T.)
	
	//Definir indices da tabela
	cIndice1 := Alltrim(CriaTrab(,.F.))
	cIndice2 := cIndice1
	cIndice3 := cIndice1
 
	cIndice1 := Left(cIndice1,5)+Right(cIndice1,2)+"A"
	cIndice2 := Left(cIndice2,5)+Right(cIndice2,2)+"B"
	cIndice3 := Left(cIndice3,5)+Right(cIndice3,2)+"C"
 
	If File(cIndice1+OrdBagExt())
		FErase(cIndice1+OrdBagExt())
	EndIf
 
	If File(cIndice2+OrdBagExt())
		FErase(cIndice2+OrdBagExt())
	EndIf
	
	If File(cIndice3+OrdBagExt())
		FErase(cIndice3+OrdBagExt())
	EndIf
	
	//Criar e abrir a tabela
	dbUseArea(.T.,,cArqTrf,"TRF",Nil,.F.)
	
	/*Criar indice*/
	IndRegua("TRF", cIndice1, "TF_FATU"	,,, "Indice Fatura...")
	IndRegua("TRF", cIndice2, "TF_NOME",,, "Indice Nome...")
	IndRegua("TRF", cIndice3, "TF_EMISSA",,, "Indice Emissao...")
	dbClearIndex()
	dbSetIndex(cIndice1+OrdBagExt())
	dbSetIndex(cIndice2+OrdBagExt())
	dbSetIndex(cIndice3+OrdBagExt())
	
	/*popular a tabela*/
	
	IIF( Select('TMPFAT')  !=0, TMPFAT->(DbCLoseArea()  ), )
	
	cliFat :=	" SELECT SE1.E1_NUM, SE1.E1_VALOR, SE1.E1_LOJA, SE1.E1_NOMCLI, SE1.E1_SALDO, SE1.E1_ZENCHVU, "
	cliFat += 	" SE1.E1_ZENCTRO, SE1.E1_PARCELA, SE1.E1_PREFIXO, SE1.E1_TIPO, SE1.E1_EMISSAO, SE1.E1_VENCTO, SE1.E1_NUMBOR, SE1.E1_BAIXA, SE1.E1_NFELETR, SE1.E1_PEDIDO, "
	cliFat +=	" SE1.E1_ZENMULT, SE1.E1_ZENJUR "
	cliFat +=	"	FROM " + RetSqlName("SE1") + " SE1 "
	//cliFat +=	"	JOIN " + RetSqlName("FO2") + " FO2 " 
	//cliFat += 	"	ON FO2.FO2_NUM = SE1.E1_NUM " 
	cliFat +=	"	WHERE SE1.D_E_L_E_T_ <> '*' "
	//cliFat +=	"	AND FO2.FO2_PARCEL = SE1.E1_PARCELA "     
	cliFat +=   "	AND SE1.E1_CLIENTE='"+TRB->TR_IDPRO+"' " 
	cliFat +=   "	AND SE1.E1_LOJA= '"+TRB->TR_LOJA+"' "
	cliFat +=   "	AND SE1.E1_PREFIXO NOT IN ('CRM','MAN') "
	cliFat +=   "	ORDER BY SE1.E1_EMISSAO	"      
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cliFat), "TMPFAT", .F., .T.)
	
	TCSetField("TMPFAT","E1_VALOR"  ,"N",14,02)
	
	While TMPFAT->(!EOF())
		lPedido:=.F.
		IIF( Select('TMPSC5')  !=0, TMPSC5->(DbCLoseArea()  ), )
	
		cQPedido :=	" SELECT C5_NOTA, C5_ZENDTCM FROM SC5010 WHERE D_E_L_E_T_<>'*' AND "
		
		If !Empty(TMPFAT->E1_PEDIDO)
			cQPedido +=	" C5_NUM='"+TMPFAT->E1_PEDIDO+"'  "
			lPedido:=.T.
		Elseif TMPFAT->E1_ZENCHVU>0 
			cQPedido +=	" C5_ZENCHVU="+Alltrim(STR(TMPFAT->E1_ZENCHVU))+"  "
			lPedido:=.T.
		Else 
			cQPedido := ""
		EndIf
		
		If lPedido
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQPedido), "TMPSC5", .F., .T.)	
		EndIf
		
		If lPedido
			If TMPSC5->(!eof())
				cMesRef:=TMPSC5->C5_ZENDTCM//Posicione('SC5',1,xFilial('SC5')TMPFAT->E1_PEDIDO+,'C5_ZENDTCM')
			Else
				cMesRef:=''
			EndIf
		Else
			cMesRef:=''
		EndIf
		
		If !empty(TMPFAT->E1_BAIXA) 
			If TMPFAT->E1_SALDO>0
				cStatus:="F"
			Elseif TMPFAT->E1_SALDO==0 
				cStatus:="P"
			EndIf
		Else
			cStatus:="A"		
		EndIf
		
		If TMPFAT->E1_PREFIXO=='BOL'
			If lPedido
				If TMPSC5->(!eof())
					If !empty(TMPSC5->C5_NOTA) .AND. !empty(TMPFAT->E1_BAIXA) 
						cStatus:="P"
						cMesRef:=TMPSC5->C5_ZENDTCM
					Else
						cStatus:="F"
						cMesRef:=""		
					EndIf 
				EndIf	
			Else
				If !empty(TMPFAT->E1_BAIXA)
					cStatus:="F"
			   		cMesRef:=""
				Else
					cStatus:="A"
			   		cMesRef:=""
				EndIf
			EndIf					
		EndIf
		
		aadd(aValores,{cStatus,TMPFAT->E1_NUM,TMPFAT->E1_ZENCTRO, TMPFAT->E1_NOMCLI, TMPFAT->E1_PARCELA,;
		TMPFAT->E1_PREFIXO,TMPFAT->E1_TIPO,TMPFAT->E1_VALOR, TMPFAT->E1_ZENJUR, TMPFAT->E1_ZENMULT,TMPFAT->E1_EMISSAO,TMPFAT->E1_VENCTO,;
		TMPFAT->E1_NUMBOR, TMPFAT->E1_LOJA, cMesRef, TMPFAT->E1_NFELETR})
		 
		TMPFAT->(dbskip())
	EndDo
	/*
		
	*/
	
	//aadd(aValores,{"C","000002","USUARIO CONTABILIDADE","USUARIO1","CONTADOR","CONTABILIDADE","user1@user.com","000001"})
	//aadd(aValores,{"R","000004","USUARIO RECURSOS HUMANOS","USUARIO2","ANALISTA","RECURSOS HUMANOS","user2@user.com",""})
	
	For i:= 1 to len(aValores)
		If RecLock("TRF",.t.)
			TRF->TF_ST    := aValores[i,1]
			TRF->TF_FATU := aValores[i,2]
			TRF->TF_CONTRA  := aValores[i,3]
			TRF->TF_NOME:= aValores[i,4]
			TRF->TF_PARCEL  := aValores[i,5]
			TRF->TF_PREFIXO   := aValores[i,6]
			TRF->TF_TIPO  := aValores[i,7]
			TRF->TF_VALOR:= Alltrim(Transform(aValores[i,8],"@E 999,999,999.99"))    
			TRF->TF_VALJR:= Alltrim(Transform(aValores[i,9],"@E 999,999,999.99")) // juros
			TRF->TF_VALMT:= Alltrim(Transform(aValores[i,10],"@E 999,999,999.99")) // multa
			TRF->TF_EMISSA	  := DTOC(STOD(aValores[i,11]))
			TRF->TF_VENCTO:= DTOC(STOD(aValores[i,12]))
			TRF->TF_BORDER:= aValores[i,13]			 
			TRF->TF_LOJA:= aValores[i,14]
			TRF->TF_MESREF:= aValores[i,15]
			TRF->TF_NFELETR:= aValores[i,16]
			MsUnLock()
		Endif
	Next
	dbSelectArea("TRF")
	TRF->(DbGoTop())
 
	//Campos que irão compor o combo de pesquisa na tela principal
	Aadd(aSeek,{"Fatura"   , {{"","C",10,0, "TF_FATU"   ,"@!"}}, 1, .T. } )
	Aadd(aSeek,{"Nome" , {{"","C",80,0, "TF_NOME" ,"@!"}}, 2, .T. } )
	Aadd(aSeek,{"Emissao" , {{"","C",10,0, "TF_EMISSA" ,"@!"}}, 3, .T. } )
	
	//Campos que irão compor a tela de filtro
	Aadd(aFieFilter,{"TF_FATU"	, "ID"   , "C", 10, 0,"@!"})
	Aadd(aFieFilter,{"TF_NOME"	, "Nome" , "C", 80, 0,"@!"})
	Aadd(aFieFilter,{"TF_EMISSA", "Emissao" , "C", 10, 0,"@!"})
	
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias( "TRF" )
	oBrowse:SetDescription( cCadastro )
	oBrowse:SetSeek(.T.,aSeek)
	oBrowse:SetTemporary(.T.)
	oBrowse:SetLocate()
	oBrowse:SetUseFilter(.T.)
	oBrowse:SetDBFFilter(.T.)
	oBrowse:SetFilterDefault( "" ) //Exemplo de como inserir um filtro padrão >>> "TR_ST == 'A'"
	oBrowse:SetFieldFilter(aFieFilter)
	oBrowse:DisableDetails()
	
	//Legenda da grade, é obrigatório carregar antes de montar as colunas
	oBrowse:AddLegend("TF_ST=='A'","GREEN" 	,"Em aberto")
	//oBrowse:AddLegend("TF_ST=='C'","BLUE"  	,"Grupo Contábil")
	oBrowse:AddLegend("TF_ST=='P'","RED"  	,"Pago")
	oBrowse:AddLegend("TF_ST=='F'","YELLOW" ,"A faturar")
	
	//Detalhes das colunas que serão exibidas
	oBrowse:SetColumns(MontaColunas("TF_FATU"	,"Fatura"	,01,"@!",0,10,0))
	oBrowse:SetColumns(MontaColunas("TF_CONTRA"	,"Contrato"	,02,"@!",0,20,0))
	oBrowse:SetColumns(MontaColunas("TF_NOME"	,"Razao social",03,"@!",0,080,0))
	oBrowse:SetColumns(MontaColunas("TF_PARCEL"	,"Parcela"	,04,"@!",0,02,0)) 
	oBrowse:SetColumns(MontaColunas("TF_PREFIXO","Prefixo"	,05,"@!",0,03,0))
	oBrowse:SetColumns(MontaColunas("TF_TIPO"	,"Tipo"		,06,"@!",0,03,0))
	oBrowse:SetColumns(MontaColunas("TF_VALOR"	,"Valor",07,"@!",0,16,0))
	oBrowse:SetColumns(MontaColunas("TF_VALJR"	,"Vlr. Juros",08,"@!",0,16,0))
	oBrowse:SetColumns(MontaColunas("TF_VALMT"	,"Vlr. Multa",09,"@!",0,16,0))
	oBrowse:SetColumns(MontaColunas("TF_EMISSA"	,"Emissao",10,"@!",0,010,0))
	oBrowse:SetColumns(MontaColunas("TF_VENCTO"	,"Vencimento",11,"@!",0,010,0))
	oBrowse:SetColumns(MontaColunas("TF_BORDER"	,"Bordero",12,"@!",0,06,0))	
	oBrowse:SetColumns(MontaColunas("TF_LOJA"	,"Loja",13,"@!",0,02,0))
	oBrowse:SetColumns(MontaColunas("TF_MESREF"	,"Mes/Ref",14,"@!",0,06,0))	
	oBrowse:SetColumns(MontaColunas("TF_NFELETR","Nota Eletronica",15,"@!",0,20,0))
	oBrowse:Activate()                                                      
	
	If !Empty(cArqTrf)
		Ferase(cArqTrf+GetDBExtension())
		Ferase(cArqTrf+OrdBagExt())
		cArqTrf := ""
		TRF->(DbCloseArea())
		delTabTmp('TRF')
    	dbClearAll()
	Endif
	
	
	//visualizar
Return                         

Static Function MenuDef2()
	Local aArea		:= GetArea()
	Local aRotina 	:= {}
	Local aRotina1 := {}
	
	AADD(aRotina1, {"Gerar Nota"		, "U_GERANOT()"		, 0, 6, 0, Nil })
	AADD(aRotina1, {"Gerar Boleto"		, "U_GERABOL()"		, 0,11, 0, Nil })
	//AADD(aRotina1, {"Gerar XML"			, "U_GERAXML()"		, 0,11, 0, Nil })
	//AADD(aRotina1, {"Legenda"			, "U_EXEM992L"		, 0,11, 0, Nil })
	
	//AADD(aRotina, {"Pesquisar"			, "PesqBrw"			, 0, 1, 0, .T. })
	//AADD(aRotina, {"Visualizar"			, "U_TelaFat()"		, 0, 2, 0, .F. })
	
	//AADD(aRotina, {"Visualizar"			, ""		, 0, 3, 0, Nil })
	//AADD(aRotina, {"Alterar"			, "U_EXEM992I"		, 0, 4, 0, Nil })
	//AADD(aRotina, {"Excluir"			, "U_EXEM992I"		, 0, 5, 3, Nil })
	
	AADD(aRotina, {"Mais ações..."    	, aRotina1                   , 0, 4, 0, Nil }      )
Return( aRotina )

User function geranot()
	If Empty(TRF->TF_FATU)
		Return
	EndIf
	U_NOTASERV(PADR( TRF->TF_FATU, TAMSX3("E1_NUM")[1] ), PADR( TRF->TF_PREFIXO, TAMSX3("E1_PREFIXO")[1] ), .F.)
Return

User function gerabol()
	If Empty(TRF->TF_FATU)
		Return
	EndIf
	U_SANTANDER(.F.,PADR( TRF->TF_FATU, TAMSX3("E1_NUM")[1] ), PADR( TRF->TF_PREFIXO, TAMSX3("E1_PREFIXO")[1] ),PADR( TRF->TF_PARCEL, TAMSX3("E1_PARCELA")[1] ))
Return  
