#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDS330   บAutor  ณFabricio Cargnin    บ Data ณ  11/21/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera็ใo dos rateios de MOD de emprestimos de pessoal entre  บฑฑ
ฑฑบ          ณdepartamentos                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VEDR330()
***********************
Local cPerg		:="VEDR330"
Local lContinua	:=.T.
Local cAnoMes

Private cCC1,cCC2,cCC3, cCC4, dDataIni, dDataFim

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.).and.Aviso("Confirmar","Confirma processamento da gera็ใo dos rateios?",{"Sim","Nao"})==1

	dDataFim:=MV_PAR01
	cCC1    :=MV_PAR03
	cCC2    :=MV_PAR04
	cCC3    :=MV_PAR05
	cCC4    :=MV_PAR06
	dDataIni:=GetMV("MV_ULMES")+1
	
	cAnoMes	:=Subs(DTOS(mv_par01),3,4)
	
	Private cCodRateio	:=cAnoMes+"00"
	Private nQRatGer	:=0
	
	/// Verifica se jแ existe rateio processado para o m๊s corrente
	
	If mv_par07==2 //// Gera Rateio
		CTQ->(DBSetOrder(1))
		CTQ->(DBSeek(xFilial("CTQ")+cAnoMes))
		
		If Subs(CTQ->CTQ_RATEIO,1,4)==cAnoMes
			lContinua := Aviso("Inconsist๊ncia","Jแ existe rateios cadastrados para o perํodo selecionado. Ao confirmar todos os rateios cadastrados iniciados por "+;
			cAnoMes+" serใo apagados.",{"Confirma","Cancela"})==1
			If lContinua
				MsgRun("Aguarde, removento rateios de distribui็ใo da equipe antigos...",,{|| fDeleta(cAnoMes)})
			Endif
			
		Endif
		////
	Endif
	
	If lContinua
		MsgRun("Aguarde, gerando rateios de distribui็ใo da equipe...",,{|| fProcessa("S")})
		If mv_par07==2
			Aviso("Opera็ใo Concluida","Foram gerados "+Transf(nQRatGer,"99999")+" rateios!",{"OK"})
		Endif
	Else
		Aviso("Opera็ใo Cancelada","Opera็ใo Cancelada pelo usuแrio",{"OK"})
	Endif
	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDS330   บAutor  ณFabricio Cargnin    บ Data ณ  11/21/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fProcessa(nOpc)
*******************************
Local cQuery
Local aTempos:={}
Local cCC
Local cQuery
Local nTotCC
Local lSintetico:=nOpc=="S"
Local lIntFil	:= SuperGetMV("VD_INTPCPF",.F.,.F.)  /// Define se a integra็ใo entre filiais estแ ou nใo ligada
///Local cFilsFabr	:= Alltrim(SuperGetMV("VD_FILPCP2",.F.,"03"))
Local cFilsFabr	:= If(cFilAnt=="01","03","01")
Local cCCDescon:=SuperGetMV("VD_R330DCC",.F.,"9901") /// Centros de custos a desconsiderar para efeito de rateio ( Inicialmente 9901 )  
Local cNotInCC:=FormatIN(cCCDescon,"/") 

Private aExcel:={}

cQuery := "  SELECT H1_CCUSTO , RA_CC, "

If lSintetico
	cQuery += "  SUM(TEMPO) TEMPO 
Else
	cQuery += " TEMPO, RA_NOME ,  H6_OP , H6_DTAPONT, RA_MAT "
Endif


cQuery += "  FROM (

/// TESTE 2///cQuery += " SELECT H1_CCUSTO, ( CASE WHEN RA_CC='9901' THEN RA_CC WHEN RA_CC IN ('3119', '3129', '3149', '3299', '3399', '3499', '3599') AND H1_CCUSTO LIKE '3%' AND RA_CC=H1_ZVDCC THEN H1_CCUSTO ELSE RA_CC END) RA_CC , "

cQuery += " SELECT H1_CCUSTO, ( CASE WHEN RA_CC='9901' THEN H1_CCUSTO WHEN RA_CC IN ('3119', '3129', '3149', '3299', '3399', '3499', '3599') AND H1_CCUSTO LIKE '3%' AND RA_CC=H1_ZVDCC THEN H1_CCUSTO ELSE RA_CC END) RA_CC , "


If lSintetico
	If mv_par08==1  ////Hora Homem
		cQuery += " SUM(TEMPO) TEMPO   "
	Else          /// Hora Mแquina
		cQuery += " SUM(TEMPO*ZH6_PERCEN) TEMPO "
	Endif
Else
	cQuery += " TEMPO, RA_NOME ,  H6_OP , H6_DTAPONT, RA_MAT "
Endif

///// Apontamentos com especifica็ใo do operador na ZH6

