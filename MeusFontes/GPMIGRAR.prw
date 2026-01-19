#include 'protheus.ch'
#include 'parmtype.ch'
#include 'Totvs.ch'
#include 'Topconn.ch' 
#INCLUDE "FILEIO.CH"

#DEFINE EOL chr(13) + chr(10)
//-----------------------------------------------------------------------------//
/*/{Protheus.doc} GPMIGRAR
description : Exportar e importar tabelas via ctree.
			  quando a filial é compartilhada o programa irá gerar um 
			  arquivo da tabela porem vazio.
@type function
@version  1.0
@since 06/2024
@Author: Patini
/*/
//-----------------------------------------------------------------------------//
User Function GPMIGRAR()
Local aTabelas 	:= {}
Local nT 		:= 0
Local oSay	 	:= ''
Local nMov		:= 0
Local _cFil		:= ''
Local _dDTIni	:= ''
Local _dDTFim	:= ''

nMov := FGetOpe(@_cFil,@_dDTIni,@_dDTFim, @aTabelas)

if nMov > 0
	// GetTabs(@aTabelas)
	for nT := 1 to len(aTabelas)
		if aTabelas[nT,1]
			FWMsgRun(,{|oSay| FExport(aTabelas[nT,2],oSay,nMov, _cFil,_dDTIni,_dDTFim)},'Processando tabela ' + alltrim(cValtoChar(nT) + ' de ' + cValtoChar(len(aTabelas))) + ' (' + (aTabelas[nT,2]) + ')',)
		endIf
	next nT
endif

return
//-----------------------------------------------------------------------------------------------------------------
Static Function FExport(_cTabela,oSay, nMov, _cFil, _dDTIni, _dDtFim)
Local aCampos 	:= {}
Local cExport 	:= 'exp'+ lower(_cTabela)
Local cIndice	:= "\system\export_tabelas\" + cExport  			//indice do arquivo
Local cArquivo	:= "\system\export_tabelas\" + cExport //+ ".dtc" 	//Gera o nome do arquivo 
Local lTxt		:= .f.

aCampos := GetCampos(_cTabela)

if len(aCampos) > 0
	if nMov == 1 //exportacao
		oSay:cCaption := 'Criando tabela....' + _cTabela
		processMessages()
		CriarDTC(cArquivo, cIndice, aCampos, cExport, _cTabela, lTxt) //cria tabela de exportação

		oSay:cCaption := 'Exportando Dados...' + _cTabela
		processMessages()
		if !lTxt //nao carrega dados quanto for txt
			GravarDTC(_cTabela, cArquivo, cIndice, cExport, aCampos, _cFil,_dDTIni,_dDTFim, lTxt) //grava dados da tabela
		endIF
	else //importação
		oSay:cCaption := 'Lendo tabela....' + _cTabela
		processMessages()
		
		IF !lTxt //somente arquivos DTC serão importados
			LerDTC(_cTabela, cArquivo, cIndice, cExport, aCampos, _cFil, lTxt)
		endIF
	endIF 
else
	fwAlertInfo('Nao existem campos para exportacao de dados')
endIf

Return
//-----------------------------------------------------------------------------------------------------------------
//criar tabela
Static Function CriarDTC(cArquivo,cIndice,aCampos, cExport,cTabela, lTxt, lReproc) 
Local nLog := 0

Default lReproc := .F.

//tratamento para geração de arquivo
cArquivo += iif(lTxt .and. !lReproc,'.txt','.dtc')
           
if 	File(cArquivo)
	FERASE(cArquivo) //apaga arquivo gerado para novo processamento
endIF 

if lReproc .and. lTxt //se for um reprocessamento para TXT
	cArquivo := Subs(cArquivo,1,(at('.dtc',cArquivo)-1)) + '.txt'
endIF

if !lTxt
	If SELECT(cExport) > 0
		(cExport)->(dbCloseArea())
	Endif
	
	//Criar o arquivo Ctree
	dbCreate(cArquivo,aCampos,"CTREECDX")
	dbUseArea(.T.,"CTREECDX",cArquivo,cExport,.F.,.F.)
else
	nLog := FCreate(cArquivo)
	if nLog < 0
		FwAlertError('Falha ao gerar arquivo referente a tabela ( '+ cExport+' )')
	else
		FClose(nLog)
	endIF
