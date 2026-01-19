#INCLUDE "TOTVS.CH"
#INCLUDE "MSGRAPHI.CH"
#INCLUDE "TOPCONN.CH"

USER FUNCTION TMSGraphic()

Local cQry := ""
Local oDlg
Local _aHeader := {}
Local _aDados := {}
Local _a := 0
Local _cPerg := 'GRAPERG'
local	_aSize		:= MsAdvSize(.T.)
local	_aObjects	:= {{100,100,.T.,.T.}}
local	_aInfo		:= { _aSize[ 1 ], _aSize[ 2 ], _aSize[ 3 ], _aSize[ 4 ], 5, 3 }
local	_aPosObj	:= MsObjSize( _aInfo, _aObjects, .f.)
Local _aAmpli := {}
Local _b := 0
Local _z := 0
Local aHed := ""
Local _aHed := {}
Local aCabec := ""
Local _aCabec := {}
Local _aDados :={}
Local _aColunas := {}  
Private _nNum := 0
Private _nQtdAmp := 0
Private _nMr := 0
Private _nSomMed := 0
Private nSoma := 0
Private _nSoma := 0

CriaSx1(_cPerg)

If Pergunte(_cPerg,.T.)
	
	
	cQry := " SELECT * FROM "+ RetSqlName("ZP1")+" ZP1 "
	cQry += " INNER JOIN "+ RetSqlName("ZP2")+" ZP2 ON(ZP1_NUM = ZP2_NUM) "
	cQry += " WHERE ZP1.D_E_L_E_T_ = '' "
	cQry += " AND ZP2.D_E_L_E_T_ = '' "
	cQry += " AND ZP2_PARAM = '"+ MV_PAR01 +"' "
	cQry += " AND ZP1_COD = '"+ MV_PAR02 +"' "
	cQry += " AND ZP1_DATA >= '"+alltrim(Dtos(MV_PAR03))+"' "
	cQry += " AND ZP1_DATA <= '"+alltrim(dTos(MV_PAR04))+"' "  
	cQry += " order by ZP1_DATA  "
	
	If Select("TMPZP") <> 0
		TMPZP->(DbCloseArea())
	EndIf
	
	TcQuery cQry New Alias 'TMPZP'
	
	DbSelectArea("TMPZP")
	TMPZP->(DbGoTop())
	Do While TMPZP->(!Eof())
		
		Aadd(_aDados,TMPZP->ZP2_MEDIA)
		Aadd(_aHeader,{TMPZP->ZP1_LOTE})
		
		TMPZP->(DbSkip())
	EndDo
	TMPZP->(DbCloseArea())
	
	
	If Len(_aDados) > 1
		
		For _b := 2 To Len(_aDados)
			If _aDados[_b]-_aDados[_b-1] < 0
				aadd(_aAmpli,{(_aDados[_b]-_aDados[_b-1])*-1})
				_nMr+=(_aDados[_b]-_aDados[_b-1])*-1
				_nQtdAmp++
			Else
				aadd(_aAmpli,{_aDados[_b]-_aDados[_b-1]})
				_nMr+=(_aDados[_b]-_aDados[_b-1])      
				_nQtdAmp++
			EndIf
		Next _b
		
		For _z := 1 To Len(_aHeader)
			aCabec +="LOTE-"+_aHeader[_z][1]+","
			_nNum++
		Next _z
		
		For _z := 1 To Len(_aDados)
			aadd(_aHed,{_aDados[_z]})
			
		Next _z
		
		aCabec := substring(aCabec,1,len(aCabec)-1)
		
		_aCabec := STRTOKARR(ALLTRIM(aCabec),',')
		
		_aColunas := {}
		For _i :=1 to len(_aDados)
			If  _i == 1
				aAdd(_aColunas,{_aDados[_i]})
			Else
				aAdd(_aColunas[Len(_aColunas)],_aDados[_i])
			EndIf
		Next _i
			
		DEFINE DIALOG oDlg TITLE "CEP GRAFICO" FROM _aSize[7],_aSize[2] TO _aSize[6],_aSize[5] OF oDlg PIXEL
		
		oBrowse := TCBrowse():New( 03,03,545,35,,;
		_aCabec,{50,50,50,50,50,50},;
		oDlg,,,,,{|| },,,,,,,.F.,,.T.,,.F.,,, )
		
		oBrowse:SetArray(_aColunas)
		
		_cStrLine :="{|| {"
		
		For _a := 1 to len(_aCabec)
			
			If _a ==(len(_aCabec))
				_cStrLine += " _aColunas[oBrowse:nAT,"+Alltrim(Str(_a))+"]} }"
			Else
				_cStrLine += " _aColunas[oBrowse:nAT,"+Alltrim(Str(_a))+"], "
			EndIf
			
		Next _a
		
		oBrowse:bLine := &_cStrLine
			
		//GRAFICO MEDIA
		oGraphic := TMSGraphic():New( 40,01,oDlg,,,RGB(239,239,239),_aPosObj[1][4]-1, _aPosObj[1][3]-180)
		oGraphic:SetTitle('Medias',, CLR_HRED, A_LEFTJUST, GRP_TITLE )
		oGraphic:SetMargins(2,6,6,6)
		oGraphic:SetLegenProp(GRP_SCRRIGHT, CLR_HBLUE, GRP_AUTO, .T.)
		
		nSerie :=  oGraphic:CreateSerie( GRP_LINE )
		nSerie1 := oGraphic:CreateSerie( GRP_LINE )
		
		For _a := 1 To Len(_aDados)
			oGraphic:Add(nSerie,_aDados[_a], '', CLR_HGREEN)
			nSoma += _aDados[_a] 
			_nSoma+=_aDados[_a] 
			
		Next _a
		oGraphic:Add(nSerie,ROUND(nSoma / len(_aDados),2), 'MEDIA',  CLR_HBLUE)
		
		nSoma := 0
		
		//GRAFICO MEDIA 2
		
		oGraphic1 := TMSGraphic():New( 180,01,oDlg,,,RGB(239,239,239),_aPosObj[1][4]-1, _aPosObj[1][3]-180)
		oGraphic1:SetTitle('Amplitudes',, CLR_HRED, A_LEFTJUST, GRP_TITLE )
		oGraphic1:SetMargins(2,6,6,6)
		oGraphic1:SetLegenProp(GRP_SCRRIGHT, CLR_HRED, GRP_AUTO, .T.)
		
		nSeri :=  oGraphic1:CreateSerie( GRP_LINE )
		nSeri1 := oGraphic1:CreateSerie( GRP_LINE )
		
		For _a := 1 To Len(_aAmpli)
			oGraphic1:Add(nSeri,_aAmpli[_a][1], '', CLR_HGREEN)
			
			If VALTYPE(_aAmpli[_a][1]) == 'N'
				nSoma += _aAmpli[_a][1]
			EndIf
		Next _a
		oGraphic1:Add(nSeri,ROUND(nSoma / len(_aAmpli),2), 'MEDIA',  CLR_HRED)
		
		oTButton1 := TButton():New( 320, 010, "Calculo dos Limites",oDlg,{||Contas('1')}, 80,10,,,.F.,.T.,.F.,,.F.,,,.F. )
		oTButton2 := TButton():New( 320, 100, "Limites Da Amplitude",oDlg,{||Contas('2')}, 80,10,,,.F.,.T.,.F.,,.F.,,,.F. )
		oTButton3 := TButton():New( 320, 190, "Limites p/ valores individuais",oDlg,{||Contas('3')}, 80,10,,,.F.,.T.,.F.,,.F.,,,.F. )
		oTButton4 := TButton():New( 320, 280, "Capacidade de Processo",oDlg,{||Contas('4')}, 80,10,,,.F.,.T.,.F.,,.F.,,,.F. )
		
		SetKey( VK_F10, {|| apmsginfo("Versao: 1.0.0"+CRLF+"Data: "+DtoC(ddatabase)+CRLF+CRLF+;
		"Desenvolvido por: Sosys","Sobre:")})
		
		ACTIVATE DIALOG oDlg CENTERED
		
	Else
		MsgInfo("É necessario ter mais de um lote para gerar o grafico","Atenção")
	EndIf
