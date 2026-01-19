#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |MT241SD3  º Autor ³ Fabricio Cargnin   º Data ³  10/11/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada na inclusão de movimento interno para     º±±
±±ºDescricao ³ zerar o saldo de empenho apos a primeira requisicao do     º±±
±±ºDescricao ³ material conforme solicitado pelo Sr Ademir (PCP)          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MT241SD3
**********************

/*   //// Desabilitado em 14/03/2022 para que o sistema mantenha o saldo empenhado do material para controle de compras quando houver baixa parcial

Local aSave	:=SaveArea1({"SD3","SD4","SB1","SB2"} )
Local cQuery
Local aHeader:={}

cQuery:=" SELECT SD4.R_E_C_N_O_ REG FROM "+RetSqlTab("SD3")+", "+RetSqlTab("SD4")+", "+RetSqlTab("SF5")
cQuery+=" WHERE "
cQuery+=" 	D3_FILIAL='"+xFilial("SD3")+"' AND "
cQuery+=" 	D3_DOC='"+SD3->D3_DOC+"' AND "
cQuery+=" 	D3_OP<>' ' AND "
cQuery+=" 	D3_ESTORNO<>'S' AND "
cQuery+=" 	D3_TM>'500' AND "
cQuery+=" 	D4_FILIAL='"+xFilial("SD4")+"' AND "
cQuery+=" 	D3_OP=D4_OP AND "
cQuery+=" 	D3_COD=D4_COD AND "
///cQuery+=" 	D3_TRT=D4_TRT AND " Normalmente não é informado pelos usuários logo baixa todo o empenho.
cQuery+=" 	D4_QUANT>0 AND "
cQuery+=" 	F5_FILIAL='"+xFilial("SF5")+"' AND "
cQuery+=" 	F5_CODIGO=D3_TM AND "
cQuery+=" 	F5_ATUEMP='S' AND "
cQuery+=" 	"+RetSqlDel("SD3") +" AND "
cQuery+=" 	"+RetSqlDel("SD4") +" AND "
cQuery+=" 	"+RetSqlDel("SF5")

If Select("ZSD3TRB") > 0
	dbSelectARea("ZSD3TRB")
	dbCloseArea()
Endif

TCQUERY cQuery NEW ALIAS "ZSD3TRB"

While ZSD3TRB->(!Eof())
	
	SD4->(DBGoto(ZSD3TRB->REG))
	
	If SD4->D4_QUANT>0
		aHeader := {}
		
		lMsErroAuto := .F.
		
		aAdd(aHeader,{"D4_COD"	, SD4->D4_COD 	, Nil})
		aAdd(aHeader,{"D4_OP"	, SD4->D4_OP 	, Nil})
		aAdd(aHeader,{"D4_DATA"	, SD4->D4_DATA	, Nil})
		aAdd(aHeader,{"D4_QUANT"	, SD4->D4_QUANT	, Nil})
		aAdd(aHeader,{"ZERAEMP"		, "S"			, Nil})
		aAdd(aHeader,{"D4_TRT"	, SD4->D4_TRT 	, Nil})
		
		
		msExecAuto({ |x,y| Mata380(x,y)}, aHeader, 4)
		
		If lMsErroAuto
			MostraErro()
		Endif
	Endif
	ZSD3TRB->(!DBSkip())
End

If Select("ZSD3TRB") > 0
	dbSelectARea("ZSD3TRB")
	dbCloseArea()
Endif

RestArea1(aSave)
*/


Return