cQuery += " FROM (SELECT ZH6_TIPO, "
cQuery += " 		(CONVERT(decimal,SUBSTRING(H6_TEMPO,1,3)))+(CONVERT(decimal,SUBSTRING(H6_TEMPO,5,2))/60) TEMPO, "
If lSintetico
	cQuery += " 		ZH6_PERCEN, (CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO, RA_CC, H1_ZVDCC "
Else
	cQuery += " 		ZH6_PERCEN, (CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO, RA_CC , H1_ZVDCC , RA_NOME , H6_OP , H6_DTAPONT, RA_MAT "
Endif
cQuery += "   	FROM "+RetSqlTab("ZH6")+", "+RetSqlTab("SH6")+", "+RetSqlTab("SH1")+","+RetSqlTab("SRA")
cQuery += "   	WHERE "

If lIntFil
	cQuery += " 		ZH6_FILIAL IN ('"+xFilial("ZH6")+"','"+cFilsFabr+"') AND ZH6_TIPO='A' AND "
	cQuery += " 		H6_FILIAL IN ('"+xFilial("ZH6")+"','"+cFilsFabr+"') AND "
Else
	cQuery += " 		ZH6_FILIAL='"+xFilial("ZH6")+"' AND ZH6_TIPO='A' AND "
	cQuery += " 		H6_FILIAL='"+xFilial("SH6")+"' AND "
Endif

cQuery += " 		H6_OP=ZH6_OP AND "

cQuery += " 		H6_IDENT=ZH6_IDENT AND H6_IDENT<>' ' AND H6_DTAPONT BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' AND "
	
cQuery += " 		H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND "
cQuery += " 		H1_CCUSTO BETWEEN '"+cCC1+"' AND '"+cCC2+"' AND "
cQuery += " 		RA_FILIAL='"+xFilial("SRA")+"' AND RA_MAT=ZH6_MAT AND H6_TEMPO<>' ' AND "
cQuery += " 		RA_CC BETWEEN '"+cCC3+"' AND '"+cCC4+"' AND "
cQuery += " 		SUBSTRING(H6_TEMPO,1,3) BETWEEN '000' AND '999' AND SUBSTRING(H6_TEMPO,5,2) BETWEEN '00' AND '59' AND "

cQuery += " 		RA_CC NOT IN "+cNotInCC+" AND "

cQuery += " 		"+RetSqlDel("ZH6")+" AND "
cQuery += " 		"+RetSqlDel("SH6")+" AND "
cQuery += " 		"+RetSqlDel("SH1")+" AND "
cQuery += " 		"+RetSqlDel("SRA")
cQuery += " 	UNION ALL "

///// Setup com ZH6

cQuery += " 	SELECT ZH6_TIPO, "
cQuery += " 		(CONVERT(decimal,SUBSTRING(H6_DIFREAL,1,2)))+(CONVERT(decimal,SUBSTRING(H6_DIFREAL,4,2))/60) TEMPO, "

If lSintetico
	cQuery += " 		ZH6_PERCEN, (CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS  H1_CCUSTO,  RA_CC , H1_ZVDCC "
Else
	cQuery += " 		ZH6_PERCEN, (CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS  H1_CCUSTO,  RA_CC, H1_ZVDCC  , RA_NOME ,  H6_OP , H6_DTAPONT, RA_MAT  "
Endif

cQuery += " 	FROM "+RetSqlTab("ZH6")+", "+RetSqlTab("SH6")+", "+RetSqlTab("SH1")+","+RetSqlTab("SRA")
cQuery += " 	WHERE

If lIntFil
	cQuery += " 		ZH6_FILIAL IN ('"+xFilial("ZH6")+"','"+cFilsFabr+"') AND ZH6_TIPO='S' AND "
	cQuery += " 		H6_FILIAL IN ('"+xFilial("ZH6")+"','"+cFilsFabr+"') AND "
Else
	cQuery += " 		ZH6_FILIAL='"+xFilial("ZH6")+"' AND ZH6_TIPO='A' AND "
	cQuery += " 		H6_FILIAL='"+xFilial("SH6")+"' AND "
Endif

cQuery += " 		H6_OP=ZH6_OP AND  "
cQuery += " 		H6_IDENT=ZH6_IDENT AND H6_IDENT<>' ' AND H6_DTAPONT BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' AND "
cQuery += " 		H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND "
cQuery += " 		H1_CCUSTO BETWEEN '"+cCC1+"' AND '"+cCC2+"' AND "
cQuery += " 		RA_FILIAL='"+xFilial("SRA")+"' AND RA_MAT=ZH6_MAT  AND H6_DIFREAL<>' ' AND "
cQuery += " 		RA_CC BETWEEN '"+cCC3+"' AND '"+cCC4+"' AND "
cQuery += " 		SUBSTRING(H6_DIFREAL,1,2) BETWEEN '00' AND '24'  "
cQuery += " 		AND SUBSTRING(H6_DIFREAL,4,2) BETWEEN '00' AND '59' AND  "

