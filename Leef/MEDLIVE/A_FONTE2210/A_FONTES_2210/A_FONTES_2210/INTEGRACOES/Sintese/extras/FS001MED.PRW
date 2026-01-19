//{IX} ================================================================================
//{IX} 000040 = User Function LFDPMMS(oWSSNT,cNote,cB1MCODF)  // Leef Function De Para Marcas Medlive Sintese
//{IX} 000088 = Static Function Sair()
//{IX} 000092 = Static Function letradig(cVarBs)
//{IX} 000096 = static function LFHeadOrd(oList, aArray, nColClick,lLeg)
//{IX} 000114 = Static Function Vincula(oWSSNT,cB1MCODF)
//{IX} 000211 = Static Function Btvincu(oWSSNT,cB1MCODF)
//{IX} 000305 = Static Function fKeyPress(oObjeto, cTextoComp, nKey,o4Refres,aArrayT,nColPos)
//{IX} 000317 = user Function DP_M3S(cHMNom,oHMREF,oHMREF1)
//{IX} 000329 = Static Function  LOADMRC(oHashVar,cArqPath,lInv,oHashInv)
//{IX} 000362 = Static Function LerMarca(oSay)
//{IX} 000401 = User Function LFMDPMMS(oWSSNT,cNote,cB1MCODF)  // Leef Function De Para Marcas Medlive Sintese
//{IX} 000476 = Static Function LFChgLn(oLB1,aMrc,oLB2,aDPr,oLB3,aArrM,nGrid)
//{IX} 000536 = Static Function CriaNote
//{IX} 000543 = Static Function Tab2Arr(cTabAlias,cCampos,nOrder)
//{IX} 000584 = user Function U_LFNEWW()  // Leef Function De Para Marcas Medlive Sintese
//{IX} ================================================================================
#include "TOTVS.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'Fileio.ch'
Static cArqMaRCS   := '\ACOTACAO\sintese_m.csv'
Static cArqDPMRC   := '\ACOTACAO\DP_MARCA_M2S.CSV'
// Alinhamento do método addInLayout
#define LAYOUT_ALIGN_LEFT     1
#define LAYOUT_ALIGN_RIGHT    2
#define LAYOUT_ALIGN_HCENTER  4
#define LAYOUT_ALIGN_TOP      32
#define LAYOUT_ALIGN_BOTTOM   64
#define LAYOUT_ALIGN_VCENTER  128
// Alinhamento para preenchimento dos componentes no TLinearLayout
#define LAYOUT_LINEAR_L2R 0 // LEFT TO RIGHT
#define LAYOUT_LINEAR_R2L 1 // RIGHT TO LEFT
#define LAYOUT_LINEAR_T2B 2 // TOP TO BOTTOM
#define LAYOUT_LINEAR_B2T 3 // BOTTOM TO TOP
Static cNomeB2Bws := "SINTESE"
//****************************************************
User Function LFDPMMS(oWSSNT,cNote,cB1MCODF)  // Leef Function De Para Marcas Medlive Sintese
   Local aAreaAtu := Getarea()
   Local bBlock := {||}
   Local bBlkVnc := {||}
   local lretVin := .F.
   Private oOk   := LoadBitmap(GetResources(), "BR_VERDE")
   Private oNo   := LoadBitmap(GetResources(), "BR_VERMELHO")
   Private cCdMarca  := ''
   Private cVarBs    := space(20)
   Private cSayInfo :='20'
   Private oFont1  := TFont():New( "Calibri",0,16,,.T.,0,,700,.T.,.F.,,,,,, )
   Private oFont2  := TFont():New( "Arial",0,24,,.T.,,,,.F.,.F.,,,,,, )
   Private aDePara  := {}
   Private aMarcaS  := {{"","",.F.}}
   Private aMarcaA  := {{"",""}}
   SetPrvt("oDlg1","oSay1","oSemDPM","oSay2","oSay3","oLBox1","oLBox2","oGet1","oBtn2","oBtn3")
   lRet := oHashMed:List(aMarcaS)
   lRet := oHashSin:List(aMarcaA)
   bBlock := {| x | cCdMarca := '',oHashSin:Get(alltrim(x[2]),cCdMarca),aadd(aDePara,{x[1],x[2],cCdMarca}) }
   AEval( aMarcaS, bBlock )
   asort(aDePara,,,{|a,b| a[1]<b[1]})
   asort(aMarcaA,,,{|a,b| a[2]<b[2]})
   aMarcaS := {}
   bBlock := {| x | cCdMarca := '',oHashDPS:Get(alltrim(x[1]),cCdMarca),aadd(aMarcaS,{(Empty(cCdMarca)),x[1],x[2]}) }
   AEval( aMarcaA, bBlock )
   oDlg1      := MSDialog():New( 097,389,597,1078,"Marcas Medlive x Sintese",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 046,009,{||"Marcas Síntese"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,128,008)
   oSemDPM    := TSay():New( 004,141,{||cNote},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,184,036)
   oSay2      := TSay():New( 046,141,{||"Vinculo Marcas Medlive x Síntese"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,190,010)
   oSay3      := TSay():New( 008,008,{||"Buscar Marca"},oDlg1,,oFont2,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,013)
   bBlkVnc := {|| iif(FWAlertNoYes(cNote + CRLF + "Deseja executar o vínculo destas Marcas ?"  , 'Vínculo de Marcas  Portal Síntese'),{|| lretVin:=Vincula(@oWSSNT,cB1MCODF),iif(lretVin,Sair(),lretVin:=.f.)} , cVarbs :=space(20) ) }
   @ 056,009 LISTBOX oLBox1 FIELDS HEADER "DP","Codigo","Marca" SIZE 128,179 PIXEL OF oDlg1
   oLBox1:SetArray(aMarcas)
   oLBox1:bLine := { || { If(aMarcas[oLBox1:nAt,01],oOk,oNo) , aMarcas[oLBox1:nAt,02], aMarcas[oLBox1:nAt,03]}}
   oLBox1:bLDblClick := bBlkVnc
   @ 056,141 LISTBOX oLBox2 FIELDS HEADER  "Cod.Marca Medlive","Cod.Marca Síntese","Marca" SIZE 191,180 PIXEL OF oDlg1
   oLBox2:SetArray(aDePara)
   oLBox2:bLine   := { || { aDePara[oLBox2:nAt,01], aDePara[oLBox2:nAt,02] ,aDePara[oLBox2:nAt,03]} }
   //oLBox2:bLDblClick  := {|| Alert('DblClick De-Para Medlive/Sintese ' + cValtochar(oLBox2:nAt)) }
   oLBox2:bHeaderClick := {|x,y| LFHeadOrd(@oLBox2, @aDePara, y) }
   oGet1         := TGet():New( 024,009,{|u| If(PCount()>0,cVarBs:=u,cVarBs)}       ,oDlg1     ,064  ,013  ,'@!',  /*bValid*/,CLR_BLACK              , CLR_WHITE             ,          ,             ,             ,.T.           ,""           ,             ,          ,.F.          ,.F.          ,{|| },.F.              ,.F.               ,""     ,"cVarBs"             ,             ,             ,             , .F.               ,                  )
   oGet1:bGetKey    := {|self, cText, nKey| fKeyPress(self, cText, nKey,@oLBox1,@aMarcas,3)}
   oBtn2         := TButton():New( 024,081,"Sair",oDlg1,{|| Sair()},056,017,,,,.T.,,"",,,,.F. )
   oBtn3         := TButton():New( 004,081,"Vincular",oDlg1,{|| lretVin:=Vincula(@oWSSNT,cB1MCODF),cVarbs :=space(20),iif(lretVin,Sair(),FWAlertWarning('Problemas ao gerar o vínculo','Vínculo de Marcas  Portal Síntese'))},056,016,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
   Restarea(aAreaAtu)
Return
//****************************************************
Static Function Sair()
   oDlg1:END()
Return( NIL )
//****************************************************
Static Function letradig(cVarBs)
   Alert('digitado: ' + cVarBs)
return
//****************************************************
static function LFHeadOrd(oList, aArray, nColClick,lLeg)
   Static nColAnt
   DEFAULT lLeg := .F.
   if nColAnt == nil
      nColAnt := 0
   endif
   if  lLeg
      if nColClick == 0
         return
      endif
   endif
   if nColAnt <> nColClick
      Asort(aArray,,, { |x,y| x[nColClick] < y[nColClick] }) //Ordena o array
      oList:Refresh()
      nColAnt := nColClick
   endif
Return
//****************************************************
Static Function Vincula(oWSSNT,cB1MCODF)
   Local cCdMSin  := aMarcas[oLBox1:nAt,02]
   // Local cDsMarc  := aMarcas[oLBox1:nAt,02]
   Local cCdMarca  := ''
   Local lOpOk  := .T.
   Local cTXTDPM  := ''
   Local oFile := Nil
   Local cRetTxt := ''
   oHashDPS:Get(cCdMSin,cCdMarca)
   if !(empty(cCdMarca))
      cCdMarca:= cCdMarca + ' - ' + alltrim(fBuscaCPO("SA2",1,xFilial("SA2") + PADR( cCdMarca, TamSX3( "B1_MCODF" )[1], "" ),"A2_NREDUZ"))
      lOpOk:=FWAlertNoYes('Deseja criar mais um vínculo neste código de marca da Sintese ?'+CRLF+'Será Adicionado mais ums Marca da Medlive a este código da Síntese.'+ CRLF + 'Cod. Marca Sintes: ' + cCdMSin  + CRLF +'Cod. Marca Medlive: ' + cCdMarca , " Marca da Síntese Já Existe." )
   endif
   if lOpOk
      oFile := FwFileReader():New(cArqDPMRC) // CAMINHO ABAIXO DO ROOTPATH
      lErr:=.T.
      nTenta:=0
      While lErr
         if nTenta > 20
            exit
         endif
         lErr := (!(oFile:Open(FO_READ)))
         nTenta ++
         sleep(500)
      enddo
      if lErr
         FWAlertWarning("Não foi possível abrir o arquivo  " +cArqDPMRC, "Leef - LOADMRC() ")
         lOpOk := .F.
      else
         cTXTDPM := oFile:FullRead()
      endif
      oFile:Close()
      FREEOBJ( oFile )
      oFile := Nil
      if len(cTXTDPM) > 0 .and. lOpOk
         cTxtGRv:= cTXTDPM + CRLF + cB1MCODF +';' + cCdMSin
         cPathArq:= left(cArqDPMRC,rat('\',cArqDPMRC))
         cNomeArq:= right( cArqDPMRC, (len(cArqDPMRC)-rat('\',cArqDPMRC)))
         cNmCopi:= 'Copy_'+ Fwtimestamp(1)+'_' + cNomeArq
         cBkpDPM:=  cPathArq  + cNmCopi
         __COPYFILE( cArqDPMRC, 'C:\TEMP\'  + cNmCopi)
         __COPYFILE( cArqDPMRC, cPathArq  + cNmCopi)
         if File(cArqDPMRC)
            nTenta := 0
            while nTenta < 21
               sleep(300)
               FErase(cArqDPMRC)
               if (nVarErr:=Ferror()) >= 0
                  nTenta := 21
                  exit
               endif
               nTenta ++
            enddo
            if File(cArqDPMRC)
               cRetTxt = U_FCodErr(nVarErr)
               lOpOk := .F.
            endif
         endif
         if !(File(cArqDPMRC))
            oFile:=FWFileWriter():New(cArqDPMRC, .T.,20480)
            If oFile:Exists()
               oFile:Erase()
               If oFile:Exists()
                  lOpOk := .F.
               endif
            endif
            If  oFile:Create()
               oFile:Write(cTxtGRv)
            endif
            IF (nVarErr:=Ferror()) <> 0
               cRetTxt := U_FCodErr(nVarErr)
            ENDIF
            oFile:Close()
            FREEOBJ( oFile )
         ENDIF
         // Case não crie ,retronar a copia
         if !(file(cArqDPMRC))
            lOpOk  := .F.
            __COPYFILE( cPathArq  + cNmCopi,cArqDPMRC)
         endif
      endif
      if lOpOk
         oHashMed:Set(cB1MCODF,cCdMSin)
         oWSSNT:oHaMDpM:=oHashMed
         cCdMarca:=''
         oHashSin:Get(cCdMSin,cCdMarca)
         oHashDPS:Set(cCdMSin,cB1MCODF)
         oWSSNT:oHaMDpS:=oHashDPS
         aadd(aDePara,{cB1MCODF,cCdMSin,cCdMarca})
         oLBox2:Refresh()
      endif
      if !(lOpOk)
         FWAlertInfo(cRetTxt,"Problemas com arquivo De-Para")
      endif
   endif
return(lOpOk)
//****************************************************
Static Function Btvincu(oWSSNT,cB1MCODF)
   Local cCdMSin  := aMarcas[oLBox1:nAt,02]
   Local cCdMarca  := ''
   Local lOpOk  := .T.
   Local cTXTDPM  := ''
   Local oFile := Nil
   Local cRetTxt := ''
   oHashDPS:Get(cCdMSin,cCdMarca)
   if !(empty(cCdMarca))
      cCdMarca:= cCdMarca + ' - ' + alltrim(fBuscaCPO("SA2",1,xFilial("SA2") + PADR( cCdMarca, TamSX3( "B1_MCODF" )[1], "" ),"A2_NREDUZ"))
      lOpOk:=FWAlertNoYes('Deseja criar mais um vínculo neste código de marca da Sintese ?'+CRLF+'Será Adicionado mais ums Marca da Medlive a este código da Síntese.'+ CRLF + 'Cod. Marca Sintes: ' + cCdMSin  + CRLF +'Cod. Marca Medlive: ' + cCdMarca , " Marca da Síntese Já Existe." )
   endif
   if lOpOk
      oFile := FwFileReader():New(cArqDPMRC) // CAMINHO ABAIXO DO ROOTPATH
      lErr:=.T.
      nTenta:=0
      While lErr
         if nTenta > 20
            exit
         endif
         lErr := (!(oFile:Open(FO_READ)))
         nTenta ++
         sleep(500)
      enddo
      if lErr
         FWAlertWarning("Não foi possível abrir o arquivo  " +cArqDPMRC, "Leef - LOADMRC() ")
         lOpOk := .F.
      else
         cTXTDPM := oFile:FullRead()
      endif
      oFile:Close()
      FREEOBJ( oFile )
      oFile := Nil
      if len(cTXTDPM) > 0 .and. lOpOk
         cTxtGRv:= cTXTDPM + CRLF + cB1MCODF +';' + cCdMSin
         cPathArq:= left(cArqDPMRC,rat('\',cArqDPMRC))
         cNomeArq:= right( cArqDPMRC, (len(cArqDPMRC)-rat('\',cArqDPMRC)))
         cNmCopi:= 'Copy_'+ Fwtimestamp(1)+'_' + cNomeArq
         cBkpDPM:=  cPathArq  + cNmCopi
         __COPYFILE( cArqDPMRC, 'C:\TEMP\'  + cNmCopi)
         __COPYFILE( cArqDPMRC, cPathArq  + cNmCopi)
         if File(cArqDPMRC)
            nTenta := 0
            while nTenta < 21
               sleep(300)
               FErase(cArqDPMRC)
               if (nVarErr:=Ferror()) >= 0
                  nTenta := 21
                  exit
               endif
               nTenta ++
            enddo
            if File(cArqDPMRC)
               cRetTxt = U_FCodErr(nVarErr)
               lOpOk := .F.
            endif
         endif
         if !(File(cArqDPMRC))
            oFile:=FWFileWriter():New(cArqDPMRC, .T.,20480)
            If oFile:Exists()
               oFile:Erase()
               If oFile:Exists()
                  lOpOk := .F.
               endif
            endif
            If  oFile:Create()
               oFile:Write(cTxtGRv)
            endif
            IF (nVarErr:=Ferror()) <> 0
               cRetTxt := U_FCodErr(nVarErr)
            ENDIF
            oFile:Close()
            FREEOBJ( oFile )
         ENDIF
         // Case não crie ,retronar a copia
         if !(file(cArqDPMRC))
            lOpOk  := .F.
            __COPYFILE( cPathArq  + cNmCopi,cArqDPMRC)
         endif
      endif
      if lOpOk
         oHashMed:Set(cB1MCODF,cCdMSin)
         cCdMarca:=''
         oHashSin:Get(cCdMSin,cCdMarca)
         oHashDPS:Set(cCdMSin,cB1MCODF)
         aadd(aDePara,{cB1MCODF,cCdMSin,cCdMarca})
         oLBox2:Refresh()
      endif
      if !(lOpOk)
         FWAlertInfo(cRetTxt,"Problemas com arquivo De-Para")
      endif
   endif
return(lOpOk)
//****************************************************
Static Function fKeyPress(oObjeto, cTextoComp, nKey,o4Refres,aArrayT,nColPos)
   Local cTexDigit := Alltrim(cTextoComp)
   Local nTamDigit := Len(cTexDigit)
   if nTamDigit > 0
      nPos := ASCAN(aArrayT, {|x| left(alltrim(x[nColPos]),nTamDigit) == cTexDigit} )
      if nPos >0
         o4Refres:GoPosition(nPos)
         o4Refres:Refresh()
      endif
   endif
Return
//****************************************************
user Function DP_M3S(cHMNom,oHMREF,oHMREF1)
   Local lInv  := .F.
   Local cFile := ''
   Default oHMREF1 := Nil
   lInv := !(oHMREF1 == Nil)
   cFile:= iif(cHMNom == "oHashSin" , cArqMaRCS ,cArqDPMRC)
   if !(File(cFile))
      FWAlertInfo("Arquivo e De-Para Não Encontrado", "Marcas De-Para")
      return
   endif
   LOADMRC(@oHMREF,cFile,lInv,@oHMREF1)
return
Static Function  LOADMRC(oHashVar,cArqPath,lInv,oHashInv)
   Local lErr  := .T.
   Local oFile  := Nil
   Local aTmpArr  := {}
   Local nTenta   := 0
   oFile := FwFileReader():New(cArqPath)
   While lErr
      if nTenta > 20
         exit
      endif
      lErr := (!(oFile:Open(FO_READ)))
      nTenta ++
      sleep(500)
   enddo
   if lErr
      FWAlertWarning("Problemas ao abrir o arquivo : " +cArqDPMRC, "Leef - LOADMRC()")
   else
      Do While oFile:Hasline()
         cLine := oFile:GetLine()
         aTmpArr:=StrToKarr( cLine , ";" )
         if len(aTmpArr) == 2
            oHashVar:Set(aTmpArr[1],aTmpArr[2])
            if lInv
               oHashInv:Set(aTmpArr[2],aTmpArr[1])
            endif
         endif
      End Do
   endif
   oFile:close()
   FreeObj(oFile)
   oFile := Nil
Return
//****************************************************
Static Function LerMarca(oSay)
   Local bBlock := {||}
   oSay:SetText("Acessando Arquivos... ")
   if oHashSin == Nil
      oHashSin  := tHashMap():New()
      oHashMed  := tHashMap():New()
      oHashDPS  := tHashMap():New()
      oSay:SetText("Lendo as Marcas da Síntese ... ")
      U_DP_M3S('oHashSin',@oHashSin)
      oSay:SetText("Lendo o De-Para MMediLive x Sintese ... ")
      U_DP_M3S('oHashMed',@oHashMed,@oHashDPS)
   endif
   aSA2Area:=Getarea()
   oSay:SetText("Lendo as Marcas da MediLive ... ")
   DBSELECTAREA( "SA2" )
   SA2->(DbSetorder(2))
   SA2->(DbGotop())
   SA2->(DBSeek(FWxFilial("SA2")))
   bBloco    := {|x|  aadd(aX_Arr,{alltrim(SA2->A2_COD),Alltrim(SA2->A2_NREDUZ)})}
   bEnquanto := {|| FWxFilial("SA2") == cFilSA2 }
   DbEval(bBloco, ,bEnquanto)
   Restarea(aSA2Area)
   oSay:SetText("Acionando Array do Browser das Marcas da MediLive ... ")
   bBlock := {| x |cCdMarca := '',oHashMed:Get(alltrim(x[1]),cCdMarca),aadd(aArrMrcM,{(Empty(cCdMarca)),x[1],x[2]}) }
   AEval( AX_ARR, bBlock )
   oSay:SetText("Acionando Array do Browser das Marcas (De-Para) ... ")
   aX_Arr   := {}
   lRet := oHashMed:List(aX_Arr)
   bBlock := {| x | cCdMarca := '',oHashSin:Get(alltrim(x[2]),cCdMarca),aadd(aDePara,{x[1],x[2],cCdMarca}) }
   AEval( aX_Arr, bBlock )
   asort(aDePara,,,{|a,b| a[1]<b[1]})
   oSay:SetText("Acionando Array do Browser das Marcas da Sintese ... ")
   aX_Arr := {}
   lRet := oHashSin:List(aX_Arr)
   asort(aX_Arr,,,{|a,b| a[2]<b[2]})
   bBlock := {| x | cCdMarca := '',oHashDPS:Get(alltrim(x[1]),cCdMarca),aadd(aMarcas,{(Empty(cCdMarca)),x[1],x[2]}) }
   AEval( aX_Arr, bBlock )
return
//****************************************************
User Function LFMDPMMS(oWSSNT,cNote,cB1MCODF)  // Leef Function De Para Marcas Medlive Sintese
   Local aAreaAtu := Getarea()
   Default oWSSNT      := Nil
   Default cNote  := ''
   Default cB1MCODF := ''
   Private oSay := Nil
   Private bBlkVnc := {||}
   Private lretVin := .F.
   Private aEmpresa   :=  FWLoadSM0()
   Private cNomFil  := ''
   Private cPrt2Med  := ''
   Private cFilSA2 := FWxFilial("SA2")
   Private oOk   := LoadBitmap(GetResources(), "BR_VERDE")
   Private oNo   := LoadBitmap(GetResources(), "BR_VERMELHO")
   Private cCdMarca  := ''
   Private cVarBs    := space(20)
   Private cSayInfo :='20'
   Private oFont1  := TFont():New( "Calibri",0,16,,.T.,0,,700,.T.,.F.,,,,,, )
   Private oFont2  := TFont():New( "Arial",0,20,,.T.,,,,.F.,.F.,,,,,, )
   Private aDePara  := {}
   Private aMarcas  := {}
   Private aArrMrcM    := {}
   Private aX_Arr   := {}
   Private CVARBMM    := space(20)
   Private oHashSin  := Nil
   Private oHashMed  := Nil
   Private oHashDPS  := Nil
   nPos:= ASCAN(aEmpresa, {|x| alltrim(x[2] ) == cFilAnt} )
   cNomFil:=alltrim(aEmpresa[nPos,7])
   cPrt2Med  := cNomeB2Bws + " x " + cNomFil
   SetPrvt("oDlg1","oSay1","oSay6","oSay2","oSay3","oSay4","oSay5","oLBox1","oLBox2","oBtn2","oBtn3","oLBox3")
   SetPrvt("oGet2","oGet1")
   FWMsgRun( , {|oSay| LerMarca(oSay)  },"Marcas ("+cPrt2Med +") ","Executando leitura do arquivo de Marcas."  )
   oDlg1      := MSDialog():New( 097,386,598,1500,"Marcas "+ cPrt2Med ,,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 046,009,{||cNomeB2Bws},oDlg1,,oFont2,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,128,008)
   oSay6      := TSay():New( 004,150,{||cNote},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,184,036)
   oSay2      := TSay():New( 046,150,{||"Vinculo "+cPrt2Med},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,190,010)
   oSay3      := TSay():New( 008,008,{||"Buscar "},oDlg1,,oFont2,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,013)
   oSay4      := TSay():New( 009,354,{||"Buscar "},oDlg1,,oFont2,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,013)
   oSay5      := TSay():New( 047,354,{||cNomFil},oDlg1,,oFont2,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,128,008)
   // oLBox1        := TListBox():New( 056,009,,,128,180,,oDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,,"",,,,,,, )
   @ 056,009 LISTBOX oLBox1 FIELDS HEADER "DP","Codigo","Marca" SIZE 128,179 PIXEL OF oDlg1
   // oLBox1:aHeaders  := {"DP","Codigo","Marca"}
   // bBlkVnc    := {||  CriaNote(), iif( FWAlertNoYes(cNote + CRLF + "Deseja executar o vínculo destas Marcas ?")  , 'Vínculo de Marcas ' + cPrt2Med ,{|| lretVin:=Vincula(@oWSSNT,aArrMrcM[oLBox3:nAt,01]), iif(lretVin,Sair(),lretVin:=.F.)})}
   oLBox1:SetArray(aMarcas)
   oLBox1:bLine   := { || { If(aMarcas[oLBox1:nAt,01],oOk,oNo) , aMarcas[oLBox1:nAt,02], aMarcas[oLBox1:nAt,03]}}
   oLBox1:bLDblClick  := {||  CriaNote(), iif( FWAlertNoYes(cNote + CRLF + "Deseja executar o vínculo destas Marcas ?")  , 'Vínculo de Marcas ' + cPrt2Med ,{|| lretVin:=Btvincu(aArrMrcM[oLBox3:nAt,02]), iif(lretVin,Sair(),lretVin:=.F.)})}
   oLBox1:bHeaderClick := {|x,y| LFHeadOrd(@oLBox1, @aMarcas, y,.T.) }
   oLBox1:bSeekChange  := {|x,y| LFChgLn(@oLBox1,@aMarcaS,@oLBox2,@aDePara,@oLBox3,@aArrMrcM,1) }
   oGet1         := TGet():New( 024,009,{|u| If(PCount()>0,cVarBs:=u,cVarBs)}       ,oDlg1     ,064  ,013  ,'@!',  /*bValid*/,CLR_BLACK              , CLR_WHITE             ,          ,             ,             ,.T.           ,""           ,             ,          ,.F.          ,.F.          ,{|| },.F.              ,.F.               ,""     ,"cVarBs"             ,             ,             ,             , .F.               ,                  )
   oGet1:bGetKey    := {|self, cText, nKey| fKeyPress(self, cText, nKey,@oLBox1,@aMarcas,3)}
   //oLBox2        := TListBox():New( 056,150,,,191,180,,oDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,,"",,,,,,, )
   @ 056,150 LISTBOX oLBox2 FIELDS HEADER  "Cod.Marca Medlive","Cod.Marca Síntese","Marca" SIZE 191,180 PIXEL OF oDlg1
   // oLBox2:aHeaders  := {"Cod.Marca Medlive","Cod.Marca Síntese","Marca"}
   oLBox2:SetArray(aDePara)
   oLBox2:bLine   := { || { aDePara[oLBox2:nAt,01], aDePara[oLBox2:nAt,02] ,aDePara[oLBox2:nAt,03]} }
   oLBox2:bHeaderClick := {|x,y| LFHeadOrd(@oLBox2, @aDePara, y) }
   oLBox2:bSeekChange  := {|x,y| LFChgLn(@oLBox1,@aMarcaS,@oLBox2,@aDePara,@oLBox3,@aArrMrcM,2) }
   // oLBox3     := TListBox():New( 056,354,,,128,180,,oDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,,"",,,,,,, )
   @ 056,354 LISTBOX oLBox3 FIELDS HEADER  "DP","Codigo","Marca"  SIZE 191,180 PIXEL OF oDlg1
   // oLBox3:aHeaders  := {"DP","Codigo","Marca"}
   oLBox3:SetArray(aArrMrcM)
   oLBox3:bLine   := { || { If(aArrMrcM[oLBox3:nAt,01],oOk,oNo) , aArrMrcM[oLBox3:nAt,02], aArrMrcM[oLBox3:nAt,03]}}
   oLBox3:bHeaderClick := {|x,y| LFHeadOrd(@oLBox3, @aArrMrcM, y,.T.) }
   oLBox3:bSeekChange  := {|x,y| LFChgLn(@oLBox1,@aMarcaS,@oLBox2,@aDePara,@oLBox3,@aArrMrcM,3) }
   oGet2         := TGet():New( 025,354,{|u| If(PCount()>0,cVarBMM:=u,cVarBMM)}       ,oDlg1     ,064  ,008  ,'@!',  /*bValid*/,CLR_BLACK              , CLR_WHITE             ,          ,             ,             ,.T.           ,""           ,             ,          ,.F.          ,.F.          ,{|| },.F.              ,.F.               ,""     ,"cVarBMM"             ,             ,             ,             , .F.               ,                  )
   oGet2:bGetKey    := {|self, cText, nKey| fKeyPress(self, cText, nKey,@oLBox3,@aArrMrcM,3)}
   oBtn2         := TButton():New( 024,081,"Sair",oDlg1,{|| Sair()},056,017,,,,.T.,,"",,,,.F. )
   oBtn3         := TButton():New( 004,081,"Vincular",oDlg1,{|| CriaNote(), iif( FWAlertNoYes(cNote + CRLF + "Deseja executar o vínculo destas Marcas ?")  , 'Vínculo de Marcas ' + cPrt2Med ,{|| lretVin:=Btvincu(aArrMrcM[oLBox3:nAt,02]) , iif(lretVin,Sair(),lretVin:=.F.)} )},056,016,,,,.T.,,"",,,,.F. )
   //lretVin:=Btvincu(aArrMrcM[oLBox3:nAt,02]),cVarbs :=space(20),iif(lretVin,Sair(),FWAlertWarning('Problemas ao gerar o vínculo','Vínculo de Marcas ' + cPrt2Med))},056,016,,,,.T.,,"",,,,.F. )
   oGet1:SetFocus()
   oDlg1:Activate(,,,.T.)
   restarea(aAreaAtu)
Return
//****************************************************
Static Function LFChgLn(oLB1,aMrc,oLB2,aDPr,oLB3,aArrM,nGrid)
   Local lOkDpr := .T.
   default nGrid := 1
   if nGrid == 1
      if !(aMrc[oLB1:nAt,01])
         CCodSin:=aMrc[oLB1:nAt,02]
         nPos := ASCAN(aDPr, {|x| x[2] == CCodSin} )
         if nPos >0
            oLB2:GoPosition(nPos)
            oLB2:Refresh()
            CCodMed:=aDPr[nPos,01]
            nPos := ASCAN(aArrM, {|x| x[2] == CCodMed} )
            if nPos >0
               oLB3:GoPosition(nPos)
               oLB3:Refresh()
            endif
         endif
      endif
   elseif nGrid == 2
      CCodSin:=aDPr[oLB2:nAt,02]
      CCodMed:=aDPr[oLB2:nAt,01]
      cNoExstM:="Codigo da Medlive("+CCodMed+") Não encontrado nas Marcas da Medlive(Grid a direta)"
      cNoExstS:="Codigo da Sintese("+CCodSin+") Não encontrado nas Marcas Sintese (Grid a Esquerda)"
      nPos := ASCAN(aMrc, {|x| x[2] == CCodSin} )
      lOkDpr :=(nPos>0)
      if lOkDpr
         cNoExstS:=''
         oLB1:GoPosition(nPos)
         oLB1:Refresh()
      else
         cNoExstM:=""
      endif
      if  lOkDpr
         if (nPos := ASCAN(aArrM, {|x| x[2] == CCodMed} )) > 0
            cNoExstM:=''
            oLB3:GoPosition(nPos)
            oLB3:Refresh()
         endif
      endif
      if !(lOkDpr)
         FWAlertWarning("Divergência no De-Para: "+CRLF +cNoExstS+CRLF+ cNoExstM, "Marcas (de-Para) Sintese")
      endif
   elseif nGrid == 3
      if !(aArrM[oLB3:nAt,01])
         CCodMed:=aArrM[oLB3:nAt,02]
         nPos := ASCAN(aDPr, {|x| x[1] == CCodMed} )
         if nPos >0
            oLB2:GoPosition(nPos)
            oLB2:Refresh()
            CCodSin:=aDPr[nPos,02]
            nPos := ASCAN (aMrc ,{|x| x[2] == CCodSin } )
            if nPos >0
               oLB1:GoPosition(nPos)
               oLB1:Refresh()
            endif
         endif
      endif
   endif
return
//****************************************************
Static Function CriaNote
   cNote:= "Marca " + cNomFil +': '  + aArrMrcM[oLBox3:nAt,02] + CRLF +   aArrMrcM[oLBox3:nAt,03] + CRLF + ;
   ' Com ' + CRLF +;
   "Marca " + cNomeB2Bws +': '  + aMarcas[oLBox1:nAt,02] + CRLF +   aMarcas[oLBox1:nAt,03]
   oSay6:Refresh()
Return
//****************************************************
Static Function Tab2Arr(cTabAlias,cCampos,nOrder)
   Local aAreaAtu := Getarea()
   Local aAreaTab := (&cTabAlias)->(GetArea())
   Local aArrRet:= {}
   Local bEnquanto := {|| FWxFilial(cTabAlias) == cFilAnt }
   Local bBloco    := {|x| aadd(aArrRet,&cCampos)}
   // DBSELECTAREA( cTabAlias )
   (&cTabAlias)->(DbSetoder(nOrder))
   (&cTabAlias)->(DbGotop())
   (&cTabAlias)->(DBSeek(FWxFilial(cTabAlias)))
   (&cTabAlias)->(DbEval(bBloco, ,bEnquanto))
   Restarea(aAreaTab)
   Restarea(aAreaAtu)
return
// aEmpresas := FWLoadSM0()
// Campos
// SM0_GRPEMP      =>  Código do Grupo de Empresas
// SM0_CODFIL      =>  Código da Filial contendo todos os níveis (Empresa / Unidade de Negócio / Filial)
// SM0_EMPRESA      =>  Código da Empresa
// SM0_UNIDNEG      =>  Código da Unidade de Negócio
// SM0_FILIAL      =>  Código da Filial
// SM0_NOME     =>  Nome da Filial
// SM0_NOMRED      =>  Nome reduzido da Filial
// SM0_SIZEFIL      =>  Tamanho do campo Filial
// SM0_LEIAUTE      =>  Leiaute do Grupo de Empresas
// SM0_EMPOK     =>  Empresa autorizada
// SM0_USEROK      =>  Usuário tem permissão para usar a Empresa / Filial
// SM0_RECNO     =>  Recno da Filial no SIGAMAT
// SM0_LEIAEMP      =>  Leiaute da Empresa (EE)
// SM0_LEIAUN      =>  Leiaute da Unidade de Negócio (UU)
// SM0_LEIAFIL      =>  Leiaute da Filial (FFFF)
// SM0_STATUS      =>  Status da Filial (0=Liberada para manutenção, 1=Bloqueada para   manutenção)
// SM0_NOMECOM      =>  Nome Comercial
// SM0_CGC       =>  CGC
// SM0_DESCEMP      =>  Descrição da Empresa
// SM0_DESCUN      =>  Descrição da Unidade
// SM0_DESCGRP      =>  Descrição do Grupo
// SM0_IDMID     =>  Código no Identity Manager
// SM0_PICTURE      =>  Picture para o Grupo de Empresa e Filial
// SM0_FULLNAME     =>  Razão Social Completa
//****************************************************
user Function U_LFNEWW()  // Leef Function De Para Marcas Medlive Sintese
   Local aAreaAtu := Getarea()
   Local bBlock := {||}
   Private bBlkVnc := {||}
   Private lretVin := .F.
   Private aEmpresa   :=  FWLoadSM0()
   Private cNomFil  := ''
   Private cPrt2Med  := ''
   Private cFilSA2 := FWxFilial("SA2")
   Private oOk   := LoadBitmap(GetResources(), "BR_VERDE")
   Private oNo   := LoadBitmap(GetResources(), "BR_VERMELHO")
   Private cCdMarca  := ''
   Private cVarBs    := space(20)
   Private cSayInfo :='20'
   Private oFont1  := TFont():New( "Calibri",0,16,,.T.,0,,700,.T.,.F.,,,,,, )
   Private oFont2  := TFont():New( "Arial",0,24,,.T.,,,,.F.,.F.,,,,,, )
   Private aDePara  := {}
   Private aMarcas  := {}
   Private aArrMrcM    := {}
   Private aX_Arr   := {}
   Private oHashSin  := Nil
   Private oHashMed  := Nil
   Private oHashDPS  := Nil
   Private oWSSNT      := Nil
   Private cNote  := ''
   Private CVARBMM    := space(20)
   SETFUNNAME("U_LFNEWW")
   nPos:= ASCAN(aEmpresa, {|x| alltrim(x[2] ) == cFilAnt} )
   cNomFil:=alltrim(aEmpresa[nPos,7])
   cPrt2Med  := cNomeB2Bws + " x " + cNomFil
   oHashSin  := tHashMap():New()
   oHashMed  := tHashMap():New()
   oHashDPS  := tHashMap():New()
   // Passa para Array os Fonecedores
   U_DP_M3S('oHashSin',@oHashSin)
   U_DP_M3S('oHashMed',@oHashMed,@oHashDPS)
   SetPrvt("oDlg1","oSay1","oSay6","oSay2","oSay3","oSay4","oSay5","oLBox1","oLBox2","oBtn2","oBtn3")
   SetPrvt("oGet2","oGet1")
   aSA2Area:=SA2->(Getarea())
   DBSELECTAREA( "SA2" )
   DbSetorder(2)
   DbGotop()
   DBSeek(FWxFilial("SA2"))
   bBloco    := {|x|  aadd(aX_Arr,{alltrim(SA2->A2_COD),Alltrim(SA2->A2_NREDUZ)})}
   bEnquanto := {|| FWxFilial("SA2") == cFilSA2 }
   DbEval(bBloco, ,bEnquanto)
   Restarea(aSA2Area)
   Restarea(aAreaAtu)
   bBlock := {| x |cCdMarca := '',oHashMed:Get(alltrim(x[1]),cCdMarca),aadd(aArrMrcM,{x[1],x[2],(Empty(cCdMarca))}) }
   AEval( AX_ARR, bBlock )
   aX_Arr   := {}
   lRet := oHashMed:List(aX_Arr)
   bBlock := {| x | cCdMarca := '',oHashSin:Get(alltrim(x[2]),cCdMarca),aadd(aDePara,{x[1],x[2],cCdMarca}) }
   AEval( aX_Arr, bBlock )
   asort(aDePara,,,{|a,b| a[1]<b[1]})
   aX_Arr := {}
   lRet := oHashSin:List(aX_Arr)
   asort(aX_Arr,,,{|a,b| a[2]<b[2]})
   bBlock := {| x | cCdMarca := '',oHashDPS:Get(alltrim(x[1]),cCdMarca),aadd(aMarcas,{x[1],x[2],(Empty(cCdMarca))}) }
   AEval( aX_Arr, bBlock )
   //----------------------------------------------------------------------------
   // Janela principal
   //----------------------------------------------------------------------------
   oDlg1:= TWindow():New(0,00, 600, 1024,"Marcas "+ cPrt2Med,,,,,,)
   // oDlg1:= TWindow():New(0,00, 600, 1024,"Marcas "+ cPrt2Med,,,,,,,,CLR_BLACK, CLR_WHITE)
   //oDlg1 = TDialog():New(0, 0, 780, 1024, "Marcas "+ cPrt2Med ,,,,,,,,,.T.)
   oDlg1:setCss("QWidget{padding: 5px;}")
   //----------------------------------------------------------------------------
   // Layout principal
   //----------------------------------------------------------------------------
   //   ___________________
   //   |                 |
   //   |                 |
   //   |                 |
   //   |                 |
   //   |                 |
   //   |                 |
   //   |_________________|
   oLayGrid:= TGridLayout():New(oDlg1,CONTROL_ALIGN_ALLCLIENT)
   //----------------------------------------------------------------------------
   // Segundo layout vai Do Topo que terá 3 colunas (3 tgridlayouts)
   //----------------------------------------------------------------------------
   //   ___________________
   //   |XXXXXXXXXXXXXXXXX|
   //   |-----------------|
   //   |     |     |     |
   //   |     |     |     |
   //   |     |     |     |
   //   |     |     |     |
   //   |_____|_____|_____|
   oLGrdTop := TGridLayout():New(oDlg1, LAYOUT_LINEAR_L2R)
   oLGrdTop:setCss("QWidget{padding: 0px; margin-top: 4px;}")
   //----------------------------------------------------------------------------
   // Layout da Coluna 1 do Topo
   //   ___________________
   //   |XXXXX|     |     |
   //   |-----|-----|-----|
   //   |     |     |     |
   //   |     |     |     |
   //   |     |     |     |
   //   |     |     |     |
   //   |-----|-----|-----|
   oLGrdTC1 := TGridLayout():New(oDlg1, LAYOUT_LINEAR_L2R)
   oLGrdTC1:setCss("QWidget{padding: 0px; margin-top: 4px;}")
   //
   //----------------------------------------------------------------------------
   oSay3      := TSay():New( 01,01,{||"Buscar "},oDlg1,,oFont2,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,013)
   oGet1         := TGet():New( 01,01,{|u| If(PCount()>0,cVarBs:=u,cVarBs)}       ,oDlg1     ,064  ,013  ,'@!',  /*bValid*/,CLR_BLACK              , CLR_WHITE             ,          ,             ,             ,.T.           ,""           ,             ,          ,.F.          ,.F.          ,{|| },.F.              ,.F.               ,""     ,"cVarBs"             ,             ,             ,             , .F.               ,                  )
   oGet1:bGetKey    := {|self, cText, nKey| fKeyPress(self, cText, nKey,@oLBox1,@aMarcas,2)}
   oSay1      := TSay():New( 01,01,{||cNomeB2Bws},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,45,008)
   oLGrdTC1:addInLayout(oSay3, 1, 1,,,LAYOUT_ALIGN_VCENTER)
   oLGrdTC1:addInLayout(oGet1, 2, 1,,,LAYOUT_ALIGN_VCENTER)
   oLGrdTC1:addInLayout(oSay1, 3, 1,,,LAYOUT_ALIGN_BOTTOM)
   oLGrdTop:addInLayout(oLGrdTC1, 1, 1,,,LAYOUT_ALIGN_LEFT)
   //----------------------------------------------------------------------------
   // Layout da Coluna 2 do Topo
   //   ___________________
   //   |     |XXXXX|     |
   //   |-----|-----|-----|
   //   |     |     |     |
   //   |     |     |     |
   //   |     |     |     |
   //   |     |     |     |
   //   |-----|-----|-----|
   oLGrdTC2 := TGridLayout():New(oDlg1, LAYOUT_LINEAR_L2R)
   oLGrdTC2:setCss("QWidget{padding: 0px; margin-top: 4px;}")
   //----------------------------------------------------------------------------
   oSay6      := TSay():New( 01,01,{||cNote},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,184,036)
   oSay2      := TSay():New( 01,01,{||"Vinculo "+cPrt2Med},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,50,010)
   oBtn2      := TButton():New( 01,01,"Sair",oDlg1,{|| Sair()},056,017,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 01,01,"Vincular",oDlg1,{|| lretVin:=Vincula(@oWSSNT,aArrMrcM[oLBox3:nAt,01]),cVarbs :=space(20),iif(lretVin,Sair(),FWAlertWarning('Problemas ao gerar o vínculo','Vínculo de Marcas ' + cPrt2Med))},056,016,,,,.T.,,"",,,,.F. )
   oLGrdTC2:addInLayout(oSay6, 1, 1,,,LAYOUT_ALIGN_TOP )
   oLGrdTC2:addInLayout(oBtn3, 1, 2,,,LAYOUT_ALIGN_TOP )
   oLGrdTC2:addInLayout(oSay2, 3, 1,,,LAYOUT_ALIGN_BOTTOM )
   oLGrdTC2:addInLayout(oBtn2, 3, 2,,,LAYOUT_ALIGN_BOTTOM )
   oLGrdTop:addInLayout(oLGrdTC2, 1, 2,,,LAYOUT_ALIGN_LEFT)
   //----------------------------------------------------------------------------
   // Layout da Coluna 3 do Topo
   //   ___________________
   //   |     |     |XXXXX|
   //   |-----|-----|-----|
   //   |     |     |     |
   //   |     |     |     |
   //   |     |     |     |
   //   |     |     |     |
   //   |-----|-----|-----|
   oLGrdTC3 := TGridLayout():New(oDlg1, LAYOUT_LINEAR_L2R)
   oLGrdTC3:setCss("QWidget{padding: 0px; margin-top: 4px;}")
   //----------------------------------------------------------------------------
   oSay4      := TSay():New( 01,01,{||"Buscar "},oDlg1,,oFont2,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,013)
   oGet2         := TGet():New( 01,01,{|u| If(PCount()>0,cVarBMM:=u,cVarBMM)}       ,oDlg1     ,064  ,008  ,'@!',  /*bValid*/,CLR_BLACK              , CLR_WHITE             ,          ,             ,             ,.T.           ,""           ,             ,          ,.F.          ,.F.          ,{|| },.F.              ,.F.               ,""     ,"cVarBMM"             ,             ,             ,             , .F.               ,                  )
   oGet2:bGetKey    := {|self, cText, nKey| fKeyPress(self, cText, nKey,@oLBox3,@aDePara,3)}
   oSay5      := TSay():New( 01,01,{||cNomFil},oDlg1,,oFont2,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,128,008)
   oLGrdTC3:addInLayout(oSay4, 1, 1,,,LAYOUT_ALIGN_VCENTER)
   oLGrdTC3:addInLayout(oGet2, 2, 1,,,LAYOUT_ALIGN_VCENTER)
   oLGrdTC3:addInLayout(oSay5, 3, 1,,,LAYOUT_ALIGN_BOTTOM)
   oLGrdTop:addInLayout(oLGrdTC3, 1, 3,,,LAYOUT_ALIGN_LEFT)
   // ADICIONA O TOPO À PRINCIPAL
   oLayGrid:addInLayout(oLGrdTop, 1, 1,,,LAYOUT_ALIGN_TOP )
   // AGORA O  BOTTOM
   oLGrdBot := TGridLayout():New(oDlg1, LAYOUT_LINEAR_L2R)
   oLGrdBot:setCss("QWidget{padding: 0px; margin-top: 4px;}")
   oLGrdBL1 := TGridLayout():New(oDlg1, LAYOUT_LINEAR_L2R)
   oLGrdBL1:setCss("QWidget{padding: 0px; margin-top: 4px;}")
   oLGrdBL2 := TGridLayout():New(oDlg1, LAYOUT_LINEAR_L2R)
   oLGrdBL2:setCss("QWidget{padding: 0px; margin-top: 4px;}")
   oLGrdBL3 := TGridLayout():New(oDlg1, LAYOUT_LINEAR_L2R)
   oLGrdBL3:setCss("QWidget{padding: 0px; margin-top: 4px;}")
   @ 01,01 LISTBOX oLBox1 FIELDS HEADER "DP","Codigo","Marca" SIZE 128,179 PIXEL OF oDlg1
   oLBox1:SetArray(aMarcas)
   oLBox1:bLine   := {|| { If(aMarcas[oLBox1:nAt,03],oOk,oNo) , aMarcas[oLBox1:nAt,01], aMarcas[oLBox1:nAt,02]}}
   oLBox1:bLDblClick  := {||  CriaNote(), iif( FWAlertNoYes(cNote + CRLF + "Deseja executar o vínculo destas Marcas ?")  , 'Vínculo de Marcas ' + cPrt2Med ,{|| lretVin:=Vincula(@oWSSNT,aArrMrcM[oLBox3:nAt,01]), iif(lretVin,Sair(),lretVin:=.F.)})}
   oLBox1:bHeaderClick := {|x,y| LFHeadOrd(@oLBox1, @aMarcas, y,.T.) }
   oLGrdBL1:addInLayout(oLBox1, 1, 1,,,LAYOUT_ALIGN_VCENTER )
   oLGrdBot:addInLayout(oLGrdBL1, 1, 1,,,LAYOUT_ALIGN_LEFT)
   @ 01,01 LISTBOX oLBox2 FIELDS HEADER  "Cod.Marca Medlive","Cod.Marca Síntese","Marca" SIZE 191,180 PIXEL OF oDlg1
   oLBox2:SetArray(aDePara)
   oLBox2:bLine   := { || { aDePara[oLBox2:nAt,01], aDePara[oLBox2:nAt,02] ,aDePara[oLBox2:nAt,03]} }
   oLBox2:bHeaderClick := {|x,y| LFHeadOrd(@oLBox2, @aDePara, y) }
   oLGrdBL2:addInLayout(oLBox2, 1, 1,,,LAYOUT_ALIGN_LEFT  )
   oLGrdBot:addInLayout(oLGrdBL2, 1, 2,,,LAYOUT_ALIGN_LEFT)
   @ 01,01 LISTBOX oLBox3 FIELDS HEADER  "DP","Codigo","Marca"  SIZE 191,180 PIXEL OF oDlg1
   oLBox3:SetArray(aArrMrcM)
   oLBox3:bLine   := { || { If(aArrMrcM[oLBox3:nAt,03],oOk,oNo) , aArrMrcM[oLBox3:nAt,01], aArrMrcM[oLBox3:nAt,02]}}
   oLBox3:bHeaderClick := {|x,y| LFHeadOrd(@oLBox3, @aArrMrcM, y,.T.) }
   oLGrdBL3:addInLayout(oLBox3, 1, 1,,,LAYOUT_ALIGN_LEFT  )
   oLGrdBot:addInLayout(oLGrdBL3, 1, 3,,,LAYOUT_ALIGN_LEFT)
   oLayGrid:addInLayout(oLGrdBot, 2, 1,,,LAYOUT_ALIGN_BOTTOM)
   oGet1:SetFocus()
   oDlg1:Activate()
   restarea(aAreaAtu)
Return
//****************************************************
