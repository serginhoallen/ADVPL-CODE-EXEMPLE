#include 'protheus.ch'
#include 'parmtype.ch'
#include 'topconn.ch'

user function VDPROCMOD()
Local cQuery:=""

cQuery+=" SELECT H1_ZVDCC, C2_NUM, C2_ITEM, C2_SEQUEN, G2_LOTEPAD, G2_TEMPAD, C2_QUANT, G2_CODIGO, G2_OPERAC FROM SC2010 "
cQuery+=" INNER JOIN SG2010 ON G2_FILIAL=' ' AND G2_CODIGO=(CASE C2_ROTEIRO WHEN ' ' THEN '01' ELSE C2_ROTEIRO END) AND G2_PRODUTO=C2_PRODUTO AND SG2010.D_E_L_E_T_<>'*'"
cQuery+=" INNER JOIN SH1010 ON H1_FILIAL=' ' AND H1_CODIGO=G2_RECURSO AND SH1010.D_E_L_E_T_<>'*' AND H1_ZVDCC<>' '" 
cQuery+="  WHERE C2_FILIAL='01' AND C2_DATRF=' ' AND SC2010.D_E_L_E_T_<>'*'  AND C2_QUJE<C2_QUANT " 
cQuery+="    AND NOT EXISTS (SELECT D4_COD FROM SD4010 WHERE D4_FILIAL=C2_FILIAL AND D4_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND D4_COD LIKE 'MOD%' AND SD4010.D_E_L_E_T_<>'*')
If Select("D4MOD") <> 0
	D4MOD->(dbCloseArea())
Endif

TCQuery cQuery Alias "D4MOD" New

While D4MOD->(!Eof())
	
	nQuant:=D4MOD->(G2_TEMPAD/G2_LOTEPAD*C2_QUANT)
	
	If nQuant<=0
		nQuant:=1
	Endif
	
	Grava_Mata380(nQuant)

	D4MOD->(DBSkip())
End

	
return


Static Function Grava_Mata380()

	Local aEmp := {} 
	Local nOpc := 3 // inclusao 
	Private lMsHelpAuto := .t. // se .t. direciona as mensagens de help para o arq. de log
	Private lMsErroAuto := .f. //necessario a criacao, pois sera //atualizado quando houver alguma incosistencia nos parametros

	cProduto:="MOD"+D4MOD->H1_ZVDCC
	
	SB1->(DBSetOrder(1))
	SB1->(DBSeek(xFilial("SB1")+cProduto))
	
	SB2->(DBSetOrder(1))
	If !SB2->(DbSeek(xFilial("SB2")+SB1->(B1_COD+B1_LOCPAD)))
		CriaSB2(SB1->B1_COD, SB1->B1_LOCPAD)
	Endif

	Reclock("SD4",.t.)
	
	SD4->D4_FILIAL	:=xFilial("SD4")
	SD4->D4_COD		:=SB1->B1_COD
	SD4->D4_LOCAL	:=SB1->B1_LOCPAD
	SD4->D4_TRT		:=D4MOD->G2_OPERAC
	SD4->D4_OP		:=D4MOD->(C2_NUM+C2_ITEM+C2_SEQUEN)
	SD4->D4_DATA	:=dDatabase
	SD4->D4_QTDEORI	:=nQuant
	SD4->D4_QUANT	:=nQuant
	SD4->D4_ROTEIRO	:=D4MOD->G2_CODIGO
	SD4->D4_OPERAC	:=D4MOD->G2_OPERAC
	
	SD4->(MSUnlock())
/*

	//inicia a transacao da rotina automatica
		aEmp := {{"D4_COD" ,SB1->B1_COD ,Nil},;
		{"D4_LOCAL" ,SB1->B1_LOCPAD,".T."},;
		{"D4_OP" ,D4MOD->(C2_NUM+C2_ITEM+C2_SEQUEN) ,Nil},; 
		{"D4_DATA" ,dDatabase ,Nil},;
		{"D4_QTDEORI" ,nQuant,Nil},; 
		{"D4_QUANT" ,nQuant,Nil},; 
		{"D4_ROTEIRO" ,D4MOD->G2_CODIGO,Nil},; 
		{"D4_OPERAC" ,D4MOD->G2_OPERAC,Nil}} 
    	
		MSExecAuto({|x,y,z| mata380(x,y,z)},aEmp,nOpc) 

	If lMsErroAuto
		Mostraerro() 
		Return .f.
	EndIf  
*/	

Return .t.   