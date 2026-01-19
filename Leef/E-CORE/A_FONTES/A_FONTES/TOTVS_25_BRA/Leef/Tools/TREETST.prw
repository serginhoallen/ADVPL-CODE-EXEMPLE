//Bibliotecas
#Include "TOTVS.ch"
#Include 'FWMVCDef.ch'
#INCLUDE 'DBTREE.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"



User Function LFRPO
	Local aData := {}
	Local oTFont := TFont():New('Courier new',,16,.T.)
	local lUsrLeef := ('LEEF'$Upper(usrFullName (RetCodUsr ( ) ))  .or. 'LEEF'$Upper(usrRetMail (RetCodUsr ( ) )))
	if !(lUsrLeef)
	   MsgAlert("Sorry, But Ur Not a Leefer ! ", "Attention !")
	   return
	endif

	Private aDatPat:=array(6)
	Private nNiv :=0
	Private nRaiz := 1
	Private nItem := 0
	Private cPastaFontes := ''
	Private cPastaPatch  := ''
	Private lFistLoop := .T.
	Private cStatusFirst :=''
	Private mcChave:="StrZero(nRaiz, 3)+'.'+StrZero(nItem, 6)"
	Private cKey  := SetKey(VK_F8, {|| LFInfSrv()})
	
	//Private cKey1 := SetKey(VK_F9, {|| u_FntCst()})
	aDatPat[1]:="Nome do patch "
	aDatPat[2]:="Data de geração do patch : "
	aDatPat[3]:="Build de geração do patch : "
	aDatPat[4]:="Data de aplicação do patch : "
	aDatPat[5]:="Build de aplicação do patch : "
	aDatPat[6]:="Número de programas no patch : "
	/*
	oWriter := FWFileWriter():New(  cPath, .F.)
	If !oWriter:Create()
		cMsgErr+= 'Erro ao criar o arquivo, problema de escrita' + CRLF
	Endif
	If !oWriter:Write(Varinfo("PACTH",aData))
		cMsgErr+= 'Problema ao escrever' + CRLF
	Endif
	oWriter:Close()
	*/
	U_LeefCSS(1)
	aData := GetRpoLog()
	//DEFINE DIALOG oDlg TITLE "RPO - Analise de Patchs |F8-Server_Info|F9-Fontes_Custom|" FROM 150,150 TO 580,730 PIXEL
	cTitTela:="RPO - Analise de Patchs |F8-Server_Info"// |F9-Fontes_Custom|"
	oDlg  := TWindow():New(   0, 0,650, 800,cTitTela, NIL, NIL, NIL, NIL, NIL, NIL, NIL, CLR_BLACK, CLR_WHITE, NIL, NIL, NIL, NIL, NIL, NIL, .T. )
	//oDlg  := MSDialog():New( 50,50,880,1230,cTitTela,    ,    ,.F. ,    ,    ,    ,    ,         ,.T.,,,.T. )
	// Usando o método New
	//oPanel:= tPanel():New(01,01,"Patch",oDlg,oTFont,.T.,,CLR_YELLOW,CLR_BLUE,100,100)
	oPanel := TPaintPanel():new(0,0,1008,700,oDlg)
	 // Usando o método Create
	//oPanel:= tPanel():Create(oDlg,01,102,"Fontes",oTFont,.F.,,CLR_YELLOW,CLR_BLUE,100,100)
	//oLayout1:= tFlowLayout():New(oDlg,CONTROL_ALIGN_ALLCLIENT,0,0)
    //oLayout1:SetColor(,CLR_BLUE)
	//oTree := DbTree():New(0,0,200,500,oDlg,,,.T.)
	//Monta o Tree dentro da Box 1

		oBox1:= TGROUP():Create(oDlg)
		oBox1:cName 	   := "oBox1"
		oBox1:cCaption     := "|F8-Server_Info|F9-Fontes_Custom|"
		oBox1:nLeft 	   := 20
		oBox1:nTop  	   := 70
		oBox1:nWidth 	   := oDlg:nWidth - (oDlg:nWidth * 80 / 100) 
		oBox1:nHeight 	   := oDlg:nHeight - (oDlg:nHeight * 15 / 100)
		oBox1:lShowHint    := .F.
		oBox1:lReadOnly    := .F.
		oBox1:Align        := 0
		oBox1:lVisibleControl := .T.

		oTree:= TTree():New(,,,,oDlg)
		oTree:nTop 		:= oBox1:nTop + 20
		oTree:nLeft 	:= oBox1:nLeft + 10
		oTree:nWidth 	:= oBox1:nWidth - 20
		oTree:nHeight 	:= oBox1:nHeight - 40
	//	oTree:bLClicked := {|| fClickE(oTree:CurrentNodeID,oTree) }
		oTree:nClrPane 	:= CLR_WHITE	
	//	oTree:PTSendTree(Tc070GetOpc())
	oPanel:AddInLayout(oBox1)
	// oTree:AddTree("RPO "+space(80)                    ,.T.,"FOLDER5","FOLDER6",,,'00001')
	oTree:AddItem("RPO  - Ambiente : "+ alltrim(GetEnvServer()) +space(70)    				   ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	nItem++
	oTree:AddItem("Versão : "+ alltrim(+cValtoChar(aData[1][1]))+ ' - ' + GetBuild()   ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	nItem++
	oTree:AddItem("Data   : "+cValtoChar(aData[1][2])   ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	nItem++
	oTree:AddItem("Qtd de Pacths :"+cValtoChar(aData[2])      ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	aBkp :=Aclone(aData)
	nLen:= Len(aBkp)
	aDel(aBkp,2)
	aDel(aBkp,1)
	Asize(aBkp,(nLen - 2))
	nLenBkp:=Len(aBkp)
	nNiv:=2
	if nLenBkp > 0
		nRaiz++
		nItem:=0
		cPastaPatch:=&mcChave
		oTree:AddTree("Patchs",.T.,"FOLDER5","FOLDER6"   ,,,cPastaPatch)
		MsgRun( "Aguarde... Leitura Detalhada dos Patch's e Fontes.", , { || u_TreeArr(aBkp) })
		oTree:Endtree()
	else
		nItem++
		oTree:AddItem("NEnhum Pacote Aplicado :" ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	endif
	//u_FntCst(oDlg,oLayout1)
	oDlg:Activate(,,,.T.)
    SetKey(VK_F8, {||})
return


user Function TreeArr(aArrDad)
	local kk       := 1
	Local cPaiCargo := oTree:GetCargo()
	Local cChave:=''
	Local cNiv:=''
	Local lSumRaiz:=.F.
	if lFistLoop
		nItem := 0
	   	lFistLoop := .F.
	   	cStatusFirst := cValtoChar(nNiv) + '|' + cPaiCargo + '|' + cValtoChar(nRaiz)+ '|' + iif(ValType(aArrDad[kk]) == 'A', alltrim(cValtoChar( aArrDad[kk,1])) , alltrim(cValtoChar( aArrDad[kk])) )
	   	conout(cStatusFirst)
	endif
	For kk:=1 to LEn(aArrDad)
		if kk > 30
			EXit
		endif
		cChave:=cvaltochar(&mcChave)
		cNiv:=cValtoChar(nNiv)
		lSumRaiz:=.F.
		if ValType(aArrDad[kk]) == 'A'
			if nNiv == 2 
				nNiv++
				nRaiz++
				nItem:=0
				lSumRaiz:=.T.
				cChave:=cvaltochar(&mcChave)
				oTree:AddTree(/* + ' - ' + cNiv+' '+cChave */"Pacth : " + aArrDad[kk,1],.T.,"FOLDER5","FOLDER6",,,cChave)
			elseif nNiv == 3  .and. KK ==7
				nNiv++
				nRaiz++
				nItem := 0
				lSumRaiz:=.T.
				cChave:=cvaltochar(&mcChave)
				//Alert("Fontes - Niv= "+cNiv+" cCchave = " + cChave + CRLF + "Macro cChave = " + cvaltochar(&mcChave) )
				oTree:AddTree(/* + ' - ' + cNiv+' '+cChave */"Fontes "+" - ",.T.,"FOLDER5","FOLDER6",,,cChave)
				cPastaFontes:=cChave
				nTot:=(Len(aArrDad)-2)
				ListFnt(aArrDad,kk,nTot)
				kk:=nTot
				nNiv--
				nRaiz--				
				oTree:EndTree()
				exit
//				oTree:TreeSeek(cCargoAtu+"."+cSubCargo)
//				oTree:Refresh()
//				oTree:SetFocus()
			elseif nNiv == 4
			endif
//			oTree:AddItem("Tipo->"+ValType(aArrDad[kk]) +"(Pai-"+cPaiCargo+")  Cargo("+ cNCargo + ")  Nivel-" + cValtoChar(nNiv),cNCargo, "FOLDER6",,,,nNiv)
			//oTree:TreeSeek(cNCargo)
//			nNiv++
			U_TreeArr(aArrDad[kk])
		//	nNiv--
			if nNiv==2  
				oTree:EndTree()
			endif
			if lSumRaiz
				nRaiz--
			endif
			
		elseif ValType(aArrDad[kk]) $ 'CDN'
			if nNiv == 3  .and. kk < 7
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTree:AddTreeItem(aDatPat[kk]+ ' ' +alltrim(cValtochar(aArrDad[kk])) /* + ' - ' + cNiv+' '+cChave */ , "", , cChave)
			elseif nNiv<3
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTree:AddTreeItem(alltrim(cValtochar(aArrDad[kk]))/* + ' - ' + cNiv+' '+cChave */, "", , cChave)
			elseif nNiv == 4 .and. kk == 2
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTree:TreeSeek(cPastaFontes)
				oTree:Refresh()
				oTree:SetFocus()
				oTree:AddTreeItem(alltrim(cValtochar(aArrDad[1]))+' '+alltrim(cValtochar(aArrDad[2]))/* + ' - ' + cNiv+' '+cChave */ , "", , cChave)
			elseif nNiv == 5 .and. kk == 2
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTree:TreeSeek(cPastaFontes)
				oTree:Refresh()
				oTree:SetFocus()
				oTree:AddTreeItem(alltrim(cValtochar(aArrDad[1]))+' '+alltrim(cValtochar(aArrDad[2]))/* + ' - ' + cNiv+' '+cChave */, "", ,cChave)
			endif
		endif
	NExt
	nNiv--
	if nNiv == 2
//		oTree:EndTree()
//		oTree:TreeSeek(cPastaPatch) // Retorna ao primeiro n¬ßvel
	endif
REturn

static Function ListFnt(aArrayF,nIni,nFim)
Local lk:=1
Local cChave :=''
Local cNiv := ''
Default nIni := 1 
Default nFim := len(aArrayF)
For lk:=nIni to nFim
	if ValType(aArrayF[lk]) == 'A'
		ListFnt(aArrayF[lk])
	else
	    if lk == 2
			nItem++
			cChave:=cvaltochar(&mcChave)
			cNiv:=cValtoChar(nNiv)
			oTree:AddTreeItem(/* + ' - ' + cNiv+' '+cChave */alltrim(cValtochar(aArrayF[1]))+' '+alltrim(cValtochar(aArrayF[2])), "", , cChave)
		endif
	endif
Next
Return


Static function LFInfSrv()
  local aSrvrInfo := GetSrvInfo()
  local cDetails := ""
  local i := 0
  //U_LeefCSS(1)
  cDetails := 'Nome do servidor: ' + aSrvrInfo[01] + chr(13) + chr(10) // 'Nome do servidor' + 
  cDetails += 'Sistema Operacional: ' + aSrvrInfo[02] + chr(13) + chr(10) // 'Sistema Operacional' + 
  cDetails += 'Informações adicionais do sistema operacional: ' + aSrvrInfo[03] + chr(13) + chr(10) // 'Informações adicionais do sistema operacional' + 
  cDetails += 'Memória: ' + aSrvrInfo[04] + chr(13) + chr(10) // 'Memória' + 
  cDetails += 'Número de processadores: ' + aSrvrInfo[05] + chr(13) + chr(10) // 'Número de processadores' + 
  cDetails += 'Velocidade do processador: ' + aSrvrInfo[06] + chr(13) + chr(10) // 'Velocidade do processador' + 
  cDetails += 'Identificação do processador: ' + aSrvrInfo[07] + chr(13) + chr(10) // 'Identificação do processador' + 
  cDetails += 'Locale do sistema operacional: ' + aSrvrInfo[08] + chr(13) + chr(10) // 'Locale do sistema operacional' + 
  cDetails += 'Nome do locale do sistema operacional: ' + aSrvrInfo[09] + chr(13) + chr(10) // 'Nome do locale do sistema operacional' + 
  cDetails += 'SMBIOS UUID/Host ID: ' + aSrvrInfo[10] + chr(13) + chr(10) // 'SMBIOS UUID/Host ID' + 
  for i := 1 to len(aSrvrInfo[11])
    	cDetails += " Nome da interface / MAC : " + alltrim(aSrvrInfo[11][i][1])+ ' / '+ aSrvrInfo[11][i][2] + chr(13) + chr(10) // Nome da interface
  next i
  msginfo(cDetails)
  //U_LeefCSS(0)
return  

Function u_FntCst(oDlgObj)
Local aFontes := {}
Local lJaTem:=.T.
Private nPosica:=1
Private  mFChave := "strzero(nPosica,6)"
default oDlgObj := NIL
aFontes := GetSrcArray("*.*", 3)
If len(aFontes) > 0
	if oDlgObj := NIL
		oDlgObj:= MSDialog():New( 180,180,550,600,"RPO - Custom",,,.F.,,,,,,.T.,,,.T. )
		lJaTem:=.F.
	endif
//	oTree1:=DbTree():New(0,0,160,260,oDlgObj,,,.T.)
//	oTree1:=DbTree():New(210,150,450,500,oDlgObj,,,.T.)
	oTree1:=DbTree():New(0,0,450,500,oDlgObj,,,.T.)
	oPanel:AddInLayout(oTree1)
	oTree1:AddItem("RPO CUSTOM  - Qtd de.Fontes "+ str(len(aFontes)) +space(70)    				   ,cvaltochar(&mFChave), "FOLDER5" ,,,,1)
	nPosica++
	oTree1:AddTree("Fontes",.T.,"FOLDER5","FOLDER6"   ,,,cvaltochar(&mFChave))
	MsgRun( "Aguarde... Leitura do Custom.", , { || LFCSTM(aFontes,oTree1)})
	oTree1:EndTree()
	if !(lJaTem)
		oDlgObj:Activate(,,,.T.)
	endif
else
  MsgStop("Nenhum fonte encontrado no RPO Custom.")
Endif
Return

Static Function LFCSTM(aFnt,oTreeTT)
Local nI
Local aDatFnt:={}
Local cTxtVar := ''
For nI := 1 to len(aFnt)
	nPosica++
	aDatFnt := GetAPOInfo(aFnt[nI])
	cTxtVar:=Padr(aFnt[nI], 20, " ") + ' ' +alltrim(cvaltochar(aDatFnt[4]))+' ('+cvaltochar(aDatFnt[3])+')->Qtd.Linhas_Atv('+cvaltochar(GetLinesProg(aFnt[nI]))+').' 
	//+'('+PadR(alltrim(cvaltochar(aDatFnt[2])),6,' ') +') de '//
	oTreeTT:AddTreeItem(cTxtVar, "", , cvaltochar(&mFChave))
Next
Return


static function lnprogrs(cNomPRW)
   GetLinesProg(cNomPRW) 
return