endIF
Return
//-----------------------------------------------------------------------------------------------------------------
//gravar na tabela
Static Function GravarDTC(cTabela, cArquivo, cIndice, cExport, aCampos, _cFil,_dDTIni, _dDTFim, lTxt)
Local nC		:= 0
Local cFilter	:= ''
Local cDado		:= ''
Local nArq		:= 0
Local lProc		:= .F.

If !lTxt
	//Verifico se o alias está aberto e fecho
	If SELECT(cExport) > 0
		(cExport)->(dbCloseArea())
	EndIf
	
	//abro a tabela a ser gravada
	dbUseArea( .T.,"CTREECDX", cArquivo,cExport, .T., .F. )
else	
	//abro o arquivo txt para gravação
	nLog := fOpen(cArquivo,FO_READWRITE,NIL,.T.)

	if nLog < 0
		FwAlerterror('Falha ao abrir arquivo para gravação - tabela (' + cExport + ')')
		return
	endIf
endif
	
//abro a tabela a ser exportada	
dbSelectArea(cTabela)
(cTabela)->(dbSetOrder(1))

//aplica filtros caso houver
cFilter := ''
FSetFil(@cFilter, cTabela, _cFil, _dDTIni, _dDTFim)

if !Empty(cFilter)
	(cTabela)->(dbSetFilter( {|| &cFilter }, cFilter ))
endIf
//fim filtros

//posiciono no inicio da tabela
(cTabela)->(dbGoTop())

if lTxt 
	FSeek(nLog, 0, FS_END) //posiciona no fim do arquivo

	//se arquivo grava os campos inicialment
	for nC := 1 to len(aCampos)
		FWrite(nLog,aCampos[nC][1] + '|')
	next nC

	FWrite(nLog,EOL) //quebra de linha

	While (cTabela)->(!EOF())
		lProc := .t.
		for nC := 1 to len(aCampos)
			if Valtype((cTabela)->&(aCampos[nC,1])) == 'N'
				cDado := cValtoChar((cTabela)->&(aCampos[nC,1]))
			else
				cDado := (cTabela)->&(aCampos[nC,1])
			endIF
			FWrite(nLog,alltrim(cDado) + '|')
		next nC 

		FWrite(nLog,EOL) //quebra de linha
		
		(cTabela)->(dbSkip())
	endDo

	FClose(nLog) //fecha arquivo
else
	While (cTabela)->(!EOF())
		lProc := .T.
		recLock((cExport),.t.)
			for nC := 1 to len(aCampos)
				(cExport)->&(aCampos[nC,1]) := (cTabela)->&(aCampos[nC,1])
			next nC 
		msUnlock()

		(cTabela)->(dbSkip())
	endDo

	(cExport)->(dbCloseArea())
	(cTabela)->(dbCloseArea())
endIf

if !lProc //arquivo foi processado porem sem dados
	//apaga arquivo e gera outro como TXT
	CriarDTC(cArquivo,cIndice,aCampos, cExport,cTabela, .T., .T.) 
endIF
Return
//-----------------------------------------------------------------------------------------------------------------
//Ler tabela
Static Function LerDTC(cTabela, cArquivo, cIndice, cExport, aCampos, _cFil,lTxt)
Local nC := 0

//tratamento para arquivo
cArquivo += iif(lTxt,'.txt','.dtc')

if File(cArquivo) //verifica existencia do arquivo

	//Verifico se o alias está aberto e fecho
	If SELECT(cExport) > 0
		(cExport)->(dbCloseArea())
	EndIf

	//abro a tabela
	dbUseArea( .T.,"CTREECDX", cArquivo,cExport, .T., .F. )

	dbSelectArea(cExport)
	(cExport)->(dbGoTop())

	if chkFile(ctabela) //verifica se a tabela existe e abre
		While (cExport)->(!EOF())
			recLock((cTabela),.t.)
				for nC := 1 to len(aCampos)
					if (cTabela)->(FieldPos(aCampos[nC,1])) > 0 .and. (cExport)->(FieldPos(aCampos[nC,1]))
						if 'FILIAL' $ aCampos[nC,1] .or. (alltrim(cTabela) $ 'NNT|SC7|SE1|CT2' .and. ('FILORI' $ aCampos[nC,1] .or. 'FILDES' $ aCampos[nC,1] .or. 'FILENT' $ aCampos[nC,1] .or. 'FISCORI' $ aCampos[nC,1] .or. 'FILORIG' $ aCampos[nC,1] .or. 'MSFIL' $ aCampos[nC,1]))
							(cTabela)->&(aCampos[nC,1]) := FDePara((cExport)->&(aCampos[nC,1]), _cFil)
						else
							(cTabela)->&(aCampos[nC,1]) := (cExport)->&(aCampos[nC,1])
						endIF
					endIF
				next nC 
			msUnlock()
			(cExport)->(dbSkip())
		endDO
	endIF