cQuery += " 		RA_CC NOT IN "+cNotInCC+" AND "

cQuery += " 		"+RetSqlDel("ZH6")+" AND "
cQuery += " 		"+RetSqlDel("SH6")+" AND "
cQuery += " 		"+RetSqlDel("SH1")+" AND "
cQuery += " 		"+RetSqlDel("SRA")
cQuery += " 	UNION ALL "

///// Movimenta็๕es da SH6 que o campo operador estแ preenchido com uma matrํcula vแlida e  sem apontamento na ZH6

cQuery += " 	SELECT 'APONTAMENTO COM OPERADOR VALIDO', "
cQuery += " 		(CONVERT(decimal,SUBSTRING(H6_TEMPO,1,3)))+(CONVERT(decimal,SUBSTRING(H6_TEMPO,5,2))/60) TEMPO, "
If lSintetico
	cQuery += "  		1 AS ZH6_PERCEN,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO,  RA_CC , H1_ZVDCC "
Else
	cQuery += "  		1 AS ZH6_PERCEN,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO,  RA_CC , H1_ZVDCC , RA_NOME , H6_OP , H6_DTAPONT, RA_MAT  "
Endif
cQuery += " 	FROM "+RetSqlTab("SH6")+", "+RetSqlTab("SH1")+","+RetSqlTab("SRA")
cQuery += " 	WHERE "

If lIntFil
	cQuery += " 		H6_FILIAL IN ('"+xFilial("SH6")+"','"+cFilsFabr+"') AND  "
Else
	cQuery += " 		H6_FILIAL='"+xFilial("SH6")+"' AND "
Endif

cQuery += " 		H6_IDENT<>' ' AND H6_DTAPONT BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' AND "
cQuery += " 		NOT EXISTS (SELECT ZH6_OP FROM "+RetSqlTab("ZH6")+" WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_OP=H6_OP AND ZH6_IDENT=H6_IDENT AND ZH6.D_E_L_E_T_<>'*') AND "
cQuery += " 		H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND "
cQuery += " 		H1_CCUSTO BETWEEN '"+cCC1+"' AND '"+cCC2+"' AND "
cQuery += " 		RA_FILIAL='"+xFilial("SRA")+"' AND RA_MAT=H6_OPERADO  AND H6_QTDPROD<>0 AND H6_TEMPO<>' ' AND  "
cQuery += " 		RA_CC BETWEEN '"+cCC3+"' AND '"+cCC4+"' AND "
cQuery += " 		SUBSTRING(H6_TEMPO,1,3) BETWEEN '000' AND '999' "
cQuery += " 		AND SUBSTRING(H6_TEMPO,5,2) BETWEEN '00' AND '59' AND "

cQuery += " 		RA_CC NOT IN "+cNotInCC+" AND "

cQuery += " 		"+RetSqlDel("SH6")+" AND "
cQuery += " 		"+RetSqlDel("SH1")+" AND "
cQuery += " 		"+RetSqlDel("SRA")
cQuery += " 	UNION ALL "

/// Setups sem ZH6 e com operador vแlido na SH6

cQuery += " 	SELECT 'SETUP OPERADOR VALIDO', "
cQuery += " 		(CONVERT(decimal,SUBSTRING(H6_DIFREAL,1,2)))+(CONVERT(decimal,SUBSTRING(H6_DIFREAL,4,2))/60) TEMPO, "

If lSintetico
	cQuery += "  		1 AS ZH6_PERCEN,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO,  RA_CC , H1_ZVDCC "
Else
	cQuery += "  		1 AS ZH6_PERCEN,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO,  RA_CC , H1_ZVDCC , RA_NOME ,  H6_OP , H6_DTAPONT, RA_MAT  "
Endif

cQuery += "  	FROM "+RetSqlTab("SH6")+", "+RetSqlTab("SH1")+","+RetSqlTab("SRA")
cQuery += " 	WHERE "

If lIntFil
	cQuery += " 		H6_FILIAL IN ('"+xFilial("SH6")+"','"+cFilsFabr+"') AND  "
Else
	cQuery += " 		H6_FILIAL='"+xFilial("SH6")+"' AND "
Endif

cQuery += " 		H6_IDENT<>' ' AND H6_DTAPONT BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' AND "
cQuery += " 		NOT EXISTS (SELECT ZH6_OP FROM "+RetSqlTab("ZH6")+" WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_OP=H6_OP AND ZH6_IDENT=H6_IDENT AND ZH6.D_E_L_E_T_<>'*') AND "
cQuery += " 		H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND "
cQuery += " 		H1_CCUSTO BETWEEN '"+cCC1+"' AND '"+cCC2+"' AND "
cQuery += " 		RA_FILIAL='"+xFilial("SRA")+"' AND RA_MAT=H6_OPERADO  AND H6_QTDPROD<>0 AND H6_TEMPO<>' ' AND  "
cQuery += " 		RA_CC BETWEEN '"+cCC3+"' AND '"+cCC4+"' AND "
cQuery += " 		SUBSTRING(H6_DIFREAL,1,2) BETWEEN '00' AND '24' "
cQuery += " 		AND SUBSTRING(H6_DIFREAL,4,2) BETWEEN '00' AND '59' AND "

