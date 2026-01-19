#include "protheus.ch"
//{IX} ================================================================================
//{IX} 000004 = User function pdf2png(cNomPDF, cNomJPG,nRotGrd,xcDimens)   //  Função que gera JPG a partir de um PDF, Informar caminho completo no nome dos arquivos.
//{IX} ================================================================================
/*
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
      return(lRet)
   endif
   cPCmd := " -density 300 "+iif(cDimens<>"","-resize "+alltrim(cDimens)," ")+ " " + cNomPDF + " -quality 80 " +iif(nRotGrd>0,"-rotate "+alltrim(str(nRotGrd))+" "," ")+ cNomJPG
   wrun:=cLCmd + cPCmd
   conout("#LEEF# leefpdf2png.PRW - Func ped2png wrun = " + wrun )
   waitrun(wrun ,0)
   if (file(cNomJPG))
      lRet:=.T.
  else
      if file(subs(cNomJPG,1,(len(cNomJPG)-4))+"-0.PNG")
         xcNomJPG := subs(cNomJPG,1,(len(cNomJPG)-4))+"-0.PNG"
         cNomJPG := subs(cNomJPG,1,(len(cNomJPG)-4))+"-0.PNG"
        lRet := .T.
      endif      
   endif
   return(lRet)
  */ 
   User function pdf2png(cNomPDF, cNomJPG,nRotGrd,xcDimens)   //  Função que gera PNG a partir de um PDF, Informar caminho completo no nome dos arquivos.
   local lRet       := .F.
   Local cPCmd      := ""
   Local cDimens    := alltrim(xcDimens)
   Local lLF_CVTPATH := iif(GetNewPar("LF_CVTPATH", "") = "", .F. , .T.)
   Local cPathImgMgk:=  iif(lLF_CVTPATH , GetMV("LF_CVTPATH"),"C:\PROGRA~1\IMAGEM~1.9-Q\") 
   local cLCmd      := alltrim(cPathImgMgk) + "convert.exe "
   // NECESSARIO INSTALAÃ‡ÃƒO DOS PROGRAMAS(free) externos: ImageMagick e Ghostscript
   // - GhostScript 
   // - ImageMagick 
   //ALERT("PASSOU NO PDF@PNG ")
   if cDimens = '0x0'
      cDimens := ''
   endif 
   lExistConvert:=iif(File(cLCmd),.T.,.F.)
   if !lExistConvert
      conout("#LEEF pdf2png# NAO EXISE O CONVERT" )
      // return(lRet)
   endif
   cPCmd := " -density 300 "+iif(cDimens<>"","-resize "+alltrim(cDimens)," ")+ " " + cNomPDF + " -quality 80 " +iif(nRotGrd>0,"-rotate "+alltrim(str(nRotGrd))+" "," ")+ cNomJPG
   wrun:=cLCmd + cPCmd
   //Alert("#LEEF# leefpdf2png.PRW - Func ped2png wrun = " + wrun )
   memowrit("C:\temp\wrun.txt",wrun)
   conout("#LEEF pdf2png#  Rodando ... " +  wrun )
   waitrun(wrun ,0)
  // WaitRunSrv( wrun  , .T. , 'C:\' )
    conout("#LEEF pdf2png#  Aguardando 10 Segundos  ... " +  wrun )
//    Sleep(10000)
   if (file(cNomJPG))
      conout("#LEEF pdf2png# acho o cNomJPG " + cNomJPG )
      lRet := .T.
   else
      conout("#LEEF pdf2png# NAO ENCONTROU acho o cNomJPG " + cNomJPG )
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
  
