#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA280OK    บAutor  ณFabricio Cargnin    บ Data ณ  18/02/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrograma antes do processamento do fechamento mensal para   บฑฑ
ฑฑบ          ณefetura backup da posi็ใo das OPs antes do fechamento       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Usado PE na valida็ใo pois era o ๚nico existente compatํvelฑฑ
ฑฑบ          ณ com uso das stored procedures                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function A280OK()
**********************
Local 	lRet		:=.T.
Local 	dDtFechto	:= ParamIXB[1]

Public dDatafech:=PARAMIXB[1] /// Usado no MA280FIM

msgRun(  'Realizando backup das Ordens de Produ็ใo...', 'Aguarde...', {||AjZC2(dDtFechto) } )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA280OK    บAutor  ณMicrosiga           บ Data ณ  02/18/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AjZC2(dDtFechto)
*******************************
Local 	_cf
Local	cFilFilial	:=""

For _cf:=1 to len(aFilsCalc)
	If aFilsCalc[_cf,1]
		cFilFilial+="'"+aFilsCalc[_cf,2]+"',"
	Endif
Next _cf

DBSELECTAREA("ZC2")

If !Empty(cFilFilial)
	
	cFilFilial:=Subs(cFilFilial,1,len(cFilFilial)-1)
	
	cQuery:=" SELECT R_E_C_N_O_ REG FROM "+RetSqlName("ZC2")+" ZC2 "   /// Verifico se nใo existe nenhum registro na data do fechamento na tabela de backup
	cQuery+=" WHERE D_E_L_E_T_<>'*' AND ZC2_FILIAL IN ("+cFilFilial+") AND ZC2_DATA='"+DTOS(dDtFechto)+"'"
	
	If Select("QRYZC2") <> 0
		QRYZC2->(dbCloseArea())
	End
	
	TCQUERY cQuery NEW ALIAS "QRYZC2"
	
	QRYZC2->(DBGotop())
	While QRYZC2->(!Eof())
		ZC2->(DBGoto(QRYZC2->REG))
		Reclock("ZC2",.F.)
		ZC2->(DBDelete())
		ZC2->(MSUnlock())
		QRYZC2->(DBSkip())
	End
	
	cQuery:=" SELECT R_E_C_N_O_ REG FROM "+RetSqlName("SC2")+" SC2 "   /// Verifico se nใo existe nenhum registro na data do fechamento na tabela de backup
	cQuery+=" WHERE D_E_L_E_T_<>'*' AND C2_FILIAL IN ("+cFilFilial+") AND C2_EMISSAO<='"+DTOS(dDtFechto)+"'"
	cQuery+=" 		AND (C2_DATRF=' ' OR C2_DATRF>'"+DTOS(dDtFechto)+"') AND C2_ITEM<>'OS' "
	
	If Select("QRYSC2") <> 0
		QRYSC2->(dbCloseArea())
	End
	
	TCQUERY cQuery NEW ALIAS "QRYSC2"
	
	QRYSC2->(DBGotop())
	While QRYSC2->(!Eof())
		SC2->(DBGoto(QRYSC2->REG))
		Reclock("ZC2",.T.)
		ZC2->ZC2_FILIAL	:=SC2->C2_FILIAL
		ZC2->ZC2_NUM	:=SC2->C2_NUM
		ZC2->ZC2_ITEM	:=SC2->C2_ITEM
		ZC2->ZC2_SEQUEN	:=SC2->C2_SEQUEN
		ZC2->ZC2_DATA	:=dDtFechto
		ZC2->ZC2_VATU1	:=SC2->C2_VATU1
		ZC2->ZC2_VINI1	:=SC2->C2_VINI1
		ZC2->ZC2_VFIM1	:=SC2->C2_VFIM1
		ZC2->ZC2_APRATU	:=SC2->C2_APRATU1
		ZC2->ZC2_APRINI	:=SC2->C2_APRINI1
		ZC2->ZC2_APRFIM	:=SC2->C2_APRFIM1
		//        ZC2->ZC2_VFIMRP	:=SC2->C2_VFIMRP1
		//        ZC2->ZC2_VINIRP	:=SC2->C2_VINIRP1
		//        ZC2->ZC2_APRIRP	:=SC2->C2_APRIRP1
		//        ZC2->ZC2_APRFRP	:=SC2->C2_APRFRP1
		ZC2->ZC2_CPI11	:=	SC2->C2_CPI0101
		ZC2->ZC2_CPI12	:=	SC2->C2_CPI0102
		ZC2->ZC2_CPI13	:=	SC2->C2_CPI0103
		ZC2->ZC2_CPI14	:=	SC2->C2_CPI0104
		ZC2->ZC2_CPI15	:=	SC2->C2_CPI0105
		ZC2->ZC2_CPI21	:=	SC2->C2_CPI0201
		ZC2->ZC2_CPI22	:=	SC2->C2_CPI0202
		ZC2->ZC2_CPI23	:=	SC2->C2_CPI0203
		ZC2->ZC2_CPI24	:=	SC2->C2_CPI0204
		ZC2->ZC2_CPI25	:=	SC2->C2_CPI0205
		ZC2->ZC2_CPI31	:=	SC2->C2_CPI0301
		ZC2->ZC2_CPI32	:=	SC2->C2_CPI0302
		ZC2->ZC2_CPI33	:=	SC2->C2_CPI0303
		ZC2->ZC2_CPI34	:=	SC2->C2_CPI0304
		ZC2->ZC2_CPI35	:=	SC2->C2_CPI0305
