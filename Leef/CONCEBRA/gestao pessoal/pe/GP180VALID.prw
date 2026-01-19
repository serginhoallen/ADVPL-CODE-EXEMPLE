#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGP180VALID บAutor  ณTarcisio Silva.     บ Data ณ  26/06/17  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ O Ponto e Entrada GP180VALID foi criado dentro da fun็ใo deบฑฑ
processamento das transfer๊ncias o retorno deve ser l๓gico (.T. ou .F.) , บฑฑ
utilizado para desprezar ou nใo o registro corrente tanto para 			  บฑฑ
transfer๊ncia em lote como individual.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra - Evitar duplicidade de Matricula em filial.      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function GP180VALID()

	Local aArea 		:= GetArea()
	Local cEol      	:= chr(13)+chr(10)
	Local cQry      	:= ""     
	Local cEmpDestino	:= cEmpAte  
	Local cFilDestino   := cFilAte
	Local cMatDestino 	:= cMatAte  
	Local cEmpOrigem    := __cSvEmpAnt
	Local lRet			:= .T.           
	
	if	cEmpAte <> cEmpOrigem
	
		cQry+=" SELECT COUNT(RA_MAT) QTD " 					+ cEOL
		cQry+=" FROM SRA"+Alltrim(cEmpDestino)+"0" 			+ cEOL
		cQry+=" WHERE D_E_L_E_T_ = ''  " 					+ cEOL  
		cQry+=" AND RA_MAT = '"+Alltrim(cMatDestino)+"'  " 	+ cEOL  
//		cQry+=" AND RA_FILIAL = '"+Alltrim(cFilDestino)+"'  " 	+ cEOL  	
		cQry+=" GROUP BY RA_MAT "							+ cEOL
	
	//	MemoWrite("C:\temp\GP180VALID.sql",cQry)
	
		cQry := ChangeQuery(cQry)
	
		if Select("TRB") > 0
			TRB->(DbCloseArea())
		endif        
		
		dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQry), "TRB", .F., .T.)
	
		lRet:= TRB->QTD == 0
	
		if !lRet   
			MsgAlert("Jแ existe esse n๚mero de matrํcula na Empresa de destino!. ","Aten็ใo!")   
		endif

	endif	
	
	RestArea(aArea)  
	
Return(lRet)