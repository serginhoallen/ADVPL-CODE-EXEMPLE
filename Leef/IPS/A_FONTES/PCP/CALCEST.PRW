#INCLUDE "PROTHEUS.CH"


USER FUNCTION VEEST(cCodPro,cLocPad,dData)

DBSELECTAREA("SB1")
DBSETORDER(1)
DBGOTOP()

CDDATA:=CTOD(DDATA)

//aSaldos:=CalcEst(SB1->B1_COD,SB1->B1_LOCPAD, dDataBase)
aSaldos:=CalcEst(cCodPro,cLocPad, CdData)
nQuant:=aSaldos[1]  


Return(nQuant)

/*
Sintaxe

CalcEst(cProduto, cAlmox, dData)
Parâmetros
cProduto - Produto a ser pesquisado
cAlmox - Almoxarifado a pesquisar
dData - Data desejada
Retorna
aArray - Array contendo:
Elemento 1 - Quantidade inicial em estoque na data
Elemento 2 - Custo inicial na data na moeda 1
Elemento 3 - Custo inicial na data na moeda 2
Elemento 4 - Custo inicial na data na moeda 3
Elemento 5 - Custo inicial na data na moeda 4
Elemento 6 - Custo inicial na data na moeda 5
Elemento 7 - Quantidade inicial na segunda unidade de medida

Exemplo

aSaldos:=CalcEst(SB1->B1_COD,SB1->B1_LOCPAD, dDataBase)
nQuant:=aSaldos[1]

*/

USER FUNCTION DifApur(nLida,nEst)
nApur:=nEst-nLIda  

Return nApur


/*

U_VeEst(cGet1,cGet2,dDataBase) //ve qtd do estqoue

U_DifApur()                    //retorna a direrenca nLida-nEsto

*/