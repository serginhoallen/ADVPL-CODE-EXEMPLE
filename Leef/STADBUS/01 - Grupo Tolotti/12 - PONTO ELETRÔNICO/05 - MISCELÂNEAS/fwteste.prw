//{IX} ================================================================================
//{IX} 000014 = User Function FWTst
//{IX} 000045 = static function Imprime
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "HEADERGD.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#include 'topconn.ch'
#Include 'FWMVCDef.ch'
User Function FWTeste
   Private lnegrito   := .F.
   Private nColIni    := 0
   Private nLIni      := 0
   Private nNumCol    := 0
   Private nNumLin    := 0
   Private nSAltoCol  := 0
   Private nSAltoLin  := 0
   Private nTamFon    := 0
   SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oSay7","oCBox1","oGet1","oGet2","oGet3")
   SetPrvt("oGet5","oGet6","oGet7","oBtn1","oBtn2")
   oDlg1      := MSDialog():New( 092,232,459,603,"FWMSPRINTER",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 016,020,{||"Linha Inicial"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 028,020,{||"Numero de Linhas"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3      := TSay():New( 040,020,{||"Salto Linha"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay4      := TSay():New( 088,020,{||"Tamanho Fonte "},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay5      := TSay():New( 052,020,{||"Coluna Inicial"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay6      := TSay():New( 064,020,{||"Numero de Colunas"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay7      := TSay():New( 076,020,{||"Salto Coluna"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   //oCBox1     := TCheckBox():New( 108,020,"Negrito",{|u| If(PCount()>0,lnegrito:=u,lnegrito)},oDlg1,048,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oGet1      := TGet():New( 016,064,{|u| If(PCount()>0,nLIni:=u,nLIni)},oDlg1,060,008,'9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nLIni",,)
   oGet2      := TGet():New( 028,064,{|u| If(PCount()>0,nNumLin:=u,nNumLin)},oDlg1,060,008,'9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nNumLin",,)
   //oGet3      := TGet():New( 040,064,{|u| If(PCount()>0,nSAltoLin:=u,nSAltoLin)},oDlg1,060,008,'9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nSAltoLin",,)
   oGet4      := TGet():New( 052,064,{|u| If(PCount()>0,nColIni:=u,nColIni)},oDlg1,060,008,'9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nColIni",,)
   oGet5      := TGet():New( 064,064,{|u| If(PCount()>0,nNumCol:=u,nNumCol)},oDlg1,060,008,'9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nNumCol",,)
   //oGet6      := TGet():New( 076,064,{|u| If(PCount()>0,nSAltoCol:=u,nSAltoCol)},oDlg1,060,008,'9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nSAltoCol",,)
   oGet7      := TGet():New( 088,064,{|u| If(PCount()>0,nTamFon:=u,nTamFon)},oDlg1,060,008,'99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nTamFon",,)
   oBtn1      := TButton():New( 136,028,"Imprime",oDlg1,{||Imprime()},037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 136,080,"Fecha",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
Return
static function Imprime
   Private lAdjustToLegacy:= .F.
   Private lDisableSetup  := .T.
   Private lRaw           := .F.
   Private lViewPDF       := .T.
   Private cFilePrint     := ""
   Private cPathInServer  := "c:\temp"
   Private cArquivo       := "Fonte_"+padl(nTamFon,2,"0")+if(lNegrito,"N","")+".REL"
   oFonte  := TFont():New("Courier New",nTamFon,nTamFon,,lNegrito,,,,.T.,.F.)
   oPrint := FWMSPrinter():New(cArquivo  ,IMP_PDF  ,lAdjustToLegacy  , cPathInServer , lDisableSetup)
   oPrint:SetResolution(72)
   oPrint:SetLandscape()
   oPrint:SetPaperSize(9)
   oPrint:SetMargin(1,1,1,1)
   oPrint:cPathPDF := cPathInServer+"\"
   oPrint:StartPage()
   l:=nLIni
   c:=nColIni
   maxl:=l+nNumLin
   maxc:=c+nNumCol
   lq:=int(maxl/2)
   cq:=int(maxc/2)
   // linhas horizontais 
   do while l<=maxl
      oPrint:Line(l,000 ,l , 3000 )   
      oPrint:Say(l,000, padl(l,4,'0'),oFonte) 
      l:=l+nTamFon
   enddo
   // linhas verticais
   l:=nLIni
   c:=nColIni
   maxl:=l+nNumLin
   maxc:=c+nNumCol
   l:=020
   do while c<=maxc
      oPrint:Line(000,c ,6000, c )  
      oPrint:Say(l,c, padl(c,4,'0'),oFonte) 
      c:=c+nTamFon
      l:=l+nTamFon
      if l>500
         l:=020
      endif   
   enddo
   oPrint:Preview()
   FreeObj(oPrint)
   oPrint := Nil
return
