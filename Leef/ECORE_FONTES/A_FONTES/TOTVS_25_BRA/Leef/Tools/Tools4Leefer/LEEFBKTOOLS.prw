#include 'protheus.ch'
#Include "FWBROWSE.CH"
#include 'topconn.ch'
#include "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'Fileio.ch'
#DEFINE cVARSWAP "'%VAR_ALIAS%'"
#DEFINE cVARCOMP '%VAR_ALIAS%'

User Function LFBKPDD()
	Local aCoors    := FWGetDialogSize(oMainWnd)
	local oFWLayer          as  object

	//local nLogoWidth 		:= 52
	//Local nLogoHeight 		:= 21.6
	//Local nLogoMargin 		:= 15

	Private oOk := LoadBitmap(GetResources(), "LBOK")
	Private oNo := LoadBitmap(GetResources(), "LBNO")
	Private oLSTBSX			as 	Object
	Private oLSTBERP		as 	Object
	Private oTMGET1			as 	Object
	Private oTMGET2			as 	Object
	private oFold           as  object
	private oBrowseLeft     as  object
	private oBrowseRight    as  object
	Private oDlgPrinc       as  object
	private oSayFtp         as  object
	private oSayTot         as  object
	private oSayPend        as  object
	private oSayOk          as  object
	private oSayError       as  object
	Private oColumn    		as  object
	Private oColStat   		as  Object
	Private oMenuR			as  Object
	Private oMenuL			as  Object
	Private aSelSX  		:=  array(0,4)
	Private aSelErp			:=  array(0,4)
	private cCod              := Space(06)
	private cDesc             := Space(30)
	private cUrl              := Space(100)
	private cEnd              := Space(100)
	private cCliId            := Space(50)
	private cCliSt            := Space(100)
	private cCnpj             := Space(14)
	private cRetBUT1			:= ""
	private cRetBUT2			:=	 ""
	Private  oLayDir			:= Nil
	Private oPanLDCE			:= Nil
	Private oPanLDCD			:= Nil
	Private  oLayEsq			:= Nil
	Private oPDWLECE			:= Nil
	Private oPDWLECD			:= Nil
	Private oPUPLECE			:= Nil
	Private oPUPLECD			:= Nil
	Private oPDUP				:= Nil
	Private oPDDW				:= Nil
	Private oColDir
	Private oColEsq
	Private oButERP1		:= Nil
	Private oButERP2		:= Nil
	Private oButtSX1		:= Nil
	Private oButtSX2		:= Nil
	Private oButtSX4		:= Nil
	Private oButtSX5		:= Nil
	Private oButtSX6		:= Nil
	Private oButtBKP		:= Nil
	Private oButtRPO		:= Nil
	Private oButtFnt		:= Nil
	Private oButtVer		:= Nil
	Private oBTBACKBKK		:= Nil
	Private oGetERP			:= Nil
	Private oGetSX			:= Nil
	Private oDicX2			:= Nil
	Private oDicSX			:= Nil
	Private oTBar			:= Nil
	Private aTabSx	:= {}
	Private aTabNoSx:= {}
	Private cVarGErp   	:= space(20)
	Private cVarGSX   	:= space(20)
	PRivate aCFGLAY		:= array(0)
	Private BtnBlue	 	:= U_GET4LCSS('BtnBlue')
	Private cCssBlue2	:= U_GET4LCSS('cCssBlue2')
	Private cStyle3		:= U_GET4LCSS('cStyle3')
	oTMGET1 := Nil
	oTMGET2 := Nil
	//-------------------------------------
	//Inicialização de variáveis
	//-------------------------------------
	Private aSXTAB	:= {}
	Private aStrSZ	:= {}
	Private aTBFERP	:= {}
	Private aTBFSX	:= {}
	Private aTabErp	:= {} // FwMsgRun(NIL, {|oSay| aTabErp:=LfERPtbs(oSay)},"Lendo tabelas na SX2","Montando Array para o Grid")
	Private aArBusca:= {}
	Private aAMark	:= {}
	Private aTabProc:= {}



	//Private cStyle3   :=' QPushButton {background-image: url(rpo:LeefLg2.png);background-repeat: none; margin: 2px;'+;



	Private  cCSS := ''
	cCSS   += 'QPushButton { color: white }'
	cCSS   += 'QPushButton { font-weight: bolder }'
	cCSS   += 'QPushButton { border: 2px solid #CECECE }'
	cCSS   += 'QPushButton { background-color: green }'
	cCSS   += 'QPushButton { border-radius: 8px }'
	cCSS   += 'QPushButton:hover { background-color: #457432 } '
	cCSS   += 'QPushButton:hover { border-style: solid } '
	cCSS   += 'QPushButton:hover { border-width: 4px }'
	cCSS   += 'QPushButton:pressed { background-color: #355926 }'
	cCSS   += 'QPushButton:focus { background-color: #274c19 } '
	cCSS   += 'QPushButton:focus { border-style: solid } '
	cCSS   += 'QPushButton:focus { border-width: 8px }'
	Private cHORAEXP := FWTimeStamp(1)
	cHORAEXP := left(cHORAEXP,len(cHORAEXP)-2)
	cHORAEXP := right(cHORAEXP,len(cHORAEXP)-2)
	cRetBUT1:=GetPvProfString( "CSSBUTT","CSSBUT01" , space(255), GetSrvProfString("RootPath",space(255))+"\LFBKPCFG.INI")
	cRetBUT2:=GetPvProfString( "CSSBUTT","CSSBUT02" , space(255), GetSrvProfString("RootPath",space(255))+"\LFBKPCFG.INI")
	Define MsDialog oDlgPrinc Title 'Backup & Tools 4 Leefers' From aCoors[1], aCoors[2] to aCoors[3], aCoors[4] Pixel
	oFWLayer := FWLayer():New()
	oFWLayer:Init( oDlgPrinc,.T. )

	oFWLayer:addCollumn( "ColEsq", 85, .T. )
	oColEsq		:= oFWLayer:getColPanel( "ColEsq")

	oFWLayer:addCollumn( "ColDir", 15, .T.  )
	oColDir		:= oFWLayer:getColPanel( "ColDir" )

	 oTBar := TBar():New( oDlgPrinc, 48, 48, .T.,,,, .T. )
    oButtBKP := TBtnBmp():NewBar( 'cloud-download-svgrepo-com',,,,'Leef Backup', {|| L4TBackup() },.F., oTBar, .T., { || .T. },'Backup Tabelas', .F.,,, 1,"Backup",,,, .T. )
	oButtBKP:SetHasText( .T. ) // terá texto no botão
	// oButtBKP:SetBitmaps( "btbkpn" , 0)
	// oButtBKP:SetBitmaps( "btbkpp" , 1)
	// oButtBKP:SetBitmaps( "btbkpp" , 2)
	oButtBKP:cToolTip  := "Ferramenta de Backup das Tabelas do ERP e as SX. Permite Filtro de dados e escolha dos campos "

    oButtRPO := TBtnBmp():NewBar( 'patch_filled_icon',,,,'Patch do RPO ', {|| U_Shwptch() },.F., oTBar, .T., { || .T. },'Patch Aplicados ', .F.,,, 1,"PatchRPO",,,, .T. )
	oButtRPO:SetHasText( .F. ) // Não terá texto no botão
	oButtRPO:cToolTip  := "Ferramenta de que apresenta uma View DbTree dos PAtch Aplicados no RPO escolhido.(Padrão/Custom)"

///      oButtFnt := TBtnBmp():NewBar( 'database_data_base_download_save_svgrepo_com.svg',,,,'Fontes Custom', {|| U_L4TSRC() },.F., oTBar, .T., { || .T. },'' /*tooltip*/, .F.,,, 1,"FontesRPO",,,, .T. )
	   oButtFnt := TBtnBmp():NewBar( GEtApoRes("database_data_base_download_save_svgrepo_com.svg"),,,,'Fontes Custom', {|| U_L4TSRC() },.F., oTBar, .T., { || .T. },'' /*tooltip*/, .F.,,, 1,"FontesRPO",,,, .T. )
	oButtFnt:SetHasText( .F. ) // Não terá texto no botão
	oButtFnt:cToolTip  := "Checar os Fontes do RPO Custom."+CRLF+"Lista as Funções contidas no fonte."+CRLF+"Lista as dependências de cada Função."+CRLF+"As Dependências são as funções chamadas pela Função do Fonte)."+CRLF+"Esta analise vai somente até o primeiro nivel."
	oButtFnt:SetBitmaps( GEtApoRes("database_data_base_download_save_svgrepo_com.svg") , 0)

	 //oButtFnt := TSVG():New((oTBar:nheight/4 - nLogoHeight/2 ),oTBar:nWidth/2 - (nLogoWidth + nLogoMargin),oTBar,nLogoWidth,nLogoHeight,GEtApoRes("database_data_base_download_save_svgrepo_com.svg"),.T.)

	oButtVer := TBtnBmp2():New( 01 ,480,152,67,'btrpon',,,,{|| U_lfversao() },oTBar,,,.T. )
	oButtVer:SetHasText( .F. ) // Não terá texto no botão
	oButtVer:SetBitmaps( "btrpon" , 0)
	oButtVer:SetBitmaps( "btrpop" , 1)


	Activate MsDialog oDlgPrinc Center
Return NIL

Static Function T4LMemu
	if (oLayDir == NIL)
		oLayDir		:= FWLayer():New()  // MEnu
		oLayDir:init( oColDir, .T. )
		oLayDir:AddLine('LIND1', 30, .F.)
		oLayDir:AddLine('LIND2', 70, .F.)
		oLayDir:addCollumn( 'DLUP', 100 ,.T.,'LIND1')
		oLayDir:addCollumn( 'DLDW', 100 ,.T.,'LIND2')
		oLayDir:addWindow( 'DLUP' , "LOGOT4L","" , 100, .F., .T., {||  }, 'LIND1' )
		oLayDir:addWindow( 'DLDW' , "DWINFO","" , 100, .F., .T., {||  }, 'LIND2' )
		oPDUP   := oLayDir:getWinPanel('DLUP',"LOGOT4L",'LIND1')
		oPDDW   := oLayDir:getWinPanel('DLDW',"DWINFO",'LIND2')
		oPDUP:setCSS(cStyle3)
		oPDDW:setCSS(cStyle3)
		oButtSX1	:=tButton():New(  02,02,'Estimativa',oPDDW,{|| ChkMark(@aSelErp,@aSelSX,@oDicSX,@oDicX2),oBrowseRight:SetFocus() /*,oPainel:End()*/ },65,15,,,,.T.)
		oButtSX6	:=tButton():New(  22,02,'Backup    ',oPDDW,{|| U_LFSUPLOG(),oBrowseRight:SetFocus() /*,oPainel:End()*/ },65,15,,,,.T.)   //Está no fonte UF_MISC.PRW
		oBTBACKBKK	:=tButton():New(  42,02,'Sair      ',oPDDW,{|| SetObjBkp(.F.),oLayEsq:Hide(),oLayDir:Hide() },65,15,,,,.T.)
		oButtSX1:SetEnable(.F.)
		oButtSX6:SetEnable(.F.)
		oBTBACKBKK:SetEnable(.F.)
		oButtSX1:setCSS(BtnBlue)
		oButtSX6:setCSS(cCssBlue2)
	else
		oLayDir:Show()
	endif
