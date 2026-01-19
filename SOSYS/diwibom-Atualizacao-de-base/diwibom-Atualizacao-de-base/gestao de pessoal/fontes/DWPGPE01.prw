#include 'protheus.ch'
#include 'parmtype.ch'
#include 'totvs.ch'

#DEFINE ENTER CHR(13)+CHR(10)

user function DWPGPE01()

	Local cQuery	:= ""
	Local nHdl

	cPerg := "DWPGPE01"
	_ValidPerg()


	If !Pergunte(cPerg, .T.)
		Return
	Endif

	nHdl := fCreate(alltrim(mv_par05),0)

	//cQuery := " SELECT '0147', PI_MAT, '70501', '1', SUM(PI_QUANT) CREDITO, 0 DEBITO " + ENTER
	cQuery := " SELECT '0147', PI_MAT, '70501', '1', SUM(FLOOR(PI_QUANT)) + ROUND(SUM(((PI_QUANT - FLOOR(PI_QUANT))/60)*100),2) CREDITO, 0 DEBITO " + ENTER  
	cQuery += " FROM SPI010 SPI LEFT JOIN SP9010 SP9 ON P9_CODIGO = PI_PD  " + ENTER
	cQuery += " 				LEFT JOIN SRA010 SRA ON RA_MAT = PI_MAT " + ENTER
	cQuery += " WHERE SPI.D_E_L_E_T_ = '' AND SP9.D_E_L_E_T_ = '' AND SRA.D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND P9_TIPOCOD IN ('1', '3') AND PI_DATA BETWEEN '" + DToS(mv_par01) + "' and '" + DToS(mv_par02) + "' AND RA_BHFOL = 'S' AND RA_ACUMBH = 'S' " + ENTER
	cQuery += "   AND PI_MAT BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' " + ENTER
	cQuery += " GROUP BY PI_MAT " + ENTER
	cQuery += " UNION ALL " + ENTER
	//cQuery += " SELECT '0147', PI_MAT, '70601', '1',  0 CREDITO, SUM(PI_QUANT) DEBITO " + ENTER 
	cQuery += " SELECT '0147', PI_MAT, '70601', '1',  0 CREDITO, SUM(FLOOR(PI_QUANT)) + ROUND(SUM(((PI_QUANT - FLOOR(PI_QUANT))/60)*100),2) DEBITO " + ENTER
	cQuery += " FROM SPI010 SPI LEFT JOIN SP9010 SP9 ON P9_CODIGO = PI_PD " + ENTER
	cQuery += " 				LEFT JOIN SRA010 SRA ON RA_MAT = PI_MAT " + ENTER
	cQuery += " WHERE SPI.D_E_L_E_T_ = '' AND SP9.D_E_L_E_T_ = '' AND SRA.D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND P9_TIPOCOD IN ('2', '4') AND PI_DATA BETWEEN '" + DToS(mv_par01) + "' and '" + DToS(mv_par02) + "' AND RA_BHFOL = 'S' AND RA_ACUMBH = 'S' " + ENTER
	cQuery += "   AND PI_MAT BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' " + ENTER
	cQuery += " GROUP BY PI_MAT " + ENTER
	cQuery += " ORDER BY PI_MAT " + ENTER

	PONT = U_Qry2Array(cQuery)

	sLin := ""
	cHora:= ""
	For x:=1 to LEN(PONT)

		sLin := Alltrim(PONT[x][1])
		sLin += Alltrim(PONT[x][2])
		sLin += Alltrim(PONT[x][3])
		sLin += Alltrim(PONT[x][4])
		If PONT[x][5] > 0
			/*cHora := Right(CValToChar(PONT[x][5]),2)
			If At(".",cHora) <> 0
				cHora := StrTran(AllTrim(cHora), ".", "")
			EndIf
			cHora := Round(Val(cHora)/60,2)
			cHora := Int(PONT[x][5]) + cHora
			cHora := cHora * 100 
			cHora := Val(StrTran(CValToChar(cHora), ".", ""))
			sLin  += StrZero((cHora),9) + ENTER*/
			cHora := PONT[x][5] * 100
			cHora := Val(StrTran(CValToChar(cHora), ".", ""))
			sLin  += StrZero((cHora),9) + ENTER			
		Else
			/*cHora := Right(CValToChar(PONT[x][6]),2)
			If At(".",cHora) <> 0
				cHora := StrTran(AllTrim(cHora), ".", "")
			EndIf
			cHora := Round(Val(cHora)/60,2)
			cHora := Int(PONT[x][6]) + cHora
			cHora := cHora * 100
			//cHora := Val(StrTran(CValToChar(cHora), ".", ""))*/
			cHora := PONT[x][6] * 100
			cHora := Val(StrTran(CValToChar(cHora), ".", ""))			
			sLin  += StrZero((cHora),9) + ENTER
		EndIf 

		fwrite(nHdl,sLin,Len(sLin))
	Next

	fclose(nHdl)


	MsgAlert("Processo Concluído","Concluído.")
Return


Static Function _ValidPerg ()
	local _aRegsPerg := {}
	// código de indenização, cliente, vendedor, e Situação
	//        PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	AADD(_aRegsPerg,{01,"Data de             ? ",	"D", 8, 0, "",   	"", {},                           ""})
	AADD(_aRegsPerg,{02,"Data Ate            ? ",	"D", 8, 0, "",   	"", {},                           ""})
	AADD(_aRegsPerg,{03,"Funcionario de      ? ",	"C", 6, 0, "",   	"SRA", {},                           ""})
	AADD(_aRegsPerg,{04,"Funcionario ate     ? ",	"C", 6, 0, "",   	"SRA", {},                           ""})
	AADD(_aRegsPerg,{05,"Caminho             ? ",	"C",40, 0, "",   	"DIR", {},                           ""})

	U_ValPerg (cPerg, _aRegsPerg)

Return