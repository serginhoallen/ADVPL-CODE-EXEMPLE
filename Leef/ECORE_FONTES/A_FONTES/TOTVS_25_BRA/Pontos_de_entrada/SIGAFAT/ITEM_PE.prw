//Bibliotecas
#INCLUDE "TOTVS.CH"
#Include "Protheus.ch"
#Include 'TBICONN.ch'
#include "rwmake.ch"
/*/{Protheus.doc} ITEM
Exemplo de Ponto de Entrada em MVC 
@author zIsMVC 
@since 29/06/2018
@version 1.0 
@type function 
@obs Deixar o nome do prw como: ITEM_pe.prw 
/*/
#ifdef SPANISH
		#define LEEF001 "# Importar productos(Txt)"
		#define LEEF002 "# Exportar productos(Txt)"
		#define LEEF003 "Importa Txt generado a partir del registro de un Producto"
		#define LEEF004 "Exportar Txt desde el registro de este Producto"
		#define LEEF005 "No se puede ejecutar la grabación de archivos"

#else
	#ifdef ENGLISH
		#define LEEF001 "# Import Products(Txt)"
		#define LEEF002 "# Export Products(Txt)"
		#define LEEF003 "Imports Txt generated from the registration of a Product"
		#define LEEF004 "Export Txt from the registration of this Product"
		#define LEEF005 "Unable to execute file recording"
    #else
		#define LEEF001 "# Importar Produtos(Txt)"
		#define LEEF002 "# Exportar Produtos(Txt)"
		#define LEEF003 "Importa Txt gerado a partir do cadastro de um Produto "
		#define LEEF004 "Exportar Txt do cadastro deste Produto"
		#define LEEF005 "Não foi possivel executar a gravação do arquivo"
   #endif
#endif

User Function ITEM()
	Local aParam := PARAMIXB
	Local xRet := .T.
	Local oObj := Nil
	Local cIdPonto := ""
	Local cIdModel := ""
	Local nOper := 0
	Local cCampo := ""
	Local cTipo := ""
	Local lEnd

	//Se tiver parâmetros
	If aParam != Nil
		// ConOut("> "+aParam[2])

		//Pega informações dos parâmetros
		oObj := aParam[1]
		cIdPonto := aParam[2]
		cIdModel := aParam[3]

		//Valida a abertura da tela
		If cIdPonto == "MODELVLDACTIVE"
			xRet := .T.
			//nOper := oObj:nOperation

			//Pré configurações do Modelo de Dados
		ElseIf cIdPonto == "MODELPRE"
			xRet := .T.

			//Pré configurações do Formulário de Dados
		ElseIf cIdPonto == "FORMPRE"
			xRet := .T.

			//nOper := oObj:GetModel(cIdPonto):nOperation
			//cTipo := aParam[4]
			//cCampo := aParam[5]

			//Se for Alteração
			//If nOper == 4
			//Não permite alteração dos campos
			//    If cTipo == "CANSETVALUE" .And. Alltrim(cCampo) $ ("CAMPO1;CAMPO2;CAMPO3")
			//        xRet := .F.
			//    EndIf
			//EndIf

			//Adição de opções no Ações Relacionadas dentro da tela
		ElseIf cIdPonto == "BUTTONBAR"
			nOper := oObj:nOperation
			xRet := {}
			if nOper = 3 
				aAdd(xRet, {LEEF001, "", {|| U_GetFile1(oObj) }, LEEF003})  // IMPORTA 
			elseif nOper = 4  
				aAdd(xRet, {LEEF002, "", {|| USB1GR() }, LEEF004})          // EXPORTA 
			endif	
			//aAdd(xRet, {"* Titulo 2", "", {|| Alert("Botão 2")}, "Tooltip 2"})
			//aAdd(xRet, {"* Titulo 3", "", {|| Alert("Botão 3")}, "Tooltip 3"})

			//Pós configurações do Formulário
		ElseIf cIdPonto == "FORMPOS"
			nOper := oObj:GetModel(cIdPonto):nOperation

			xRet := .T.

			//Validação ao clicar no Botão Confirmar
		ElseIf cIdPonto == "MODELPOS"
			xRet := .T.

			//Pré validações do Commit
		ElseIf cIdPonto == "FORMCOMMITTTSPRE"

			//Pós validações do Commit
		ElseIf cIdPonto == "FORMCOMMITTTSPOS"

			//Commit das operações (antes da gravação)
		ElseIf cIdPonto == "MODELCOMMITTTS"

			//Commit das operações (após a gravação)
		ElseIf cIdPonto == "MODELCOMMITNTTS"
			nOper := oObj:nOperation
			//Mostrando mensagens no fim da operação
			If nOper == 3 .or. nOper == 9
			    if  MSGYESNO( "Deseja Exportar o cadastro deste produto para um arquivo TXT ?", "Exportar TXT" )
					USB1GR()
				endif
			ElseIf nOper == 4
				//  Alert("Fim da Alteração")
			EndIf
		EndIf
	EndIf
