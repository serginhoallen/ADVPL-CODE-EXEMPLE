#include 'totvs.ch'


#DEFINE CRLF CHR(13)+CHR(10)


User function DW_PONTOME
	Local _cQuery := ""
	Local nHdl
	Local _sCodEmp := ""
	
	cPerg := "DW_PONTOME"
	_ValidPerg()
	
	
	If !Pergunte(cPerg, .T.)
		Return
	Endif
	
	nHdl       := fCreate(alltrim(mv_par05),0)
	If FwCodEmp() == "01"
		_sCodEmp := "0147"  // Diwibom
	Else
		_sCodEmp := "8001"  // WB COngelados

	EndIf 
	_cQuery += "select '"+_sCodEmp+"',PB_MAT, "
	_cQuery += " RV_VERASSE, "
	_cQuery += " '1', "
	_cQuery += " CASE "
	_cQuery += "    WHEN PB_PD = '151' THEN REPLICATE('0', 11 - LEN(LTrim(str(PB_HORAS*1.142857*100,9,0)))) + LTrim(Str(PB_HORAS*1.142857*100,9,0)) "
	_cQuery += "    ELSE REPLICATE('0', 11 - LEN(LTrim(str(PB_HORAS*100,9,0)))) + LTrim(Str(PB_HORAS*100,9,0)) "
	_cQuery += " END "
	_cQuery += " from "+ RetSQLName("SPB")+" SPB 
	_cQuery += "    , "+ RetSQLName("SRV") +" SRV"
	_cQuery += "  WHERE SPB.D_E_L_E_T_ = '' "
	_cQuery += "   AND SRV.D_E_L_E_T_ = '' " 
	_cQuery += "   AND PB_DATA BETWEEN '"+DTOS(mv_par01)+"' and '"+DTOS(mv_par02)+"' "
	_cQuery += "   AND PB_FILIAL = '00' "
	if !Empty(mv_par06) 
		_cQuery += "   AND PB_PD IN " + FormatIN(mv_par06, ",") 
	Endif
	_cQuery += " AND PB_MAT BETWEEN  '"+mv_par03+"' and '"+mv_par04+"' "
	_cQuery += " AND PB_PD = RV_COD "
   _cQuery += "  AND RV_VERASSE <> ' ' "
	_cQuery += " ORDER BY PB_MAT "
	
	PONT = U_Qry2Array(_cQuery)

	sLin := ""
	For x:=1 to LEN(PONT)
		
		sLin := Alltrim(PONT[x][1])
		sLin += Alltrim(PONT[x][2])
		sLin += Alltrim(PONT[x][3])
		sLin += Alltrim(PONT[x][4])
		sLin += Alltrim(PONT[x][5])+CRLF   
				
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
	AADD(_aRegsPerg,{06,"Verbas especificas  ? ",	"C",40, 0, "",   	"", {}, "Separado por virgula.    "})
	
	U_ValPerg (cPerg, _aRegsPerg)
	
Return