return

Static Function L4TBackup
	T4LMemu()
	// Cria uma Layer com Painel da Esquerda
	if (oLayEsq == NIL)
		oLayEsq		:= FWLayer():New()  // Area dos Objtos
		oLayEsq:init( oColEsq, .T. )
		oLayEsq:AddLine('LIN11', 017, .F.)
		oLayEsq:AddLine('LIN12', 083, .F.)

		oLayEsq:addCollumn( 'LUPESQCESQ', 50 ,.T.,'LIN11') // Coluna 50 da do box oColEsq
		oLayEsq:addCollumn( 'LUPESQCDIR', 50 ,.T.,'LIN11') // Coluna 50 da do box oColEsq

		oLayEsq:addWindow( 'LUPESQCESQ' , "UPWINSX","SX" , 100, .F., .T., {||  }, 'LIN11' ) // "Tabelas SX"
		oLayEsq:addWindow( 'LUPESQCDIR' , "UPWINERP","ERP" , 100, .F., .T., {||  }, 'LIN11' ) // "Tabelas SX"

		oPUPLECE   := oLayEsq:getWinPanel('LUPESQCESQ',"UPWINSX",'LIN11')
		oPUPLECD   := oLayEsq:getWinPanel('LUPESQCDIR',"UPWINERP",'LIN11')

		oPUPLECE:setCSS(cStyle3)
		oPUPLECD:setCSS(cStyle3)

		oLayEsq:addCollumn( 'LDWESQCESQ', 50 ,.T.,'LIN12') // Coluna 50 da do box oColEsq
		oLayEsq:addCollumn( 'LDWESQCDIR', 50 ,.T.,'LIN12') // Coluna 50 da do box oColEsq
		oLayEsq:addWindow( 'LDWESQCESQ' , "WINSX","Tabelas SX" , 100, .F., .T., {||  }, 'LIN12' ) // "Tabelas SX"
		oLayEsq:addWindow( 'LDWESQCDIR' , "WINERP","Tabelas ERP" , 100, .F., .T., {||  }, 'LIN12' ) // "Tabelas SX"
		oPDWLECE   := oLayEsq:getWinPanel('LDWESQCESQ',"WINSX",'LIN12')
		oPDWLECD   := oLayEsq:getWinPanel('LDWESQCDIR',"WINERP",'LIN12')
		oPDWLECD:setCSS(cStyle3)

		oButtSX2 := tButton():New( 	2,180,'Limpa Sel.',oPUPLECD,{|| ClearSel(Nil,@oBrowseRight,.F.) /*,oPainel:End()*/ },35,11,,,,.T.)
		oButtSX3 := tButton():New(  2,180,'Limpa Sel.',oPUPLECE,{|| ClearSel(@oBrowseLeft,Nil,.F.) /*,oPainel:End()*/ },35,11,,,,.T.)
		oButtSX2:setCSS(cRetBUT1)
		oButtSX3:setCSS(cRetBUT2)
		oBTBACKBKK:SetEnable(.T.)
	else
		oLayEsq:Show()
	endif
	aSXTAB	:= LfSXTbs()
	aStrSZ	:= Tab4SX()
	//  ## B ROWSE DA ESQUERDA  ###
	U_LFBKTSX(@oPDWLECE,'Tabelas SX',{},@aSXTAB,@oBrowseLeft,'aSXTAB',@oMenuL,@aSelSX,@oDicSX)
	SXBusca(@oPUPLECE,@oGetSX,@aSXTAB,@oBrowseLeft,@cVarGSX)


	//  ##   BROWSE DA DIREITA  ###
	U_LFBKTSX(@oPDWLECD,'Tabelas ERP',{},@aTabErp,@oBrowseRight,'aTabErp',@oMenuR,@aSelErp,@oDicX2)
	SXBusca(@oPUPLECD,@oGetERP,@aTabErp,@oBrowseRight,@cVarGErp,.F.)

	SetObjBkp() // Set objetos, desbilita boroes ou habilita
return


static Function SetObjBkp(lEntSai)
	Default lEntSai := .T.
	if lEntSai
		oButtBKP:SetEnable(.F.)
		oButtFnt:SetEnable(.F.)
		oButtRPO:SetEnable(.F.)
		oButtSX1:SetEnable(.T.)
		oButtSX6:SetEnable(.T.)
		oBTBACKBKK:SetEnable(.T.)
		lVisible := .F.
		oButtBKP:lVisible := .F.
		oButtFnt:lVisible := .F.
		oButtRPO:lVisible := .F.
		oDlgPrinc:lEscClose := .F.
	else
		oButtBKP:SetEnable(.T.)
		oButtFnt:SetEnable(.T.)
		oButtRPO:SetEnable(.T.)
		oButtSX1:SetEnable(.F.)
		oButtSX6:SetEnable(.F.)
		oBTBACKBKK:SetEnable(.F.)
		oButtBKP:lVisible := .T.
		oButtFnt:lVisible := .T.
		oButtRPO:lVisible := .T.

		oDlgPrinc:lEscClose := .T.
	endif
Return



Static Function SXBusca(oPainel,oGetXX,aArBusca,oBrwSeek,cVarGBSC,lBRowse)
	Local oSay4 := Nil
	Local bGetBrwB := {|self, cText, nKey| lfKeyPress(self, cText, nKey,@oBrwSeek,@aArBusca,3), oBrwSeek:Refresh()}
	Local bGetLstB := {|self, cText, nKey| fKeyPress(self, cText, nKey,@oBrwSeek,@aArBusca,3), oBrwSeek:Refresh()}
	Local _bGetKey := Nil
	Default lBrowse := .T.
	_bGetKey := if(lBRowse,bGetBrwB,bGetLstB)
	oSay4    := TSay():New( 03,01,{||"Buscar "},oPainel,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,013)
	oGetXX   := TGet():New( 03,60,{|u| If(PCount()>0,cVarGBSC:=u,cVarGBSC)}       ,oPainel     ,064  ,008  ,'@!',  /*bValid*/,CLR_BLACK, CLR_WHITE,,,,.T.,"",,,.F.,.F.,{|| },.F.,.F.,"","cVarGBSC",,,, .F.,)
	oGetXX:bGetKey    := _bGetKey
return


//  	Local aCampos := {"E1_PREFIXO", "E1_NUM", "E1_PARCELA","E1_VALOR","E1_CLIENTE"}
//  	cHTMLINI+="<html>"
//  	cHTMLINI+="<head>"+RetTelCSS()+"</head>"
//  	cHTMLINI+="<body><b>Tabela "
//  	cVarTAb:=''
//  	nTam := len (aSelErp)
//  	For nCnt:= 1 to nTam
//  		cVarTAb+= aSelErp[nCnt,2]+iif(nCnt<nTam,',','')
//  	Next nCnt
//  	cHTMLINI+=cVarTAb+"</b>"
//  	cHTMLINI+="<table>"
//  	cCabTab:="<tr>"
//  	oDicX2:cTAbMrk := "SE1"
//  	oDicX2:X3TBDATA(aCampos," E1_VENCTO Between '20240601' And '20240630' ")
//  	aDAdos:=oDicX2:aTABDATA
//  
//  	For nll:=1 to len (aCampos)
//  		cCabTab+="<th>"+aCampos[nll]+"</th>"
//  	next
//  	cCabTab+="</tr>"
//  	cSepArea:="<TR></TR>"
//  	cHtml:= cHTMLINI + cCabTab
//  	cHTML+=cSepArea
//  	cHTML+=cSepArea
//  	For nll:=1 to len (aDAdos)
//  		cHTML+="<TR>"
//  		aLinha:= aDados[nLL]
//  		For nkk:=1 to len (aLinha)
//  			cTipoCmp:=VALTYPE(AlINHA[NKK])
//  			xCONTEUDO := AlINHA[NKK]
//  			if cTipoCmp = "C"
//  				cHTML+="<TD id='esquerda'>"+xCONTEUDO+"</TD>"
//  			elseif cTipoCmp = "N"
//  				cHTML+="<TD id='direita'>"+TRANSFORM(xCONTEUDO,"@E 999,999.99")+"</TD>"
//  			elseif cTipoCmp = "D"
//  				cHTML+="<TD id='centro'>"+dtoc(xCONTEUDO)+"</TD>"
//  			elseif cTipoCmp = "L"
//  				cHTML+="<TD id='centro'>"+iif(xCONTEUDO,'true','false')+"</TD>"
//  			endif
//  		next
//  		cHTML+="</TR>"
//  	next
//  	cHTMLFIM+="</table>"
//  	cHTMLFIM+="</body>"
//  	cHTMLFIM+="</html>"
//	cHTML+=cHTMLFIM
	// MessageBox(cHTML,"Análise",0)

Static function ChkMark(aSelErp,aSelSX,oDicSX,oDicX2)
	Local  		nCnt := 0
	Local 		nTotSeg:=0
	Local nMinutos:= 0
	Local nHora:= 0
	Local cMinPrv:= ''
	Local cHorPrv:= ''
	Local cHTML := ''
	Local cCabTab:=''
	Local cHTMLINI :=''
	Local cHTMLFIM := ''
	Local cSepArea :=''
	Local nTotKB := 0
	Local nTotRec := 0

	cHTMLINI+='<html>'
	cHTMLINI+='<head>'+RetTelCSS()+'</head>'
	cHTMLINI+='<body><b>Estimativa tempo de Backup</b>'
	cHTMLINI+='<table> class="blueTable"'
	cCabTab:='<thead>'
	cCabTab:='<tr>'
	cCabTab+='<th>Alias</th>'
	cCabTab+='<th>Tam KB</th>'
	cCabTab+='<th>Registros.</th>'
	cCabTab+='<th>Prev.(h)</th>'
	cCabTab+='<th>Prev.(m)</th>'
	cCabTab+='</tr>'
	cCabTab+='</thead>'
	 
	cHTMLFIM+='</table>'
	cHTMLFIM+='</body>'
	cHTMLFIM+='</html>'

	cSepArea:='<TR></TR>'

	cHtml:= cHTMLINI + cCabTab + '<tbody>'
	cHTML+=cSepArea
	For nCnt:= 1 to len (aSelErp)
		aReTmp:=LSpeed(aSelErp[nCnt,3],.F.,oDicX2)
		cHTML+= aReTmp[2]
		nTotSeg += aReTmp[1]
		nTotKB += aReTmp[3]
		nTotRec += aReTmp[4]
	Next nCnt
	For nCnt:= 1 to len (aSelSX)
		aReTmp:=LSpeed(aSelSX[nCnt,3],,oDicSX)
		cHTML+= aReTmp[2]
		nTotSeg += aReTmp[1]
		nTotKB += aReTmp[3]
		nTotRec += aReTmp[4]
	Next nCnt
	nHora:=int((nTotSeg/3600))
	nMinutos:=int(MOD(((nTotSeg/60)),60))
	cMinPrv:=alltrim(cvaltochar(transform(nMinutos,"@E 99")))
	cHorPrv:=alltrim(cvaltochar(transform(nHora,"@E 999")))

	cTotKB :=alltrim(cvaltochar(transform(nTotKB,"@E 999,999,999")))
	cTotRec :=alltrim(cvaltochar(transform(nTotRec,"@E 999,999,999")))

	cHTML+=cSepArea
	cHTML+='<TR>'
	cHTML+='<TD id="centro">TOTAL</TD>'
	cHTML+='<TD id="direita">'+cTotKB+'</TD>'
	cHTML+='<TD id="direita">'+cTotRec+'</TD>'
	cHTML+='<TD id="direita">'+cHorPrv+'</TD>'
	cHTML+='<TD id="direita">'+cMinPrv+'</TD>'
	cHTML+='</TR>'
	cHTML+='</tbody>'+cHTMLFIM
	MessageBox(cHTML,"Análise",0)
