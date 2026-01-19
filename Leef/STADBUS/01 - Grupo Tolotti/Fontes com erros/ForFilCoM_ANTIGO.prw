#Include "Rwmake.ch" 
#Include "Protheus.ch" 
#Include "Topconn.ch" 

//Gatilhos para Nome filial, nome contato, nome centro de custo
//ACHAR TABELA DE CONTATOS
//

/*MODELO DE TELA MODELO 2 COM Browse*/
User Function ForFilCo()
	PRIVATE cCadastro := "CADASTRO DE FORNECEDORES X FILIAIS"
	aRotina     :=  MenuDef()
	mBrowse(,,,,"ZC1")
Return

//Funcao para montagem do aRotina
Static Function MenuDef()
	aRotina := {}
	aadd(aRotina,{"Incluir"  , "U_ForXFil(3)", 0, 3})
    aadd(aRotina,{"Alterar"  		 , "U_ForXFil(4)", 0, 4})
	aadd(aRotina,{"Excluir"  		 , "U_ForXFil(5)", 0, 5})
Return(aRotina)


USER Function ForXFil(nMov)
	LOCAL cFiltro   	:= ""
	LOCAL cExc   		:= ""
	LOCAL aCores  		:= {}
	Local cTitulo     	:= "CADASTRO DE FORNECEDORES X FILIAIS"
	Local aCGD        	:= {230,5,118,315}
	PUBLIC aCab        	:= {}
	Public cFuncao 		:= FunName()
	Public aCols		:= {}
	Public  _CNPJ  	:=Space(14)
	Public  _cNome  	:=Space(80)
    Public  _cCodFor	:=Space(08)
	Public  _cLojFor	:=Space(04)
	
	PRIVATE nTpmov		:= nMov
	PRIVATE cCadastro 	:= "CADASTRO DE FORNECEDORES X FILIAIS"
	PRIVATE aRotina   	:= {}
	PRIVATE aTarefa   	:= {}
	PRIVATE cUsuario  	:= Alltrim(RetCodUsr(__CUSERID))
	Private cCampo		:= ""
	PRIVATE lMsErroAuto := .F.
	Private nUsado		:= 0
	Private aColsR		:= {}
	Private aCriaCols	:= {}
	Private aHeader		:= {}
	Private aItens		:= {}
	Private aGetSD 		:= {}
	Private i 			:= 0  
	pUBLIC cGatCnpj	:= ''
	
	
	//Monta os campos de cabeÃ§alho
	aCab:=criaCab()
	
	dbSelectArea("SX3");dbSetOrder(1);dbSeek("ZC1")
	While   !Eof() .And. (X3_ARQUIVO == "ZC1")
		IF  	 Trim(SX3->X3_CAMPO) == "ZC1_SEQ"    .Or. Trim(SX3->X3_CAMPO) == "ZC1_FILATE" .Or. Trim(SX3->X3_CAMPO) == "ZC1_NOMEFI" ;
		    .Or. Trim(SX3->X3_CAMPO) == "ZC1_CONTAT" .Or. Trim(SX3->X3_CAMPO) == "ZC1_NOMECO" .Or. Trim(SX3->X3_CAMPO) == "ZC1_CCATE"  ;
			.Or. Trim(SX3->X3_CAMPO) == "ZC1_NOMECC" 	
				nUsado++
				AADD(aHeader,{ TRIM(X3_titulo), x3_campo, x3_picture, x3_tamanho, x3_decimal, nil, x3_usado, x3_tipo, x3_arquivo, x3_context})
				Aadd(aGetSD, X3_CAMPO)
		EndIf
		dbSkip()
	End
	aCriaCols 	:= aClone( A610CriaCols("ZC1", aHeader, , {|| .F.}) )
	aColsR    	:= aClone( aCriaCols[2] )
	
	// Popula Acols 
	//aCols	:= PopAcols()
	If len(acols) == 0
		aCols := aClone(aCriaCols[1])
	EndIf
	/*Chama a tela modelo 2 para movimentação.*/
	lRetMod2 := Modelo2(cTitulo,;     		// Titulo da Janela                                   
						aCab,;            	// Array com os campos do cabeÃ§alho                   
						{},;              	// Array com os campos do rodapÃ©                      
						aCGD,;            	// Array com as coordenadas da getdados               
						4,;      	    	// Modo de operação (3=Incluir;4=Alterar;5=Excluir)   
						"U_ValLin()",;		// Validação da LinhaOk                               
						"U_ValTdo()",; 		// Validação do TudoOk                                
						aGetSD,;          	// Array com os campos da getdados que serÃ£o editÃ¡veis
						Nil,;             	// Bloco de código para a tecla F4                    
						"+ZC1_SEQ",;	   	// String com os campos que serÃ£o inicializados quando seta para baixo  
						900,;             	// NÃºmero mÃ¡ximo de elementos da getdados                               
						Nil,;             	// Coordenados windows                                                  
						.T.,;             	// Permite deletar itens da Getdados                                    
						.T. )             	// Maximiza a tela?                                                     
 	//Chama o controle das movimentaÃ§Ãµes
	If lRetMod2
		If 		nTpmov == 3
			AddZC1(aCols)
		EndIf
	endIf
Return

