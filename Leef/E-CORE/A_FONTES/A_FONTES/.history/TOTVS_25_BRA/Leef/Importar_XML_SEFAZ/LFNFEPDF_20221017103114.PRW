
#Include "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#include 'FWPrintSetup.ch'
#INCLUDE "RPTDEF.CH"
#include 'parmtype.ch'
#include "tbiconn.ch"
#INCLUDE "RPTDEF.CH"
#Include "Protheus.ch"
User Function LFPDFXML(cNota,cSerie)
	//Local cArquivo 	:= "DANFE_"+alltrim(cNota)+ "_" + dToS(Date()) + "_" + StrTran(Time(), ":", "")
	Local cArquivo  := "RPS_"+cNota + "_" + fWTIMESTAMP(1)
	Local aAnexo  	:= {}
	Local aArqNFSE	:= {}
	local kk		:= 1 
	Local lRet      := .F.
	Local lNoXml 	:= .T.
	Local cEmail    := ''
	local cArqLoc 	:= GetTempPath()
	Default cNota 	:= SF2->F2_DOC
	Default cSerie 	:= SF2->F2_SERIE
    if !empty(cNota)
        SF2->(DbSetorder(1))
        SF2->(DbSeek(xfilial("SF2")+ cNota + cSerie)) 
    endif
	SA1->( DbSetOrder(1))  // G1_FILIAL + G1_COMP + G1_COD
	SA1->( DbSeek(xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA ))
	cEmail:=alltrim(SA1->A1_EMAIL)
	if lNoXml
		U_RPSPDF1(cNota,SA1->A1_COD,cSerie,cArqLoc,@cArquivo)
		//U_zGerDanfe(cNota, cSerie, "C:\TOTVS\",@cArquivo)
	endif
	// SE1->(DbSetorder(1))
	// SE1->(Dbseek(xfilial("SE1")+cSerie+cNota))
	if len(aAnexo:=U_LFBOL()) >0
		IncProc()
		if lNoXml
			aAdd(aAnexo,'\spool\'+cArquivo+'.pdf')
			//aAdd(aAnexo,'\spool\'+cArquivo+'.xml')
			
		endif
		cIdent := RetIdEnti()
		aArqNFSE:=u_LFNFSEX(cIdEnt,cSerie,cNota,cNota,cArqLoc)
		for kk:=1 to len(aArqNFSE)
			_CopyFile( aArqNFSE[kk,1] , '\spool\'+aArqNFSE[kk,2])
			aAdd(aAnexo,'\spool\'+aArqNFSE[kk,2])
		next kk
        cEmail:='assis@leef.com.br' // ;mariana@leef.com.br'
		lRet:= U_SLMAIL(cEmail,aAnexo,,,"Envio NFS-e(XML+PDF) e Boleto")
		if lRet
			//
		endif

	endif
Return

user function LFBOL
	Local aArrBol   := {}
	Local cSeek     := xFilial("SE1")
    Local cCamBol   := ''
	cSeek += PadR( SF2->F2_CLIENTE, TamSX3("E1_CLIENTE")[01])
	cSeek += PadR( SF2->F2_LOJA   , TamSX3("E1_LOJA")[01])
	cSeek += PadR( SF2->F2_PREFIXO, TamSX3("E1_PREFIXO")[01])
	cSeek += PadR( SF2->F2_DOC    , TamSX3("E1_NUM")[01])
	//cSeek += PadR( " "            , TamSX3("E1_PARCELA")[01])
	//cSeek += "NF"
	dbSelectArea("SE1")
	dbSetOrder(2)
	If dbSeek(cSeek)
        do while SE1->(E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM) == cSeek
             IF alltrim(SE1->E1_TIPO) <> "NF"
                SE1->(DbSkip())
                loop
            endif   
    		cCamBol:=U_PrntB33(.F.)
            if len(alltrim(cCamBol)) > 0 
             	aadd(aArrBol,cCamBol)
            endif
            SE1->(DbSkip())
        enddo
	endif
return(aArrBol)
