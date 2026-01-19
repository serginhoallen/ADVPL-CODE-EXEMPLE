#include "rwmake.ch"
#include "TOPCONN.CH"
#include "protheus.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฤฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    A250FSD4 ณ Autor ณ Fabricio Cargnin        ณ Data ณ 19.12.2017    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฑฑ
ฑฑณDescrio ณPonto de entrada que verifica se os empenhos devem ser baixados   ฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function A250FSD4
************************
Local lReqAut   := Alltrim(GetMV("MV_REQAUT"))=="A"
Local cGrpSrv	:= SuperGetMV("VD_GRPSRV",.F.,"/B.42/") /// Grupo Servitec PA
Local cRecTerceiros:="/000018/" /// No apontamento da opera็ใo U9 (Servi็os realizados por terceiriza็ใo nใo requisita materiais empenhados que sใo lan็adas via NF e movimentados via RE5)
Local cRecurso

If cEmpAnt<>"99"

	If FunName()=="MATA681" 
		
		If Type("M->H6_RECURSO")<>"U"
			cRecurso:=M->H6_RECURSO
		Else
			cRecurso:=SH6->H6_RECURSO
		Endif
		
		If 	cRecurso$cRecTerceiros
			lReqAut:=.F.
		Endif 
	
	Endif 
	
	If lReqAut .and. !(SB1->B1_GRUPO $ cGrpSrv ) 
		SC2->(DBSetOrder(1))
		SC2->(DBSeek(xFilial("SC2")+SD4->D4_OP))
		
		SB1->(DBSetOrder(1))
		SB1->(DBSeek(xFilial("SB1")+SC2->C2_PRODUTO))

		lReqAut:=U_VDReqAut(SD4->D4_COD,SD4->D4_OP)
		
	Endif

	
Endif

Return (lReqAut)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA250FSD4  บAutor  ณFabricio Cargnin    บ Data ณ  02/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRegras para requisi็ใo automแtica ou nใo de MP              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVerAPR(cProduto,cOP)
*************************************
Local lRet:=.T.
Local cQuery:=" SELECT D3_COD FROM "+RetSqlName("SD3")+" WHERE "+RetSqlFil("SD3")+" AND D3_OP='"+cOP+"' AND D3_COD LIKE 'AP%' AND D3_ESTORNO<>'S' AND D3_CF LIKE 'RE%' AND D_E_L_E_T_<>'*' "
Local cRecurso


If Select("TMPD3") <> 0
	TMPD3->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPD3",.T.,.F.)   /// Regra 1 definida com equipe de PCP -- Quando houver requisi็ใo de APR nใo requisita MP empenhada.

If TMPD3->(!EOF())
	lRet:=.F.
Endif

TMPD3->(dbCloseArea())

If lRet
	
	If AtIsRotina('MATA680').or. AtIsRotina('MATA681')
		
		If Type("M->H6_RECURSO")<>"U"
			cRecurso:=M->H6_RECURSO
		Else
			cRecurso:=SH6->H6_RECURSO
		Endif
		
		SH1->(DBSetOrder(1))
		SH1->(DBSeek(xFilial("SH1")+cRecurso))
		
		If SH1->H1_VDAPR=="S"   /// Regra 1 definida com equipe de PCP -- Caso recurso seja padrใo de processamento de APR nใo requisita MP
			lRet:=.F.
		Else
			
			cQuery:=" SELECT H6_RECURSO FROM "+RetSqlTab("SH6")+","+RetSqlTab("SH1")+" WHERE "+RetSqlFil("SH6")+" AND H6_OP='"+SD4->D4_OP+"' AND "+RetSqlFil("SH1")+" AND H1_CODIGO=H6_RECURSO AND H1_VDAPR='S' AND SH6.D_E_L_E_T_<>'*' AND SH1.D_E_L_E_T_<>'*' "
			
			If Select("TMPD3") <> 0
				TMPD3->(dbCloseArea())
			End
			
			DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPD3",.T.,.F.)   /// Regra 3 definida com equipe de PCP -- Caso alguma opera็ใo anterior tenha sido feita em recursos padr๕es de processamento de APR nใo requisita MP
			
			If TMPD3->(!EOF())
				lRet:=.F.
			Endif
			
			TMPD3->(dbCloseArea())
			
		Endif
	Endif
	
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA250FSD4  บAutor  ณFabricio Cargnin    บ Data ณ  02/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRegras para requisi็ใo automแtica ou nใo de MP              บฑฑ
ฑฑบ          ณUsado nos fontes A250FSD4 e VED138                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function VDReqAut(cProduto,cOP)
********************************
Local lReqAut   := Alltrim(GetMV("MV_REQAUT"))=="A"
Local lVerAPR   := SuperGetMV("VD_VERAPR",.F.,.F.)    //// Aplica regra de nใo requisita MP quando jแ foi requisitado APR ou recurso ้ exclusivo de uso de APR
Local lReqMP    := SuperGetMV("VD_REQMPA",.F.,.F.)    //// Caso regra acima nใo estiver ativa este parโmeto define se requisita ou nใo MP
Local aSave	:=SaveArea1({"SB1"})

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+cProduto))

If SB1->B1_TIPO=="AP"
	lReqAut := lReqMP
ElseIf (SB1->B1_TIPO=="MP").and.SB1->B1_EMPENHA<>'N'
    If lVerAPR
		lReqAut := fVerAPR(cProduto,cOP)
    Else
    	lReqAut:=lReqMP
    Endif
/*
ElseIf SB1->B1_EMPENHA=='N'  .and. !SB1->B1_TIPO$("/MZ/XE/") 
		lReqAut:=.F.
*/		
Else
	lReqAut := fVerMat(cProduto,cOP)
Endif
		
RestArea1(aSave)

Return lReqAut


Static Function fVerMat(cProduto,cOP)
*************************************
Local lRet:=.T.
Local cQuery 

cQuery:=" SELECT D3_COD FROM "+RetSqlName("SD3")
cQuery+=" WHERE "+RetSqlFil("SD3")+" AND 
cQuery+="		D3_OP='"+cOP+"' AND D3_COD ='"+cProduto+"' AND D3_ESTORNO<>'S' AND D3_CF LIKE 'RE%' AND D_E_L_E_T_<>'*' AND D3_LOCAL<>'20' " /// Local 20 retrabalho deve desconsiderar pois desmonta e monta o material

If FunName()=="VED138"
	cQuery+=" AND D3_CF <>'RE0' "	
Else
	cQuery+=" AND D3_CF	IN ('RE0','RE5') "	
Endif

If Select("TMPD3") <> 0
	TMPD3->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPD3",.T.,.F.)   

If TMPD3->(!EOF())
	lRet:=.F.
Endif

If FunName()=="VED138"
	lRet:=!lRet  /// Negativa para VED138 permite requisitar
Endif

TMPD3->(dbCloseArea())

Return lRet
