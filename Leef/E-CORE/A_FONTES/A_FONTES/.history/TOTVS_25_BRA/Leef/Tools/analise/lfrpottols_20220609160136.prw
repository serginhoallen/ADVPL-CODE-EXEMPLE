#Include "TOTVS.ch"
#Include 'FWMVCDef.ch'
#INCLUDE 'DBTREE.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

User Function FntCst()
Local aFontes := {}
Private nPosica:=1
Private mFChave := "strzero(nPosica,6)"
private oDlgObj 

aFontes := GetSrcArray("*.*", 3)
If len(aFontes) > 0
  SetKey(VK_F8, {|| LFInfSrv()})
	oDlgObj:=MSDialog():New( 30,30,550,1800,"RPO - Custom Fontes - |  F8-Server_Info",,,.F.,,,,,,.T.,,,.T. )
	oTree1:=DbTree():New(20,35,250,350,oDlgObj,,,.T.)
	oTree1:AddItem("RPO CUSTOM  - Qtd de.Fontes "+ str(len(aFontes)) +space(70)    				   ,cvaltochar(&mFChave), "FOLDER5" ,,,,1)
	nPosica++
	oTree1:AddTree("Fontes",.T.,"FOLDER5","FOLDER6"   ,,,cvaltochar(&mFChave))
	MsgRun( "Aguarde... Leitura do Custom.", , { || LFCSTM(aFontes)})
	oTree1:EndTree()
	oBtn2      := TButton():New( 08,05,"Sair ",oDlgObj,{||oDlgObj:End()},037,012,,,,.T.,,"",,,,.F. )
  LFPACT()
	oDlgObj:Activate(,,,.T.)
  SetKey(VK_F8, {||})
else
  MsgStop("Nenhum fonte encontrado no RPO Custom.")
Endif
Return

Static Function LFCSTM(aFnt)
Local nI
Local aDatFnt:={}
Local cTxtVar := ''
For nI := 1 to len(aFnt)
	nPosica++
	aDatFnt := GetAPOInfo(aFnt[nI])
	cTxtVar:=Padr(aFnt[nI], 20, " ") + ' ' +alltrim(cvaltochar(aDatFnt[4]))+' ('+cvaltochar(aDatFnt[3])+')->Qtd.Linhas_Atv('+cvaltochar(GetLinesProg(aFnt[nI]))+').' 
	oTree1:AddTreeItem(cTxtVar, "", , cvaltochar(&mFChave))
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
  cDetails += 'Local do sistema operacional: ' + aSrvrInfo[08] + chr(13) + chr(10) // 'Locale do sistema operacional' + 
  cDetails += 'Nome do local do sistema operacional: ' + aSrvrInfo[09] + chr(13) + chr(10) // 'Nome do locale do sistema operacional' + 
  cDetails += 'SMBIOS UUID/Host ID: ' + aSrvrInfo[10] + chr(13) + chr(10) // 'SMBIOS UUID/Host ID' + 
  for i := 1 to len(aSrvrInfo[11])
    	cDetails += " Nome da interface / MAC : " + alltrim(aSrvrInfo[11][i][1])+ ' / '+ aSrvrInfo[11][i][2] + chr(13) + chr(10) // Nome da interface
  next i
  msginfo(cDetails)
  //U_LeefCSS(0)
return  


