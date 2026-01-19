#include 'protheus.ch'
#include 'rwmake.ch'
#include "tbiconn.ch"
/////////////////////////////////////////////////////////
//Programa que realiza a geração de OPS automáticas    //
//					20/07/2017						   //
//													   //
/////////////////////////////////////////////////////////
User Function HDPEST01

	Local cAliasTRB		:= GetNextAlias()
	Local aMata650		:= {}
	Local nOpc			:= 3 // 3-Inclusão 4-Alteração 5-Exclusão
	Local cNumOP		:= "HDA0EO"
	Private lMsErroAuto	:= .F.
	
	/*
	SELECT C2_PRODUTO, SUM(C2_QUANT) as QUANT_PROD
	FROM SC2010 SC2 WHERE SC2.D_E_L_E_T_ = ''  and SC2.C2_EMISSAO BETWEEN '20170401' and '20170719'
	AND C2_PRODUTO IN (SELECT DISTINCT D2_COD
					   FROM SD2010 SD2 INNER JOIN SB1010 SB1 ON SB1.B1_COD = SD2.D2_COD AND SD2.D_E_L_E_T_ = ''
	                                   INNER JOIN SF4010 SF4 ON SF4.F4_CODIGO  = SD2.D2_TES AND SF4.D_E_L_E_T_ = ''
	                   WHERE SD2.D_E_L_E_T_ = ' '
	                     AND SF4.F4_ESTOQUE = 'S'adm
	                     AND SB1.B1_TIPO  = 'PA')
	GROUP BY C2_PRODUTO
	*/

	cQuery := "SELECT C2_PRODUTO, SUM(C2_QUANT) as QUANT_PROD "
	cQuery += "FROM " + RetSQLName("SC2") + " SC2 WHERE SC2.D_E_L_E_T_ = ' '
	//cQuery += "AND SC2.C2_EMISSAO BETWEEN '20170401' and '20170719' "
	cQuery += "AND SC2.C2_EMISSAO BETWEEN '20170701' and '20170731' "
	cQuery += "AND C2_PRODUTO IN (SELECT DISTINCT D2_COD "
	cQuery += "					  FROM " + RetSQLName("SD2") + " SD2 INNER JOIN " + RetSQLName("SB1") + " SB1 ON SB1.B1_COD = SD2.D2_COD AND SD2.D_E_L_E_T_ = '' "
	cQuery += "													     INNER JOIN " + RetSQLName("SF4") + " SF4 ON SF4.F4_CODIGO  = SD2.D2_TES and SF4.D_E_L_E_T_ = '' "
	cQuery += "                   WHERE SD2.D_E_L_E_T_ = ' ' "
	cQuery += "					  AND SF4.F4_ESTOQUE = 'S' "
	cQuery += "					  AND SB1.B1_TIPO  = 'PA') "
	cQuery += "GROUP BY C2_PRODUTO "
	
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTRB, .F., .T.)
	While !(cAliasTRB)->(EOF())
		
		aMata650  := {  {"AUTEXPLODE"  ,"S"							,NIL},;
						{'C2_FILIAL'   ,xFilial("SC2")        		,NIL},;
						{'C2_PRODUTO'  ,(cAliasTRB)->C2_PRODUTO		,NIL},;
						{'C2_NUM'      ,cNumOP              		,NIL},;
						{'C2_ITEM'     ,"01"                  		,NIL},;
						{'C2_SEQUEN'   ,"001"                 		,NIL},;
						{'C2_QUANT'	   ,(cAliasTRB)->QUANT_PROD		,NIL},;
						{'C2_LOCAL'    ,"01"                 		,NIL},;
						{'C2_DATPRI'   ,dDataBase          			,NIL},;
						{'C2_DATPRF'   ,dDataBase          			,NIL},;
						{'C2_EMISSAO'  ,dDataBase          			,NIL}}

						
		msExecAuto({|x,Y| Mata650(x,Y)},aMata650,nOpc)
		If !lMsErroAuto
			aMata650 	:= {}
			cNumOP		:= Soma1(cNumOP)
		Else
			MostraErro()
			cNumOP		:= Soma1(cNumOP)

		EndIf
		(cAliasTRB)->(DbSkip())
	EndDO
	
Return