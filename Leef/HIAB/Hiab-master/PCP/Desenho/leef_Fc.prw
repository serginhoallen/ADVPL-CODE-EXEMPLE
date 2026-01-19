#include "Protheus.ch"
/*/{Protheus.doc} zTamImg
	Função que retorna o tamanho da Imagem em pixels, tanto largura, como alteura
	@author Atilio
    @param cImagem, Caracter, Caminho absoluto da imagem a ser analisada
    @return aTamanho, Array contendo os valores de Altura e Largura em pixels
    @example
    u_zTamImg("C:\teste.jpg")
    u_zTamImg("F:\exemplo_bloq.png")
    @obs O retorno é um array, sendo a posição [1] a Altura, e a posição [2] a Largura.
/*/
 
User Function zTamImg(cImagem)
    Local oTImg
    Local aTamanho := {0, 0}
    Default cImagem:= ""
    if !(file(cImagem))
//        Alert("Leef_Fc.prw NAO ACHOU ->  "+cImagem)
    Endif
    //Criando o objeto com a imagem passada via parâmetro
    oTImg := TBitmap():New(01,01,,,,cImagem,,,,,,,,,,,,,)
    //Auto ajusta o tamanho, sem ele, é retornado 0
    oTImg:lAutoSize := .T.
    //Altura
    aTamanho[1] := oTImg:nClientHeight
    //Largura
    aTamanho[2] := oTImg:nClientWidth
    oTImg := Nil
   // MsgInfo("A imagem <b>"+cImagem+"</b> tem <b>"+cValToChar(aTamanho[1])+"</b> pixels de Altura e <b>"+cValToChar(aTamanho[2])+"</b> pixels de Largura!", "Atenção")
Return aTamanho


