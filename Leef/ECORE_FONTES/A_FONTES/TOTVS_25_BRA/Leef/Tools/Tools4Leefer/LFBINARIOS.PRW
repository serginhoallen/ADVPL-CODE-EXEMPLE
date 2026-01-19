#Include 'TOTVS.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include 'topconn.ch'
#include 'parmtype.ch'
#INCLUDE "DBTREE.CH

/*/{Protheus.doc} lfversao
MSgInfo que apresenta as Versões do appserver, Remoto do Cliente e Também os Build do Server e do Client
@type function
@version 0.01
@author assis
@since 15/12/2024
/*/
user function lfversao
	Local cInfoSrvRmt:=''
	Local cSrvVrs1    := GETSRVVERSION()
	Local cRmtVrs1   := GetRmtVersion()
	Local cSrvVrs2    := GetBuild()
	Local cRmtVrs2   := GetBuild(.T.)
	cInfoSrvRmt+='GETSRVVERSION(versão) server  : '+ cSrvVrs1 + CRLF       // Resultado: "7.00.080806P-20080911" ou "7.00.131227A-20160120 NG"
	cInfoSrvRmt+='GetRmtVersion(versão) Cliente : '+ cRmtVrs1 + CRLF       // Resultado: "7.00.080806P-20080911" ou "7.00.131227A-20160120 NG"
	cInfoSrvRmt+='GetBuild()(versão)    server  : '+ cSrvVrs2 + CRLF       // Resultado: "7.00.080806P-20080911" ou "7.00.131227A-20160120 NG"
	cInfoSrvRmt+='GetBuild(.T.)(versão) Cliente : '+ cRmtVrs2 + CRLF       // Resultado: "7.00.080806P-20080911" ou "7.00.131227A-20160120 NG"
	MsgInfo(cInfoSrvRmt)
return

/*/{Protheus.doc} ShwPtch
Apresenta os Aptach Aplicado no RPO 
@type function
@version 1.0
@author Daniel Assis
@since 12/16/2024
@param nRpo, numeric, Numero do RPO 1-Padrao, 3 Custom
@param oDlgPrinc, object, param_description
/*/
User Function ShwPtch(nRpo,oDlgPrinc)
	local oJSn		:= Nil
	local oViewJsn  := LfViewJsn():New()
	Local aRpoName:=  {{1,'RPO Padrão'},{3,'RPO Custom.'}}
	Local aRpoChoi:=  {'1=RPO Padrão','3=RPO Custom.'}
	Local aRet := {}
	Private  aPrmBox := {}
	Private oSay := Nil
	Default nRpo	:= 3
	Default oDlgPrinc := Nil
	aAdd(aPrmBox ,{2,"Escolha o Rpo : ",2,aRpoChoi,50,"",.T.})
	if ParamBox(aPrmBox, 'Escolha o RPO'  , @aRet, /*bOk*/, /*aButtons*/, /*lCentered*/, /*nPosx*/, /*nPosy*/, /*oDlgWizard*/, /*cLoad*/, .F., .F.)
		nEscolha:=val(cValtochar(aRet[1]))
		nRpo:=aRpoName[nEscolha,1]
		FwMsgRun(NIL, {|oSay| oJSn		:=U_MkJsPtch(nRpo,oSay)},"Lendo informações do "+aRpoName[nEscolha,2],"Montando Json para a Tree")
		oViewJsn:ShwDlgF(oJSn,'Patchs - '+aRpoName[nEscolha,2],oDlgPrinc)

		//	LFDsLz()
	endif
	FreeObj(oViewJsn)
return

