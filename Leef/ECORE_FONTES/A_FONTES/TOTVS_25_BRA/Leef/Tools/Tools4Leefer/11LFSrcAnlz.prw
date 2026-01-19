#Include 'TOTVS.CH'
#INCLUDE "PROTHEUS.CH"



User Function LFSrcChk(cFonte)
	Local aChvSrc := {}
	Local aMasterSrc := {}
	Private bObject     := {|| JsonObject():New()}
	Private oGetKey := Nil
	aadd(aChvSrc,"class")
	aadd(aChvSrc,"function")
	aLinhaSrc:=LFGetScr(cFonte)
	aMasterSrc:=GetClaFunc(aLinhaSrc,aChvSrc)
Return(aMasterSrc)


static function GetClaFunc(aSrcLine,aChvSrc)
	Local aSearch 		:= {}
	Local aSrcMaster	:= {}
	Local cSearch   	:= ''

	Local cNomKey		:= ''
	Local oJsPrtDoc 	:= eVAL(bObject)
	Local oJsonKEy 		:= eVAL(bObject)
	Local nSearch		:= 0
	Local nXX			:= 0
	Local nKK			:= 0
	Local nAT1			:= 0
	Local nAT2			:= 0
	Local nPoschv		:= 0
	Local nIN     := 0
	For nIN:= 1 to len(aChvSrc)
		cKeySearch:= aChvSrc[nIN]
		oJsonKEy:= getkey(cKeySearch)
		if  oJsonKEy:hasProperty("begin")
			// Busca as Chaves de procura para o fonte , Exe "User fucntion", 'Class' , "Static Function)
			aSearch := StrTokArr(oJsonKEy["begin"],'|')
			for nXX:= 1 to len(aSearch)
				cSearch := aSearch[nXX]
				nSearch := len(alltrim(cSearch))
				for nKK:= 1 to len(aSrcLine)
					if left(upper(alltrim(aSrcLine[nKK])),nSearch) == upper(cSearch)
						nAT1 := At('(',aSrcLine[nKK],nSearch+2)
						if nAT1 = 0
							nAT2:= At(' ',aSrcLine[nKK],nSearch+2)
							nPoschv:=nAT2
						else
							nPoschv:=nAT1
						endif
						cNomKey  := alltrim(strtran(UPPER(aSrcLine[nKK]),UPPER(cSearch),''))
						if (nAT1 := At('(',cNomKey)) > 0
							cNomKey:=left(cNomKey,nAt1-1)
						endif
						oJsPrtDoc:=GetDoc(cNomKey,nKK,aSrcLine)
						aadd(aSrcMaster,{cKeySearch,cNomKey,nKK,oJsPrtDoc})
					endif
				next
			next
		endif
	NExt
return(aSrcMaster)

static function GetDoc(cKClassFun,nLin,aLineSrc)
	Local cEndSearch 	:= ''
	Local cSearch   	:= ''
	Local aRetDoc		:= {}
	Local nKK			:= 0
	Local nNu			:= 0
	Local oKeyJson 		:= getkey("protheus doc")
	Local lEndPDoc 		:= .F.
	Local lStartPDoc 	:= .F.
	Local lIsDocFunc	:= .F.
	Local nLinFim		:= 0
	Local nLinIni		:= 0
	Local nNLDoc		:= 0
	Local oJsonRet  	:= eVAL(bObject)
	cSearch 	:= oKeyJson["begin"]
	cEndSearch 	:= oKeyJson["end"]
	nSearch 	:= len(alltrim(cSearch))
	for nKK:= nLin  to 1 step -1
		if (lEndPDoc) .and. (lStartPDoc)
			Exit
		endif
		if !(lEndPDoc)
			if (lEndPDoc		:= alltrim(aLineSrc[nKK]) == cEndSearch)
				nLinFim 		:= nKK
			endif
		endif
		if !(lStartPDoc)
			if ((Left(Upper(aLineSrc[nKK]),nSearch) == upper(cSearch)))
				// confere se a TAG '/*/{Protheus.doc}' que encontrou realmente é esta função/Classe
				if (lIsDocFunc := (upper(cKClassFun)$ Upper(aLineSrc[nKK])))
					lStartPDoc := .T.
					nLinIni	:= nKK
				endif
			endif
		endif
	Next
	if lIsDocFunc
		if nLinFim > 0 .and. nLinIni > 0
			nNLDoc := ((nLinFim-nLinIni)-2)
			nStrarr:= (nLinIni+1)
			nEndarr:= nStrarr + nNLDoc
			For nNu:=nStrarr to nEndarr
				aadd(aRetDoc,aLineSrc[nNu])
			Next
			// ACopy(aLineSrc,aRetDoc,nStrarr,nNLDoc)  // Essa BAGAÇA não funciona
		endif
	endif
	if len(aRetDoc) > 0
		oJsonRet:=BuildJPDoc(aRetDoc)
	endif