EndIf

RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSGRAPHICºAutor  ³Microsiga           º Data ³  10/24/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CriaSx1(cPerg)

Local aP    := {}
Local i     := 0
Local aHelp := {}
Local cSeq
Local cMvCh
Local cMvPar

AADD(aP,{"Parametro ","C",06,0,"G","","","","","","","","ZP3"})
AADD(aP,{"Produto ","C",15,0,"G","","","","","","","","SB1"}) 
AADD(aP,{"Data inicial  ","D",08,0,"G","","","","","","","",""})
AADD(aP,{"Data Final  ","D",08,0,"G","","","","","","","",""})


AADD(aHelp,{"Codigo do parametro a ser considerado a consulta"})
AADD(aHelp,{"Codigo do produto a ser considerado a consulta"})
AADD(aHelp,{"Data inicial "})
AADD(aHelp,{"Data Final"})

For i:=1 To Len(aP)
	cSeq := StrZero(i,2,0)
	cMvPar := "mv_par" + cSeq
	cMvCh  := "mv_ch"  + IIF(i<=9,Chr(i+48),Chr(i+87))
	PutSx1(cPerg,;
	cSeq,;
	aP[i,1],aP[i,1],aP[i,1],;
	cMvCh,;
	aP[i,2],aP[i,3],aP[i,4],;
	0,;
	aP[i,5],aP[i,6],aP[i,7],;
	"",;
	"",;
	cMvPar,;
	aP[i,8],aP[i,8],aP[i,8],;
	"",;
	aP[i,9], aP[i,9], aP[i,9],;
	"","","",;
	"","","",;
	"","","",;
	aHelp[i],aHelp[i],aHelp[i],;
	"")