cQuery += " 		RA_CC NOT IN "+cNotInCC+" AND "

cQuery += " 		"+RetSqlDel("SH6")+" AND "
cQuery += " 		"+RetSqlDel("SH1")+" AND "
cQuery += " 		"+RetSqlDel("SRA")

cQuery += " 	UNION ALL "

///// Movimenta็๕es da SH6 que o campo operador estแ preenchido com informa็๕es que nใo correspondem a matrํcula do SRA ( 5 PESSOAS, 3 PESSOAS) sem apontamento na ZH6

cQuery += " 	SELECT 'APONTAMENTO SEM OPERADOR VALIDO', "
cQuery += " 		(CONVERT(decimal,SUBSTRING(H6_TEMPO,1,3)))+(CONVERT(decimal,SUBSTRING(H6_TEMPO,5,2))/60) TEMPO, "

If lSintetico
	cQuery += "  		1 AS ZH6_PERCEN,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO, H1_ZVDCC
Else
	cQuery += "  		1 AS ZH6_PERCEN,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO, H1_ZVDCC,  H6_OPERADO,  H6_OP , H6_DTAPONT, H6_OPERADO AS RA_MAT  "
Endif

cQuery += " 	FROM "+RetSqlTab("SH6")+", "+RetSqlTab("SH1")
cQuery += " 	WHERE "

If lIntFil
	cQuery += " 		H6_FILIAL IN ('"+xFilial("SH6")+"','"+cFilsFabr+"') AND  "
Else
	cQuery += " 		H6_FILIAL='"+xFilial("SH6")+"' AND "
Endif

cQuery += " 		H6_IDENT<>' ' AND H6_DTAPONT BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' AND "

cQuery += " 		NOT EXISTS (SELECT ZH6_OP FROM "+RetSqlTab("ZH6")+" WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_OP=H6_OP AND ZH6_IDENT=H6_IDENT AND ZH6.D_E_L_E_T_<>'*') AND "
cQuery += " 		H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND "
cQuery += " 		H1_CCUSTO BETWEEN '"+cCC1+"' AND '"+cCC2+"' AND "
cQuery += " 		NOT EXISTS(SELECT RA_MAT FROM "+RetSqlTab("SRA") +" WHERE RA_FILIAL='"+xFilial("SRA")+"' AND RA_MAT=H6_OPERADO  AND "+RetSqlDel("SRA")+")"
cQuery += " 		AND H6_QTDPROD<>0 AND H6_TEMPO<>' ' AND  "
cQuery += " 		SUBSTRING(H6_TEMPO,1,3) BETWEEN '000' AND '999' "
cQuery += " 		AND SUBSTRING(H6_TEMPO,5,2) BETWEEN '00' AND '59' AND "
cQuery += " 		"+RetSqlDel("SH6")+" AND "
cQuery += " 		"+RetSqlDel("SH1")+"   "
cQuery += " 	UNION ALL	"



///// Apontamentos de centros de custos diretos em centros de custos indiretos (expedi็ใo por exemplo) --> USO DO MOTIVO ZZ (H6_MOTIVO)

cQuery += " 	SELECT 'APONTAMENTOS PRODUTIVOS PARA INDIRETOS', "
cQuery += " 		(CONVERT(decimal,SUBSTRING(H6_TEMPO,1,3)))+(CONVERT(decimal,SUBSTRING(H6_TEMPO,5,2))/60) TEMPO, "
If lSintetico
	cQuery += "  		1 AS ZH6_PERCEN,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO,  RA_CC , H1_ZVDCC "
Else
	cQuery += "  		1 AS ZH6_PERCEN,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO,  RA_CC , H1_ZVDCC , RA_NOME , H6_OP , H6_DTAPONT, RA_MAT  "
Endif
cQuery += " 	FROM "+RetSqlTab("SH6")+", "+RetSqlTab("SH1")+","+RetSqlTab("SRA")
cQuery += " 	WHERE "

If lIntFil
	cQuery += " 		H6_FILIAL IN ('"+xFilial("SH6")+"','"+cFilsFabr+"') AND  "
Else
	cQuery += " 		H6_FILIAL='"+xFilial("SH6")+"' AND "
Endif

cQuery += " 		H6_IDENT<>' ' AND H6_DTAPONT BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' AND "
cQuery += " 		NOT EXISTS (SELECT ZH6_OP FROM "+RetSqlTab("ZH6")+" WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_OP=H6_OP AND ZH6_IDENT=H6_IDENT AND ZH6.D_E_L_E_T_<>'*') AND "
cQuery += " 		H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND "
cQuery += " 		H1_CCUSTO BETWEEN '"+cCC1+"' AND '"+cCC2+"' AND "
cQuery += " 		RA_FILIAL='"+xFilial("SRA")+"' AND RA_MAT=H6_OPERADO  AND  H6_TEMPO<>' ' AND  "