endIF	
	    
Return
//----------------------------------------------------------------------------------------------------------------------
Static Function FGetOpe(_cFil,_dDTIni, _dDtFim, aTabelas) //pega operaçao a ser realizada
Local oRadio 		:= Nil
Local oDlg 			:= Nil
Local oPnGet    	:= Nil
Local oPnFec    	:= Nil
Local aDim	 		:= FWGetDialogSize(oMainWnd)
Local aDim2	 		:= FWGetDialogSize(oMainWnd)
Local nRadio 		:= 1
Local lSel			:= .F.
Local XFili			:= space(10)
Local xDtIni		:= stod('')
Local xDtFim		:= date()
Local oNo 			:= LoadBitmap( GetResources(), "LBNO"  )
Local oOk 			:= LoadBitmap( GetResources(), "LBTIK" )

Private nJanAltu    := 320
Private nJanLarg    := 600
Private cCadastro	:= 'Seleção de atividade'
Private oBrwPro		:= Nil


Default aButtons := {}

aDim[1] := aDim[1] * 0.2
aDim[2] := aDim[2] * 0.2
aDim[3] := aDim[3] * 0.8
aDim[4] := aDim[4] * 0.5

oDlg:=MSDialog():New(aDim[1],aDim[2],aDim[3],aDim[4],cCadastro,,,,,,,,,.T.)

// DEFINE MSDIALOG oDlg TITLE cCadastro FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL OF STYLE DS_MODALFRAME

oFwLayer := FwLayer():New()
oFwLayer:Init(oDlg,.f.,.t.)

oFwLayer:AddLine('SUP',0040,.T.)
oFwLayer:AddLine('INF',0060,.T.)
oFwLayer:addCollumn('GET',100,.T.,'SUP')
oFwLayer:addCollumn('GRID',100,.T.,'INF')

oPnGet := oFwLayer:GetColPanel('GET','SUP')
oPnFec := oFwLayer:GetColPanel('GRID','INF')

aDim2 := FWGetDialogSize(oPnFec)
aDim2[3] := aDim2[3] * 0.5
aDim2[4] := (aDim2[4] * 0.1) - 30

GetTabs(@aTabelas)

@0020, 0020 RADIO oRadio VAR nRadio ITEMS "Exportação","Importação" 	SIZE 150,040 OF oPnGet COLOR 0, 16777215 PIXEL //ON CLICK (fSetinfo(nRadio,@oSay))
@0050, 0020 Say 'Informe a filial a ser considerada' SIZE 100,015 of oPnGet Pixel
@0060, 0020 MSGET XFili SIZE 0100,0015 of oPnGet PIXEL 
@0030, 0140 Say 'Informe as datas de inicio e Fim para filtro ' SIZE 200,015 of oPnGet Pixel
@0040, 0150 MSGET xDtIni SIZE 0100,0015 of oPnGet PIXEL 
@0070, 0150 MSGET xDtFim SIZE 0100,0015 of oPnGet PIXEL 

oLbx := TWBrowse():New(aDim2[1],aDim2[2],aDim2[3],aDim2[4],,{"","Tabela","Filtra Data ?"},{10,40},oPnFec,,,,,,,,,,,,,, .T.)

oLbx:SetArray(aTabelas)
oLbx:bLine 			:= {|| {If(aTabelas[oLbx:nAt,1],oOk,oNo),aTabelas[oLbx:nAt,2],aTabelas[oLbx:nAt,3]}}
oLbx:bLDblClick 	:= {|| aTabelas[oLbx:nAt][01] := !aTabelas[oLbx:nAt][01]}
oLbx:bHeaderClick 	:= {|o,x| IIF(x == 1,trocaMrk(oLbx:nAt,aTabelas,1,@oLbx),nil)}

ACTIVATE MSDIALOG oDlg  CENTERED on Init EnchoiceBar(oDlg, {|| lSel := .T., oDlg:End(),oDlg:End()},{ || oDlg:End()},,{},,,.F.,.F.,.F.,.T.,'')


if !lSel
	nRadio := 0
	fwAlertInfo('Processo cancelado pelo operador','[Atividade]')
else
	_cFil 	:= XFili
	_dDTIni := xDtIni
	_dDtFim := xDtFim