User Function LFTImg(cImagem)
    Local aTamanho := {0, 0}
    Local lLF_CVTPATH := iif(GetNewPar("LF_CVTPATH", "") = "", .F. , .T.)
    Local cPathImgMgk:= iif(lLF_CVTPATH , GetMV("LF_CVTPATH"),"C:\PROGRA~1\IMAGEM~1.9-Q\") 
    local cLCmd      := 'cmd /c "' + alltrim(cPathImgMgk) + 'magick.exe identify'
    local nRetWt
    Default cImagem:= ""
  	cWorkDir := "C:\leef\"
	If !ExistDir( cWorkDir )
		MakeDir( cWorkDir )
  		MakeDir( cWorkDir +  "temp\" )
	else	
		If !ExistDir( cWorkDir +  "temp\")
    		MakeDir( cWorkDir +  "temp\" )
		endif
	EndIf
	cDirTmp    := cWorkDir +  "temp\"
    cLCmd      := 'cmd /c "magick.exe identify '
    if !(file(cImagem))
          conout("#LEEF# LEE_FC.PRW - Func LFTImg  - L 41 -  sem imagem " )
//        Alert("Leef_Fc.prw NAO ACHOU ->  "+cImagem)
    Endif
    cPCmd := ' ' + cImagem + ' > '+ cDirTmp + 'dime.txt"'   
    wrun:=cLCmd + cPCmd
    conout("#LEEF#  irá rodar o comando imagmagick " + wrun)    
    nRetWt:=waitrun(wrun ,0)
    conout("#LEEF#  "  )  
    conout("#LEEF#  waitrun retornou :=  " + str(nRetWt))    
    conout("#LEEF#  "    )
    rDimen:=u_ler_ttxt(cDirTmp + "dime.txt")   
    /* Analisar o Arquivo gerado */
    npos:= AT( "x", rDimen   ) 
    ctxt:= substr(rDimen,1,(npos-1))
    //Largura
    aTamanho[2] := val(ctxt)
    //Altura
    ctxt:= substr(rDimen,npos+1,len(rDimen)-nPos)
    aTamanho[1] := val(ctxt)
Return aTamanho


User Function ler_ttxt(cArqTxt)
  // Abre o arquivo
  Local cRet:=""
  If file(cArqTxt)
      conout("#LEEF# LER_TTXT - ACHOU o arquivo "+ cArqTxt )
      cRet := memoread(cArqTxt)
       npos:= AT( " ", cRet   ) 
       ctxt:= substr(cRet,(npos+1))
       npos:= AT( " ", ctxt   ) 
       ctxt:= substr(ctxt,(npos+1))
       npos:= AT( " ", ctxt   ) 
       ctxt:= substr(ctxt,1,npos)
       cRet:=ctxt
      conout("#LEEF#  arquivo "+ cArqTxt +  ' Retornou ->' + cRet)
  else
        conout("#LEEF#  LER_TTXT NAO ACHOU !!!! arquivo "+ cArqTxt)
     
  Endif
Return(cRet)  


User Function ler_1txt(cArqTxt)
  // Abre o arquivo
  Local nlin:=1
  Local cDimen:=""
  Local cRmtPath 
  cRmtPath := GETREMOTEININAME()
  cRmtPath := left(cRmtPath,rat('\',cRmtPath))
  if !(File(cArqTxt))
      conout("#LEEF# LER_TTXT - naoencontrou o aqrquivo "+ cArqTxt )
     return(cDimen)
  endif
//   cRet := memoread(cArqTxt)
  nHandle := FT_FUse(cArqTxt)
  if nHandle = -1
    FT_FUSE()  
    return
  endif
  // Posiciona na primeria linha
  FT_FGoTop()
  // Retorna o número de linhas do arquivo
  nLast := FT_FLastRec()
  Conout("#LEEF#  Func LER_TTXT ->  Ultima lihna "+str(nLast) )

  While !FT_FEOF()
    cLine  := FT_FReadLn()
    // Retorna a linha corrente
    nRecno := FT_FRecno()
    // Retorna o recno da Linha
    // MsgAlert( "Linha: " + cLine + " - Recno: " + StrZero(nRecno,3) )
    Conout("#LEEF#  Func LER_TTXT ->  Linha: " + cLine + " - Recno: " + StrZero(nRecno,3) )
    if nlin=1
       // string re retorno   
       /* 
       o:\Desenhos\PDF\001686.PDF PDF 1191x842 1191x842+0+0 16-bit sRGB 143116B 0.000u 0:00.057
       */ 
       npos:= AT( " ", cLine   ) 
       ctxt:= substr(cLine,npos,(len(cLine)-npos))
       npos:= AT( " ", ctxt   ) 
       ctxt:= substr(ctxt,npos,(len(ctxt)-npos))
       // npos:= AT( " ", ctxt   ) 
       ctxt:= substr(ctxt,1,npos)
       cDimen:=alltrim(ctxt)
    endif
    // Pula para próxima linha
    FT_FSKIP()
    nLin++
  End
  // Fecha o Arquivo
  FT_FUSE()
return(cDimen)


User Function lfIFile(c_IFile)
Local a_file:=DIRECTORY(c_IFile)
Local a_rfiles:={}
Local f:=0
For f:=1 to len(a_file)
    arqpng:=left(a_file[f][1],(rat(".",a_file[f][1])-1))+"_"+dToS(a_file[f][3])+strTran(a_file[f][4],':','')+".PNG"
    aadd(a_rfiles,arqpng)
Next
Return(a_rfiles)


User Function lfprmt(nRotLt)
Local XLFret
Local cWorkDir := ""
Local aWorkDir := {}
Default nRoLft := 1
if nRotLt = 1
	dbSelectArea("SX6")
	If !SX6->( DbSeek( Space( Len( xFilial("SC2") ) ) + "LF_PNGPATH" ) )
		RecLock("SX6", .T.)
			SX6->X6_VAR     := "LF_PNGPATH"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Diretorio de Gravação das Desenhos Convertidos para a impressão das OPs  "
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "\system\pdf2png\"
			SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf
	// Diretorio de trabalho das imagens 
	cWorkDir := "\system\pdf2png\" //GetMV("LF_PNGPATH")
	If !ExistDir( cWorkDir )
		MakeDir( cWorkDir )
		MakeDir( cWorkDir +  "imagens\" )
	else	
		If !ExistDir( cWorkDir +  "imagens\")
    		MakeDir( cWorkDir +  "imagens\" )
		endif
	EndIf
	aadd(aWorkDir , cWorkDir +  "imagens\" )
	XLFret:=aWorkDir 
endif
if nRotLt = 2
	cWorkDir := "C:\leef\"
	Alert("cWorkDir = " + cWorkDir)
	If !ExistDir( cWorkDir )
		MakeDir( cWorkDir )
		MakeDir( cWorkDir +  "imagens\" )
	else	
		If !ExistDir( cWorkDir +  "imagens\")
    		MakeDir( cWorkDir +  "imagens\" )
		endif
	EndIf
	aadd(aWorkDir , cWorkDir +  "imagens\" )
	XLFret:=aWorkDir 
endif
Return(XLFret)



USer Function LfNMap(cLetra,cPasta)  //   u_LfNMap("O","\\BRSPU1-S0002\setores\0-Desenhos PDF") 
    local cLCmd      := 'cmd /c  NET USE ' + cLetra + ': "' + cPasta + '"' 
    local nRetWt
    nRetWt:=waitrun(cLCmd ,0)
Return(nRetWt)