cQuery += " 		H6_QTDPROD=0 AND H6_MOTIVO='ZZ' AND  "

cQuery += " 		RA_CC BETWEEN '"+cCC3+"' AND '"+cCC4+"' AND "
cQuery += " 		SUBSTRING(H6_TEMPO,1,3) BETWEEN '000' AND '999' "
cQuery += " 		AND SUBSTRING(H6_TEMPO,5,2) BETWEEN '00' AND '59' AND "

cQuery += " 		RA_CC NOT IN "+cNotInCC+" AND "

cQuery += " 		"+RetSqlDel("SH6")+" AND "
cQuery += " 		"+RetSqlDel("SH1")+" AND "
cQuery += " 		"+RetSqlDel("SRA")
cQuery += " 	UNION ALL "



/// Setups sem operador vแlido e sem ZH6

cQuery += " 	SELECT 'SETUP OPERADOR NAO VALIDO', "
cQuery += " 		(CONVERT(decimal,SUBSTRING(H6_DIFREAL,1,2)))+(CONVERT(decimal,SUBSTRING(H6_DIFREAL,4,2))/60) TEMPO, "

If lSintetico
	cQuery += "  		1 AS ZH6_PERCEN,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO, H1_ZVDCC "
Else
	cQuery += "  		1 AS ZH6_PERCEN,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO,(CASE H1_ZVDCC WHEN ' ' THEN H1_CCUSTO ELSE H1_ZVDCC END) AS H1_CCUSTO, H1_ZVDCC,  H6_OPERADO,  H6_OP , H6_DTAPONT, H6_OPERADO AS RA_MAT  "
Endif

cQuery += " 	FROM "+RetSqlTab("SH6")+", "+RetSqlTab("SH1")
cQuery += " 	WHERE "

If lIntFil
	cQuery += " 		H6_FILIAL IN ('"+xFilial("SH6")+"','"+cFilsFabr+"') AND  "
Else
	cQuery += " 		H6_FILIAL='"+xFilial("SH6")+"' AND "
Endif

cQuery += " 		H6_IDENT<>' ' AND H6_DTAPONT BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' AND "

cQuery += " 		NOT EXISTS (SELECT ZH6_OP FROM "+RetSqlTab("ZH6")+" WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_OP=H6_OP AND ZH6_IDENT=H6_IDENT AND ZH6.D_E_L_E_T_<>'*') AND "
cQuery += " 		H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND "
cQuery += " 		H1_CCUSTO BETWEEN '"+cCC1+"' AND '"+cCC2+"' AND "
cQuery += " 		NOT EXISTS(SELECT RA_MAT FROM "+RetSqlTab("SRA") +" WHERE RA_FILIAL='"+xFilial("SRA")+"' AND RA_MAT=H6_OPERADO  AND "+RetSqlDel("SRA")+")"
cQuery += " 		AND H6_QTDPROD<>0 AND H6_DIFREAL<>' ' AND  "
cQuery += " 		SUBSTRING(H6_DIFREAL,1,2) BETWEEN '00' AND '24' "
cQuery += " 		AND SUBSTRING(H6_DIFREAL,4,2) BETWEEN '00' AND '59' AND "

cQuery += " 		"+RetSqlDel("SH6")+" AND "
cQuery += " 		"+RetSqlDel("SH1")+" ) AS TAB  "

If lSintetico
	cQuery += " GROUP BY RA_CC, H1_CCUSTO, H1_ZVDCC ) AS TAB2 GROUP BY RA_CC, H1_CCUSTO ORDER BY RA_CC, H1_CCUSTO "
Else
	cQuery += "  ) AS TAB2  ORDER BY RA_CC, H1_CCUSTO  "
Endif


If Select("SQL") <> 0
	SQL->(dbCloseArea())
End

TCQUERY cQuery NEW ALIAS "SQL"

CTT->(DBSetOrder(1))

If !lSintetico

	TCSetField("SQL","H6_DTAPONT","D",08,0)