endIF

return nRadio
//-----------------------------------------------------------------------------------------------------------------
Static Function GetCampos(cTabela)
Local aCampos 	:= {}
Local aList		:= {}
Local nC		:= 0

aList := FWSX3Util():GetAllFields(cTabela , .F. ) 

for nC := 1 to len(aList)
	// if X3USO(GetSX3Cache(aList[nC],"X3_USADO")) .or. 'FILIAL' $ alltrim(GetSX3Cache(aList[nC],'X3_CAMPO'))
		AADD(aCampos,{alltrim(GetSX3Cache(aList[nC],'X3_CAMPO')),GetSx3Cache(aList[nC],'X3_TIPO'), GetSx3Cache(aList[nC],'X3_TAMANHO'),GetSx3Cache(aList[nC],'X3_DECIMAL')})
	// endIF
next nC
	   	
return aCampos
//----------------------------------------------------------------------------------------------------------------------
Static Function FSetFil(cFilter,cTabela, _cFil, _dDTIni, _dDTFim)

If !Empty(_cFil) .or. !Empty(_dDTIni) .or. !Empty(_dDtFim)
	if !Empty(_cFil)
		cFilter := '('
		cFilter += cTabela + '->' +  iif(left(cTabela,1) == 'S',Subs(cTabela,2,2),cTabela) + "_FILIAL == '" + alltrim(_cFil) + "'" //considera informação e filial inserida pelo usuário
		if Len(_cFil) > 2 //caso informação inserida tenha tamanho maior que 2, considerar tbm prefixo da filial no filtro
			cFilter += ' .or. alltrim(' + cTabela + '->' +  iif(left(cTabela,1) == 'S',Subs(cTabela,2,2),cTabela) + "_FILIAL) == '" + Subs(alltrim(_cFil),1,2) + "'" 
		endIf
		cFilter += ')'
	endIF

	if cTabela $ 'CT2|SD2|CV3|SF3|SFT|SF2|SC5|SC6|SL1|SL2|SL4|AKT'
		IF !Empty(_dDTIni) .or. !Empty(_dDTFim)
			if !Empty(cFilter)
				cFilter += ' .and. '
			endIF

			if cTabela == 'CT2'
				cFilter += " DTOS(CT2->CT2_DATA) >= '" + DTOS(_dDTIni) + "' .and. DTOS(CT2->CT2_DATA) <= '" + DTOS(_dDTFim) + "'"
			elseif cTabela == 'SD2'
				cFilter += " DTOS(SD2->D2_EMISSAO) >= '" + DTOS(_dDTIni) + "' .and. DTOS(SD2->D2_EMISSAO) <= '" + DTOS(_dDTFim) + "'"
            elseif cTabela == 'CV3'
				cFilter += " DTOS(CV3->CV3_DTSEQ) >= '" + DTOS(_dDTIni) + "' .and. DTOS(CV3->CV3_DTSEQ) <= '" + DTOS(_dDTFim) + "'"
			elseif cTabela == 'SF2'
				cFilter += " DTOS(SF2->F2_EMISSAO) >= '" + DTOS(_dDTIni) + "' .and. DTOS(SF2->F2_EMISSAO) <= '" + DTOS(_dDTFim) + "'"
			elseif cTabela == 'SF3'
				cFilter += " DTOS(SF3->F3_EMISSAO) >= '" + DTOS(_dDTIni) + "' .and. DTOS(SF3->F3_EMISSAO) <= '" + DTOS(_dDTFim) + "'"
			elseif cTabela == 'SFT'
				cFilter += " DTOS(SFT->FT_EMISSAO) >= '" + DTOS(_dDTIni) + "' .and. DTOS(SFT->FT_EMISSAO) <= '" + DTOS(_dDTFim) + "'"
			elseif cTabela == 'SC5'
				cFilter += " DTOS(SC5->C5_EMISSAO) >= '" + DTOS(_dDTIni) + "' .and. DTOS(SC5->C5_EMISSAO) <= '" + DTOS(_dDTFim) + "'"
			elseif cTabela == 'SC6'
				cFilter += " DTOS(SC6->C6_ENTREG) >= '" + DTOS(_dDTIni) + "' .and. DTOS(SC6->C6_ENTREG) <= '" + DTOS(_dDTFim) + "'"
			elseif cTabela == 'SL1'
				cFilter += " DTOS(SL1->L1_EMISSAO) >= '" + DTOS(_dDTIni) + "' .and. DTOS(SL1->L1_EMISSAO) <= '" + DTOS(_dDTFim) + "'"
			elseif cTabela == 'SL2'
				cFilter += " DTOS(SL2->L2_EMISSAO) >= '" + DTOS(_dDTIni) + "' .and. DTOS(SL2->L2_EMISSAO) <= '" + DTOS(_dDTFim) + "'"
			elseif cTabela == 'AKT'
				cFilter += " DTOS(AKT->AKT_DATA) >= '" + DTOS(_dDTIni) + "' .and. DTOS(AKT->AKT_DATA) <= '" + DTOS(_dDTFim) + "'"		
			elseif cTabela == 'SL4'
				cFilter += " DTOS(SL4->L4_DATA) >= '" + DTOS(_dDTIni) + "' .and. DTOS(SL4->L4_DATA) <= '" + DTOS(_dDTFim) + "'"		
			endIF	
		endIF
	endIF
