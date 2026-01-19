#include "protheus.ch"

user function calc_pts()
return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCalc_AsMedบAutor  ณ Fabio Briddi       บ Data ณ  13/02/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa chamado pelo roteiro de calculo para efetuar os   บฑฑ
ฑฑบ          ณ descontos de Assitencia Medica.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ _nValor - Valor do Desconto                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Industria Petroquimica do Sul                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Calc_AsMed()

Local _nValor   := 0
Local _aArea    := SRC->( GetArea() )
Local 	q		:= 0
STATIC 	cCodAssM

//--Situacao do Funcionario na data de referencia
cSitFolh	:= If( type("cSitFolh")=="U",SRA->RA_SITFOLH,cSitFolh)

DEFAULT lCalcDem := .F.

If SRA->RA_TIPOPGT = "S" .And. ! lUltSemana
	Return
EndIf

nIdade := 0


If  SRA->RA_SITFOLHA # "D"      .And.;
	SRA->RA_ASMEDICA # Space(2)

//---------- Calcula Ass Medica do Titular

		nIdade := Tempo( SRA->RA_NASC, .F. )

		If FPHIST82(SRX->RX_FILIAL,"Z1",SRA->RA_ASMEDICA)
			
			Titular := Val(SubStr(SRX->RX_TXT,21,12))
			Depasme := Val(SubStr(SRX->RX_TXT,33,12))
			Percasm := Val(SubStr(SRX->RX_TXT,45,07))

	    Endif


	If SubStr(SRA->RA_ASMEDICA,1,1) # "E"

		BaseAmed := (titular + (Val(SRA->RA_DPASSMED) * Depasme)) * Percasm / 100
		FMatriz(aCodfol[ 49,1],BaseAmed,Val(SRA->RA_DPASSMED)+1)
		FMatriz(aCodfol[213,1],((titular + (Val(SRA->RA_DPASSMED) * Depasme))-BaseAmed),Val(SRA->RA_DPASSMED)+1)

	Elseif SubStr(SRA->RA_ASMEDICA,1,1) = "E"

		cSalmes := Salmes

		For q=1 to 6
			cLimsal := Str(Q,1)

			If cSalmes < nLim&cLimSal.

				BaseAmed := ((nPercD&cLimSal. * nVlrPlano) / 100) * Val(SRA->RA_DPASSMED) + (nPercF&cLimSal. * nVlrPlano) / 100
				FMatriz(aCodfol[49,1],BaseAmed,Val(SRA->RA_DPASSMED)+1)
				FMatriz(aCodfol[213,1],((nVlrPlano*(Val(SRA->RA_DPASSMED)+1))-BaseAmed),Val(SRA->RA_DPASSMED)+1)
				Exit

			EndIf

		Next

	EndIf

EndIf

Return( NIL )