return

Static Function LSpeed(xTabela,lSqlArr,oDicX)
	Local lSpeedTime 	:= .T.
	Local aRetTime		:= {}
	Local nStart := Seconds()
	Local cPrevisao := ''
	Local nTotTime := 0
	Local nTotKB := 0
	Local nTotRec := 0
	Default lSqlArr := .F.
	if (LFStrongOT(xTabela))
		Dbselectarea(xTabela)
		aHeader := {}
		PEGHEAD(xTabela,@aHeader)
		Processa({||aRetTime:= GeraCSV(xTabela,,aHeader,lSpeedTime,lSqlArr,oDicX)},"Aguarde","Calculando tempo",.F.)
		nElapsed 	:= Seconds() - nStart
		nTamArq		:= aRetTime[1,1]
		nNRegTst	:= aRetTime[1,2]
		nTotRec		:= aRetTime[1,3]
		if nNRegTst > nElapsed
			nRegPS := (nNRegTst / nElapsed)   // Registros por segundo
		else
			nRegPS := (nElapsed / nNRegTst)   // Registros por segundo
		endif
		// 50 REgistros processados,
		//divido pel otempo do processamento em segundos.
		// assim obtenho Registros por Segundo
		nTamReg := (nTamArq / nNRegTst )    // TAmanho de um Registro
		//50 REgistros processados,
		//dividos pelo numero em Bytes.
		// assim obtenho o Tamanho de Cada Registro
		nBytesPS := (nRegPS * nTamReg )    // Bytes por Segundo
		//Qts de Registros processados por Segundo
		//Multiplicado pelo tamano do Registro .
		//assim obtenho o Bytes por Segundo
		nPrvSeg := (nTamArq /nBytesPS )    // Prev em SEgundos para o Arquivo
		// Divido o Tamanho do Arquivo por Bystes/S
		//assim obtenho o tempo em segundos para finalizar o backup
		nTotTime := (nTotRec  / nRegPS)

		nHora:=int((nTotTime/3600))
		nMinutos:=int(MOD(((nTotTime/60)),60))
		cMinPrv:=alltrim(cvaltochar(transform(nMinutos,"@E 99")))
		cHorPrv:=alltrim(cvaltochar(transform(nHora,"@E 999")))
		cTotRec:=alltrim(cvaltochar(transform(nTotRec,"@E 999,999,999")))
		cKByte:=transform(((nTamReg * nTotRec)/1000),"@E 999,999,999")
		// cPrevisao:= xTabela +",com "+ cKByte +", Previsão " +" com("+cTotRec+")registros: " +cHorPrv+ "hs, "+cMinPrv+ "m." + CRLF
		cLinTxt:='<TD id="centro">' +xTabela+'</TD>'
		cLinTxt+='<TD id="direita">'+cKByte +'</TD>'
		cLinTxt+='<TD id="direita">'+cTotRec+'</TD>'
		cLinTxt+='<TD id="direita">'+cHorPrv+'</TD>'
		cLinTxt+='<TD id="direita">'+cMinPrv+'</TD>'
		cPrevisao:='<TR>'+cLinTxt+'</TR>'
		nTotKB := ((nTamReg * nTotRec)/1000)

	else
		MsgAlert("[NAO CONSEGUIU ABRIR TABELA " + xTabela + "]")
	endif
return({nTotTime,cPrevisao,nTotKB,nTotRec})





Static Function ClearSel(oBrowseL,oBrowseR,lBrowse)
	Local nPAtuR:=0
	Local nPAtuL:=0
	Default oBrowseL := Nil
	Default oBrowseR := Nil
	Default lBrowse := .T.
	if oBrowseR != Nil
		if lBrowse
			nPAtuR:=oBrowseR:At()
		else
			nPAtuR:=oBrowseR:nAt
		endif
		aEval(aSelErp,{|X| X[1]:=.F.})
		aSelErp	:=  array(0,4)
		oBrowseR:Refresh()
		if lBrowse
			oBrowseR:Goto(nPAtuR)
		else
			oBrowseR:GoPosition(nPAtuR)
		endif
	endif
	if oBrowseL != Nil
		if lBrowse
			nPAtuL:=oBrowseL:At()
		else
			nPAtuL:=oBrowseL:nAt
		endif
		aEval(aSelSX,{|X| nRSXTAB:=X[1],aSXTAB[nRSXTAB,1]:=.F.})
		oBrowseL:Refresh()
		if lBrowse
			oBrowseL:Goto(nPAtuL)
		else
			oBrowseL:GoPosition(nPAtuL)
		endif
		aSelSX  		:=  array(0,4)
	endif
return


Static Function GetMarkeds(aTmpArr,lVer_clr,oTMget,cResponse)
	Local _aDados := {}
	Local nX
	Default lVer_clr := .T.
	For nX:=1 to len(aTmpArr)
		aRegLst:=aTmpArr[nX]
		if lVer_clr
			If aRegLst[1]
				aaDD(_aDados,aRegLst[2]) // aRegLst[2]
			endif
		else
			aTmpArr[nX,1]		 := .F.
		Endif
	Next
return(_aDados)


Static Function lfKeyPress(oObjeto, cTextoComp, nKey,oListBox,aArrayT,nColPos)
	Local cTexDigit := upper(Alltrim(cTextoComp))
	Local nTamDigit := Len(cTexDigit)
	Local nColPosi	:=oListBox:Colpos()
	if nTamDigit > 0
		if nColPosi>1
			nColPos:= nColPosi
		endif
		nPos := aScan(aArrayT , {|x| upper(left(alltrim(x[nColPos]),nTamDigit)) == cTexDigit } )
		if nPos>=0
//			oListBox:GoPosition(nPos)
			oListBox:Goto(nPos)
			oListBox:Refresh()
		endif
	endif
Return

Static Function fKeyPress(oObjeto, cTextoComp, nKey,oListBox,aArrayT,nColPos)
	Local cTexDigit := upper(Alltrim(cTextoComp))
	Local nTamDigit := Len(cTexDigit)
	if nTamDigit > 0
		nPos := aScan( oListBox:aArray, {|x| upper(left(alltrim(x[nColPos]),nTamDigit)) == cTexDigit } )
		if nPos>=0
			oListBox:GoPosition(nPos)
			oListBox:Refresh()
		endif
	endif
Return

static function LFHeadOrd(oList, aArray, nColClick)
	Static nColAnt
	Static lInvOd1:=.F.
	Static lInvOd2:=.F.
	Local nColHead:=len(oList:aHeaders)
	if nColAnt == nil
		nColAnt := 0
	endif
	if (nColClick == 0) .or. (nColClick == 1)
		return
	endif
	if nColHead>2
		if (nColAnt == nColClick)
			if nColClick == 2
				lInvOd1 := !(lInvOd1)
				lInv:=lInvOd1
			elseif nColClick == 3
				lInvOd2 := !(lInvOd2)
				lInv:=lInvOd2
			endif
		else
			lInv:=.F.
			if nColClick == 2
				lInvOd1 := .F.
			elseif nColClick == 3
				lInvOd2 := .F.
			endif
		endif
		if !(lInv)
			Asort(aArray,,, { |x,y| x[nColClick] < y[nColClick] }) //Ordena o array
		else
			Asort(aArray,,, { |x,y| x[nColClick] > y[nColClick] }) //Ordena o array
		endif
		oList:Refresh()
		nColAnt := nColClick
	endif
Return


static function LfAdMrCl(p_aAMark)
	Local nIndex := 1
	For nIndex := 1 To Len( p_aAMark )
		ASize( p_aAMark[ nIndex ], Len( p_aAMark[ nIndex ] ) + 1 )
		AIns( p_aAMark[ nIndex ], 1 )
		p_aAMark[ nIndex, 1 ] := .F.
	Next
Return(p_aAMark)

static Function MarkSXs(p_aAMark,aTAbCnf)
	Local nIndex := 1
	Local nPos := 0
	aSelSx := Array(0,4)
	For nIndex := 1 To Len( p_aAMark )
		if (nPos:=Ascan(aTAbCnf,{|X| X[1] == p_aAMark[nIndex,2]})) > 0
			p_aAMark[ nIndex, 1 ] := .T.
			aadd(aSelSX,{nIndex,.T.,p_aAMark[nIndex,2],p_aAMark[nIndex,3]})
		endif
	Next
	aTBFSX:=p_aAMark
Return(p_aAMark)

Static Function Troca(nIt, aArray,lValTam,oBrowse,aSelection,lErp,oDicX)
	//MarkAll(aArray)
	Local lSegue := .T.
	Local aLstCmp := {}
	default lValTam  := .T.
	Default lERP := .F.
	aArray[nIt, 1]:= !aArray[nIt, 1]
	if aArray[nIt, 1]
		if lValTam
			if !(VeridTam(aArray[nIt, 2]))
				aArray[nIt, 1]:= !aArray[nIt, 1]
				lSegue := .F.
			endif
		endif
		if lERP
			if valtype(oDicX) == 'O'
				if !(oDicX == Nil)
					// ## ROTINA 1
					// Ao selecionar a tabela monta a lista de campos  para o backup,
					// Campo já marcados co o Recno na ultima posicao
					oDicX:cTabMrk:=aArray[nIt,2]
					oDicX:X3FLDMRK(aArray[nIt,2])
					aLstCmp:= oDicX:aX3TABFLD
					aeval(aLstCmp,{|Z| Z[1]:= .T. })
					oDicX:aX3TABSEL   := aLstCmp
					oDicX:LFFLDBRW(aLstCmp)
					BLKIMP(@oDicX)
				endif
			endif
		endif
	else
		if lERP
			if valtype(oDicX) == 'O'
				if !(oDicX == Nil)
					oDicX:cTabMrk:=aArray[nIt,2]
					oDicX:CKTBMRK(.T. /*lDel*/)
				endif
			endif
		endif
	endif
	if (nPosSe:= Ascan(aSelection,{|X| X[1] == nIt})) > 0
		aSelection[nPosSe,2]:=aArray[nIt,1]
	else
		if aArray[nIt,1]
			aadd(aSelection,{nIt,aArray[nIt,1],aArray[nIt,2],aArray[nIt,3]})
		endif
	endif
	oBrowse:Refresh()
	oBrowse:GoPosition(nIt)