Endif
return
//----------------------------------------------------------------------------------------------------------------------
//troca filial
Static Function FDePara(_cFil, _xNewFil)
Local cFilAtu := '' //filial atualizada

if !Empty(_cFil)
	cFilAtu := alltrim(_xNewFil)
else
	cFilAtu := alltrim(_cFil)
endIf

return cFilAtu
//----------------------------------------------------------------------------------------------------------------------
Static Function GetTabs(aTabelas)

aadd(aTabelas,{.T.,'AK1',''})
aadd(aTabelas,{.T.,'AK2',''})
aadd(aTabelas,{.T.,'AK3',''})
aadd(aTabelas,{.T.,'AK5',''})
aadd(aTabelas,{.T.,'AK6',''})
aadd(aTabelas,{.T.,'AK8',''})
aadd(aTabelas,{.T.,'AKA',''})
aadd(aTabelas,{.T.,'AKB',''})
aadd(aTabelas,{.T.,'AKC',''})
aadd(aTabelas,{.T.,'AKD',''})
aadd(aTabelas,{.T.,'AKE',''})
aadd(aTabelas,{.T.,'AKG',''})
aadd(aTabelas,{.T.,'AKI',''})
aadd(aTabelas,{.T.,'AKJ',''})
aadd(aTabelas,{.T.,'AKK',''})
aadd(aTabelas,{.T.,'AKL',''})
aadd(aTabelas,{.T.,'AKM',''})
aadd(aTabelas,{.T.,'AKN',''})
aadd(aTabelas,{.T.,'AKO',''})
aadd(aTabelas,{.T.,'AKQ',''})
aadd(aTabelas,{.T.,'AKT','Sim'})
aadd(aTabelas,{.T.,'AKW',''})
aadd(aTabelas,{.T.,'AL1',''})
aadd(aTabelas,{.T.,'AL2',''})
aadd(aTabelas,{.T.,'AL3',''})
aadd(aTabelas,{.T.,'AL4',''})
aadd(aTabelas,{.T.,'AL6',''})
aadd(aTabelas,{.T.,'AL7',''})
aadd(aTabelas,{.T.,'AM1',''})
aadd(aTabelas,{.T.,'AMB',''})
aadd(aTabelas,{.T.,'AMC',''})
aadd(aTabelas,{.T.,'AMD',''})
aadd(aTabelas,{.T.,'AMG',''})
aadd(aTabelas,{.T.,'AMH',''})
aadd(aTabelas,{.T.,'AMI',''})
aadd(aTabelas,{.T.,'AMJ',''})
aadd(aTabelas,{.T.,'AMO',''})
aadd(aTabelas,{.T.,'AMQ',''})
aadd(aTabelas,{.T.,'AMR',''})
aadd(aTabelas,{.T.,'AMU',''})

aadd(aTabelas,{.T.,'CD2',''})
aadd(aTabelas,{.T.,'CT1',''})
aadd(aTabelas,{.T.,'CT2','Sim'})
aadd(aTabelas,{.T.,'CT5',''})
aadd(aTabelas,{.T.,'CTE',''})
aadd(aTabelas,{.T.,'CTG',''})
aadd(aTabelas,{.T.,'CTN',''})
aadd(aTabelas,{.T.,'CTO',''})
aadd(aTabelas,{.T.,'CTT',''})
aadd(aTabelas,{.T.,'CTS',''})
aadd(aTabelas,{.T.,'CV3','Sim'})
aadd(aTabelas,{.T.,'CVD',''})
aadd(aTabelas,{.T.,'CVE',''})
aadd(aTabelas,{.T.,'CVF',''})
aadd(aTabelas,{.T.,'CVN',''})

