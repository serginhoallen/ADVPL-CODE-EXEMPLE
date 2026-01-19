//{IX} ================================================================================
//{IX} 000010 = User Function ImpRat
//{IX} 000054 = static function carrega
//{IX} 000131 = static Function Importa
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function ImpRat
   // ---------------------------------------------------
   // Leef - Machado - 09/12/19
   // Importação de CSV para CTBA270 - Rateio Off Line
   // ---------------------------------------------------
   Local   nCntFN  := 0
   Private carqcsv := Space(150)
   Private lOpcao  := .F.
   Private filCtq  := xFilial("CTQ")
   Private aCmpSX3 := {}
   Private aCmpObg := {}
   Private aIncons := {}
   Private aFaltaC := {}
   //
   SetPrvt("oDlg1","oSay1","oSay2","oGet1","oBtn1","oBtn2","oBrw1","oCBox1")
   //
   dbselectarea("CTQ")
   aFields:=dbstruct()
   
//  Assis 03/09/20 - 21:15 
	Aadd(aIncons,{"Inconsistencia: ",.F.})
	Aadd(aFaltaC,{"Campos inexsistentes na CTQ : ",.F.})
    For nCntFN:=1 to  len(aFields)
		cCampo:=alltrim(aFields[nCntFN,1])
		cEvitar := 'CTQ_FILIAL;CTQ_UM;CTQ_MSBLQL;CTQ_INTERC' 
		if !(cCampo$cEvitar)
			DbSelectArea("SX3")
			DbSetOrder(2)
			if (SX3->(DBSeek(cCampo)))
		    	if SX3->X3_CONTEXT <> "V"
		    		cValid := IIf(!Empty(SX3->X3_VALID),Alltrim(SX3->X3_VALID),"")
					cValid += IIf(!Empty(SX3->X3_VALID).And.!Empty(SX3->X3_VLDUSER)," .And. ","")
					cValid += IIf(!Empty(SX3->X3_VLDUSER),Alltrim(SX3->X3_VLDUSER),"")
					AADD(aCmpsx3,{cCampo   ,x3Obrigat(cCampo),cValid        , 0                     ,SX3->X3_TIPO})
				  	//           Campo Tb,  Se é Obrigat.  ,Valid do Campo, Pos Campo no Arq CSV  ,Tipo do campo
				  	if !("_FILIAL"$cCampo)
						AADD(aCmpObg,{cCampo,x3Obrigat(cCampo),cValid})
					endif   
				endif	
			endif
		endif	
    Next nCntFN
   cLfTmp := CriaTrab( aFields, .T. )
   Use (cLfTmp) Alias XCTQ New Exclusive
   dbselectarea("XCTQ")
   aRatCpo:={}
   Aadd(aRatCpo, {"CTQ_RATEIO","","Codigo"      ,""         })
   Aadd(aRatCpo, {"CTQ_DESC"  ,"","Descricao"   ,""         })
   Aadd(aRatCpo, {"CTQ_PERCEN","","Percent."    ,"@E 999.99"})
   Aadd(aRatCpo, {"CTQ_CTORI" ,"","Conta Orig"  ,"@!"       })
   Aadd(aRatCpo, {"CTQ_CCORI" ,"","C Custo"     ,"@!"       })
   Aadd(aRatCpo, {"CTQ_CTPAR" ,"","Conta Part"  ,"@!"       })
   Aadd(aRatCpo, {"CTQ_CCPAR" ,"","C.Custo"     ,"@!"       })
   Aadd(aRatCpo, {"CTQ_SEQUEN","","Sequencial"  ,"@!"       })
   Aadd(aRatCpo, {"CTQ_CTCPAR","","Conta CPar"  ,"@!"       })
   Aadd(aRatCpo, {"CTQ_CCCPAR","","C.Custo."    ,"@!"       })
   //
   oDlg1      := MSDialog():New( 088,232,418,747,"Importação de Planilha de Rateios",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 008,004,{||"Localização da Planilha  CSV"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,080,008)
   oSay2      := TSay():New( 048,004,{||"Pré Visualização."},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 016,004,{|u| If(PCount()>0,carqcsv:=u,carqcsv)},oDlg1,248,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"DIR","carqcsv",,)
   oBtn1      := TButton():New( 028,004,"Carrega",oDlg1,{||carrega()},037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 148,004,"Importa",oDlg1,{||Importa()},037,012,,,,.T.,,"",,,,.F. )
   oBrw1      := MsSelect():New( "XCTQ","","",aRatCpo,.F.,,{056,004,144,252},,, oDlg1 )
   oCBox1     := TCheckBox():New( 032,124,"Opção",{|u| If(PCount()>0,lOpcao:=u,lOpcao)},oDlg1,128,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oDlg1:Activate(,,,.T.)
   dbselectarea("XCTQ")
   dbclosearea()
   //oTempTable:Delete()
   Iif(File(cLfTmp+GetDBExtension()),FErase(cLfTmp+GetDBExtension()) ,Nil)
Return
//*****************************************************
static function carrega
Local nCTkk	:= 0
Local nCtYY	:= 0
Local lRetvld := .T.
Local lOkVld  := .T.
local kk
Local cOkVld  := ""
   if !file(carqcsv)
      alert("Arquivo inválido")
      return .t.
	endif
	nHandle := FT_FUse(carqcsv)
	if nHandle = -1
		return
	endif
	FT_FGoTop()
	nLast := FT_FLastRec()
	posok:=.f.
	do While !FT_FEOF()
      cLine  := FT_FReadLn()
      nRecno := FT_FRecno()
      if !posok
         // descobre a posicação das colunas
         if "CTQ_RATEIO"$cline
            aElem:=strtokarr2(cline,";",.t.)
			
			// Assis 03/09/20 21:39
			// Conferencia se os campos obrigatorios estão no CSV - 
			for nCTkk:=1 to len(aCmpObg)
			    if ascan(aElem, alltrim(aCmpObg[nCTkk,1]))<1 .and. aCmpObg[nCTkk,2]
				    aIncons[1,2] := .T.
					aIncons[1,1] :=  aIncons[1,1] + " " + aCmpObg[nCTkk,1] + " é Obrigatorio(ver csv)" + CRLF 
				endif
			next nCTkk
			
			// Assis 03/09/20 22:42
			// Conferencia se os campos do arquivo csv existem na tabela e gravando numero da Posição da coluna no arquivo
		
			For kk:=1 to Len(aElem)
			    lTemCmp:=.F.
			    For nCTkk:=1 to len(aCmpsx3)
				    if alltrim(aCmpsx3[nCTkk,1])== alltrim(aElem[kk])
						aCmpsx3[nCTkk,4] := kk
						lTemCmp:=.T.
					endif	
				Next nCTkk
				if !(lTemCmp)
				    aFaltaC[1,2] := .T.
					aFaltaC[1,1] :=  aFaltaC[1,1] + " " + aCmpObg[nCTkk,1] + CRLF 
				endif 	
			Next kk
            posok:=.t.
         endif
         FT_FSKIP()
         loop
      endif

		// Assis em 27/08/20 - 1636 - Não sei para que isso ?
		if left(cline,3)="   "
			FT_FSKIP()
			loop
		endif
		lOkVld  := .T.
  
	  
		// Pega a Linha após o cabeçalho, os dados e converte em Array 
		// respeitando as posições das colunas
		aElem:=strtokarr2(cline,";",.t.)
    
	
		// Assis 03/09/20 22:44

		// Irá validar os dados pelo dicionario.
		For kk:=1 to Len(aElem)
		    For nCTkk:=1 to len(aCmpsx3)
			    if aCmpsx3[nCTkk,4] := kk
				   aElem[kk]:=U_RetDatOk(alltrim(aCmpsx3[nCTkk,1]),aElem[kk])
				endif	
			Next nCTkk
		Next kk
		if lOkVld
			//
			dbselectarea("XCTQ")
			reclock("XCTQ",.t.)
			XCTQ->CTQ_FILIAL:=FILCTQ
			XCTQ->CTQ_UM    :="UN"
			XCTQ->CTQ_MSBLQL:="0"
			XCTQ->CTQ_INTERC:="2"
		    For nCTkk:=1 to len(aCmpsx3)
			    if aCmpsx3[nCTkk,4] > 0
			       cCampo 	:= "XCTQ->(" + alltrim(aCmpsx3[nCTkk,1]) + ")"
				   &cCampo 	:= aElem[aCmpsx3[nCTkk,4]]
				endif	
			Next nCTkk
			msunlock()
		endif
		FT_FSKIP()
	End
   FT_FUSE()
   		if (aFaltaC[1,2])
//			MsgAlert(aFaltaC[1,1],'Arquio CSV ')
		endif
		if (aIncons[1,2])
			MsgAlert(aIncons[1,1],'Campos Obrigatorio ' )
		endif
   Alert(cOkVld)
   dbselectarea("XCTQ")
   dbgotop()
   oBrw1:oBrowse:Refresh(.t.)
return .t.
//*****************************************************
static Function Importa
   Local nOpcA
   Local _lOk := .T.
   Local aAutoItens := {}
   Local xCab
   local f
   PRIVATE lMsErroAuto := .F.
   dbselectarea("XCTQ")
   dbgotop()
   xCab:={}
   cabcpos:={"CTQ_RATEIO", "CTQ_DESC", "CTQ_TIPO", "CTQ_CTPAR", "CTQ_CCPAR", "CTQ_ITPAR", "CTQ_CLPAR", "CTQ_CTORI", "CTQ_CCORI", "CTQ_ITORI", "CTQ_CLORI", "CTQ_PERBAS","CTQ_MSBLQL","CTQ_E05CP"}   
   do while !eof()
      temp:={}
      for f:=1 to fcount()
         if ascan(cabcpos, fieldname(f))>0
            aadd(temp, {fieldname(f), fieldget(f), NIL})
         endif   
      next
      aadd(xCab, temp)
      aAutoItens:={}
      ctqrateio:=XCTQ->CTQ_RATEIO
      do while !eof() .and. ctqrateio==XCTQ->CTQ_RATEIO
         TEMP:={} 
         for f:=1 to fcount()
            aadd(temp, {fieldname(f), fieldget(f), NIL})
         next
         aadd(aAutoItens, temp)
         dbskip()
      enddo
       MemoWrit( "C:\Temp\VARINFO_ratoff_"+ctqrateio+".txt" ,varinfo('aAutoItens ', aAutoItens) )
      MSExecAuto( {|X,Y,Z| CTBA270(X,Y,Z)} ,xCab ,aAutoItens, 3)
      If lMsErroAuto <> Nil
         If !lMsErroAuto
            _lOk := .T.
         Else
            _lOk := .F.
            If !IsBlind()
               MostraErro()
               MsgAlert('Erro na inclusao! ',  ctqrateio)
            Endif
         EndIf
      EndIf
   enddo   
Return

User Function RetDatOk(cCampo,cDados)
Local cRet 	:= ""
Local lRet 	:= .T.
Local aSX3Area	:= SX3->(GetArea())
		DbSelectArea("SX3")
		DbSetOrder(2)
		If MsSeek(cCampo)
			If SX3->X3_TIPO == "D"
				cRet := StoD(AllTrim(cDados))
			ElseIf SX3->X3_TIPO == "N"
				cRet := Val(AllTrim(cDados))
			Else
				cRet := PadR(Upper(AllTrim(cDados)),TamSX3(cCampo)[1])
			EndIf
/*		
			cValid := IIf(!Empty(SX3->X3_VALID),Alltrim(SX3->X3_VALID),"")
			cValid += IIf(!Empty(SX3->X3_VALID).And.!Empty(SX3->X3_VLDUSER)," .And. ","")
			cValid += IIf(!Empty(SX3->X3_VLDUSER),Alltrim(SX3->X3_VLDUSER),"")
			cVar	 := "M->"+cCampo
			&cVar	 := cRet
			IF !Empty(cValid)
				lRet := &(cValid)
			Else
				lRet := .t.
			Endif
*/			
		Else
			cRet := AllTrim(cDados)
		EndIf
SX3->(RestArea(aSX3Area))
Return(cRet)