Return(aArray)

Static Function BLKIMP(oDicX)
	//Local aCampos:={}
	local affCmps:={}
	local oDicNovo:=NIL
	oDicX:X3TBDATA()
	aDados:=oDicX:aTABDATA
	aEval(oDicX:aTABSTRC,{|X| aadd(affCmps,X[1])})

	oDicNovo:= LeefDic():New()
	oDicNovo:LFBRW(,,,affCmps,aDados,,.T.,oDicX:aTABSTRC)
	Freeobj(oDicNovo)
	oDicNovo:=NIL
REturn



static function VeridTam(cTabEsc)
	Local aAreTMP := getarea()
	Local nPos:=Ascan(aStrSZ,{|X| X[1] == cTabEsc})
	Local lRet := .T.
	Local lNoFiltro:=.T.
	if nPos >0
		lNoFiltro:= Empty(aStrSZ[nPos,2])
	endif
	if lNoFiltro
		cRegTmp:=alltrim(cvaltochar((LfLastRcn(cTabEsc))))
		if val(cRegTmp) > 1000
			lRet := .F.
			if FWAlertYesNo("Tabela "+cTabEsc+" com muitos Registros("+cRegTmp+"), Dejesa continuar?", "LeefBK")
				lRet := .T.
			endif
		endif
	endif
	restarea(aAreTmp)
return(lRet)


Static Function MarkAll(aArray)
	Local nY := 0
	For nY := 1 to len(aArray)
		aArray[nY, 1] := .F.
	Next
Return(aArray)

Static Function ClearMarks(aArray)
	Local nY := 0
	For nY := 1 to len(aArray)
		aArray[nY, 1] := .F.
	Next
Return(aArray)



Static function CriaArrERP(aTabErp,oDicX)
	private oSay := Nil
	private lRestart:= .F.
	if !(lRestart := (len(aTabErp) == 0))
		lRestart:=(len(aTabErp[1]) == 2)
	endif
	if lRestart
		cTimeIni:=TIME()
		oDicX:X2TOARR()
		aTabErp:= oDicX:aSX2DATA
	endif
return


// 	aStSTMP:=U_LFLBMrk(aSXTAB,{'Check','SX-Table','Description'},'LeefBK - SX Tables',{2})
// 	aStrSZ:=LfAdSXDS(aStSTMP)
// 	cLstSX:=''
// 	aeval(aStSTMP,{|X| cLstSX += X + ',' })
// 	cLstSX := left(cLstSX,len(cLstSX)-1)

// 	for kk:=1 to len(aTabela)
// 		xTabela:= aTabela[kk]
// 		xMsg02 := "Exportando tabela ("+xTabela+") + ("+cLstSX+")"
// 		xMsg01 := "Iniciando..."
// 		FwMsgRun(NIL, {|oSay| GeraExcel(xTabela,oSay)},xMsg01,xMsg02)
// 	Next
// 	if len(aZIPLFBK)>0
// 		cLstArq:=''
// 		nCont := 0
// 		cTmpAlia:=''
// 		aeval(aTabNoSx,{|X| cTmpAlia:= X[1] , cLstArq += "Tabela: "+X[1]+" " , iif(((nPos:=(Ascan(aTabSx,{|T| T[1] == cTmpAlia })))>0),cLstArq += aTabSx[nPos,2],'') , cLstArq += " - "+X[2]+ CRLF })
// 		if len(cRetArqZip:=LeefBK(aZIPLFBK)) > 0
// 			cMsg:="Gerado om sucesso o arquivo ("+cRetArqZip+") "+CRLF+"Contém os arquivos:"+CRLF+cLstArq
// 			FWAlertSuccess(cMsg, "LeefBK")
// 			if FWAlertYesNo("Dejesa Salvar em outra Pasta ?", "LeefBK")
// 				bError := ErrorBlock( {|| lRet := .F., LFBKErr(  ) } )
// 				Begin Transaction
// 					cSavArq:=''
// 					cPasta:=alltrim(LeefBkSv())
// 					if right(cPasta,1) <> '\'
// 						cPasta+='\'
// 					endif
// 					if (nPos:=RAT('\',cRetArqZip)) >0
// 						cSavArq:=cPasta+right(cRetArqZip,(len(cRetArqZip)-nPos))
// 					else
// 						cSavArq:=cPasta+cRetArqZip
// 					endif
// 					if !(lRetCpy:=__CopyFile( cRetArqZip, cSavArq ))
// 						FWAlertError( "Erro ao Salvar LeefBK:"+CRLF+"Origem: "+cRetArqZip+CRLF+"Destino: "+cSavArq)
// 					else
// 						FWAlertSuccess( "LeefBK salvo com sucesso !"+CRLF+"Origem: "+cRetArqZip+CRLF+"Destino: "+cSavArq,"LeefBK")
// 					endif
// 				End Transaction
// 				ErrorBlock(bError)
// 			endif
// 		else
// 			FWAlertError( "Erro ao Gerar o LeefBK, arquivo ("+cRetArqZip+")" )
// 		endif
// 
// 	endif
// Return
// 
static function LfAdSXDS(p_aAMark)
	Local nIndex := 1
	Local aTmpSX := Tab4SX()
	Local aRetSX := {}
	For nIndex := 1 To Len( p_aAMark )
		if ((nPos:=(Ascan(aTmpSX,{|X| X[1] == p_aAMark[nIndex]}))) > 0)
			aadd(aRetSX,aTmpSX[nPos])
		else
			aadd(aRetSX,{p_aAMark[nIndex],''})
		endif
	Next
Return(aRetSX)

static Function LFBKErr()
	FWAlertInfo("Deu ruim")
	If InTransact()
		DisarmTransaction()
	EndIf
	Break
Return

Static Function GeraExcel(xTabela,oSay)
	Local aHeader := {}
	local nTT
	if (!(left(xTabela,2) == 'SX') .and. (!(xTabela=="SIX")))
		For nTT:=1 to  len(aStrSZ)
			aHeader := {}
			cTabSx	:=aStrSZ[nTT,1]
			cCmpSx	:=aStrSZ[nTT,2]
			cCmpSx  :=iif(cVARCOMP$cCmpSx,strtran(cCmpSx ,cVARCOMP,xTabela),cCmpSx)
			cCmpSx  := alltrim(cCmpSx)
			ctxt:="Exportando SX->"+cTabSx+" of Table("+xTabela+")"
			ctxt:="Gerando Backup da Tabela ("+xTabela+")... "
			oSay:SetText(ctxt)
			ProcessMessages()
			PEGASX(cTabSx,@aHeader,xTabela,cCmpSx,oSay)
		Next
		nPos:=Ascan(aTabSx,{|X| X[1] == xTabela})
		if nPos>0
			aTabSx[nPos,2]:= aTabSx[nPos,2] +')'
		endif
	endif
	if (LFStrongOT(xTabela))
		Dbselectarea(xTabela)
		aHeader := {}
		PEGHEAD(xTabela,@aHeader)
		ctxt:="Gerando Backup da Tabela ("+xTabela+")... "
		oSay:SetText(ctxt)
//		GeraCSV(xTabela,,aHeader)
		Processa({||GeraCSV(xTabela,,aHeader)},"Aguarde","Gerando Planilha",.F.)
	else
		MsgAlert("[NAO CONSEGUIU ABRIR TABELA " + xTabela + "]")
	endif
Return

Static Function LFStrongOT(xTabela)
	Local   lTabOpen:=.F.
	Local cAlias := xTabela
	Local cArqTab := ''
	Local aLocalAr:=getarea()
	DbSelectarea(xTabela)
	If !(lTabOpen:=ChkFile(xTabela, .F.))
		cAlias := xTabela
		cArqTab := RetSqlName(xTabela)
		CheckFile(cAlias, cArqTab)
		If !(ChkFile(xTabela, .F.))
			Sleep(1000)
		endif
		if ChkFile(xTabela, .T.)
			lTabOpen:=.T.
		endif
	endif
	restarea(aLocalAr)
Return(lTabOpen)

static Function LfLastRcn(cTabLEEF)
	Local aAreaSv:= getarea()
	Local nOrderLF	:= 0
	Local nRecnoLF	:= 0
	Local nLastRcn	:= 0
	Local lTabOpen	:= .F.
	if (lTabOpen:=LFStrongOT(cTabLEEF))
		nOrderLF	:= (cTabLEEF)->( indexOrd() )
		nRecnoLF	:= (cTabLEEF)->( recno() )
		(cTabLEEF)->(Dbsetorder(0))
		(cTabLEEF)->(dbgobottom())
		nLastRcn:=(cTabLEEF)->(recno())
		(cTabLEEF)->( dbSetOrder( nOrderLF ) )
		(cTabLEEF)->( dbGoTo( nRecnoLF ) )
	endif
	restarea(aAreaSv)
Return(nLastRcn)