/*
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ CarAssMedณ Autor ณ Mauro                 ณ Data ณ 24/05/95 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Carrega Tabela de Assist. Medica                           ดฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

User Function CarAssMed

Local cAlias := Alias()

If ! Empty(SRA->RA_ASMEDICA)

	dbSelectArea("SRX")

	// ASSISTENCIA MEDICA TIPO 1

	If SubStr(SRA->RA_ASMEDICA,1,1) <> "E"

		If FPHIST82(SRA->RA_FILIAL,"22",SRA->RA_FILIAL+SRA->RA_ASMEDICA) .OR. ;
			FPHIST82(SRA->RA_FILIAL,"22","  "+SRA->RA_ASMEDICA)
			CalcAsmed := .T.
			Titular := Val(SubStr(SRX->RX_TXT,21,12))
			Depasme := Val(SubStr(SRX->RX_TXT,33,12))
			Percasm := Val(SubStr(SRX->RX_TXT,45,07))
		Else
			Titular := Depasme := Percasm := 0
			CalcAsmed := .F.
		EndIf

	Elseif SubStr(SRA->RA_ASMEDICA,1,1)= "E"

		If FPHIST82(Sra->RA_FILIAL,"58",SRA->RA_FILIAL+SRA->RA_ASMEDICA+"01") .OR.;
			FPHIST82(Sra->RA_FILIAL,"58","  "+SRA->RA_ASMEDICA+"01")
			Calcasmed := .T.
			nVlrplano := Val(SubStr(SRX->RX_txt,21,14))
			dbSkip()
			nLim1     := Val(SubStr(SRX->RX_txt,01,14))
			nPercF1   := Val(SubStr(SRX->RX_txt,15,06))
			nPercD1   := Val(SubStr(SRX->RX_txt,21,06))
			If nLim1 == 0
				nLim1 := 99999999999.99
			EndIf
			nLim2     := Val(SubStr(SRX->RX_TXT,27,14))
			nPercF2   := Val(SubStr(SRX->RX_TXT,41,06))
			nPercD2   := Val(SubStr(SRX->RX_TXT,47,06))
			If nLim2 == 0
				nLim2 := 99999999999.99
			EndIf
			dbSkip()
			nLim3     := Val(SubStr(SRX->RX_TXT,01,14))
			nPercF3   := Val(SubStr(SRX->RX_TXT,15,06))
			nPercD3   := Val(SubStr(SRX->RX_TXT,21,06))
			If nLim3 == 0
				nLim3 := 99999999999.99
			EndIf
			nLim4     := Val(SubStr(SRX->RX_TXT,27,14))
			nPercF4   := Val(SubStr(SRX->RX_TXT,41,06))
			nPercD4   := Val(SubStr(SRX->RX_TXT,47,06))
			If nLim4 == 0
				nLim4 := 99999999999.99
			EndIf
			dbSkip()
			nLim5     := Val(SubStr(SRX->RX_TXT,01,14))
			nPercF5   := Val(SubStr(SRX->RX_TXT,15,06))
			nPercD5   := Val(SubStr(SRX->RX_TXT,21,06))
			If nLim5 == 0
				nLim5 := 99999999999.99
			EndIf
			nLim6     := Val(SubStr(SRX->RX_TXT,27,14))
			nPercF6   := Val(SubStr(SRX->RX_TXT,41,06))
			nPercD6   := Val(SubStr(SRX->RX_TXT,47,06))
			If nLim6 == 0
				nLim6 := 99999999999.99
			EndIf
		Else
			CalcAsmed := .F.
		EndIf

	EndIf

	dbSelectArea(cAlias)

Else

	CalcAsmed := .F.

Endif	

Return(.T.) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณChkAssMed ณ Autor ณ Marcos A. Stiefano	ณ Data ณ 29.06.95 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Verifica Codigo de Assistencia Medica					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Generico 												  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ChkAssMed(cCodAss)

Local lRet := .T.

If Empty( cCodAss )
	Return( .T. )
Endif

/* Rotina de Validacao Padrao - Desativada */
/*
If Subs(cCodAss,1,1) = "E"
	If FPHIST82(xFilial("SRX"),"58",xFilial("SRA")+cCodAss) .OR.;
			FPHIST82(xFilial("SRX"),"58","  "+cCodAss)
		lRet := .T.
	Else
		Help(" ",1,"SASSMEDIC2")
		lRet := .F.
	Endif
Endif

If Subs(cCodAss,1,1) # "E"
	If FPHIST82(xFilial("SRX"),"22",xFilial("SRA")+cCodAss) .OR.;
			FPHIST82(xFilial("SRX"),"22","  "+cCodAss)
		lRet := .T.
	Else
		Help(" ",1,"SASSMEDICA")
		lRet := .F.
	Endif
Endif
*/

If FPHIST82(xFilial("SRX"),"Z1",cCodAss)
	lRet := .T.
Else
	Help(" ",1,"REGNOIS")
	lRet := .F.
EndIf

Return( lRet )

/*
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
*/