aadd(aTabelas,{.T.,'DHL',''})

aadd(aTabelas,{.T.,'FK1',''})
aadd(aTabelas,{.T.,'FK2',''})
aadd(aTabelas,{.T.,'FK3',''})
aadd(aTabelas,{.T.,'FK4',''})
aadd(aTabelas,{.T.,'FK5',''})
aadd(aTabelas,{.T.,'FK6',''})
aadd(aTabelas,{.T.,'FK7',''})
aadd(aTabelas,{.T.,'FK8',''})
aadd(aTabelas,{.T.,'FK9',''})
aadd(aTabelas,{.T.,'FKA',''})
aadd(aTabelas,{.T.,'FKB',''})

aadd(aTabelas,{.T.,'NNS',''})
aadd(aTabelas,{.T.,'NNT',''})
aadd(aTabelas,{.T.,'NNR',''})

aadd(aTabelas,{.T.,'SA1',''})
aadd(aTabelas,{.T.,'SA2',''})
aadd(aTabelas,{.T.,'SA5',''})
aadd(aTabelas,{.T.,'SA6',''})
aadd(aTabelas,{.T.,'SAD',''})
aadd(aTabelas,{.T.,'SAJ',''})
aadd(aTabelas,{.T.,'SAK',''})
aadd(aTabelas,{.T.,'SAL',''})

aadd(aTabelas,{.T.,'SB1',''})
aadd(aTabelas,{.T.,'SB2',''})
aadd(aTabelas,{.T.,'SB5',''})
aadd(aTabelas,{.T.,'SB6',''})
aadd(aTabelas,{.T.,'SBM',''})

aadd(aTabelas,{.T.,'SC1',''})
aadd(aTabelas,{.T.,'SC2',''})
aadd(aTabelas,{.T.,'SC5','Sim'})
aadd(aTabelas,{.T.,'SC6','Sim'})
aadd(aTabelas,{.T.,'SC7',''})
aadd(aTabelas,{.T.,'SCR',''})
aadd(aTabelas,{.T.,'SCS',''})
aadd(aTabelas,{.T.,'SCY',''})

aadd(aTabelas,{.T.,'SD1',''})
aadd(aTabelas,{.T.,'SD2','Sim'})
aadd(aTabelas,{.T.,'SD3',''})

aadd(aTabelas,{.T.,'SE1',''})
aadd(aTabelas,{.T.,'SE2',''})
aadd(aTabelas,{.T.,'SE5',''})
aadd(aTabelas,{.T.,'SE4',''})
aadd(aTabelas,{.T.,'SEA',''})
aadd(aTabelas,{.T.,'SEB',''})
aadd(aTabelas,{.T.,'SED',''})
aadd(aTabelas,{.T.,'SEE',''})

aadd(aTabelas,{.T.,'SF1',''})
aadd(aTabelas,{.T.,'SF2','Sim'})
aadd(aTabelas,{.T.,'SF3','Sim'})
aadd(aTabelas,{.T.,'SF4',''})
aadd(aTabelas,{.T.,'SF5',''})
aadd(aTabelas,{.T.,'SFT','Sim'})

aadd(aTabelas,{.T.,'SG1',''})

aadd(aTabelas,{.T.,'SL1','Sim'})
aadd(aTabelas,{.T.,'SL2','Sim'})
aadd(aTabelas,{.T.,'SL4','Sim'})

aadd(aTabelas,{.T.,'SN1',''})
aadd(aTabelas,{.T.,'SN2',''})
aadd(aTabelas,{.T.,'SN3',''})
aadd(aTabelas,{.T.,'SN4',''})
aadd(aTabelas,{.T.,'SN5',''})
aadd(aTabelas,{.T.,'SNC',''})
aadd(aTabelas,{.T.,'SNG',''})

aadd(aTabelas,{.T.,'SM4',''})
aadd(aTabelas,{.T.,'SY1',''})
aadd(aTabelas,{.T.,'SYD',''})

return
//----------------------------------------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------------------------------------------
Static Function trocaMrk(nIt,aArray, nOpc, oLbx)
Local nLin := 0

//MarkAll
if nOpc == 1
	for nLin := 1 to len(aArray)
		aArray[nLin,1] := !aArray[nLin,1]
	next
else
	aArray[nIt,1] := !aArray[nIt,1]
endIf

oLbx:Refresh()
Return(aArray)