static function PEGASX(cTabSx,aHeader,xTabela,cCmpSx,osay)
	local cCampo 	:= ''
	local xMask 	:= ''
	Local cTipoCmp	:= ''
	Local nSizeCmp	:= 0
	Local nDecCmp	:= 0
	local cDirDocs  := MsDocPath()+'\'
	Local nHandle
	Local cSepX     :=  ";"
	Local cCrLf 	:= Chr(13) + Chr(10)
	Local nX
	Local _ni
	Local nRegTmp := 0
	local cRegAtu :=  ''
	local cRegTmp := ''
	Local nCampAtu := 0
	Local _cFiltro := ''
	Local lSXTOTAL := Empty(alltrim(cCmpSx))
	Local cARKCSV  := cDirDocs+iif(Empty(cCmpSx),'',xTabela)+cTabSx+cEmpAnt+cFilAnt+cHORAEXP+'.CSV'
	Default aHeader := {}
	_cFiltro := cCmpSx
	if !(File(cARKCSV))
		DbSelectArea(cTabSx)
		(cTabSx)->(DbSetorder(1))
		(cTabSx)->(DbGotop())
		aTabHd := (cTabSx)->(DBSTRUCT())
		For nCampAtu := 1 To FCount()
			cCampo:=(cTabSx)->(FieldName(nCampAtu))
			cTipoCmp:=aTabHd[nCampAtu,2]
			nSizeCmp:=aTabHd[nCampAtu,3]
			nDecCmp:=aTabHd[nCampAtu,4]
			xMask:=''
			if cTipoCmp = "C" .or. cTipoCmp = "L" .or. cTipoCmp = "M"
				xMask:="@!"
			elseif cTipoCmp = "N"
				xMask:=repl('9',nSizeCmp)+iif(nDecCmp>0,"."+repl('9',nDecCmp),'')
			elseif cTipoCmp = "D"
				xMask:="@E 99/99/9999"
			endif
			aadd(aHeader, {cCampo,cCampo ,xMask,nSizeCmp,nDecCmp,'','',cTipoCmp,'TEMP1','R'})
		Next
		if len(aHeader) >0
			nHandle := MsfCreate(cARKCSV,0)
			If nHandle > 0
				// Grava o cabecalho do arquivo
				aEval(aHeader, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(aHeader), cSepX , "") ) } )
				fWrite(nHandle, cCrLf ) // Pula linha
				nRegTmp:=0
				ctxt:="Generation DATA from Table("+cTabSx+" From  "+xTabela+") calculating..."
				oSay:SetText(ctxt)
				ProcessMessages()
				if !(lSXTOTAL)
					(cTabSx)->(dbsetfilter({|| &(_cFiltro)} , _cFiltro))
				else
					// Realiza o backup do order e recno da SF1 e SD1
					nRegTmp:=LfLastRcn(cTabSx)
				endif
				cRegTmp:=alltrim(cvaltochar(nRegTmp))
				cRegAtu:='0'
				ctxt:="Gerando Backup da Tabela ("+xTabela+") Recnos ("+cRegAtu+"/"+cRegTmp+")"
				oSay:SetText(ctxt)
				ProcessMessages()
				nRegCnt:=0
				(cTabSx)->(dbgotop())
				while (cTabSx)->(!eof())
					nRegCnt++
					cRegAtu:=alltrim(cvaltochar(nRegCnt))
					ctxt:="Gerando Backup dos dados da Tabela("+iif(lSXTOTAL,cTabSx+' Completo',xTabela)+") Registros ("+cRegAtu+"/"+cRegTmp+")"
					oSay:SetText(ctxt)
					if Mod(nRegCnt,5) == 0
						ProcessMessages()
					endif
					for _ni := 1 to len(aHeader)
						_uValor := ""
						if aHeader[_ni,8] == "D" // Trata campos data
							_uValor := dtoc(&(cTabSx + "->" + aHeader[_ni,2]))
						elseif aHeader[_ni,8] == "N" // Trata campos numericos
							_uValor := transform(&(cTabSx + "->" + aHeader[_ni,2]),aHeader[_ni,3])
						elseif aHeader[_ni,8] == "N" // Trata campos numericos
							_uValor := transform(&(cTabSx + "->" + aHeader[_ni,2]),aHeader[_ni,3])
						elseif aHeader[_ni,8] == "L"
							_uValor :=iif(cSepx=";",'"','') +  iif(!(Empty(&(cTabSx + "->" + aHeader[_ni,2]))),iif(&(cTabSx + "->" + aHeader[_ni,2]),'.T.','.F.'),'') + iif(cSepx=";",'"','')
						elseif aHeader[_ni,8] == "C" .or. aHeader[_ni,8] == "M" // Trata campos caracter
							_uValor :=iif(cSepx=";",'"','') + alltrim(&(cTabSx + "->" + aHeader[_ni,2])) + iif(cSepx=";",'"','')
						endif
						if _ni <= len(aHeader)
							fWrite(nHandle, _uValor + cSepX)
						endif
					next _ni
					fWrite(nHandle, cCrLf )
					(cTabSx)->(dbskip())
				enddo
				(cTabSx)->(dbclearfil())
				fClose(nHandle)
				aadd(aZIPLFBK,cARKCSV)
				if lSXTOTAL
					aadd(aTabSx,{cTabSx," "})
				else
					nPos:=Ascan(aTabSx,{|X| X[1] == xTabela})
					if nPos>0
						aTabSx[nPos,2]:= aTabSx[nPos,2] +','+cTabSx
					else
						aadd(aTabSx,{xTabela,"("+cTabSx})
					endif
				endif
				//CpyS2T( cDirDocs+""+cArquivo+".CSV" , cPath, .T. )
			endif
		endif
	endif
return

static function PEGHEAD(cTab,aHeader)
	local cCampo 	:= ''
	local xMask 	:= ''
	Local cTipoCmp	:= ''
	Local nSizeCmp	:= 0
	Local nDecCmp	:= 0
	Local nCampAtu :=0
	DbSelectArea(cTab)
	aTabHd := DBSTRUCT()
	For nCampAtu := 1 To FCount()
		cTipoCmp:=aTabHd[nCampAtu,2]
		nSizeCmp:=aTabHd[nCampAtu,3]
		nDecCmp:=aTabHd[nCampAtu,4]
		xMask:=''
		if cTipoCmp = "C" .or. cTipoCmp = "L" .or. cTipoCmp = "M"
			xMask:="@!"
		elseif cTipoCmp = "N"
			xMask:=repl('9',nSizeCmp)+iif(nDecCmp>0,"."+repl('9',nDecCmp),'')
		elseif cTipoCmp = "D"
			xMask:="@E 99/99/9999"
		endif
		cCampo:=FieldName(nCampAtu)
		aadd(aHeader, {FieldName(nCampAtu),cCampo ,xMask,nSizeCmp,nDecCmp,'','',cTipoCmp,'TEMP1','R'})
	Next
return




/******************************************************/
Static Function geraCSV(_cAlias,_cFiltro,aHeader,lSpeedTest,lSqlArr,oDicX)
/******************************************************/	
	local cDirDocs  := MsDocPath()+'\'
	Local cARKDADO 	:= cDirDocs+_cAlias+'DAT'+cEmpAnt+cFilAnt+cHORAEXP+".CSV"
	Local cNOMARQ 	:= _cAlias+'DAT'+cEmpAnt+cFilAnt+cHORAEXP+".CSV"
	Local nHandle
	Local cSepX     :=  ";"
	Local cCrLf 	:= Chr(13) + Chr(10)
	Local nX
	Local _ni
	Local nNRegTst := 50
	Local nConReg:=0
	Local aRet := {}

	deFAult _cFiltro := Nil
	default lSqlArr  := .F.
	if !(File(cARKDADO))
		if !(lSqlArr)
			_cFiltro := iif(_cFiltro==NIL, "",_cFiltro)
			if !empty(_cFiltro)
				(_cAlias)->(dbsetfilter({|| &(_cFiltro)} , _cFiltro))
			endif
			nHandle := MsfCreate(cARKDADO,0)
			If nHandle > 0
				// Grava o cabecalho do arquivo
				aEval(aHeader, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(aHeader), cSepX , "") ) } )
				fWrite(nHandle, cCrLf ) // Pula linha
				nUltRec:= (_cAlias)->(LASTREC())
				ProcRegua(nUltRec)
				(_cAlias)->(dbgotop())
//			if lSpeedTest
				while (_cAlias)->(!eof())
					nConReg++
					IncProc()
					for _ni := 1 to len(aHeader)
						_uValor := ""
						if aHeader[_ni,8] == "D" // Trata campos data
							_uValor := dtoc(&(_cAlias + "->" + aHeader[_ni,2]))
						elseif aHeader[_ni,8] == "N" // Trata campos numericos
							_uValor := transform(&(_cAlias + "->" + aHeader[_ni,2]),aHeader[_ni,3])
						elseif aHeader[_ni,8] == "N" // Trata campos numericos
							_uValor := transform(&(_cAlias + "->" + aHeader[_ni,2]),aHeader[_ni,3])
						elseif aHeader[_ni,8] == "L"
							_uValor :=iif(cSepx=";",'"','') +  iif(!(Empty(&(_cAlias + "->" + aHeader[_ni,2]))),iif(&(_cAlias + "->" + aHeader[_ni,2]),'.T.','.F.'),'') + iif(cSepx=";",'"','')
						elseif aHeader[_ni,8] == "C" .or. aHeader[_ni,8] == "M" // Trata campos caracter
							_uValor :=iif(cSepx=";",'"','') + alltrim(&(_cAlias + "->" + aHeader[_ni,2])) + iif(cSepx=";",'"','')
						endif
						if _ni <= len(aHeader)
							fWrite(nHandle, _uValor + cSepX)
						endif
					next _ni
					fWrite(nHandle, cCrLf )
					(_cAlias)->(dbskip())
					if lSpeedTest
						if nConReg >nNRegTst
							(_cAlias)->(dbgobottom())
							exit
						endif
					endif
				enddo
				fClose(nHandle)
			endif
			(_cAlias)->(dbclearfil())
		else
			_cFiltro := iif(_cFiltro==NIL, "",_cFiltro)
			nHandle := MsfCreate(cARKDADO,0)
			If nHandle > 0
				aEval(aHeader, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(aHeader), cSepX , "") ) } )
				fWrite(nHandle, cCrLf ) // Pula linha
				oDicX:cTAbMrk := _cAlias
				oDicX:X3TBDATA()
				aDados:=oDicX:aTABDATA
				aEval(aDados, {|W, nX| aLinDat:=W,nConReg++,IncProc(),iif(nX > 1, aEval(aLinDat, {|e, nHH| fWrite(nHandle,  CnvCnt(aHeader,e[1]) + If(nHH < Len(aLinDat), cSepX , "") ) } ) ,Nil) } ,	fWrite(nHandle, cCrLf ) )
				fClose(nHandle)
			endif
		endif
		if lSpeedTest
			aFiles := {} // O array receberá os nomes dos arquivos e do diretório
			aSizes := {} // O array receberá os tamanhos dos arquivos e do diretorio
			ADir(lower(cARKDADO), aFiles, aSizes)
			if upper(aFiles[1]) == upper(cNOMARQ)
				nTamArq:=aSizes[1]
				aadd(aRet,{nTamArq,nNRegTst,nUltRec})
			endif
			fErase(cARKDADO)
		else
			aadd(aZIPLFBK,cARKDADO)
			aadd(aTabNoSx,{_cAlias,FwSX2Util():GetX2Name( _cAlias )})
		endif
	Else
		MsgAlert("Falha na criação do arquivo: " + CRLF +cARKDADO)
	Endif
Return(aRet)


Static Function CnvCnt(aHeader,xValor)
	Local _uValor :=''
	if aHeader[_ni,8] == "D" // Trata campos data
		_uValor := dtoc(xValor)
	elseif aHeader[_ni,8] == "N" // Trata campos numericos
		_uValor := transform(xValor,aHeader[_ni,3])
	elseif aHeader[_ni,8] == "L"
		_uValor :=iif(cSepx=";",'"','') + iif(!(Empty(xValor)),iif(xValor,'.T.','.F.'),'') + iif(cSepx=";",'"','')
	elseif aHeader[_ni,8] == "C" .or. aHeader[_ni,8] == "M" // Trata campos caracter
		_uValor :=iif(cSepx=";",'"','') + alltrim(xValor) + iif(cSepx=";",'"','')
	endif
return(_uValor)