return(oJsonRet)

Static Function BuildJPDoc(aRetDoc)
	Local aPropPDoc := DocProp()
	Loca oJProthDoc := Eval(bObject)
	Local nKL := 0
	For nKL:= 1 to len(aRetDoc)
		if ((nPos:=Ascan(aPropPDoc,{|X| upper(X)$upper(aRetDoc[nKL])}))>0)
			cProPDOC:=StrTran(aPropPDoc[nPos],'@','')
			cSemProp := StrTran(aRetDoc[nKL],aPropPDoc[nPos],'')
			oJProthDoc[cProPDOC]:=cSemProp
		else
			oJProthDoc['Description'+iif(nKL>1,'-'+alltrim(str(nKL,2)),'')]:="'"+aRetDoc[nKL]+"'"
		endif
	Next
return(oJProthDoc)

Static Function DocProp()
	Local aPrtPDoc := {}
	aadd(aPrtPDoc,"@type")
	aadd(aPrtPDoc,"@author")
	aadd(aPrtPDoc,"@param")
	aadd(aPrtPDoc,"@history")
	aadd(aPrtPDoc,"@since")
	aadd(aPrtPDoc,"@version")
	aadd(aPrtPDoc,"@example")
	aadd(aPrtPDoc,"@see")
	aadd(aPrtPDoc,"@obs")
	aadd(aPrtPDoc,"@link")
	aadd(aPrtPDoc,"@return")
Return(aPrtPDoc)

static function LFGetScr(cFonte)
	Local aNumLinha     := {}  // Armazaena numero da linha e seu conteudo
