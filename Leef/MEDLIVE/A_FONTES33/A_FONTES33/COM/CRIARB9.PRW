//Bibliotecas
#Include "Protheus.ch"
#include "topconn.ch"
#include 'parmtype.ch'
#include "tbiconn.ch"

User Function GerarB9
    Local cQry := "SELECT * FROM SB1010 WHERE B1_FILIAL = '0105' AND D_E_L_E_T_ <> '*' AND B1_MSBLQL = '2' AND NOT EXISTS (SELECT * FROM SB9010 WHERE B9_FILIAL = B1_FILIAL AND B9_COD = B1_COD AND SB9010.D_E_L_E_T_ <> '*')"

    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"PRODUTOS",.T.,.T.)

    While PRODUTOS->(!EoF())
        //ConOut('Gera B9: ' + PRODUTOS->B1_COD)
        fCriaB9(PRODUTOS->B1_FILIAL, PRODUTOS->B1_COD, "01", 0)
        //ConOut('B9 Gerada')
        PRODUTOS->(DBSkip())
    End

    RestArea("PRODUTOS")
Return .T.

Static Function fCriaB9(pFilial, pCodProd, pArmazem, pQuant)
    Local aArea := GetArea()
    
    DbSelectArea("SB9")
    DbSetOrder(1) //B9_FILIAL+B9_COD+B9_LOCAL+DTOS(B9_DATA)
    
    //Setando valores da rotina automática
    lMsErroAuto := .F.
    aVetor :={;
    {"B9_FILIAL", pFilial, Nil},;
    {"B9_COD", pCodProd, Nil},;
    {"B9_LOCAL", pArmazem, Nil},;
    {"B9_DATA", dDataBase, Nil},;
    {"B9_QINI", pQuant, Nil}}
    
    //Iniciando transação e executando saldos iniciais
    Begin Transaction
    MSExecAuto({|x,y| Mata220(x,y)}, aVetor)
    
    //Se houve erro, mostra mensagem
    If lMsErroAuto
        lHouveErro := .T.
        MostraErro()
        DisarmTransaction()
    EndIf
    End Transaction
    
    RestArea(aArea)
Return .t.