Else
	
	aTempos	:={}
	cCC		:=SQL->RA_CC
	nTotCC	:=0
	nTotCC2	:=0
	
	While SQL->(!Eof())


		If cCC==SQL->H1_CCUSTO
			If SQL->TEMPO==0
				CTT->(DBSeek(xFilial("CTT")+cCC))
				nTotCC	:=CTT->CTT_ZHRDIS
			Else
				nTotCC	:=SQL->TEMPO 
			Endif
			If mv_par07==1   /// Excel Conferencia
				aadd(aTempos,{SQL->H1_CCUSTO,SQL->RA_CC,SQL->TEMPO})
			Endif
		Else
			aadd(aTempos,{SQL->H1_CCUSTO,SQL->RA_CC,SQL->TEMPO})
			nTotCC2	+=SQL->TEMPO
		Endif
		
		SQL->(DBSkip())
		
		If SQL->(Eof()) .or. cCC<>SQL->RA_CC
			If Alltrim(SQL->RA_CC)=="3149"
				a:=1
			Endif
			If nTotCC<>nTotCC2  .and. nTotCC2>0 /// Houveram movimentos de funcionแrios para outros centros de custo
                If nTotCC==0
           			CTT->(DBSeek(xFilial("CTT")+cCC))
					nTotCC:=CTT->CTT_ZHRDIS-nTotCC2
					If mv_par07==1 
						aadd(aTempos,{cCC,cCC,nTotCC})
                    Endif
                Endif
				If mv_par07==2
					fGravaCTG(aTempos,nTotCC,nTotCC2)
				Else
					fPopExcel(aTempos,nTotCC,nTotCC2)
				Endif
			Endif
			
			aTempos	:={}
			cCC		:=SQL->RA_CC
			nTotCC	:=0
			nTotCC2	:=0
		Endif
		
	End
	
	
	If mv_par07==1
		
		If len(aExcel)>0
			fFormatExc("S")
		Else
			Aviso("Verifique os parโmetros","Nใo foram localizados dados para os parโmetros informados",{"OK"})
		Endif
		
	Endif
	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDR330   บAutor  ณMicrosiga           บ Data ณ  11/23/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGravaCTG(aTempos,nTotCC,nTotCC2)
*************************************************
Local i
Local nPercOrigem
Local cSeq		:="000"
Local nTotRat   :=0
Local nRatAux

cCodRateio:=Soma1(cCodRateio)

nTotCC	+=nTotCC2

nPercOrigem:=MIN(100,Round((nTotCC2/nTotCC)*100,2)) /// Percentual que serแ rateado do centro de custo origem

nQRatGer++

aSort(aTempos,,,{|x,y| x[3] < y[3]})

CTT->(DBSetOrder(1))

For i:=1 to len(aTempos)

	CTT->(DBSeek(xFilial("CTT")+aTempos[i][2]))

	cSeq	:=Soma1(cSeq)
	
	Reclock("CTQ",.T.)
	CTQ->CTQ_FILIAL	:=xFilial("CTQ")
	CTQ->CTQ_RATEIO	:=cCodRateio
	CTQ->CTQ_DESC	:="DIST.HR.CC."+Alltrim(aTempos[i][2])+" "+Subs(cCodRateio,1,4)
	CTQ->CTQ_TIPO	:="1"
	CTQ->CTQ_PERBAS	:=nPercOrigem
	CTQ->CTQ_CCORI	:=aTempos[i][2]
	
	If Empty(CTT->CTT_ZCTRAC)
		CTQ->CTQ_CTPAR	:=mv_par02
    Else
		CTQ->CTQ_CTPAR	:=CTT->CTT_ZCTRAC
	Endif	
	
	CTQ->CTQ_SEQUEN	:=cSeq

	CTT->(DBSeek(xFilial("CTT")+aTempos[i][1]))

	If Empty(CTT->CTT_ZCTRAD)
		CTQ->CTQ_CTCPAR	:=mv_par02
    Else
		CTQ->CTQ_CTCPAR	:=CTT->CTT_ZCTRAD
    Endif

	CTQ->CTQ_CCCPAR	:=aTempos[i][1]

	If  i<len(aTempos)
		CTQ->CTQ_PERCEN	:=Max( Round((aTempos[i][3]/nTotCC2)*100,2),0.01)
	Else
		CTQ->CTQ_PERCEN	:=100-nTotRat
	Endif
	CTQ->CTQ_FORMUL	:="1"
	CTQ->CTQ_INTERC	:="2"
	CTQ->CTQ_MSBLQL	:="2"
	CTQ->CTQ_STATUS	:="1"
	
	CTQ->(MSUnlock())
	
	nTotRat+=CTQ->CTQ_PERCEN
	
	/*
	If i==len(aTempos)-1 .and. nTotRat>=100
	
	nRatAux:=Max( Round((aTempos[i+1][3]/nTotCC2)*100,2),0.01)/// Revisar
	
	Reclock("CTQ",.F.)
	CTQ->CTQ_PERCEN	-=nRatAux	/// Revisar
	CTQ->(MSUnlock())
	
	nTotRat:=		/// Revisar
	Endif
	*/
	
Next i                                                                          

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDS330   บAutor  ณFabricio Cargnin    บ Data ณ  11/21/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclusใo perguntas                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fAjusSX1(cPerg)
*******************************
Local aArea := GetArea()