// 	Local aUFunction    := {}  // User Function
// 	Local aSFunction    := {}  // Static Function
// 	Local aClassMetd    := {}  // Classe e Metodos
// 	Local cProthsDoc    := ''  // Conteudo do PRotheus Doc,( para criação do UML)
	Local cLinha        := ''  // uso temporário para armazenas o conteudo da linha
	Local nCntLin       := 0 // Contador de Linhas do Fonte
	Local cPatchFnt 	:= ""
	Local nLK := 0 
	Local aPaths		:= {}
	aadd(aPaths,"C:\TOTVS\ERP\PROTHEUS_PRD\A_FONTES\TOTVS_25_BRA\Leef\APIREST\Fontes_jira\API_JIRA\")
	aadd(aPaths,"C:\TOTVS\ERP\PROTHEUS_PRD\A_FONTES\TOTVS_25_BRA\Leef\APIREST\Fontes_jira\Comparador\")
	For nLK:=1 to len(aPaths)
		cPatchFnt:=aPaths[nLK]
		cFntGet:= cPatchFnt + cFonte
		if File(cFntGet)
			oFile := FWFileReader():New(cFntGet)
			if (oFile:Open())
				nCntLin:=0
				while (oFile:hasLine())
					cLinha:=oFile:GetLine()
					nCntLin++
					aadd(aNumLinha,cLinha)
				end
				oFile:Close()
			endif
			Freeobj(oFile)
		endif
	next
Return(aNumLinha)


/*/{Protheus.doc} getkey
Procura na Array a posicao chave solicitada (Function,Class...)
@type function
@version 0.01
@author assis
@since 16/12/2024
@param cKeySearch, character, Chave a ser localizada
@return variant, json Object com os dados da Chave
/*/
static function getkey(cKeySearch)
	Local aKeyPrw   := ReadKeys()
	Local oJsonObj  := eVAL(bObject)
	Local nPOS := 0
	if (nPos:= Ascan(aKeyPrw,{|X|  upper(X[1]) == upper(cKeySearch)})) >0
		oJsonObj:=aKeyPrw[nPos,2]
	endif
Return(oJsonObj)

// oJsonRet["id"]:= "function"
// oJsonRet["id"]:= "class"
// oJsonRet["id"]:= "protheus doc",
// oJsonRet["id"]:= "method"
// oJsonRet["id"]:= "wsrestful"
// oJsonRet["id"]:= "wsservice"

// oJsonRet["id"]:= "#ifdef/#ifndef"
// oJsonRet["id"]:= "begin transaction"
// oJsonRet["id"]: "beginsql (alias)?"
// oJsonRet["id"]: "begin content"
// oJsonRet["id"]:= "do case"
// oJsonRet["id"]:= "try..catch"
// oJsonRet["id"]:= "endwsclient"
// oJsonRet["id"]:= "for"
// oJsonRet["id"]:= "if"
// oJsonRet["id"]:= "structure"
// oJsonRet["id"]:= "while"
// oJsonRet["id"]:= "wsstruct"


/*/{Protheus.doc} ReadKeys
Função que retorna u,a array contendo um json com as Possiveis chaves para analise de um codigo fonte em xBase(Advpl,clipper,harbour,dbase)
@type function
@version 1.0
@author Daniel Assis
@since 12/17/2024
@return variant, return_description
/*/
Static function ReadKeys()
	Local oJsonRet	:= eVAL(bObject)
	Local aJsonRet := {}
	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"] := "function"
	oJsonRet["begin"] := "user function|static function"
	oJsonRet["noBegin"] := "return"
	oJsonRet["end"] := "return"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "method"
	oJsonRet["begin"]:= "method"
	oJsonRet["end"]:= "return"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "method rest e client"
	oJsonRet["begin"]:= "wsmethod|wsservice|wsclient"
	oJsonRet["end"]:= "return"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "#ifdef/#ifndef"
	oJsonRet["begin"]:= "ifdef|ifndef"
	oJsonRet["middle"]:= "else"
	oJsonRet["end"]:="endif"
	oJsonRet["assincStruct"]:= .T.
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "begin transaction"
	oJsonRet["begin"]:= "transaction"
	oJsonRet["end"]:= "end transaction"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "beginsql (alias)?"
	oJsonRet["begin"]:="beginsql"
	oJsonRet["end"]:= "endsql"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "begin content"
	oJsonRet["begin"]:= "begincontent"
	oJsonRet["end"]:= "endcontent"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "do case"
	oJsonRet["begin"]:= "do case"
	oJsonRet["middleDouble"]:= "case|otherwise"
	oJsonRet["end"]:= "end case"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "try..catch"
	oJsonRet["begin"]:= "try"
	oJsonRet["middle"]:= "catch"
	oJsonRet["end"]:= "end try"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "class"
	oJsonRet["begin"]:= "class"
	oJsonRet["end"]:= "end class"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "endwsclient"
	oJsonRet["begin"]:= "wsclient"
	oJsonRet["end"]:= "endwsclient"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "for"
	oJsonRet["begin"]:= "for"
	oJsonRet["end"]:= "next|end"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "if"
	oJsonRet["begin"]:= "if"
	oJsonRet["noBegin"]:= "if|endif"
	oJsonRet["middle"]:= "else|elseif"
	oJsonRet["end"]:= "endif|end if"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "structure"
	oJsonRet["begin"]:= "structure"
	oJsonRet["end"]:= "end structure"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "while"
	oJsonRet["begin"]:= "while|do while"
	oJsonRet["end"]:= "enddo|end do"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "wsrestful"
	oJsonRet["begin"]:= "wsrestful"
	oJsonRet["end"]:= "end wsrestful"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "wsservice"
	oJsonRet["begin"]:= "wsservice"
	oJsonRet["end"]:= "end wsservice"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:= "wsstruct"
	oJsonRet["begin"]:= "wsstruct"
	oJsonRet["end"]:= "end wsstruct"
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

	oJsonRet	:= eVAL(bObject)
	oJsonRet["id"]:=  "protheus doc"
    oJsonRet["begin"]:=  '/*/{Protheus.doc}'
	oJsonRet["end"]:=  '/*/'
	aadd(aJsonRet,{oJsonRet["id"],oJsonRet})
	FreeObj(oJsonRet)

return(aJsonRet)