Static Function LfSXTbs()
	Local aSxPrths:={}
	aadd(aSxPrths,{'SIX' 				,'Indices'})
	aadd(aSxPrths,{'SX1' 				,'Perguntas'})
	aadd(aSxPrths,{'SX2' 				,'Tabelas'})
	aadd(aSxPrths,{'SX3' 				,'Campos'})
	aadd(aSxPrths,{'SX4' 				,'Configuracao de Agenda de Relatorios e Processos'})
	aadd(aSxPrths,{'SX6' 				,'Parametros'})
	aadd(aSxPrths,{'SX7' 				,'Gatilhos'})
	aadd(aSxPrths,{'SX9' 				,'Relacionamentos entre Tabelas'})
	aadd(aSxPrths,{'SXA' 				,'Pastas / Abas'})
	aadd(aSxPrths,{'SXB' 				,'Consulta Padrao'})
	aadd(aSxPrths,{'SXD' 				,'Cadastro de Relatorios e Processos para Agendamento'})
	aadd(aSxPrths,{'SXG' 				,'Grupo de Campos'})
	aadd(aSxPrths,{'SXH' 				,'Eventos EventViewer'})
	aadd(aSxPrths,{'SXI' 				,'Inscricoes EventViewer'})
	aadd(aSxPrths,{'SXK' 				,'Controle de Perguntas por usuario'})
	aadd(aSxPrths,{'SXO' 				,'Cadastro de Logs por Campo'})
	aadd(aSxPrths,{'SXP' 				,'Historico de Logs cadastrados no SXO'})
	aadd(aSxPrths,{'SXQ' 				,'Cadastro de filtros inteligentes da mbrowse'})
	aadd(aSxPrths,{'SXR' 				,'Cadastro de relacionamento entre programa x filtro'})
	aadd(aSxPrths,{'SXS' 				,'Cadastro de programas'})
	aadd(aSxPrths,{'SXT' 				,'Tabela de usuarios x filtros'})
	aadd(aSxPrths,{'SXU' 				,'Log de processamento'})
	aadd(aSxPrths,{'SXV' 				,'Mashup'})
	aTBFSX	:= aSxPrths

return(aSxPrths)

Static Function Tab4SX
	Local aRetSX := {}
	aadd(aRetSX,{'SX2',"(X2_CHAVE ="+cVARSWAP+")"})
	aadd(aRetSX,{'SX3',"(X3_ARQUIVO="+cVARSWAP+")"})
	aadd(aRetSX,{'SIX',"(INDICE="+cVARSWAP+")"})
	aadd(aRetSX,{'SXA',"(XA_ALIAS="+cVARSWAP+")"})
	aadd(aRetSX,{'SXB',"(LEFT(XB_ALIAS,3)="+cVARSWAP+")"})

	aadd(aRetSX,{'SX7',"((iif(LEFT(X7_CAMPO,1) == 'S',(SUBSTR(X7_CAMPO,2,2)+'_' = substr("+cVARSWAP+",3,2)+'_',LEFT(X7_CAMPO,4)=substr("+cVARSWAP+",2,3)+'_'))) "+;
		" .or. (iif(LEFT(X7_CDOMIN,1) == 'S',(SUBSTR(X7_CDOMIN,2,2)+'_' = substr("+cVARSWAP+",3,2)+'_',LEFT(X7_CDOMIN,4)=substr("+cVARSWAP+",2,3)+'_'))))"})

	aadd(aRetSX,{'SX9',"(X9_DOM="+cVARSWAP+" .or. X9_CDOM="+cVARSWAP+")"})
	aadd(aRetSX,{'SXG'," "})
Return(aRetSX)

