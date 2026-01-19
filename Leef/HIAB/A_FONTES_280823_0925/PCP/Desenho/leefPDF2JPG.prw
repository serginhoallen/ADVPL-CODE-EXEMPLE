//{IX} ================================================================================
//{IX} 000004 = User function pdf2png(cNomPDF, cNomJPG,nRotGrd,xcDimens)   //  Função que gera JPG a partir de um PDF, Informar caminho completo no nome dos arquivos.
//{IX} ================================================================================
User function pdf2png(cNomPDF, cNomJPG,nRotGrd,xcDimens)   //  Função que gera PNG a partir de um PDF, Informar caminho completo no nome dos arquivos.
   local lRet       := .F.
   Local cPCmd      := ""
   Local cDimens    := alltrim(xcDimens)
   Local lLF_CVTPATH := iif(GetNewPar("LF_CVTPATH", "") = "", .F. , .T.)
   Local cPathImgMgk:= iif(lLF_CVTPATH , GetMV("LF_CVTPATH"),"C:\PROGRA~1\IMAGEM~1.9-Q\") 
   local cLCmd      := alltrim(cPathImgMgk) + "convert.exe "
   // NECESSARIO INSTALAÃ‡ÃƒO DOS PROGRAMAS(free) externos: ImageMagick e Ghostscript
   // - GhostScript 
   // - ImageMagick 
   lExistConvert:=iif(File(cLCmd),.T.,.F.)
   if !lExistConvert
      conout("#LEEF# NAO EXISE O CONVERT" )
      // return(lRet)
   endif
   cPCmd := " -density 300 "+iif(cDimens<>"","-resize "+alltrim(cDimens)," ")+ " " + cNomPDF + " -quality 80 " +iif(nRotGrd>0,"-rotate "+alltrim(str(nRotGrd))+" "," ")+ cNomJPG
   wrun:=cLCmd + cPCmd
   conout("#LEEF# leefpdf2png.PRW - Func ped2png wrun = " + wrun )
   // waitrun(wrun ,0)
   WaitRunSrv( wrun  , .T. , cPathImgMgk )
   if (file(cNomJPG))
      lRet := .T.
   else
      //Alert("Vendo imagem "+subs(cNomJPG,1,(len(cNomJPG)-4))+"-0.PNG" )
      if file(subs(cNomJPG,1,(len(cNomJPG)-4))+"-0.PNG")
         xcNomJPG := subs(cNomJPG,1,(len(cNomJPG)-4))+"-0.PNG"
//        nStatus1 := frename(xcNomJPG , cNomJPG)
 //       IF nStatus1 == -1
   //     	conout('#LEEF# frename - Falha na operação 1 : FError '+str(ferror(),4))
            cNomJPG := subs(cNomJPG,1,(len(cNomJPG)-4))+"-0.PNG"
        //Endif
        lRet := .T.
      endif
   endif
   return(lRet)
  
   
