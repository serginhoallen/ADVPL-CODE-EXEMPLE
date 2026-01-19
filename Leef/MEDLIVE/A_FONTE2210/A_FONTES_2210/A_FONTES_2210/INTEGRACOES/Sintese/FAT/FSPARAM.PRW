#INCLUDE "PROTHEUS.CH"
#include 'totvs.ch'
User Function SINTPRM(cCadastro)
	local aSinPar 	:= {}
	local aPrmSin := getarea()
	Private cChave  := Space(50)
	Private cUrlHom := Space(60)
	Private cUrlProd:= Space(60)
	Private nCBAmb  := 1
	Private nOpcsx6 := 0
	Private aCBAmb   := {"Homologação","Produção"}
	SetPrvt("oDlgSint","oSay1","oSay2","oSay3","oSay4","oCBAmb","oGet1","oGet2","oGet3","oBtn1","oBtn2")
	aSinPar:=SPRMTO(0,{})
	cUrlHom :=aSinPar[2]
	cUrlProd:=aSinPar[1]
	nCBAmb  :=val(cvaltochar(aSinPar[3])) 
	cCBAmb  :=aCBAmb[nCBAmb]
	cChave  :=PADR(allTrim(aSinPar[5]),50)

	oDlgSint      := MSDialog():New( 192,432,367,1105,"Parâmetros de Conexão Síntese.",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 009,008,{||"Url Produção"},oDlgSint,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
	oSay2      := TSay():New( 022,008,{||"Url Homologação"},oDlgSint,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
	oSay3      := TSay():New( 034,008,{||"Ambiente"},oDlgSint,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
	oSay4      := TSay():New( 045,008,{||"Chave"},oDlgSint,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
	oCBAmb     := TComboBox():New( 032,076,{|u| If(PCount()>0    ,cCBAmb:=u,cCBAmb)}   ,aCBAmb,072,010,oDlgSint,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,cCBAmb )
	oGet3      := TGet():New( 008,076,{|u| If(PCount()>0,cUrlProd:=u,cUrlProd)},oDlgSint,248,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUrlProd",,)
	oGet2      := TGet():New( 020,076,{|u| If(PCount()>0,cUrlHom:=u,cUrlHom)},oDlgSint,248,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUrlHom",,)
	oGet1      := TGet():New( 044,076,{|u| If(PCount()>0,cChave:=u,cChave)},oDlgSint,180,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cChave",,)
	oBtn1      := TButton():New( 060,243,"Gravar",oDlgSint,{||nOpcsx6:=1,Limbo(),oDlgSint:End()},037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 060,287,"Sair",oDlgSint,{||oDlgSint:End()},037,012,,,,.T.,,"",,,,.F. )
	oCBAmb:nAt := nCBAmb
	oDlgSint:Activate(,,,.T.)
	if nOpcsx6 == 1
		aSinPar:= {}
		cChave := Encode64( alltrim(cChave ))
		AADD(aSinPar,alltrim(cUrlProd))
		AADD(aSinPar,alltrim(cUrlHom))
		AADD(aSinPar,iif((alltrim(cvaltochar(nCBAmb)) == '1' .or. upper(alltrim(cvaltochar(nCBAmb))) == 'HOMOLOGAÇÃO'),"1","2" ))
		AADD(aSinPar,SM0->M0_CGC)
		AADD(aSinPar,cChave)
		SPRMTO(1,aSinPar)
	endif
	cAmbSin :=AllTrim( SuperGetMv("WS_SINAMB" ,.F.,"") )
	cCadastro := "Cotação de Vendas Síntese - Updated(28/04/2023) " + iif(cAmbSin == '1', " em Homlogação"," em Produção")
	oMBrowse:Refresh()
	RestArea(aPrmSin)
Return

static function Limbo
local teste := 0
teste:=1
return

static Function SPRMTO(ntipo,aParRet)
	Local aL33fP4r 	:= {}
	Local nQtk 		:= 0
	Local lCria := .F.
	Local lAltera := .F.
	Local nX6FIL           := 1
	Local nX6VAR           := 2
	Local nX6TIPO          := 3
	Local nX6DESCRIC       := 4
	Local nX6CONTEUD       := 5
	Local nX6PROPRI        := 6
	default ntipo := 0   // ntipo == 0 leitura,  ntipo ==1  gravar/alterar
	default aParRet := {}
	lCria := (nTipo == 1)
   	SZ9->(DbSetOrder(2))
    if !(SZ9->(DBSEEK(XFILIAL("SZ9")+"S")))
        if RecLock("SZ9",.T.)
		    SZ9->Z9_FILIAL	:= xFilial("SD1")
			SZ9->Z9_ENDEREC := 'https://ws-sintese.bionexo.com/integrationservice.asmx?WSDL'
			SZ9->Z9_USUARIO := SM0->M0_CGC
			SZ9->Z9_SENHA  	:= Encode64( alltrim('d14a4d1426cc1f85e08af69959beec8c'))
			SZ9->Z9_EMAIL   :='ASSIS@LEEF.COM.BR'
			SZ9->Z9_VALLOTE	:= 1
			SZ9->Z9_TABELA  := '003'
			SZ9->Z9_DVALID  := 3
			SZ9->Z9_PRZENTR := 2 
			SZ9->Z9_ORIGEM	:= 'S'
			SZ9->(MSUNLOCK())
		endif
    endif
	AADD(aL33fP4r,{xFilial("SD1"),'WS_PSINURL' ,'C','WSDL URL PRODUCAO SINTESE'                ,'https://ws-sintese.bionexo.com/integrationservice.asmx?WSDL','U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_HSINURL' ,'C','WSDL URL HOMOLOGACAO SINTESE'             ,'https://sintese-sandbox.bionexo.com/integrationservice.asmx?wsdl','U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_SINAMB'  ,'C','AMBIENTE SINTESE 1-HOMOLOGACAO,2-PRODUCAO','1','U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_SINLGN'  ,'C','Login na Sintese/ CNPJ  '                 ,SM0->M0_CGC,'U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_SINCHV'  ,'C','Chave de Login Sintese  '                 ,encode64('d14a4d1426cc1f85e08af69959beec8c'),'U'})
	// SX6->(Dbsetoder())
	If !(SX6->( DbSeek( aL33fP4r[1,nX6FIL] + aL33fP4r[1,nX6VAR])))
		lCria := .T.
		lAltera := .F.
		if  ntipo  == 0    // .and.  len(aParRet) == 0
			lAltera := .F.
			lCria := .F.
		endif
		AADD(aParRet,'https://ws-sintese.bionexo.com/integrationservice.asmx?WSDL')
		AADD(aParRet,'https://sintese-sandbox.bionexo.com/integrationservice.asmx?wsdl')
		AADD(aParRet,'1')
		AADD(aParRet,SM0->M0_CGC)
		AADD(aParRet,Encode64('d14a4d1426cc1f85e08af69959beec8c'))
	else
		lAltera := .T.
		lCria := .F.
		if len(aParRet) == 0 
			AADD(aParRet,AllTrim( SuperGetMv("WS_PSINURL",.F.,'') ))
			AADD(aParRet,AllTrim( SuperGetMv("WS_HSINURL",.F.,'') ))
			AADD(aParRet,AllTrim( SuperGetMv("WS_SINAMB" ,.F.,"") ))
			AADD(aParRet,AllTrim( SuperGetMv("WS_SINLGN" ,.F.,'') ))
			AADD(aParRet,Decode64( AllTrim( SuperGetMv("WS_SINCHV" ,.F.,'') )))
		endif
		if  ntipo  == 0 
			lAltera := .F.
			lCria 	:= .F.
			aL33fP4r[1,nX6CONTEUD] := aParRet[1]
			aL33fP4r[2,nX6CONTEUD] := aParRet[2]
			aL33fP4r[3,nX6CONTEUD] := aParRet[3]
			aL33fP4r[4,nX6CONTEUD] := aParRet[4]
			aL33fP4r[5,nX6CONTEUD] := aParRet[5]
		endif
	endif
	if (lCria .or. lAltera)  .and. nTipo  == 1
		for nQtk:=1 to len(aL33fP4r)
			dbSelectArea("SX6")
			if (SX6->( DbSeek( aL33fP4r[nQtk,nX6FIL] + aL33fP4r[nQtk,nX6VAR] )))
			    lCria:=.F.
			endif
			if (RecLock("SX6", lCria))
				if lAltera
					aL33fP4r[nQtk,nX6CONTEUD] := aParRet[nQtk]
				endif
				if lCria
					SX6->X6_FIL     										:= aL33fP4r[nQtk,nX6FIL]
					SX6->X6_VAR     										:= aL33fP4r[nQtk,nX6VAR]
					SX6->X6_TIPO    										:= aL33fP4r[nQtk,nX6TIPO]
					SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  	:= aL33fP4r[nQtk,nX6DESCRIC]
					SX6->X6_PROPRI  										:= aL33fP4r[nQtk,nX6PROPRI]
				endif
				SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG 	:= aL33fP4r[nQtk,nX6CONTEUD]
				SX6->( MsUnlock() )
			endif
		Next
		aParRet := {}
		AADD(aParRet,AllTrim( SuperGetMv("WS_PSINURL",.F.,'') ))
		AADD(aParRet,AllTrim( SuperGetMv("WS_HSINURL",.F.,'') ))
		AADD(aParRet,AllTrim( SuperGetMv("WS_SINAMB" ,.F.,"") ))
		AADD(aParRet,AllTrim( SuperGetMv("WS_SINLGN" ,.F.,'') ))
		AADD(aParRet,Decode64( AllTrim( SuperGetMv("WS_SINCHV" ,.F.,'') )))
	else
		if len(aParRet) == 0 .and.  lAltera
			AADD(aParRet,AllTrim( SuperGetMv("WS_PSINURL",.F.,'') ))
			AADD(aParRet,AllTrim( SuperGetMv("WS_HSINURL",.F.,'') ))
			AADD(aParRet,AllTrim( SuperGetMv("WS_SINAMB" ,.F.,"") ))
			AADD(aParRet,AllTrim( SuperGetMv("WS_SINLGN" ,.F.,'') ))
			AADD(aParRet,Decode64( AllTrim( SuperGetMv("WS_SINCHV" ,.F.,'') )))
		endif
	endif
return(aParRet)
