#include "PROTHEUS.CH"

User Function LFCFETB()
	Private cMemo
	Private oDlg
	PRivate oBtn
	Private cTabtxt  := space(10)
	SetPrvt("cArqCPag,nHdlArq,cTexto,nContad,nTotalREG")
	SetPrvt("oGet1")
	DEFINE MSDIALOG oDlg TITLE "Forçar a criação de Tabela em Banco " FROM 010, 010 TO 300, 600 PIXEL
	oGet1 := TGet():New( 020,090,{|u| If(PCount()>0,cTabtxt:=u,cTabtxt)},oDlg,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cTabtxt",,)
	oSay1 := TSay():New( 020,005,{||"Tabelas ';' -> SA1;SA2"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	@ 020,150 BUTTON oBtn PROMPT "Executar " SIZE 40,11 PIXEL OF oDlg ACTION (LoadCms())
	ACTIVATE MSDIALOG oDlg CENTERED
Return

Static Function LoadCms
	Processa({|lEnd| CriaTB(cTabtxt)},"Verificando as tabelas "+cTabtxt)
Return

static function CriaTB(cTabExc)
local aTabC := {}
local ll := 1 
if !(';'$cTabExc)
	aadd(aTabC,alltrim(cTabExc))
else  
	aTabC := Separa(cTabExc,";",.T.)
endif
For ll:=1 to len(aTabC)
    cTabAt:=alltrim(aTabC[ll])
	SX2->( dbSetOrder( 1 ) )
	If SX2->( dbSeek( cTabAt) )     
		dbSelectArea(cTabAt)
		dbCloseArea()
		CheckFile(cTabAt,SX2->X2_ARQUIVO)
		dbSelectArea(cTabAt)
		if (Select(cTabAt)) > 0 
			DbGotop()
			Alert("Tabela " + cTabAt +' '+ SX2->X2_ARQUIVO+' OK !')
		endif	
	else
		Alert("tabela "+cTabAt+" não encontrada na SX2 !")
	EndIf
Next 
Return    
