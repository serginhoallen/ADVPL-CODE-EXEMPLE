#Include "TOTVS.ch"
#Include 'FWMVCDef.ch'
#INCLUDE 'DBTREE.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

Function u_FntCst(oDlgObj)
Local aFontes := {}
Local lJaTem:=.T.
Private nPosica:=1
Private  mFChave := "strzero(nPosica,6)"
default oDlgObj := NIL

aFontes := GetSrcArray("*.*", 3)
If len(aFontes) > 0
    SetKey(VK_F8, {|| LFInfSrv()})
	if oDlgObj := NIL
    	DEFINE DIALOG oDlgObj TITLE "RPO - Custom Fontes - |  F8-Server_Info" FROM 150,150 TO 580,730 PIXEL
		lJaTem:=.F.
	endif
	oTree1:=DbTree():New(0,0,450,500,oDlgObj,,,.T.)
	oTree1:AddItem("RPO CUSTOM  - Qtd de.Fontes "+ str(len(aFontes)) +space(70)    				   ,cvaltochar(&mFChave), "FOLDER5" ,,,,1)
	nPosica++
	oTree1:AddTree("Fontes",.T.,"FOLDER5","FOLDER6"   ,,,cvaltochar(&mFChave))
	MsgRun( "Aguarde... Leitura do Custom.", , { || LFCSTM(aFontes)})
	oTree1:EndTree()
	if !(lJaTem)
		oDlgObj:Activate()
	endif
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
	//+'('+PadR(alltrim(cvaltochar(aDatFnt[2])),6,' ') +') de '//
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