/*/{Protheus.doc} MkJsPtch
Função que monta o Json com os dados do RPO, Patchs aplicados e Fontes
@type function
@version 1.0
@author Daniel Assis
@since 12/16/2024
@param nRpo, numeric, Numero do RPO 1-Padrao, 3 Custom
@param oSay, object, Objeto oSay passado para manter a informação na barra de progresso do FWMSGRUN
@return variant, Objeto Json com os dados compilados do RPO.
/*/
User function MkJsPtch(nRpo,oSay)
	Local nKK 			:= 1
	Local nXX 			:= 1
	Local aNomTP		:= {'1-Upd','2-Pak','3-Ptm'}
	Private lContinue 	:= .F.
	Private nTotArr		:=0
	Private nLenArr		:=0
	Private bObject 	:= {|| JsonObject():New()}
	Private oJSPatch 	:= Nil
	Private oJSPRet 	:= Nil
	Private oJSrcPtch	:= Nil
	Private aPatchGer 	:= {}
	Default nRpo		:= 1
	Default oSay		:= Nil
	lSay := !(oSay==Nil)
	aPatchGer 	:= GetRpoLog(nRpo)
	oJSPRet		:= eVAL(bObject)
	//oPtch 		:= eVAL(bObject)
	if (lContinue := ((nTotArr:=len(aPatchGer)) >= 3))
		oJSPRet["VersaoRpo"] := aPatchGer[1,1]
		oJSPRet["DataRpo"]	 := aPatchGer[1,2]
		oJSPRet["QtdPatchs"] := aPatchGer[2]
		ojPtxs:=eVAL(bObject)
		//aPtch:={}
		For nKK:=3 to nTotArr

			aPatchRet := aPatchGer[nKK]
			nLenArr:=Len(aPatchRet)
			if lSay
				ctxt:='Lendo Patch '+Alltrim(aPatchRet[1])+' ('+alltrim(cvaltoChar(nKK))+'/'+alltrim(cvaltoChar(nTotArr))+')'
				oSay:SetText(ctxt)
				ProcessMessages()
			endif
			ojFonte:=eVAL(bObject)
			ojPatch:=eVAL(bObject)
			ojPatch["NamePatch"]		:= aPatchRet[1]  //  "Nome do patch "
			ojPatch["DataPatch"]		:= aPatchRet[2]  //  "Data de geração do patch  "
			ojPatch["BuildPatch"]		:= aPatchRet[3]  //  "Build de geração do patch  "
			ojPatch["DataAplPatch"]		:= aPatchRet[4]  //  "Data de aplicação do patch  "
			ojPatch["BuildAplPatch"]	:= aPatchRet[5]  //  "Build de aplicação do patch  "
			ojPatch["QtdFontesPatch"]	:= aPatchRet[6]  //  "Número de Fontes  no patch  "
			ojPatch["ForcedPatch"]		:= aPatchRet[nLenArr-6]  //  "Logico, sucesso ao aplicar - Nome do patch "
			ojPatch["TypePatch"]		:= aNomTP[aPatchRet[nLenArr-5]]  //  "Tipo de  patch : " 1 - Upd 2 - Pak 3 - Ptm
			ojPatch["UserPatch"]		:= aPatchRet[nLenArr-4]  //  "Usuario que aplicou o patch : "
			ojPatch["CompNameApl"]		:= aPatchRet[nLenArr-3]  //  "Usuario que aplicou o patch : "
			ojPatch["NAOSEI1"]			:= aPatchRet[nLenArr-2]  //  "Numerico, nasei o que é "
			ojPatch["NAOSEI2"]			:= aPatchRet[nLenArr-1]  //  "Numerico, nasei o que é  "
			ojPatch["UUIDPatch"]		:= aPatchRet[nLenArr]  //  "UUID da aplicaçã do patch (acredito eu... )  "
			aFontes:={}
			nTotSrc:=(nLenArr - 7)
			lDoCargo:=(nTotSrc > 200)
			if nRpo>1
				For nXX:= 7 to nTotSrc
					//ojFonte[aPatchRet[nXX,1]] := aPatchRet[nXX,2]
					//aadd(aFontes,eVAL(bObject))
					if lSay
						if Mod(nXX,5) == 0
							ctxt:='Lendo Patch '+Alltrim(aPatchRet[1])+' ('+alltrim(cvaltoChar(nKK))+'/'+alltrim(cvaltoChar(nTotArr))+')-Fonte:'+alltrim(aPatchRet[nXX,1])+' ('+alltrim(cvaltoChar((nXX-6)))+'/'+alltrim(cvaltoChar(nTotSrc))+')'
							oSay:SetText(ctxt)
							ProcessMessages()
						endif
					endif
					aRetDat:=FwDateTimeToLocal(fwdateto8601(aPatchRet[7,2]))
					cDezat:=''
					lNotUpt := .F.
					if len(aDatSrc:=SrcCodeI(aPatchRet[nXX,1])) > 0
						lHav5Ar:=(len(aDatSrc)>4)
						cDifTmp:=''
						if aRetDat[1] > aDatSrc[4]
							lNotUpt := .T.
						else//
							//if (aRetDat[1] == aDatSrc[4]) .and. lHav5Ar
							//	if  (aRetDat[2] > aDatSrc[5])
							//		cDifTmp	:= ' '+aRetDat[2]
							//		lNotUpt := .T.
							//	endif
							//endif
						endif
						if lNotUpt
							cDezat:=' #('+dtoc(aRetDat[1])+'-Old) Rpo('+dtoc(aDatSrc[4])+cDifTmp+')#'
						endif
					endif
					aadd(aFontes,aPatchRet[nXX,1]+'-'+alltrim(cvaltochar(aPatchRet[nXX,2]))+cDezat)
//				nElem:=len(aFontes)
//				aFontes[nElem][aPatchRet[nXX,1]]:=aPatchRet[nXX,2]
				Next
			else
				ACopy( aPatchRet, aFontes, 7, nTotSrc )
//				aFontes:=aPatchRet	
			endif
			ojPatch["CodigosFontes("+alltrim(cvaltochar((nLenArr-13)))+")"] := aFontes //ojFonte
			ojPtxs[aPatchRet[1]]:=ojPatch
			//aadd(aPtch,ojPatch)
			freeOBJ(ojPatch)
			FreeObj(ojFonte)
		NExt
		oJSPRet["ListaPatchs"]:=ojPtxs
		FreeObj(ojPtxs)
	endif
Return(oJSPRet)

