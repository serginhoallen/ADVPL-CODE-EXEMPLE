#include "Protheus.ch"
#include "TOTVS.CH"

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
    local nRetWt
    Local lLF_CVTPATH := iif(GetNewPar("LF_CVTPATH", "") = "", .F. , .T.)
    Local cPathImgMgk:= iif(lLF_CVTPATH , GetMV("LF_CVTPATH"),"C:\PROGRA~1\IMAGEM~1.9-Q\") 
    local cLCmd      := 'cmd /c "' + alltrim(cPathImgMgk) + 'magick.exe identify '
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
    if !(file(cImagem))
          conout("#LEEF# LEE_FC.PRW - Func LFTImg  - L 41 -  sem imagem " )
//        Alert("Leef_Fc.prw NAO ACHOU ->  "+cImagem)
    Endif
    cPCmd := ' ' + cImagem + ' > '+ cDirTmp + 'dime.txt"'   
    wrun:=cLCmd + cPCmd
    conout("#LEEF#  irá rodar o comando imagmagick " + wrun)    
    //nRetWt:=WaitRunSrv(wrun, .T., 'C:\')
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
// 	cWorkDir := GetMV("LF_PNGPATH") // "\system\pdf2png\" //GetMV("LF_PNGPATH")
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
	// Alert("cWorkDir = " + cWorkDir)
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


USer Function LfNMap(cLetra,cPasta,cUser,cPass)  //   u_LfNMap("O","\\BRSPU1-S0002\setores\0-Desenhos PDF") 
                                     //  \\192.168.200.4\dados$\Desenhos\PDF
    local cLCmd      := ''
    local nRetWt
    Default cUser := ''
    Default cPass := ''
    cLCmd  := 'cmd /c  NET USE ' + cLetra + ': ' + cPasta + ' ' + iif(len(alltrim(cPass))>0,cPass,'')+ ' '+iif(len(alltrim(cUser))>0,'/User:'+cUser,'')
    memowrit("C:\leef\linhanETuSER.txt",cLCmd)
    cLCmd      := 'cmd /c  NET USE ' + cLetra + ':  /DELETE '
    nRetWt:=waitrun(cLCmd ,0)
    cLCmd      := 'cmd /c  NET USE ' + cLetra + ': ' + cPasta + ' ' + iif(len(alltrim(cPass))>0,cPass,'')+ ' '+iif(len(alltrim(cUser))>0,'/User:'+cUser,'')
    nRetWt:=waitrun(cLCmd ,0)
    // nRetWt:=WaitRunSrv(cLCmd, .T., 'C:\')
Return(nRetWt)
/*
NET USE O: \\192.168.200.2\dados$ A123456a /User:AGS\acesso.desenhos
Onde:
G: = Unidade a ser criada no compartilhamento.
C$ = Unidade compartilhada na máquina ex. o c: da maquina.
Senha = senha do usuário da máquina a ser acessada.
Usuario = usuário da maquina a ser acessada.
o /Persistent:No não é obrigatorio
*/

User Function blqFant(cCodB1)
 Local _ehFant := POSICIONE('SB1',1,XFILIAL('SB1')+cCodB1,'B1_FANTASM')
 Local lRtFan := .T. 
 if _ehFant == 'S'
      MsgAlert("Item Fantasma...")
      lRtFan:= .F.
 endif
 Return(lRtFan)
      
user function lftemPai(cCod)
   Local aArea     := GetArea()
   Local aAreaSG1  := SG1->( GetArea() )
   Local aRetorno := {}
       AADD(aRetorno,{ .F. , "" } )

   SG1->( DbSetOrder(2))  // G1_FILIAL + G1_COMP + G1_COD
   SG1->( DbSeek(xFilial("SG1") + cCod ))
   if !(SG1->(eof()))
       aRetorno[1][1] :=  .T. 
       aRetorno[1][2] := SG1->(G1_COD)
   endif
   RestArea( aAreaSG1 )
   RestArea( aArea )
return( aRetorno )  


User Function DesAgs(cCdDes)
Local cArqPdf:= cDiretPDFImg + cCdDes + ".pdf"
Local cArqJpg:= cDiretGrvImg + cCdDes + ".png"
Local cWorkDir := "C:\leef\"
Local lRetLF := .F.
Local kk := 0
Private lfcWorkDir := ""
    // PASTA DE TRABALHO
	If !ExistDir( cWorkDir )
		MakeDir( cWorkDir )
		MakeDir( cWorkDir +  "imagens\" )
	else	
		If !ExistDir( cWorkDir +  "imagens\")
    		MakeDir( cWorkDir +  "imagens\" )
		endif
		If !ExistDir( cWorkDir +  "temp\")
    		MakeDir( cWorkDir +  "temp\" )
		endif
	EndIf
	lfcWorkDir := cWorkDir +  "imagens\"
  aRetPDF := u_lfIFile(cArqPdf)  /// função retorno o os arquivos PDF com data e hora +".png"
  if len(aRetPDF)>0   // Proteção caso não tenha o Desenho em PDF
    aPDFs := DIRECTORY(cDiretPDFImg + cCdDes + ".PDF")
	  aRetPNG := DIRECTORY(cDiretGrvImg + left(aPDFs[1][1],(rat(".",aPDFs[1][1])-1)) + "*.png")
	  if len(aRetPNG)>0  // Caso exista um PNG do Produto irá comparar PNG x PDF (Data e Hora) 
	    For kk:=1 to  len(aRetPNG)
  			if !(alltrim(aRetPNG[kk][1])=alltrim(aRetPDF[1])) // Caso Seja Diferente irá deletear o arquivo PNG
	  			// DELETAR O PNG
		  		//	conout('#LEEF# TENTANDO EXCLUIR o desenho antigo, ' + alltrim(cDiretGrvImg + aRetPNG[kk][1])  )
			  	If FERASE(alltrim(cDiretGrvImg + aRetPNG[kk][1])) == -1
				  	// MsgStop('Falha na  exclusão do desenho antigo, ' + alltrim(cDiretGrvImg + aRetPNG[kk][1]) + chr(13)+chr(10) + " Feche e prosiga " )
					  conout('#LEEF# Falha na  exclusão do desenho antigo, ' + alltrim(cDiretGrvImg + aRetPNG[kk][1])  )
				  else
  			    conout('#LEEF# EXCLUIDO !!! o desenho antigo, ' + alltrim(cDiretGrvImg + aRetPNG[kk][1])  )				
				  Endif
			  endif
		  Next
	  endif
	  cArqJpg:= cDiretGrvImg +  aRetPDF[1]
  else
    xMsgNE:="Não Encontrado Desenho em PDF "	
    conout('#LEEF#NAO ACHO OS PDF - PEGANDO A IMAGEM DA PASTA ' + cDiretGrvImg + cCdDes + '*.png' )				
    aRetPNG := DIRECTORY(cDiretGrvImg + cCdDes + "*.png")
	  if len(aRetPNG)>0  // Caso exista um PNG do Produto irá comparar PNG x PDF (Data e Hora) 
	    cArqJpg:= cDiretGrvImg + alltrim(aRetPNG[1][1])
	    conout('#LEEF# cArqJpg = ' + cArqJpg )				
    endif 
  endif 
  if !(File(cArqJpg))
    if file(subs(cArqJpg,1,(len(cArqJpg)-4))+"-0.PNG")
      cArqJpg:= subs(cArqJpg,1,(len(cArqJpg)-4))+"-0.PNG"
		endif
  endif
  /* ################# FIM DA CHECAGEM ENTRE PDF E PNG ############# */
  if !(File(cArqJpg)) 
    if File(cArqPdf) .and. len(aRetPDF)>0
	    cNArqJpg := lfcWorkDir +  aRetPDF[1]
			lRetLF:=U_pdf2png(cArqPdf,@cNArqJpg,0,"")
     	conout('#LEEF# Aguardando o PNG Primeira Vez com')
     	aRetPNG := DIRECTORY(cNArqJpg)
	 		if len(aRetPNG)>0  // Caso exista um PNG do Produto irá comparar PNG x PDF (Data e Hora) 
	    	conout('#LEEF# retorno apos criação do PNG com tamanho ' + str(aRetPNG[1,2]) )
			endif	 
			aTamJpg:= U_LFTImg(cNArqJpg)  // U_LFTImg(cArqJpg)
			nGrausRot:=0
			lRotaciona:=.F.
			if aTamJpg[2]>aTamJpg[1]
			  lRotaciona:=.T.
			  nGrausRot:=270
			endif
			nAltPDF:=aTamJpg[1]
			nLarPDF:=aTamJpg[2]
			xAltPdf:=iif(lRotaciona,"nLarPDF","nAltPdf")
			xLarPdf:=iif(lRotaciona,"nAltPdf","nLarPDF")
			cDimens:= alltrim(str(&xLarpdf))+"x"+alltrim(str(&xALtpdf))
     	conout('#LEEF# Crio o PNG Primeira Vez  com: cDimens = '+cDimens)
			nLimiLar := 2100
			if &xLarpdf>nLimiLar
			  nProp:=(nLimiLar/&xLarPdf)
			  nAltPdf:=int(&xAltPdf*nProp)
			  nLarPDF:=nLimiLar
			  cDimens:= alltrim(str(nLarPDF))+"x"+alltrim(str(nAltPDF))
			endif
			nLimiAlt:=2700
			if nAltPdf > nLimiAlt
			   nProp:=(nLimiAlt/nAltPdf)
			   nLarPDF:=int(nLarPDF*nProp)
			   nAltPDF:=nLimiAlt
			   cDimens:= alltrim(str(nLarPDF))+"x"+alltrim(str(nAltPDF))
			endif
     	// conout('#LEEF# Crio o PNG Segunda VEZ com: cDimens = '+cDimens)
     	cNArqJpg := lfcWorkDir +  aRetPDF[1]
     	lRetLF:=U_pdf2png(cArqPdf,@cNArqJpg,nGrausRot,""/*cDimens*/)
      CpyT2S(cNArqJpg , left(alltrim(cDiretGrvImg),Len(Alltrim(cDiretGrvImg))-1) )
      cArqJpg := cNArqJpg 	// Retirar . tem que tratar o "-0"			
    endif
  else
	 	nAltPDF:=2700
	 	nLarPDF:=1908
	 	lRetLF:= .T.
	Endif
  if !(upper(left(cArqJpg,1))$"ABCDEFGHIJKLMNOPQRSTUVXZWY")
      aArqJpg:=DIRECTORY(cArqJpg)
      if len(aArqJpg)>0
        if aArqJpg[1][2]> 999999
          //Alert(cArqJpg+ ' com Tam: '+ str(aArqJpg[1][2]))
          bOk := CpyS2T( cArqJpg, "C:\TEMP" )
          if bOk
            cArqJpg :="C:\TEMP\"+aArqJpg[1][1]
            //Alert(cArqJpg+ ' New Tam: '+ str(aArqJpg[1][2]))
          else
            Alert( 'Problemas ao Copiar Imagem com mais de 1MB para o terminal')
          endif  
        endif
      else 
        // Alert("Imagem sem Caminho Absoluto e não foi possivel ver o Tamanho."+CRLF+cArqJpg)
        cArqJpg := ""   
      endif
  EndIf
Return({cArqJpg,nAltPDF,nLarPDF,lRetLF})
