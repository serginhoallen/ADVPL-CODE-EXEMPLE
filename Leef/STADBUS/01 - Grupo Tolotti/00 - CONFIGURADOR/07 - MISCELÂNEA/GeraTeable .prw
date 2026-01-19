#Include 'Protheus.ch'

/*/{Protheus.doc} GeraTeable
Gera um arquivo com nome e descrição do campos da tabela 
@type function
@author Tiago- TRS
@since 28/03/2017
@version 1.0
@see (links_or_references)
/*/User Function GeraTeable ()

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Parambox()
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Local aRet 		:= {}			  		// Guarda retorno do Parambox
Local aParambox := {}		  			// Array com as perguntas
Local bOk 		:= {||ValidTable(cName)}// Validaçãoo dos campos
Local aButtons 	:= {}		  			// "Outras ações"
Local lCentered := .T.        			// Posicionamento central, se falso, utilizar posicionamento nPosX e nPosY.
Local nPosX 	:= 0			  		// PosX
Local nPosY 	:= 0			  		// PosY
Local oDlg 		:= nil			  		// Objeto que cria a janela.
Local cLoad 	:= "Teste_pbx"  		// Para iniciar com infos anteriores, botar nome arq aqui.
Local lCanSave 	:= .T.         			// Se for usar cLoad, .T. para autorizar save.
Local lUserSave := .T.	      			// Se eh por usuario as ultimas infos (cLoad), se .F., Traz em branco.
Local lRet 		:= .F.			  		// Confirma ou Cancela a Janela.
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

Local cName := ""
Local cPath := ""
	
	AADD( aParambox , { 1, "Nome da Tabela:",Space(03), "@!", "", "", ".T.", 50, .F.}) //GET	
	AADD( aParambox , { 6, "Salvar em:"  	,Space(50), 	, 	,"AllwaysTrue()",95,.T.,"" ,"", GETF_LOCALHARD + GETF_RETDIRECTORY }) //FILE
	
    	If Parambox( aParambox, "Criar Html da Tabela", @aRet, bOk, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
				
			cName	:= AllTrim(aRet[1])
			cPath 	:= AllTrim(aRet[2])
			
			oProcess := MsNewProcess():New({|| Criahtml(cName,cPath) }  , "Criando Aguarde" , "Aguarde..." , .F. )
	  		oProcess :Activate()

		EndIf

Return 

/*/{Protheus.doc} ValidTable
Válida se a tabela existe 
@type function
@author Tiago- TRS
@since 30/03/2017
@version 1.0
@param cName, character,Nome da Tabela Utilizada
@return lRet, Resultado da validação
/*/Static Function ValidTable(cName)
	
Local lRet := .T.
	
	DbSelectarea('SX3')
	SX3->(dbSetOrder(1))
	
	If !SX3->(dbSeek(Upper(cName)))
		Alert('Table não Existe')
		lRet := .F.
	End
	
Return(lRet)

/*/{Protheus.doc} Criahtml
Função que cria o Html da Tabela
@type function
@author Tiago- TRS
@since 30/03/2017
@version 1.0
@param cName, character, Nome da tabela 
@param cPath, character, Caminho para salvar o html 
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function Criahtml(cName,cPath)

Local cEnter := chr(13) + chr(10)
Local cFile := cPath + Upper(cName) +".html"
Local cTemp	 := ""
Local nH 	 := 0
	
	If !File(cFile)
		nH:= FCreate(cFile)
	Else
		FErase(cFile)
		nH := FCreate(cFile)
	EndIf

	cTemp :="<html>" + cEnter
	cTemp +="<head>" + cEnter
	cTemp +="<meta charset='utf-8'>" +cEnter 
	cTemp +="<link rel='stylesheet' type='text/css' href='../../pdoc.css'>" +cEnter
	cTemp +="</head>" + cEnter		
	
	FWrite(nH, cTemp)
	cTemp := ''
	
	cTemp +="<body>" + cEnter
	cTemp +="	</br>" +cEnter
	cTemp +="   <h1>Tabela " + Upper(cName) + "</h1>" + cEnter
	
	FWrite(nH, cTemp)
	cTemp := ''
	
	DbSelectArea("SX2")
	DbSetOrder(1)
	SX2->(dbSeek(Upper(cName)))
	cTemp +="   <p>" + X2_NOME + "</p>" + cEnter 
	cTemp +="	</br>" + cEnter
	cTemp +=" 	<dl>" + cEnter
	cTemp +=" 	<dt>Programas que utilizam:</dt>" + cEnter
	cTemp +="		<dd>AQUI</dd>" + cEnter 
	cTemp +="	</dl>" + cEnter 
	cTemp +="	</br>" + cEnter
	
	FWrite(nH, cTemp)
	cTemp := ''
	
	cTemp +="	<h2>Campos:</h2>" + cEnter
	cTemp +="	<table>" + cEnter 
	cTemp +="	<tr>"+ cEnter
	cTemp +="		<th>Nome</th>" + cEnter
    cTemp +="		<th>Descri&ccedil;&atilde;o</th>" + cEnter
    cTemp +=" 	</tr>" + cEnter
	
	FWrite(nH, cTemp)
	cTemp := ''
	
	DbSelectArea("SX3")
	DbSetOrder(1)
	SX3->(dbSeek(Upper(cName)))	
	
	
	While !Eof() .And. (x3_arquivo == Upper(cName))
		
		IF X3USO(x3_usado) 
			 cTemp +="	<tr>"+ cEnter
			 cTemp +="		<th>"+ X3_CAMPO + "</th>" + cEnter
    		 cTemp +="		<th>"+ X3_DESCRIC +"</th>" + cEnter
    		 cTemp +=" 	</tr>" + cEnter			 
		 EndIF
		 
		dbSkip()	
	End
	
 	cTemp +="</body" + cEnter
 	cTemp +="</html>" + cEnter
	FWrite(nH, cTemp)
	
	FClose(nH)
	
	Alert("Concluido !")
	
	U_GeraTeable () // Chama função principa para inserrir outra tabela, finaliza o programa só quando o botão cancelar é acionado 

Return