PutSx1(cPerg,"01","Dt.Final do Processamento"		,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo m้dio)"},{""},{""})
PutSx1(cPerg,"02","Conta de Contra Partida	"		,"","","mv_ch2","C",20,0,1,"G","","CT1"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a conta de contra partida"},{""},{""})
PutSx1(cPerg,"03","C.Custo Recursos De     	"		,"","","mv_ch3","C",20,0,1,"G","","CTT"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos recursos Inicial"},{""},{""})
PutSx1(cPerg,"04","C.Custo Recursos Ate    	"		,"","","mv_ch4","C",20,0,1,"G","","CTT"	,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos recursos Final"},{""},{""})
PutSx1(cPerg,"05","C.Custo Funcionario De   "		,"","","mv_ch5","C",20,0,1,"G","","CTT"	,"","","mv_par05","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos funcionarios Inicial"},{""},{""})
PutSx1(cPerg,"06","C.Custo Funcionario Ate  "		,"","","mv_ch6","C",20,0,1,"G","","CTT"	,"","","mv_par06","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos funcionarios Final"},{""},{""})
PutSx1(cPerg,"07","Gerar Rateios ou Excel  "		,"","","mv_ch7","N",01,0,1,"C","",""	,"","","mv_par07","Excel de Conferencia","","","","Gerar Rateios","","","","","","","","","","","",{"Define se gera cadastro de rateios ou excel para conferencia"},{""},{""})
PutSx1(cPerg,"08","Considerar  				"		,"","","mv_ch8","N",01,0,1,"C","",""	,"","","mv_par08","Hora Homem","","","","Hora Mแquina","","","","","","","","","","","",{"Define se considera hora homem ou hora mแquina"},{""},{""})


RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDS330   บAutor  ณFabricio Cargnin    บ Data ณ  11/21/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calcula hora centesimal                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCalcTempo(cTempo)
**********************************
Local nPosDiv	:=At(":",cTempo)
Local nHoras
Local nMinutos
Local nHorCent:=0

If nPosDiv<>0
	nHoras:=Val(Subs(cTempo,1,nPosDiv-1))
	nMinutos:=Val(Subs(cTempo,nPosDiv+1,len(cTempo)-nPosDiv))/60
	nHorCent:=nHoras+nMinutos
Endif


Return nHorCent


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDR330   บAutor  ณFabricio Cargnin    บ Data ณ  11/23/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Deleta rateios processados anteriormente                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fDeleta(cAnoMes)
********************************

While Subs(CTQ->CTQ_RATEIO,1,4)==cAnoMes .and. CTQ->(!Eof())
	Reclock("CTQ",.F.)
	CTQ->(DBDelete())
	CTQ->(MSUnlock())
	CTQ->(DBSkip())
End

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDR330   บAutor  ณFabrbricio Cargnin  บ Data ณ  11/25/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPopula array com dados para exporta็ใo para Excel          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPopExcel(aTempos,nTotCC,nTotCC2)
*************************************************
Local i
Local cNomCCOri

CTT->(DBSetOrder(1))
CTT->(DBSeek(xFilial("CTT")+aTempos[1][2]))

cNomCCOri:=CTT->CTT_DESC01

For i:=1 to len(aTempos)
	CTT->(DBSeek(xFilial("CTT")+aTempos[i][1]))
	aadd(aExcel,{aTempos[i][2],cNomCCOri,aTempos[i][1],CTT->CTT_DESC01,aTempos[i][3], If(aTempos[i][2]<>aTempos[i][1],(aTempos[i][3]/nTotCC2*100),0) })
Next i

aadd(aExcel,{"Total CC "+Alltrim(aTempos[1][2]),"","","",nTotCC+nTotCC2 , nTotCC2 })

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDR330   บAutor  ณFabricio Cargnin    บ Data ณ  11/25/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera Excel                                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fFormatExc(cOpc)
********************************
Local cTitulo:="Distribui็ใo da Mใo de Obra "+DTOC(dDataIni)+" a "+DTOC(dDataFim)
Local cSheet :="RATEIOMOD"
Local aExcelCab
Local c

If cOpc=="S" /// Sintetico
	aExcelCab:={"CC Origem","Descricao","CC Destino","Descri็ใo","Horas","Distribui็ใo"}
Else
	aExcelCab:={"CC Origem","Descricao","CC Destino","Descri็ใo","Horas","OP","Matricula","Nome Funcionario","Dt.Apontamento"}
Endif


oExcel := FWMsExcelEx():New()
oExcel:AddworkSheet(cSheet)
oExcel:AddTable (cSheet,cTitulo)

For c:=1 to len(aExcelCab)
	If ValType(aExcel[1][c])=="C"
		nTipo:=1
		nAlin:=1
		lTotal:=.F.
	ElseIf ValType(aExcel[1][c])=="N"
		nTipo:=2
		nAlin:=3
		///		lTotal:=.T.
		lTotal:=.F.
	ElseIf ValType(aExcel[1][c])=="D"
		nTipo:=4
		nAlin:=2
		lTotal:=.F.
	Else
		nTipo:=1
		nAlin:=1
		lTotal:=.F.
	Endif
	oExcel:AddColumn(cSheet,cTitulo,aExcelCab[c],nAlin,nTipo,lTotal)
Next c

For c:=1 to len(aExcel)
	oExcel:SetLineBold(.F.)
	oExcel:AddRow("RATEIOMOD",cTitulo,aExcel[c])
Next c

oExcel:Activate()
oExcel:GetXMLFile("VEDR330.xml")

CpyS2T("VEDR330.xml", "C:\SMARTCLIENT\" )

ShellExecute("Open", "C:\SMARTCLIENT\VEDR330.xml","Excel", "C:\",1 )

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDR330   บAutor  ณFabricio Cargnin    บ Data ณ  12/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera็ใo do relat๓rio Analitico por matricula                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VEDR330R()
************************
Local cPerg:="VEDR330R"
Local dDtBck
Private cCC1,cCC2,cCC3, cCC4, dDataIni, dDataFim

Private aExcel:={}

fAjusSX12(cPerg)

If Pergunte(cPerg,.T.)
	dDataFim:=MV_PAR01
	cCC1    :=MV_PAR02
	cCC2    :=MV_PAR03
	cCC3    :=MV_PAR04
	cCC4    :=MV_PAR05
	dDataIni:=MV_PAR06

	Pergunte("VEDR330" ,.f.)
	
	MV_PAR08:=2  /// Hora Mแquina
	
	MsgRun("Aguarde, gerando rateios de distribui็ใo da equipe...",,{|| fProcessa("A")})
	
	MsgRun("Aguarde, formatando dados...",,{|| fFormata()})

	If len(aExcel)>0
		MsgRun("Aguarde, gerando Excel...",,{||	fFormatExc("A")})
	Else
		Aviso("Verifique os parโmetros","Nใo foram localizados dados para os parโmetros informados",{"OK"})
	Endif	

Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDR330   บAutor  ณMicrosiga           บ Data ณ  12/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fFormata
************************

While SQL->(!Eof())
	aadd(aExcel,{SQL->RA_CC, Posicione("CTT",1,xFilial("CTT")+SQL->RA_CC,"CTT_DESC01"),SQL->H1_CCUSTO, ;
	Posicione("CTT",1,xFilial("CTT")+SQL->H1_CCUSTO,"CTT_DESC01"),SQL->TEMPO,SQL->H6_OP,SQL->RA_MAT,SQL->RA_NOME,SQL->H6_DTAPONT })
	///	aExcelCab:={"CC Origem","Descricao","CC Destino","Descri็ใo","Horas","OP","Matricula","Nome Funcionario"}
	SQL->(DBSkip())
End


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDR330   บAutor  ณFabricio Cargnin    บ Data ณ  12/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza perguntas do relat๓rio                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static function fAjusSX12(cPerg)
*******************************
Local aArea := GetArea()

PutSx1(cPerg,"01","Dt.Final do Processamento"		,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo m้dio)"},{""},{""})
///PutSx1(cPerg,"02","Conta de Contra Partida	"		,"","","mv_ch2","C",20,0,1,"G","","CT1"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a conta de contra partida"},{""},{""})
PutSx1(cPerg,"02","C.Custo Recursos De     	"		,"","","mv_ch2","C",20,0,1,"G","","CTT"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos recursos Inicial"},{""},{""})
PutSx1(cPerg,"03","C.Custo Recursos Ate    	"		,"","","mv_ch3","C",20,0,1,"G","","CTT"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos recursos Final"},{""},{""})
PutSx1(cPerg,"04","C.Custo Funcionario De   "		,"","","mv_ch4","C",20,0,1,"G","","CTT"	,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos funcionarios Inicial"},{""},{""})
PutSx1(cPerg,"05","C.Custo Funcionario Ate  "		,"","","mv_ch5","C",20,0,1,"G","","CTT"	,"","","mv_par05","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos funcionarios Final"},{""},{""})
///PutSx1(cPerg,"07","Gerar Rateios ou Excel  "		,"","","mv_ch7","N",01,0,1,"C","",""	,"","","mv_par07","Excel de Conferencia","","","","Gerar Rateios","","","","","","","","","","","",{"Define se gera cadastro de rateios ou excel para conferencia"},{""},{""})
///PutSx1(cPerg,"08","Considerar  				"		,"","","mv_ch8","N",01,0,1,"C","",""	,"","","mv_par08","Hora Homem","","","","Hora Mแquina","","","","","","","","","","","",{"Define se considera hora homem ou hora mแquina"},{""},{""})
u_xPutSx1(cPerg,"06","Dt.Inicial				"		,"","","mv_ch6","D",08,0,1,"G","",""	,"","","mv_par06","","","","","","","","","","","","","","","","",{"Informe a Data INICIAL "},{""},{""})


RestArea(aArea)

Return