User Function leefzip(acFilesTZ,cFileZip)
	local aFiles := {}
	Local lRet := .T.
	if Valtype(acFilesTZ)  == 'C'
		aadd(aFiles,acFilesTZ)
	elseif Valtype(acFilesTZ)  == 'A'
		aFiles :=acFilesTZ
	else
		lRet := .F.
	endif
	if lRet
		nret := FZip(cFileZip,afiles,'\CPROVA\')
		if nret!=0
			conout("Não foi possível criar o arquivo zip")
			lRet := .F.
		else
			conout("Arquivo zip criado com sucesso")
		endif
	endif
Return(lRet)

static Function LeefBK(acFilesTZ)
	Local cNomZip		:= '\CPROVA\'+ "LeefBK"+cHORAEXP+".zip"
	Local aFiles		:= {}
	Local cArqZip		:= ''
	Local nI := 0
	if Valtype(acFilesTZ)  == 'C'
		aadd(aFiles,acFilesTZ)
	elseif Valtype(acFilesTZ)  == 'A'
		aFiles :=acFilesTZ
	else
		FwAlertWarning("[LeefBK - Tipo do parametros recebido inválido !]")
	endif
	if len(aFiles) >0
		if !(U_leefzip(aFiles,cNomZip))
			MsgAlert("[LeefBk - Falha ao compactar arquivos !]")
		else
			cArqZip := cNomZip
		endif
		for nI:=1 to len(aFiles)
			cArqLoc:=aFiles[nI]
			fErase(cArqLoc)
		next
	ENDIF
return(cArqZip)
//Bibliotecas

/*/{Protheus.doc} User Function zExe077
Exemplo de telas para selecionar arquivos
@type Function
@author Atilio
@since 08/12/2022
@see https://tdn.totvs.com/display/tec/cGetFile e https://tdn.totvs.com/display/tec/tFileDialog
@obs 
    Função cGetFile
    Parâmetros
        + cMascara     , Caractere      , Máscara de arquivos
        + cTitulo      , Caractere      , Título da janela
        + nMascPadrao  , Numérico       , Indica o número da máscara
        + cDirInicial  , Caractere      , Pasta inicial
        + lSalvar      , Lógico         , Se .T. será usado um botão Salvar se não será usado o botão Abrir
        + nOpcoes      , Numérico       , Opções da janela ( GETF_MULTISELECT ; GETF_NOCHANGEDIR ; GETF_LOCALFLOPPY ; GETF_LOCALHARD ; GETF_NETWORKDRIVE ; GETF_SHAREWARE ; GETF_RETDIRECTORY ; GETF_HIDDENDIR ; GETF_SYSDIR ; )
        + lArvore      , Lógico         , Se .T. irá exibir pasta da Protheus Data senão só da máquina local
        + lKeepCase    , Lógico         , Se .T. mantém o nome original senão retorna o nome tudo minúsculo
    Retorno
        + cRet         , Caractere      , Retorna o nome do arquivo selecionado
 
 
    Função TFileDialog
    Parâmetros
        + cMascara     , Caractere      , Máscara de arquivos
        + cTitulo      , Caractere      , Título da janela
        + nParam3      , Numérico       , Compatibilidade (não utilizado)
        + cDirInicial  , Caractere      , Pasta inicial
        + lSalvar      , Lógico         , Se .T. será usado um botão Salvar se não será usado o botão Abrir
        + nOpcoes      , Numérico       , Opções da janela (se não passar nada será apenas um arquivo; se usar GETF_MULTISELECT será múltiplos arquivos; se usar GETF_RETDIRECTORY será usado pastas)
    Retorno
        + cRet         , Caractere      , Retorna o nome do(s) arquivo(s) selecionado(s) ou da pasta selecionada conforme nOpcoes
 
    **** Apoie nosso projeto, se inscreva em https://www.youtube.com/TerminalDeInformacao ****
/*/

Static Function LeefBkSv()
	Local aArea     := FWGetArea()
	Local cDirIni   := GetTempPath()
	Local cTipArq   := ""
	Local cTitulo   := ""
	Local lSalvar   := .F.
	Local cPasta    := ""
	cTipArq := ""
	cTitulo := "Seleção de Pasta para Salvar arquivo"
	cPasta := tFileDialog(;
		cTipArq,;                  // Filtragem de tipos de arquivos que serão selecionados
	cTitulo,;                  // Título da Janela para seleção dos arquivos
	,;                         // Compatibilidade
	cDirIni,;                  // Diretório inicial da busca de arquivos
	lSalvar,;                  // Se for .T., será uma Save Dialog, senão será Open Dialog
	GETF_RETDIRECTORY;         // Se não passar parâmetro, irá pegar apenas 1 arquivo; Se for informado GETF_MULTISELECT será possível pegar mais de 1 arquivo; Se for informado GETF_RETDIRECTORY será possível selecionar o diretório
	)
	If ! Empty(cPasta)
		//FWAlertInfo("Pasta Selecionada: " + cPasta, "Teste 3 - TFileDialog")
	EndIf
	FWRestArea(aArea)
Return(cPasta)

static FUNCTION X2TOARR(cBusca,oSay)
	Local cQuery := "SELECT '0' AS MARKA,X2_CHAVE,X2_NOME FROM "+RetSqlName('SX2')+" WHERE X2_NOME LIKE '" + cBusca + "%' ORDER BY 1"
	Local aReturn := {}
	Local aBinds := {}
	Local aSetFields := {}
	Default cBusca := ''
	Default oSay := Nil
	if Empty(cBusca)
		cQuery := "SELECT '0' AS MARKA,X2_CHAVE,X2_NOME FROM "+RetSqlName('SX2')+" WHERE  D_E_L_E_T_<>'*' ORDER BY 1"
	else
		cQuery := "SELECT '0' AS MARKA,X2_CHAVE,X2_NOME FROM "+RetSqlName('SX2')+" WHERE  D_E_L_E_T_<>'*' AND X2_NOME LIKE '" + cBusca + "%' ORDER BY 1"
	endif
// Ajustes de tratamento de retorno
	aadd(aSetFields,{"MARKA","L",1,0})
	aadd(aSetFields,{"X2_CHAVE","C",3,0})
	aadd(aSetFields,{"X2_NOME","C",30,0})
	nRet := TCSqlToArr(cQuery,@aReturn,aBinds,aSetFields)
	If nRet < 0
		MSgStop(tcsqlerror(),"Falha ao executar a Query")
	Else
		//VarInfo("aReturn",aReturn)
	Endif
RETURN({aReturn,aSetFields})


static Function MakTbSX(aSXTAB,oDicX)
	If Len(aSXTAB) > 0
		if Valtype(aSXTAB[1]) == 'A'
			lIsMrkCol:=(Valtype(aSXTAB[1]) == 'L')
		endif
		if !(lIsMrkCol)
			aCpDat:=aSXTAB
			aSXTAB:=LfAdMrCl(aCpDat)
		endif
		aSXTAB:=MarkSXs(aSXTAB,aStrSZ)
		aTBFSX:=aSXTAB
	endif
return(aSXTAB)

User Function LFBKTSX(oDlg,cTitBrw,aColunas,aLista,oBrowse,caLista,oMenu,aSelection,oDicX)    // Exempo da Array , somente o Alias {"SM0","SX3","SX2"}
	//Local cVar 			:= ""
	Local lRunDblClick 	:= .T.
	Local lERp 			:=	("ERP" $ cTitBrw)
	Local nAltMGT := 0
	Local nLagMGT := 0
// 	Local lValTam		:= .T.  // Flag para emitir aviso quando passar de 1000 registros ,### Comentada para verifica  verificr o limite do SqltoArray
	oDicX := LeefDic():New()
	if lERp
		CriaArrERP(@aTabErp,@oDicX)
	elseif "SX"$upper(cTitBrw)
		MakTbSX(@aSXTAB,@oDicX)
	endif
	If Len(aLista) > 0
		aCoDlg    := FWGetDialogSize(oDlg)
		nAltMGT := (oDlg:nHeight / 2 ) - 5
		nLagMGT := (oDlg:nWidth / 2) - 5
		oBrowse:= TCBrowse():New(0,0,nLagMGT,nAltMGT,,{'Check','Tabela','Descrição'},{10,15,40},oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
		oBrowse:SetArray(aLista)
		oBrowse:bLine := {|| { IIF(aLista[oBrowse:nAt, 1], oOk, oNo), aLista[oBrowse:nAt, 2 ] ,aLista[oBrowse:nAt, 3 ] } }
		oBrowse:bHeaderClick 	:= {|oObj,nCol| IIF(lRunDblClick .AND. nCol==1, aEval(aLista, {|e| e[1] := !e[1]}),LFHeadOrd(@oBrowse, @aLista, nCol)), lRunDblClick := !lRunDblClick, oBrowse:Refresh()}
		oBrowse:lHScroll   	:= .F. // NoScroll
		oBrowse:bRClicked 		:= { |o,x,y| MenuPO1(o,x,y) }
		oBrowse:SetCss(cStyle3)
		oBrowse:refresh()

//		@ 0,0 LISTBOX oBrowse VAR cVar Fields HEADER '' SIZE ((aCoDlg[3] * .60)) , ((aCoDlg[4] * .60)) 	 OF oDlg PIXEL ON DBLCLICK(aLista := Troca(oBrowse:nAt,aLista,lValTam,@oBrowse,@aSelection,lERp,@oDicX), oBrowse:Refresh()) NOSCROLL
//		oBrowse:aHeaders:= {'Check','Tabela','Descrição'}
//		oBrowse:SetArray(aLista)
//		oBrowse:bLine := {|| { IIF(aLista[oBrowse:nAt, 1], oOk, oNo), aLista[oBrowse:nAt, 2 ] ,aLista[oBrowse:nAt, 3 ] } }
//		oBrowse:bHeaderClick := {|oObj,nCol| IIF(lRunDblClick .AND. nCol==1, aEval(aLista, {|e| e[1] := !e[1]}),LFHeadOrd(@oBrowse, @aLista, nCol)), lRunDblClick := !lRunDblClick, oBrowse:Refresh()}
//		oBrowse:SetPopup(BrwMnu(@oDlg,@oBrowse,@oMenu))
//		oBrowse:SetCss(cStyle3)
	endif
return

Static Function MenuPO1(o,x,y)
	Local nPox := oBrowse:nAt
	oMenu := TMenu():New(0,0,0,0,.T.)
	oTMenuIte1 := TMenuItem():New(o,'Item 1 do Menu'  ,,,,{|| FWAlertInfo("Click on Row #"+str(nPox)) /* U_DEFINIRFUNCAOu_FaFdos*/  },,,,,,,,,.T.)
	oMenu:Add(oTMenuIte1)
	oTMenuIte2 := TMenuItem():New(o,'Item 2 do Menu',,,,{||  FWAlertInfo("Click on Row #"+str(nPox)) /* U_DEFINIRFUNCAOu_FaFdos*/  },,,,,,,,,.T.)
	oMenu:Add(oTMenuIte2)
	oMenu:Activate(x, y , o)
Return()

static function RetTelCSS()
	Local 	cTxtEx := '     <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />'
	cTxtEx += '     <meta charset="utf-8">'
	cTxtEx += '     <style>'
	cTxtEx += CSSBLUE()
	cTxtEx += '         th {'
	cTxtEx += '             border: 0px;'
	cTxtEx += '             font-weight: bold;'
	cTxtEx += '         }'
	cTxtEx += '         table {'
	cTxtEx += '             border: 1px;'
	cTxtEx += '             font-family: verdana;'
	cTxtEx += '				cellpadding="2"; cellspacing="1";'
	cTxtEx += '         }'
	cTxtEx += '         td {'
	cTxtEx += '             border: 0px;'
	cTxtEx += '            text-align: left;'
	cTxtEx += '         }'
	cTxtEx += '			td#direita {'
	cTxtEx += '				text-align: right;'
	cTxtEx += '			}'
	cTxtEx += '			td#centro {'
	cTxtEx += '			text-align: center;'
	cTxtEx += '			}'
	cTxtEx += '     </style>'
return(cTxtEx)



//  Static Function LFDsLz()
//  	Local cJson			:= '\cprova\es_es.json'
//  	local oJson 		:= JsonObject():new()
//  	local lRet			:= Nil
//  	local oViewJsn  	:= Nil
//  	Local oFile 		:= FWFileReader():New(cJson)
//  	Local cTxtRet 		:= ''
//  	Local cTxtCln		:= ''
//  	if (oFile:Open())
//  		cTxtRet			:= oFile:FullRead()
//  		oViewJsn  		:= LfViewJsn():New()
//  		cTxtCln			:= U_NoUtf8B(cTxtRet)
//  		lRet 			:= oJson:FromJson(cTxtCln)
//  		if ValType(lRet) == "U"
//  			Conout("JsonObject populado com sucesso")
//  			oViewJsn:ShowDlg(oJson,'Json com Caracteres especiais')
//  		endif
//  		FreeObj(oViewJsn)
//  	endif
//  	FreeObj(oFile)
//  	FreeObj(oJson)
//  return


/*/{Protheus.doc} NoUtf8B
Função para executar a limpeza de de Caracteres especiais do dados para Entrega de Documentos / Notas Fiscais Eletronicas.
@type function
@version 0.01
@author assis
@since 11/09/2024
@param cString, character, param_description
@return variant, Retorna a String Sem caracteres especiais e 
/*/
//User Function NoUtf8B(cString)
//	Local aUnCdSC   := Unc2C()      // HTML - acentos +  HTML - letras gregas + HTML - simbolos + Javascript - acentos
//	Local aCarcEsp  := {}
//	Local nl        := 0
//	Local nHH       := 0
//	for nl:=1 to len(aUnCdSC)
//		aCarcEsp:= aUnCdSC[nl][2]
//		for nHH:=1 to len(aCarcEsp)
//			cstring:=strtran(cString,aCarcEsp[nHH],aUnCdSC[nl][1])
//		Next
//	next
//return(cString)


/*/{Protheus.doc} Unc2C
Função para ser utilizada na limpeza de dados para envio de documentos fiscais e emissã ode Notas Fiscais Eletronicas.
@type function
@version 0.01
@author assis
@since 11/09/2024
@return variant, Retorna Array com 2 dimenções o uqal a primeira é o carafcter limpo/correto e a segunda é uma array com a lista do Carac.Especiais e unicode para troca.
/*/
//Static function Unc2C()
//	Local aUnCdSC:={}
//	aadd(aUnCdSC,{'A',{'&Aacute;','Á',"\u00c1","\u00c3"}})
//	aadd(aUnCdSC,{'a',{'&aacute;','á',"\u00e1"}})
//	aadd(aUnCdSC,{'A',{'&Acirc;','Â'}})
//	aadd(aUnCdSC,{'a',{'&acirc;','â',"\u00e2"}})
//	aadd(aUnCdSC,{'A',{'&Agrave;','À'}})
//	aadd(aUnCdSC,{'a',{'&agrave;','à'}})
//	aadd(aUnCdSC,{'A',{'&Aring;','Å'}})
//	aadd(aUnCdSC,{'a',{'&aring;','å'}})
//	aadd(aUnCdSC,{'A',{'&Atilde;','Ã'}})
//	aadd(aUnCdSC,{'a',{'&atilde;','ã',"\u00e3"}})
//	aadd(aUnCdSC,{'A',{'&Auml;','Ä',"\u00c3"}})
//	aadd(aUnCdSC,{'a',{'&auml;','ä'}})
//	aadd(aUnCdSC,{'AE',{'&AElig;','Æ'}})
//	aadd(aUnCdSC,{'ae',{'&aelig;','æ'}})
//	aadd(aUnCdSC,{'E',{'&Eacute;','É'}})
//	aadd(aUnCdSC,{'E',{'&Eacute;','É'}})
//	aadd(aUnCdSC,{'E',{'&Ecirc;','Ê'}})
//	aadd(aUnCdSC,{'e',{'&ecirc;','ê',"\u00ea","\u00ea"}})
//	aadd(aUnCdSC,{'E',{'&Egrave;','È'}})
//	aadd(aUnCdSC,{'e',{'&egrave;','è'}})
//	aadd(aUnCdSC,{'E',{'&Euml;','Ë'}})
//	aadd(aUnCdSC,{'e',{'&euml;','ë'}})
//	aadd(aUnCdSC,{'D',{'&ETH;','Ð'}})
//	aadd(aUnCdSC,{'o',{'&eth;','ð'}})
//	aadd(aUnCdSC,{'I',{'&Iacute;','Í'}})
//	aadd(aUnCdSC,{'i',{'&iacute;','í',"\u00ed"}})
//	aadd(aUnCdSC,{'I',{'&Icirc;','Î'}})
//	aadd(aUnCdSC,{'i',{'&icirc;','î'}})
//	aadd(aUnCdSC,{'I',{'&Igrave;','Ì'}})
//	aadd(aUnCdSC,{'i',{'&igrave;','ì'}})
//	aadd(aUnCdSC,{'I',{'&Iuml;','Ï'}})
//	aadd(aUnCdSC,{'i',{'&iuml;','ï'}})
//	aadd(aUnCdSC,{'O',{'&Oacute;','Ó'}})
//	aadd(aUnCdSC,{'o',{'&oacute;','ó',"\u00f3"}})
//	aadd(aUnCdSC,{'O',{'&Ocirc;','Ô'}})
//	aadd(aUnCdSC,{'o',{'&ocirc;','ô',"\u00f4"}})
//	aadd(aUnCdSC,{'O',{'&Ograve;','Ò'}})
//	aadd(aUnCdSC,{'o',{'&ograve;','ò'}})
//	aadd(aUnCdSC,{'O',{'&Oslash;','Ø'}})
//	aadd(aUnCdSC,{'o',{'&oslash;','ø'}})
//	aadd(aUnCdSC,{'O',{'&Otilde;','Õ'}})
//	aadd(aUnCdSC,{'o',{'&otilde;','õ',"\u00f5"}})
//	aadd(aUnCdSC,{'O',{'&Ouml;','Ö'}})
//	aadd(aUnCdSC,{'o',{'&ouml;','ö'}})
//	aadd(aUnCdSC,{'U',{'&Uacute;','Ú'}})
//	aadd(aUnCdSC,{'u',{'&uacute;','ú'}})
//	aadd(aUnCdSC,{'U',{'&Ucirc;','Û'}})
//	aadd(aUnCdSC,{'u',{'&ucirc;','û'}})
//	aadd(aUnCdSC,{'U',{'&Ugrave;','Ù'}})
//	aadd(aUnCdSC,{'u',{'&ugrave;','ù'}})
//	aadd(aUnCdSC,{'U',{'&Uuml;','Ü'}})
//	aadd(aUnCdSC,{'u',{'&uuml;','ü'}})
//	aadd(aUnCdSC,{'C',{'&Ccedil;','Ç'}})
//	aadd(aUnCdSC,{'c',{'&ccedil;','ç'}})
//	aadd(aUnCdSC,{'N',{'&Ntilde;','Ñ'}})
//	aadd(aUnCdSC,{'n',{'&ntilde;','ñ'}})
//	aadd(aUnCdSC,{'Y',{'&Yacute;','Ý'}})
//	aadd(aUnCdSC,{'y',{'&yacute;','ý'}})
//	aadd(aUnCdSC,{'p',{'&THORN;','Þ'}})
//	aadd(aUnCdSC,{'p',{'&thorn;','þ'}})
//	aadd(aUnCdSC,{'B',{'&szlig;','ß'}})
//	aadd(aUnCdSC,{'a',{'&alpha;'}})
//	aadd(aUnCdSC,{'B',{'&Beta;'}})
//	aadd(aUnCdSC,{'d',{'&delta;'}})
//	aadd(aUnCdSC,{'E',{'&Epsilon;'}})
//	aadd(aUnCdSC,{'h',{'&eta;'}})
//	aadd(aUnCdSC,{'O',{'&Theta;'}})
//	aadd(aUnCdSC,{'k',{'&kappa;'}})
//	aadd(aUnCdSC,{'M',{'&Mu;'}})
//	aadd(aUnCdSC,{'E',{'&xi;'}})
//	aadd(aUnCdSC,{'PI',{'&pi;'}})
//	aadd(aUnCdSC,{'P',{'&Rho;'}})
//	aadd(aUnCdSC,{'w',{'&piv;'}})
//	aadd(aUnCdSC,{'u',{'&upsilon;'}})
//	aadd(aUnCdSC,{'xi',{'&chi;'}})
//	aadd(aUnCdSC,{'Ps',{'&Psi;'}})
//	aadd(aUnCdSC,{'O',{'&thetasym;'}})
//	aadd(aUnCdSC,{'A',{'&Alpha;'}})
//	aadd(aUnCdSC,{'y',{'&gamma;'}})
//	aadd(aUnCdSC,{'D',{'&Delta;'}})
//	aadd(aUnCdSC,{'Z',{'&zeta;'}})
//	aadd(aUnCdSC,{'e',{'&Eta;'}})
//	aadd(aUnCdSC,{'z',{'&iota;'}})
//	aadd(aUnCdSC,{'K',{'&Kappa;'}})
//	aadd(aUnCdSC,{'v',{'&nu;'}})
//	aadd(aUnCdSC,{'XI',{'&Xi;'}})
//	aadd(aUnCdSC,{'pi',{'&Pi;'}})
//	aadd(aUnCdSC,{'Sig',{'&Sigma;'}})
//	aadd(aUnCdSC,{'t',{'&tau;'}})
//	aadd(aUnCdSC,{'Y',{'&Upsilon;'}})
//	aadd(aUnCdSC,{'X',{'&Chi;'}})
//	aadd(aUnCdSC,{'w',{'&omega;'}})
//	aadd(aUnCdSC,{'y',{'&upsih;'}})
//	aadd(aUnCdSC,{'b',{'&beta;'}})
//	aadd(aUnCdSC,{'r',{'&Gamma;'}})
//	aadd(aUnCdSC,{'e',{'&epsilon;'}})
//	aadd(aUnCdSC,{'Z',{'&Zeta;'}})
//	aadd(aUnCdSC,{'O',{'&theta;'}})
//	aadd(aUnCdSC,{'I',{'&Iota;'}})
//	aadd(aUnCdSC,{'u',{'&mu;'}})
//	aadd(aUnCdSC,{'N',{'&Nu;'}})
//	aadd(aUnCdSC,{'o',{'&omicron;'}})
//	aadd(aUnCdSC,{'p',{'&rho;'}})
//	aadd(aUnCdSC,{'c',{'&sigmaf;'}})
//	aadd(aUnCdSC,{'T',{'&Tau;'}})
//	aadd(aUnCdSC,{'ph',{'&phi;'}})
//	aadd(aUnCdSC,{'ps',{'&psi;'}})
//	aadd(aUnCdSC,{'Omg',{'&Omega;'}})
//	aadd(aUnCdSC,{"a",{"\u00e1"}}) // á
//	aadd(aUnCdSC,{"a",{"\u00e2"}}) // â
//	aadd(aUnCdSC,{"a",{"\u00e3"}}) // ã
//	aadd(aUnCdSC,{"e",{"\u00e9"}}) // é
//	aadd(aUnCdSC,{"e",{"\u00ea"}}) // ê
//	aadd(aUnCdSC,{"i",{"\u00ed"}}) // í
//	aadd(aUnCdSC,{"o",{"\u00f3"}}) // ó
//	aadd(aUnCdSC,{"o",{"\u00f4"}}) // ô
//	aadd(aUnCdSC,{"o",{"\u00f5"}}) // õ
//	aadd(aUnCdSC,{"u",{"\u00fa"}}) // ú
//	aadd(aUnCdSC,{"A",{"\u00c1"}}) // Á
//	aadd(aUnCdSC,{"A",{"\u00c3"}}) // Ã
//	aadd(aUnCdSC,{"E",{"\u00c9"}}) // É
//	aadd(aUnCdSC,{"E",{"\u00ca"}}) // Ê
//	aadd(aUnCdSC,{"I",{"\u00cd"}}) // Í
//	aadd(aUnCdSC,{"O",{"\u00d3"}}) // Ó
//	aadd(aUnCdSC,{"O",{"\u00d4"}}) // Ô
//	aadd(aUnCdSC,{"O",{"\u00d5"}}) // Õ
//	aadd(aUnCdSC,{"U",{"\u00da"}}) // Ú
//	aadd(aUnCdSC,{"c",{"\u00e7"}}) // ç
//	aadd(aUnCdSC,{"C",{"\u00c7"}}) // Ç
//	aadd(aUnCdSC,{"o",{"\u00ba"}}) // º
//	aadd(aUnCdSC,{"o",{"\u00b0"}}) // °
//	aadd(aUnCdSC,{"1/4",{"\u00bc"}}) // 1/4
//	aadd(aUnCdSC,{"1/2",{"\u00bd"}}) // 1/2
//	aadd(aUnCdSC,{"3/4",{"\u00be"}}) // 3/4
//	aadd(aUnCdSC,{"2",{"\u00b2"}}) // 2
//	aadd(aUnCdSC,{"3",{"\u00b3"}}) // 3
//	aadd(aUnCdSC,{"<",{'&lt;'}})
//	aadd(aUnCdSC,{"'",{'&apos;'}})
//	aadd(aUnCdSC,{'c',{"£",'&pound;'}})
//	aadd(aUnCdSC,{'TM',{"™",'&trade;'}})
//	aadd(aUnCdSC,{'->',{'&rarr;'}})
//	aadd(aUnCdSC,{'c',{'©','&copy;'}})
//	aadd(aUnCdSC,{'>',{'&gt;'}})
//	aadd(aUnCdSC,{'"',{'&quot;'}})
//	aadd(aUnCdSC,{'y$',{'¥','&yen;'}})
//	aadd(aUnCdSC,{'<-',{'&larr;'}})
//	aadd(aUnCdSC,{'.',{'&darr;'}})
//	aadd(aUnCdSC,{'r',{'®','&reg;'}})
//	aadd(aUnCdSC,{'E',{'&amp;'}})
//	aadd(aUnCdSC,{'c',{'¢','&cent;'}})
//	aadd(aUnCdSC,{'E',{'€','&euro;'}})
//	aadd(aUnCdSC,{'Up',{'&uarr;'}})
//Return(aUnCdSC)
//
//Static function CSSBLUE()
//Local cCSs:= ''
//cCSs += 'table.blueTable { '
//cCSs += '    border: 1px solid #1C6EA4; '
//cCSs += '    background-color: #EEEEEE; '
//cCSs += '    width: 100%; '
//cCSs += '    text-align: left; '
//cCSs += '    border-collapse: collapse; '
//cCSs += '  } '
//cCSs += '  table.blueTable td, table.blueTable th { '
//cCSs += '    border: 1px solid #AAAAAA; '
//cCSs += '    padding: 3px 2px; '
//cCSs += '  } '
//cCSs += '  table.blueTable tbody td { '
//cCSs += '    font-size: 13px; '
//cCSs += '  } '
//cCSs += '  table.blueTable tr:nth-child(even) { '
//cCSs += '    background: #D0E4F5; '
//cCSs += '  } '
//cCSs += '  table.blueTable thead { '
//cCSs += '    background: #1C6EA4; '
//cCSs += '    background: -moz-linear-gradient(top, #5592bb 0%, #327cad 66%, #1C6EA4 100%); '
//cCSs += '    background: -webkit-linear-gradient(top, #5592bb 0%, #327cad 66%, #1C6EA4 100%); '
//cCSs += '    background: linear-gradient(to bottom, #5592bb 0%, #327cad 66%, #1C6EA4 100%); '
//cCSs += '    border-bottom: 2px solid #444444; '
//cCSs += '  } '
//cCSs += '  table.blueTable thead th { '
//cCSs += '    font-size: 15px; '
//cCSs += '    font-weight: bold; '
//cCSs += '    color: #FFFFFF; '
//cCSs += '    border-left: 2px solid #D0E4F5; '
//cCSs += '  } '
//cCSs += '  table.blueTable thead th:first-child { '
//cCSs += '    border-left: none; '
//cCSs += '  } '
//cCSs += '   '
//cCSs += '  table.blueTable tfoot { '
//cCSs += '    font-size: 14px; '
//cCSs += '    font-weight: bold; '
//cCSs += '    color: #FFFFFF; '
//cCSs += '    background: #D0E4F5; '
//cCSs += '    background: -moz-linear-gradient(top, #dcebf7 0%, #d4e6f6 66%, #D0E4F5 100%); '
//cCSs += '    background: -webkit-linear-gradient(top, #dcebf7 0%, #d4e6f6 66%, #D0E4F5 100%); '
//cCSs += '    background: linear-gradient(to bottom, #dcebf7 0%, #d4e6f6 66%, #D0E4F5 100%); '
//cCSs += '    border-top: 2px solid #444444; '
//cCSs += '  } '
//cCSs += '  table.blueTable tfoot td { '
//cCSs += '    font-size: 14px; '
//cCSs += '  } '
//cCSs += '  table.blueTable tfoot .links { '
//cCSs += '    text-align: right; '
//cCSs += '  } '
//cCSs += '  table.blueTable tfoot .links a{ '
//cCSs += '    display: inline-block; '
//cCSs += '    background: #1C6EA4; '
//cCSs += '    color: #FFFFFF; '
//cCSs += '    padding: 2px 8px; '
//cCSs += '    border-radius: 5px; '
//cCSs += '  } '
//return(cCSs)
//



/*/{Protheus.doc} LFSrvPRT
Retorna Array com o número da porta que o servidor de aplicação está escutando,SSL habilitado,MPP habilitado.
@type function
@version 0.01
@author assis
@since 30/10/2024
@return variant, Array com Porta,String sobre SSL e String sobre MPP
/*/
User Function LFSrvPRT
	Local lHasMPP 	:= .F.
	Local lIsSSL 		:= .F.
	Local nPortAS 	:= 0
	Local cRetSSL  := ''
	Local cRetMPP  :=  ''
	nPortAS := GetPort(1, @lIsSSL, @lHasMPP)
	cRetSSL  := "SSL: " + cValToChar(lIsSSL) // Application - SSL
	cRetMPP  := "MPP enable: " + cValToChar(lHasMPP) // Application - Multi protocol port
Return({nPortAS,cRetSSL,cRetMPP})