Static Function LFPACT
	Local aData := {}
	Private aDatPat:=array(6)
	Private nNiv :=0
	Private nRaiz := 1
	Private nItem := 0
	Private cPastaFontes := ''
	Private cPastaPatch  := ''
	Private lFistLoop := .T.
	Private cStatusFirst :=''
	Private mcChave:="StrZero(nRaiz, 3)+'.'+StrZero(nItem, 6)"
  Private oTreePct := Nil
	aDatPat[1]:="Nome do patch "
	aDatPat[2]:="Data de geração do patch : "
	aDatPat[3]:="Build de geração do patch : "
	aDatPat[4]:="Data de aplicação do patch : "
	aDatPat[5]:="Build de aplicação do patch : "
	aDatPat[6]:="Número de programas no patch : "
	aData := GetRpoLog()
	cTitTela:="RPO - Analise de Patchs |F8-Server_Info"// |F9-Fontes_Custom|"
	oTreePct:= DbTree():New(,,,,oDlgObj,,,.T.)
	oTreePct:nTop 		:= oTree1:nTop
	oTreePct:nLeft 	:= oTree1:nLeft + oTree1:nWidth  + 10
  oTreePct:nWidth 	:= oTree1:nWidth 
	oTreePct:nHeight := oTree1:nHeight 
	oTreePct:AddItem("RPO  - Ambiente : "+ alltrim(GetEnvServer()) +space(70)    				   ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	nItem++
	oTreePct:AddItem("Versão : "+ alltrim(+cValtoChar(aData[1][1]))+ ' - ' + GetBuild()   ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	nItem++
	oTreePct:AddItem("Data   : "+cValtoChar(aData[1][2])   ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	nItem++
	oTreePct:AddItem("Qtd de Pacths :"+cValtoChar(aData[2])      ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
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
		oTreePct:AddTree("Patchs",.T.,"FOLDER5","FOLDER6"   ,,,cPastaPatch)
		MsgRun( "Aguarde... Leitura Detalhada dos Patch's e Fontes.", , { || u_TreeArr(aBkp) })
		oTreePct:Endtree()
	else
		nItem++
		oTreePct:AddItem("NEnhum Pacote Aplicado :" ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	endif
return


user Function TreeArr(aArrDad)
	local kk       := 1
	Local cPaiCargo := oTreePct:GetCargo()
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
				oTreePct:AddTree(/* + ' - ' + cNiv+' '+cChave */"Pacth : " + aArrDad[kk,1],.T.,"FOLDER5","FOLDER6",,,cChave)
			elseif nNiv == 3  .and. KK ==7
				nNiv++
				nRaiz++
				nItem := 0
				lSumRaiz:=.T.
				cChave:=cvaltochar(&mcChave)
				//Alert("Fontes - Niv= "+cNiv+" cCchave = " + cChave + CRLF + "Macro cChave = " + cvaltochar(&mcChave) )
				oTreePct:AddTree(/* + ' - ' + cNiv+' '+cChave */"Fontes "+" - ",.T.,"FOLDER5","FOLDER6",,,cChave)
				cPastaFontes:=cChave
				nTot:=(Len(aArrDad)-2)
				ListFnt(aArrDad,kk,nTot)
				kk:=nTot
				nNiv--
				nRaiz--				
				oTreePct:EndTree()
				exit
//				oTreePct:TreeSeek(cCargoAtu+"."+cSubCargo)
//				oTreePct:Refresh()
//				oTreePct:SetFocus()
			elseif nNiv == 4
			endif
//			oTreePct:AddItem("Tipo->"+ValType(aArrDad[kk]) +"(Pai-"+cPaiCargo+")  Cargo("+ cNCargo + ")  Nivel-" + cValtoChar(nNiv),cNCargo, "FOLDER6",,,,nNiv)
			//oTreePct:TreeSeek(cNCargo)
//			nNiv++
			U_TreeArr(aArrDad[kk])
		//	nNiv--
			if nNiv==2  
				oTreePct:EndTree()
			endif
			if lSumRaiz
				nRaiz--
			endif
			
		elseif ValType(aArrDad[kk]) $ 'CDN'
			if nNiv == 3  .and. kk < 7
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTreePct:AddTreeItem(aDatPat[kk]+ ' ' +alltrim(cValtochar(aArrDad[kk])) /* + ' - ' + cNiv+' '+cChave */ , "", , cChave)
			elseif nNiv<3
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTreePct:AddTreeItem(alltrim(cValtochar(aArrDad[kk]))/* + ' - ' + cNiv+' '+cChave */, "", , cChave)
			elseif nNiv == 4 .and. kk == 2
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTreePct:TreeSeek(cPastaFontes)
				oTreePct:Refresh()
				oTreePct:SetFocus()
				oTreePct:AddTreeItem(alltrim(cValtochar(aArrDad[1]))+' '+alltrim(cValtochar(aArrDad[2]))/* + ' - ' + cNiv+' '+cChave */ , "", , cChave)
			elseif nNiv == 5 .and. kk == 2
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTreePct:TreeSeek(cPastaFontes)
				oTreePct:Refresh()
				oTreePct:SetFocus()
				oTreePct:AddTreeItem(alltrim(cValtochar(aArrDad[1]))+' '+alltrim(cValtochar(aArrDad[2]))/* + ' - ' + cNiv+' '+cChave */, "", ,cChave)
			endif
		endif
	NExt
	nNiv--
	if nNiv == 2
//		oTreePct:EndTree()
//		oTreePct:TreeSeek(cPastaPatch) // Retorna ao primeiro n¬ßvel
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
			oTreePct:AddTreeItem(/* + ' - ' + cNiv+' '+cChave */alltrim(cValtochar(aArrayF[1]))+' '+alltrim(cValtochar(aArrayF[2])), "", , cChave)
		endif
	endif
Next
Return