/*
		ZC2->ZC2_CPI41	:=	SC2->C2_CPI0401
		ZC2->ZC2_CPI42	:=	SC2->C2_CPI0402
		ZC2->ZC2_CPI43	:=	SC2->C2_CPI0403
		ZC2->ZC2_CPI44	:=	SC2->C2_CPI0404
		ZC2->ZC2_CPI45	:=	SC2->C2_CPI0405
*/		
		ZC2->ZC2_CPF11	:=	SC2->C2_CPF0101
		ZC2->ZC2_CPF12	:=	SC2->C2_CPF0102
		ZC2->ZC2_CPF13	:=	SC2->C2_CPF0103
		ZC2->ZC2_CPF14	:=	SC2->C2_CPF0104
		ZC2->ZC2_CPF15	:=	SC2->C2_CPF0105
		ZC2->ZC2_CPF21	:=	SC2->C2_CPF0201
		ZC2->ZC2_CPF22	:=	SC2->C2_CPF0202
		ZC2->ZC2_CPF23	:=	SC2->C2_CPF0203
		ZC2->ZC2_CPF24	:=	SC2->C2_CPF0204
		ZC2->ZC2_CPF25	:=	SC2->C2_CPF0205
		ZC2->ZC2_CPF31	:=	SC2->C2_CPF0301
		ZC2->ZC2_CPF32	:=	SC2->C2_CPF0302
		ZC2->ZC2_CPF33	:=	SC2->C2_CPF0303
		ZC2->ZC2_CPF34	:=	SC2->C2_CPF0304
		ZC2->ZC2_CPF35	:=	SC2->C2_CPF0305
/*		
		ZC2->ZC2_CPF41	:=	SC2->C2_CPF0401
		ZC2->ZC2_CPF42	:=	SC2->C2_CPF0402
		ZC2->ZC2_CPF43	:=	SC2->C2_CPF0403
		ZC2->ZC2_CPF44	:=	SC2->C2_CPF0404
		ZC2->ZC2_CPF45	:=	SC2->C2_CPF0405
*/		
		ZC2->ZC2_API11	:=	SC2->C2_API0101
		ZC2->ZC2_API12	:=	SC2->C2_API0102
		ZC2->ZC2_API13	:=	SC2->C2_API0103
		ZC2->ZC2_API14	:=	SC2->C2_API0104
		ZC2->ZC2_API15	:=	SC2->C2_API0105
		ZC2->ZC2_API21	:=	SC2->C2_API0201
		ZC2->ZC2_API22	:=	SC2->C2_API0202
		ZC2->ZC2_API23	:=	SC2->C2_API0203
		ZC2->ZC2_API24	:=	SC2->C2_API0204
		ZC2->ZC2_API25	:=	SC2->C2_API0205
		ZC2->ZC2_API31	:=	SC2->C2_API0301
		ZC2->ZC2_API32	:=	SC2->C2_API0302
		ZC2->ZC2_API33	:=	SC2->C2_API0303
		ZC2->ZC2_API34	:=	SC2->C2_API0304
		ZC2->ZC2_API35	:=	SC2->C2_API0305
/*
		ZC2->ZC2_API41	:=	SC2->C2_API0401
		ZC2->ZC2_API42	:=	SC2->C2_API0402
		ZC2->ZC2_API43	:=	SC2->C2_API0403
		ZC2->ZC2_API44	:=	SC2->C2_API0404
		ZC2->ZC2_API45	:=	SC2->C2_API0405
*/		
		ZC2->ZC2_APF11	:=	SC2->C2_APF0101
		ZC2->ZC2_APF12	:=	SC2->C2_APF0102
		ZC2->ZC2_APF13	:=	SC2->C2_APF0103
		ZC2->ZC2_APF14	:=	SC2->C2_APF0104
		ZC2->ZC2_APF15	:=	SC2->C2_APF0105
		ZC2->ZC2_APF21	:=	SC2->C2_APF0201
		ZC2->ZC2_APF22	:=	SC2->C2_APF0202
		ZC2->ZC2_APF23	:=	SC2->C2_APF0203
		ZC2->ZC2_APF24	:=	SC2->C2_APF0204
		ZC2->ZC2_APF25	:=	SC2->C2_APF0205
		ZC2->ZC2_APF31	:=	SC2->C2_APF0301
		ZC2->ZC2_APF32	:=	SC2->C2_APF0302
		ZC2->ZC2_APF33	:=	SC2->C2_APF0303
		ZC2->ZC2_APF34	:=	SC2->C2_APF0304
		ZC2->ZC2_APF35	:=	SC2->C2_APF0305
/*
		ZC2->ZC2_APF41	:=	SC2->C2_APF0401
		ZC2->ZC2_APF42	:=	SC2->C2_APF0402
		ZC2->ZC2_APF43	:=	SC2->C2_APF0403
		ZC2->ZC2_APF44	:=	SC2->C2_APF0404
		ZC2->ZC2_APF45	:=	SC2->C2_APF0405
*/		
		ZC2->(MSUnlock())
		QRYSC2->(DBSkip())
	End
	
Endif

Return
