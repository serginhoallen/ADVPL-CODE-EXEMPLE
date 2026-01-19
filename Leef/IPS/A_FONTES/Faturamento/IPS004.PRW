#include "rwmake.ch"

/*
/===========================================================================\
|===========================================================================|
|/-----------+----------+-------+--------------------+------+--------------\|
|| Programa  |IPS004    | Autor | PAOLA     s        | Data |  14/05/2007  ||
||-----------+----------+-------+--------------------+------+--------------||
|| Descricao | Programa Modelo 3 Arquivos ZZ3 e ZZ4 Principal              ||
||           | ZZ3 - Cabecalho da Inclusao de lacres                       ||
||           | ZZ4 - Item da inclusao de lacres                            ||
||-----------+-------------------------------------------------------------||
|| Manutencao| Revisao 01 -                                                ||
||           |                                                             ||
||-----------+-------------------------------------------------------------||
|| Uso       | Especifico IPS                                              ||
|\-------------------------------------------------------------------------/|
|===========================================================================|
\===========================================================================/
*/

User Function IPS004()

Private n1, nUsado, aHeader, cAlias1, cAlias2, cVarSx3
Private cAliasEnchoice, cAliasGetd, cLinOk, cTudOk, cFieldOk, cTitulo
Private cCadastro, aRotina, aCampos

aCampos := {}

//..  VER - Assinalar nos alias abaixos quais os arquivos serao trabalhados
cAlias1 := "ZZ3"
cAlias2 := "ZZ4"
cVarSx3 := ""                 //.. Variaveis que n∆o devem aparecer no Multiline

//--< Campos para dar o Seek no cAlias2 >--\\

aAdd(aCampos,"ZZ3->ZZ3_NUM" )
aAdd(aCampos,"ZZ3->ZZ3_EMISSA"  )
aAdd(aCampos,"ZZ3->Z3_FILIAL" )
//aAdd(aCampos,"ZZ3->Z0_RESPON"   )
//aAdd(aCampos,"ZZ3->Z0_DTRECE" )
//aAdd(aCampos,"SZ0->Z0_DTCALI"   )
//aAdd(aCampos,"SZ0->Z0_UMIDADE" )
//aAdd(aCampos,"SZ0->Z0_TEMPERA" )


//--< Campos para ser comparado no While >--\\

aAdd(aCampos,"ZZ4->ZZ4_NUM " )  
aAdd(aCampos,"ZZ4->ZZ4_ITEM"  )
aAdd(aCampos,"ZZ4->ZZ4_LACRE" )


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
cTitulo        := "Cadastro de Lacres"

DbSelectARea(cAlias2)
DbSelectArea(1)

DbSelectARea(cAlias1)
DbSelectArea(1)

cCadastro := "Cadastro de Lacres"
aRotina   := {{"Pesquisa" ,"AXPESQUI"   ,0,1},; //"Pesquisar  "
			  {'Visualizar',"AxVisual"    ,0,2},; //'U_IPS004A(cAlias1,cAlias2,aCampos,cBlock)'  ,0,2} ,;
              {'Incluir   ','U_IPS004A(cAlias1,cAlias2,cBlock)'        ,0,3},;
              {'Alterar   ','U_IPS004B(cAlias1,cAlias2,aCampos,cBlock)',0,4},; 
              {'Excluir   ','U_IPS004C(cAlias1,cAlias2,aCampos,cBlock)',0,5}}
                       
mBrowse(06,01,22,75,cAlias1,,"ZZ3->ZZ3_NUM")
                                                    
Return