Return xRet


static Function USB1GR
	Local aHeader:={}
	Local aVetor := {}
	local ix
	Local cArqTxt := ''
	Local cArqSav :=''
	nUsado:=0
	RegToMemory("SB1")
	cCodProd:= M->B1_COD
	cArqSav := "CAD_SB1_"+alltrim(cCodProd)+".TXT"
	dbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SB1")
	While !Eof().And.(x3_arquivo=="SB1")
		If X3USO(x3_usado).And.cNivel>=x3_nivel
			nUsado:=nUsado+1
			Aadd(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal,"AllwaysTrue()",;
				x3_usado, x3_tipo, x3_arquivo, x3_context } )
		endif
		dbSkip()
	End
	For ix := 1 TO len(aHeader)
		aadd(aVetor,{aHeader[ix,2],M->&(aHeader[ix,2]),NIL})
		cValTipo:=valtype(M->&(aHeader[ix,2]))
		cConte:=''
		 if cValTipo="C"
			cConte:=M->&(aHeader[ix,2])
		 elseif cValTipo="N"
			cConte:=str(M->&(aHeader[ix,2]))
		 elseif cValTipo="D"
			cConte:="ctod('"+dtoc((M->&(aHeader[ix,2])))+"')"
		 elseif cValTipo="L"
			cConte:=iif(M->&(aHeader[ix,2]),".T.",".F.")
		 endif
		cArqTxt+=alltrim(aHeader[ix,2])+';'+cConte+ chr(13) + chr(10)
	Next ix
    U_Sav2File(cArqSav,cArqTxt)  // Aqui abre dialog para gravação do TXT
return




User Function GetFile1(oModlB1)
    Local targetDir
    targetDir:= cGetFile( '*.txt|*.txt' , 'Text (Txt)', 0, 'C:\temp\', .F.,/*nOR( GETF_LOCALHARD, GETF_RETDIRECTORY )*/ GETF_LOCALHARD ,.T., .T. )
    // Alert(targetDir)
	U_ExB1TXT(targetDir,oModlB1)
Return

USer Function Sav2File(cArqSav,cArqTxt)
    Local targetDir
    targetDir:= cGetFile( '*.txt|'+cArqSav , 'Text (Txt)', 0, 'C:\temp\', .F.,/*nOR( GETF_LOCALHARD, GETF_RETDIRECTORY )*/ GETF_LOCALHARD ,.T., .T. )
	if !(cArqSav$targetDir)
	    if right(alltrim(targetDir),1)='\'
		   targetDir:=alltrim(targetDir)+cArqSav
		else   
		   targetDir:=alltrim(targetDir)+'\'+cArqSav
		endif 
	endif	
	if !(MEMOWRIT(targetDir,cArqTxt))
	    MSgAlter(LEEF005+' ->'+targetDir )  // "Não foi possivel executar a gravação do arquivo"
	endif 
Return()


User Function ExB1TXT(cArqTxt,oModlB1)
  // Abre o arquivo
  nHandle := FT_FUse(cArqTxt)
  // Se houver erro de abertura abandona processamento
  if nHandle = -1
    alert("problemas na abertura do Arquivo "+cArqTxt) 
    return
  endif
aPrd:={}    // CAMPOS A SEREM LEVADOS PARA O REGISTRO NOVO     
aadd(aPrd,"B1_COD")
aadd(aPrd,"B1_DESC")
aadd(aPrd,"B1_TIPO")
aadd(aPrd,"B1_UM")
aadd(aPrd,"B1_CONTA")
aadd(aPrd,"B1_CONTAES")
 // Posiciona na primeria linha
 FT_FGoTop()
 // Retorna o número de linhas do arquivo
nLast := FT_FLastRec()
  While !FT_FEOF()
    cLine  := FT_FReadLn()
    // Retorna a linha corrente
    nRecno := FT_FRecno()
	//    MsgAlert( "Linha: " + cLine + " - Recno: " + StrZero(nRecno,3) )
  	aPrdLido:=StrTokArr( cLine, ";" )
	dbSelectArea("SX3")
	DbSetOrder(2)
	if DbSeek(alltrim(aPrdLido[1]))
		nPos:=aScan(aPrd, {|x| AllTrim(x)==aPrdLido[1]})
		if nPos>0
      		xConteudo:= aPrdLido[2]
  			lOk:=oModlB1:GetModel("SB1MASTER"):SetValue(aPrdLido[1],xConteudo)
			if !(lOk)
		  		Alert("Problem attributing content "+cvaltochar(xConteudo)+" Field "+aPrdLido[1])
			endif
		endif
	endif
//  oModlB1:GetModel("SB1MASTER"):SetValue(aPrdLido[1],xConteudo)
	FT_FSKIP()
  End
  // Fecha o Arquivo
FT_FUSE()
oView:=FwViewActive()
oView:lModify := .T.
oView:Refresh()

return