Next i

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ContasºAutor  ³Sosys                   º Data ³  12/09/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Contas(cTipo)

Local _oDlg := Nil        
Local  cTexto := 'MR'       
Local  nMedAmpli := 0
Local  nMedias := 0         
Local nVlrTab := 3.267
Local nLimApli := 0
Local _nCal1 := 0
Local _nCal2 := 0
Local _nCal3 := 0 
Local aMinMax := {} 
Local nMin := 0
Local nMax := 0
Local nDif := 0
Local nResult1 := 0
Local nResult2 := 0
Local nCal1 := 0
Local nCal2 := 0
Local nCp := 0
Local nCps := 0
Local nCpl := 0


nMedAmpli := _nMr / (_nNum - 1)
nMedias :=  _nSoma / _nNum  
_nCal1 := 2.66 * nMedAmpli  
nLimApli := nVlrTab * nMedAmpli  

_nCal2 := nMedias + _nCal1
_nCal3 := nMedias - _nCal1    

nResult1 := nMedAmpli /1.128

If cTipo = '1'
	
	DEFINE DIALOG _oDlg TITLE "Cálculo dos Limites" FROM 180,180 TO 400,400 PIXEL
	
	oFont := TFont():New('Courier new',,-12,.T.)
	oSay:= TSay():New(01,01,{||"k(nº de subgrupos)  = "+cValToChar(round(_nNum,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	oSay:= TSay():New(15,01,{||"MR = "+cValToChar(ROUND(_nMr,2))+" / "+cValToChar(ROUND(_nQtdAmp,2))+" = "+cValToChar(round(nMedAmpli,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	oSay:= TSay():New(30,01,{||"MX = "+cValToChar(ROUND(_nSoma,2))+" / "+cValToChar(ROUND(_nNum,2))+" = "+cValToChar(round(nMedias,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	
	ACTIVATE DIALOG _oDlg CENTERED

ElseIf cTipo = '2'  
	
	DEFINE DIALOG _oDlg TITLE "Limites da Amplitude" FROM 180,180 TO 400,500 PIXEL
	
	oFont := TFont():New('Courier new',,-12,.T.)
	oSay:= TSay():New(01,01,{||"RM = "+cValToChar(ROUND(nMedAmpli,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	oSay:= TSay():New(15,01,{||"LSCr = D4MR = 3,267*"+cValToChar(ROUND(nMedAmpli,2))+"="+cValToChar(round(nLimApli,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	
	ACTIVATE DIALOG _oDlg CENTERED
	
ElseIf cTipo = '3'
	
	DEFINE DIALOG _oDlg TITLE "Limite p/ Valores Individuais" FROM 180,180 TO 400,700 PIXEL
	
	oFont := TFont():New('Courier new',,-12,.T.)
	oSay:= TSay():New(01,01,{||"MR = "+cValToChar(ROUND(_nMr,2))+" / "+cValToChar(ROUND(_nQtdAmp,2))+" = "+cValToChar(round(nMedAmpli,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	oSay:= TSay():New(15,01,{||"MX = "+cValToChar(ROUND(_nSoma,2))+" / "+cValToChar(ROUND(_nNum,2))+" = "+cValToChar(round(nMedias,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	oSay:= TSay():New(30,01,{||"(3/D2)MR = 2,66 * "+cValToChar(ROUND(nMedAmpli,2))+" = "+cValToChar(ROUND(_nCal1,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	oSay:= TSay():New(49,01,{||"LSCx = MX+(3/D2)MR = "+cValToChar(ROUND(nMedias,2))+" + "+cValToChar(ROUND(_nCal1,2))+"="+cValToChar(round(_nCal2,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
    oSay:= TSay():New(69,01,{||"LICx = MX-(3/D2)MR = "+cValToChar(ROUND(nMedias,2))+" - "+cValToChar(ROUND(_nCal1,2))+"="+cValToChar(round(_nCal3,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	
	ACTIVATE DIALOG _oDlg CENTERED


ElseIf cTipo = '4' 
    
    aMinMax := GetMaxMin(MV_PAR01,MV_PAR02)
    If Len(aMinMax) > 0
	    nMin  := aMinMax[1][1]
		nMax  := aMinMax[1][2]
		nDif  := 6
	EndIf
	
		nCalc1    := nDif * nResult1 
		nResult2  := nDif / 2 
		nCalc2    := nResult2 * nResult1
        nCp	      := (nMax - nMin) / nCalc1 
        nCps      := (nMax - nMedias) / nCalc2
       	If nMedias < nMin
	        nCpl      := ((nMedias - nMin) / nCalc2) * -1
	    Else
		    nCpl      := ((nMedias - nMin) / nCalc2)
		EndIf       
    
	    	nCpk      := (nCps + nCpl) / 2
   
	
	DEFINE DIALOG _oDlg TITLE "Capacidade de Processo" FROM 180,180 TO 500,800 PIXEL
	
	oFont := TFont():New('Courier new',,-11,.T.)
	oSay:= TSay():New(01,01,{||"Limite Superior de Especificação (LSE): "+cValToChar(round(nMax,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	oSay:= TSay():New(15,01,{||"Limite Inferior de Especificação (LIE): "+cValToChar(round(nMin,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
    oSay:= TSay():New(30,01,{||"MX = "+cValToChar(round(nMedias,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20) 
	oSay:= TSay():New(45,01,{||"MR = "+cValToChar(round(nMedAmpli,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	oSay:= TSay():New(60,01,{||"MR/d2 = "+cValToChar(round(nMedAmpli,2))+" / 1.128 = "+cValToChar(round(nResult1,2))+"{"+ cValToChar(round(nDif,2)) +" * "+ cValToChar(round(nResult1,2)) +" = "+cValToChar(round(nCalc1,2))+"}"},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
   	oSay:= TSay():New(65,103,{||"{"+ cValToChar(round(nDif,2)) +" / 2 = "+cValToChar(round(nResult2,2))+" * "+ cValToChar(round(nResult1,2)) +" = "+cValToChar(round(nCalc2,2))+"}"},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	oSay:= TSay():New(80,01,{||"Cp = LSE - LIE / 6 (MR/D2) = "+ cValToChar(round(nCp,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)	
	oSay:= TSay():New(95,01,{||"Cps = LSE - MX / 3(MR/D2) = "+ cValToChar(round(nCps,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)	
	oSay:= TSay():New(110,01,{||"Cpl = MX - LIE / 3(MR/D2) = "+ cValToChar(round(nCpl,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)		
	oSay:= TSay():New(125,01,{||"Cpk = mínimo (Cps + Cpl)/2 = "+ cValToChar(round(nCpk,2))},_oDlg,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)		
   
	ACTIVATE DIALOG _oDlg CENTERED
	
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSGRAPHICºAutor  ³Microsiga           º Data ³  12/17/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GetMaxMin(cParam,cProd)

Local aRet := {}

DbSelectArea("ZP5")
ZP5->(DbSetOrder(2))
If DbSeek(xFilial("ZP5")+alltrim(cParam)+alltrim(cProd))
		Aadd(aRet,{ZP5->ZP5_VALMIN,ZP5->ZP5_VALMAX})
EndIf		
ZP5->(DbCloseArea())

Return(aRet)