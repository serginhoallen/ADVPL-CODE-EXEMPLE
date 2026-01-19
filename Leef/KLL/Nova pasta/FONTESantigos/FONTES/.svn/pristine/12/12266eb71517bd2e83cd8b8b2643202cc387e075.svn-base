#include 'protheus.ch' 
#include 'parmtype.ch'

/*/{Protheus.doc} KLLASGF
Rotina que faz a atualização do cadastro de produto B1_OPERPAD quando estiver
em branco e houver registro de etapa produtiva.
Cria também o registro na SGF quando há estrutura cadastrada na SG1

@type function
@author Rafael Scheibler
@since 23/03/2020
@version P12.1.25

@return null
/*/
user function KLLASGF()


Local nn		:= 0
Local titulo	:= "Ordens de Producao"

Private aSays     := { }
Private aButtons  := { }
Private cCadastro := OemToAnsi('Ajuste de Cadastros SB1 x SG2')
Private nOpca     := 0
Private aPerg     := {}
Private cPerg     := PadR("KLLASGF",10)

Private oProcess    := NIL

Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi(' Este programa tem o objetivo efetuar o ajuste de cadastro (Produtos).' ) )

AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	
    bProcess := { || AtuSGF() }
    oProcess := MsNewProcess():New( bProcess , "Update dados SB1 x Roteiros" , "Aguarde, montando consultas..." , .F. )
    oProcess:Activate()

    Alert("Atualizações concluídas!")

EndIf


Return


//ROTINA QUE EXECUTA A ATUALIZAÇÃO DOS DADOS NAS TABELAS
Static Function AtuSGF()

Local cquery    := ""
Local nTotReg   := 0

//Busco todos os códigos de produtos com B1_Operpad vazio
//mas que possuem dados na SG1 (roteiros)
cquery := "SELECT R_E_C_N_O_ "
cquery += "FROM "+RetSqlName("SB1") +" WHERE D_E_L_E_T_ <> '*' AND B1_MSBLQL <> '1' AND B1_OPERPAD = ' ' "
cquery += " AND B1_FILIAL = '"+xFilial("SB1")+"' AND B1_COD >= '"+MV_PAR01+"' AND B1_COD <= '"+MV_PAR02+"'  "
cquery += " AND B1_COD IN (SELECT DISTINCT G2_PRODUTO FROM "+RetSqlName("SG2")+" WHERE D_E_L_E_T_ <> '*') "
cquery += "ORDER BY B1_COD "

If Select("TMP") > 0
	TMP->(DbCloseArea())
Endif

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), "TMP", .F., .F. )

nTotReg := Contar("TMP","!Eof()")
TMP->(DbGoTop())

IF nTotReg == 0
	Alert("Não há dados para ajuste ... ")
	Return()
ENDIF
oProcess:SetRegua1( nTotReg )

While TMP->(!EOF())

    DBSelectArea("SB1")
    DBGoto( TMP->R_E_C_N_O_ )

    oProcess:IncRegua1("Processando o produto "+SB1->B1_COD)

    oProcess:SetRegua2( 2 ) //Etapas abaixo
    oProcess:IncRegua2("Filtrando Roteiro ... ")
    
    //Busca a Última versão.
	cQuery2 := "SELECT MAX(G2_CODIGO) OPERPAD FROM "+RetSqlName("SG2")+" "
	cQuery2 += "WHERE G2_FILIAL = '"+SG2->G2_FILIAL+"' AND G2_PRODUTO = '"+SG2->G2_PRODUTO+"' "
	cQuery2 += "  AND D_E_L_E_T_ <> '*' AND G2_OPERAC = '05' "
	
	If Select("TMP2") > 0
		TMP2->(DbCloseArea())
	Endif

	DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery2 ), "TMP2", .F., .F. )
	
	TMP2->(DBGoTop())
	
	cOperPad := TMP2->OPERPAD
	
	TMP2->(DBCloseArea()) //Fecha a tabela temporária
	
	IF cOperPad <> TMP2->OPERPAD .AND. !EMPTY(TMP2->OPERPAD)
		//Atualização da SB1
		Reclock("SB1",.f.)
			SB1->B1_OPERPAD := cOperPad
		MsUnlock()
	ENDIF

    DBSelectArea("SG1")
    DBSetOrder(1)
    
    SET FILTER TO G1_COD == SB1->B1_COD
    
    SG1->(DBGoTop())

    oProcess:IncRegua2("Selecionando estrutura ... ")

    While SG1->(!EOF())
			
		DBSelectArea("SGF")
		DBSetOrder(2) //GF_FILIAL+GF_PRODUTO+GF_ROTEIRO+GF_COMP+GF_TRT+GF_OPERAC
		
		IF !DbSeek( xFilial("SGF")+ SG1->G1_COD + cOperPad + SG1->G1_COMP + SG1->G1_TRT + "05" ) 
		
			RecLock("SGF",.t.)
	            SGF->GF_FILIAL	:= xFilial("SGF")
	            SGF->GF_PRODUTO	:= SB1->B1_COD
	            SGF->GF_ROTEIRO := cOperPad
	            SGF->GF_OPERAC	:= SG2->G2_OPERAC
	            SGF->GF_COMP	:= SG1->G1_COMP
	            SGF->GF_TRT		:= SG1->G1_TRT
	        MsUnlock()
		
		ENDIF
		
		SG1->(DbSkip())
	EndDo
	
	DBSelectArea("SG1")
	SET Filter TO
 
    TMP->(DBSkip())
ENDDO

Return