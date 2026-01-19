#include "rwmake.ch"

/*
/===========================================================================\
|===========================================================================|
|/-----------+----------+-------+--------------------+------+--------------\|
|| Programa  |IPS008    | Autor | PAOLA     s        | Data |  14/05/2007  ||
||-----------+----------+-------+--------------------+------+--------------||
|| Descricao | Programa Modelo 3 Arquivos ZZ5 e ZZ6 Principal              ||
||           | ZZ5 - Cabecalho da faixa de comissionameto                  ||
||           | ZZ6 - Item da inclusao de comissionamento                   ||
||-----------+-------------------------------------------------------------||
|| Manutencao| Revisao 01 -                                                ||
||           |                                                             ||
||-----------+-------------------------------------------------------------||
|| Uso       | Especifico IPS                                              ||
|\-------------------------------------------------------------------------/|
|===========================================================================|
\===========================================================================/
*/

User Function IPS008()

Private n1, nUsado, aHeader, cAlias1, cAlias2, cVarSx3
Private cAliasEnchoice, cAliasGetd, cLinOk, cTudOk, cFieldOk, cTitulo
Private cCadastro, aRotina, aCampos

aCampos := {}

//..  VER - Assinalar nos alias abaixos quais os arquivos serao trabalhados
cAlias1 := "ZZ7"
cAlias2 := "ZZ5"
cVarSx3 := ""                 //.. Variaveis que n∆o devem aparecer no Multiline

//--< Campos para dar o Seek no cAlias2 >--\\
                             
aAdd(aCampos,"ZZ7->ZZ7_CODIGO")
aAdd(aCampos,"ZZ7->ZZ7_EMISSAO")
aAdd(aCampos,"ZZ7->ZZ7_FILIAL")


//--< Campos para ser comparado no While >--\\

aAdd(aCampos,"ZZ5->ZZ5_CODIGO " )  
aAdd(aCampos,"ZZ5->ZZ5_ITEM"    )
aAdd(aCampos,"ZZ5->ZZ5_PRODUT"  )
aAdd(aCampos,"ZZ5->ZZ5_FAIXAI " )  
aAdd(aCampos,"ZZ5->ZZ5_FAIXAF"  )
aAdd(aCampos,"ZZ5->ZZ5_TIPO"    )
aAdd(aCampos,"ZZ5->ZZ5_PERCEN"  )

cBlock  := ""         //.. Execblock para gravar campo no arquivo
nUsado  := 0

DbSelectArea("SX3") ; DbSetOrder(1)
DbSeek(cAlias2)
aHeader := {}
While !Eof() .and. (x3_arquivo == cAlias2)
      If ! Alltrim(x3_campo) $ cVarSx3
         If X3USO(x3_usado) .And. cNivel >= x3_nivel
            nUsado:=nUsado+1
            Aadd(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
                           x3_tamanho, x3_decimal,allTrim(x3_Valid),;
                           x3_usado, x3_tipo, x3_arquivo, x3_context } )
         Endif
      EndIf
      DbSkip()
EndDo

cAliasEnchoice := cAlias1
cAliasGetD     := cAlias2
cLinOk         := "AllwaysTrue()"
cTudOk         := "AllwaysTrue()"
cFieldOk       := "AllwaysTrue()"
cTitulo        := "Faixa de Comissionamento"

DbSelectARea(cAlias2)
DbSelectArea(1)

DbSelectARea(cAlias1)
DbSelectArea(1)

cCadastro := "Faixa de Comissionamento"
aRotina   := {{"Pesquisa" ,"AXPESQUI"   ,0,1},; //"Pesquisar  "
			  {'Visualizar',"AxVisual"    ,0,2},; //'U_IPS004A(cAlias1,cAlias2,aCampos,cBlock)'  ,0,2} ,;
              {'Incluir   ','U_IPS008A(cAlias1,cAlias2,cBlock)'        ,0,3},;
              {'Alterar   ','U_IPS008B(cAlias1,cAlias2,aCampos,cBlock)',0,4},; 
              {'Copia     ',"AxCopiar",0,5},; 
              {'Excluir   ','U_IPS008C(cAlias1,cAlias2,aCampos)'       ,0,6}}
                       
mBrowse(06,01,22,75,cAlias1,,"ZZ7->ZZ7_CODIGO")

Return
