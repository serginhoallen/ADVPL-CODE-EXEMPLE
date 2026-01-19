#include "protheus.ch"
#include "topconn.ch"

USER FUNCTION VED205()

    /*/
    ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
    ±±ºPrograma  ³VED205 º Autor ³ Willian Wamser        º Data ³  29/08/19   º±±
    ±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
    ±±ºDescricao ³ Tela de cadastro de Fator de Importação                    º±±
    ±±º          ³                                                            º±±
    ±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
    ±±ºUso       ³ Sigaadv                                                    º±±
    ±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
    /*/

    PRIVATE cAlias   := 'Z10'
    PRIVATE cCadastro := "Cadastro de Fator de Importação"

    aCores  := {{'U_VED205RL(Z10->Z10_FORN,Z10->Z10_CODTAB,1)' , 'BR_AZUL'  },;    // Ativo
                { 'U_VED205RL(Z10->Z10_FORN,Z10->Z10_CODTAB,0)' , 'BR_VERMELHO' }} 

    PRIVATE aRotina     := {{"Pesquisar" , "AxPesqui"   , 0, 1 },;
                            {"Visualizar", "AxVisual"   , 0, 2 },;
                            {"Incluir"   , "axInclui"   , 0, 3 },;
                            {"Alterar"   , "axAltera"   , 0, 4 },;
                            {"Excluir"   , "axDeleta"   , 0, 5 },;
                            {"Legenda"   , "U_VED205LEG", 0, 7 },;
                            {"Importar Fator" , "U_VED311",0, 3}}       //"Legenda"

    

    dbSelectArea("Z10")
    dbSetOrder(1)

    mBrowse( ,,,,"Z10",,,,,,aCores,,,,,,,,)

RETURN NIL 

User function VED205VL()
    //preenche com zero o campo Z10_CODTAB
    M->Z10_CODTAB= PADL(AllTrim(M->Z10_CODTAB),4,"0")
Return .T.

User Function VED205LEG
*********************
    Local aSituacoes := {}

    aAdd(aSituacoes,{"BR_VERMELHO"   	,OemToAnsi("Registros antigos")})
    aAdd(aSituacoes,{"BR_AZUL"  ,OemToAnsi("Último registro do fornecedor cadastrado")})

    BrwLegenda("Fator de Importação","Legenda",aSituacoes)

Return

User Function VED205RL ( CForn,cZ10Cod,cIgual)
    
    Local aArea := GetArea()
    Local cQuery:=""
    Local lRetorno:=.F.

    cQuery += " SELECT TOP 1 "
    cQuery += "	    Z10_CODTAB "
    cQuery += " from "
    cQuery += " "+RetSqlName("Z10")+" "
    cQuery += " where "
    cQuery += "	    Z10_FORN  = '"+CForn+"' "
    cQuery += " order by "
    cQuery += "	    Z10_CODTAB desc "
    
    If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    If cIgual = 1
        lRetorno := (QRY->Z10_CODTAB = cZ10Cod)
    Else
        lRetorno := (QRY->Z10_CODTAB <> cZ10Cod)
    EndIf

    RestArea(aArea)

Return lRetorno

User Function VED205MO(cCodMoeda)
    Local cRetorno:=""

     IF cCodMoeda=1
            cRetorno:="Real"
            ElseIF cCodMoeda=2
               cRetorno:="Dolar"
            ElseIF cCodMoeda=5
                cRetorno:="Euro"
            ElseIF cCodMoeda=6
                cRetorno:="China Yuan"
            ElseIF cCodMoeda=7
                cRetorno:="Franco Suico"
            ElseIF cCodMoeda=8
                cRetorno:="Iene"
            Else
                alert("Opção de moeda não encontrada. Por favor, verifique!")
        EndIf 


Return cRetorno