/* ValidaÃ§Ã£o linha a linha*/
User Function ValLin()
	Local lRet := .T.
	Local nL
	Local nM
	Local lDeletado
	Local lZerado := .F.   
	Local cAlerta := ''   
	Local lExistZC1  := .F.
	Local lExistGrid := .F.
	       
	//Validação do indice repetido
	For	nL := 1 to Len(aCols)
	lDeletado:=aCols[nL][len(acols[nl])]
		If lDeletado 
			lRet:=.t.
		Else
			If alltrim(aCols[nL][2]) == '' .and. alltrim(aCols[nL][4]) == '' .and. alltrim(aCols[nL][6]) == '' 
			
				lRet := .F.
			Else
				For nM := 1 to len(aCols)
					lDeletado:=aCols[nL][len(acols[nl])]
					If !lDeletado 
						If nL != nM .And. aCols[nM][2] == aCols[nL][2];
									.And. aCols[nM][4] == aCols[nl][4];
									.And. aCols[nM][6] == aCols[nl][6]
							lRet :=  .F. 
							cAlerta += aCols[nL][1] + ', ' 
							lExistGrid := .T.
						EndIf
					EndIf
				Next nM
			EndIf
		EndIf
	NEXT nL
 	If lExistGrid
		alert("Atenção os itens :" + cAlerta + "já existem na grid")          
 	Endif
Return lRet

/* ValidaÃ§Ã£o TudoOk */
User Function ValTdo()
	Local lRet := .T.
Return lRet

/*Gatilhos para cabeçalho*/		
user Function GatFor(nGat)   
	IF cGatCnpj != _CNPJ
		cGatCnpj := _CNPJ
			dbSelectArea("ZC1");dbSetOrder(1);ZC1->(DbSeek(xFilial("ZC1")+_CNPJ))
			_cNome 	:= (Posicione("SA2",3,xFilial("SA2")+_CNPJ,'A2_NREDUZ'))
			_cCodFor:= (Posicione("SA2",3,xFilial("SA2")+_CNPJ,'A2_COD'))
			_cLojFor:= (Posicione("SA2",3,xFilial("SA2")+_CNPJ,'A2_LOJA'))
		PopAcols()
		GetDRefresh()
	endIf
Return .T.

static Function criaCab(cTipo) //CriaCabeçalho
	Local _CNPJ    := Space(14)
	Local _cNome   := Space(80)
	Local _cCodFor := Space(08)
	Local _cLojFor := Space(04)
	//se precisa ser populado.

		AAdd(aCab,{"_cCodFor"	, {35,150}	, "Cod  Fornecedor "	, ""			  		 ,""			,""    		,.f.})
		AAdd(aCab,{"_cLojFor"	, {35,300}	, "Loja Fornecedor "	, ""			 		 ,""			,""    		,.f.})
		AAdd(aCab,{"_CNPJ  "	, {35,10}	, "CNPJ            " 	, "@R 99.999.999/9999-99","U_GatFor(2)"	,"SA2PJ2"  	,.T.})
		AAdd(aCab,{"_cNome  "	, {50,10}	, "Nome Fornecedor "	, ""			 		 ,""			,""    		,.F.})
return aCab

//Pupula ACOLS
static function PopAcols()
	Local nCont := 0
	lContP:= .T.
	dbSelectArea("ZC1")
	aCols := aClone(aCriaCols[1])
	While !ZC1->(EOF()) .And. xFilial("ZC1") 	== ZC1->ZC1_FILIAL;
						.And. AllTrim(_cCodFor) == AllTrim(ZC1->ZC1_CODFOR);
						.AND. Alltrim(_cLojFor) == Alltrim(ZC1->ZC1_LOJFOR)
		If lContP
			aCols := {}
			lContP := .F.
		EndIf
		
		AADD(aCols,Array(8))
		nCont++
		aCols[nCont][1]:=ZC1->ZC1_SEQ
		aCols[nCont][2]:=ZC1->ZC1_FILATE
		aCols[nCont][3]:=FWFILIALNAME(,ZC1_FILATE,1)                                                     
		aCols[nCont][4]:=ZC1->ZC1_CONTAT
		aCols[nCont][5]:=POSICIONE("SU5",1,XFILIAL("SU5") + ZC1->ZC1_CONTAT,"U5_CONTAT")
		aCols[nCont][6]:=ZC1->ZC1_CCATE
		aCols[nCont][7]:=POSICIONE("CT1",1,XFILIAL("CT1") + ZC1->ZC1_CCATE, "CT1_DESC01")
		aCols[nCont][8]:=.f.
		
		aCols[Len(aCols),nUsado+1]:=.F.
		ZC1->(dbSkip())
		//ALERT('POPULA')
	End
Return aCols



static function AddZC1(aCols)
	Local lNovo 
	Local lDeletado
	Local xxx 
	For xxx := 1 to Len(aCols)
		lDeletado:=aCols[XXX][len(acols[XXX])]
		dbSelectArea("ZC1")
		dbSetOrder(1)
		ZC1->(DbSeek(xFilial("ZC1")+_CNPJ + aCols[xxx][1]))
		lNovo:=(ZC1->(EOF()))
		If !lDeletado			//se vazio    	,ADD    , 	senão altera
			RecLock("ZC1", iif(lNovo	,.T.	,	.F.		))
				ZC1->ZC1_FILIAL := xFilial("ZC1")	
				ZC1->ZC1_CNPJ   := _CNPJ
				ZC1->ZC1_SEQ    := iif(lnovo,strzero(xxx,TamSx3("ZC1_SEQ")[1]),aCols[xxx][1])
				ZC1->ZC1_FILATE := aCols[xxx][2]
				ZC1->ZC1_CONTAT := aCols[xxx][4] 	
				ZC1->ZC1_CCATE  := aCols[xxx][6]
				// ZC1->ZC1_CODFOR := _cCodFor		 	
				//ZC1->ZC1_LOJFOR := _cLojFor
			MsUnlock()
		Else 
			If !ZC1->(EOF())
				RecLock("ZC1",.F.)
					DBDelete()
				MsUnlock()
			EndIf
		EndIf
	Next xxx
return
