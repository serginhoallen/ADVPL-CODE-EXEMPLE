#include "rwmake.ch"

User Function ML_SZOV()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  Ё ML_SZOV  Ё Autor Ё Eleandro Casagrande   Ё Data Ё Set/2005 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё MBrowse Visualizacao                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUtilizacaoЁ Especifico para Divibom                                    Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   Data   Ё Programador   ЁManutencao Efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

nOpcx := 2    // Visualiza

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aHeader                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SZO")
nUsado := 0
aHeader:= {}
Do While !Eof() .And. (X3_ARQUIVO == "SZO")
   If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
      If Alltrim(X3_CAMPO)=="ZO_PRODUTO" .Or. Alltrim(X3_CAMPO)=="ZO_DESCRI"  .Or. ;
         Alltrim(X3_CAMPO)=="ZO_QUANT"   .Or. Alltrim(X3_CAMPO)=="ZO_DATA" 

         nUsado:=nUsado+1
         AADD(aHeader,{TRIM(X3_TITULO),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
      Endif
   Endif
   DbSkip()
Enddo

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aCols                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCols:={}
DbSelectArea("SZO")
xChv := (xFilial("SZO")+SZO->ZO_CLIENTE+SZO->ZO_LOJA)
DbSetOrder(1)
DbSeek(xChv)
Do While (xChv == xFilial("SZO") + SZO->ZO_CLIENTE + SZO->ZO_LOJA)
   AADD(aCols, {SZO->ZO_PRODUTO,SZO->ZO_DESCRI,SZO->ZO_QUANT,SZO->ZO_DATA, .F.})
   DbSkip()
Enddo
y:=Len(aCols)
DbSeek(xChv)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis do Cabecalho do Modelo 2                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SZO")
_cCliente := SZO->ZO_CLIENTE
_cLojaCli := SZO->ZO_LOJA   
_cNomeCli := SZO->ZO_NOME           

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis do Rodape do Modelo 2                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

cCodi    := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZO->ZO_PRODUTO"})
cDescri  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZO->ZO_DESCRI"})
cQuanti  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZO->ZO_QUANT"})
cData    := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZO->ZO_DATA"})


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Titulo da Janela                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTitulo := "Itens Merchandising X Cliente"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com descricao dos campos do Cabecalho do Modelo 2      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aC:={}
// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.
AADD(aC,{"_cCliente" ,{020,001} ,"Cliente"      , "@!"         ,'ExecBlock("ML_SZO1",.F.,.F.)' ,"SA1" ,.F.})
AADD(aC,{"_cLojaCli" ,{020,075} ,"Loja"         , "@!"         ,                               ,      ,.F.})
AADD(aC,{"_cNomeCli" ,{020,134} ,"Nome"         , "@S40"       ,                               ,      ,.F.})


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com descricao dos campos do Rodape do Modelo 2         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aR:={}
// aR[n,1] = Nome da Variavel Ex.:"cCliente"
// aR[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aR[n,3] = Titulo do Campo
// aR[n,4] = Picture
// aR[n,5] = Validacao
// aR[n,6] = F3
// aR[n,7] = Se campo e' editavel .t. se nao .f.
//AADD(aR,{"cNome"  ,{185,005} ,"Modelo "      ,"@!"           ,,.F.,.F.})

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com coordenadas da GetDados no modelo2                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCGD   := {055,2,175,393}
aCordw := {115,2,516,800}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Validacoes na GetDados da Modelo 2                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinhaOk := "AllwaysTrue()"
cTudoOk  := "AllwaysTrue()"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chamada da Modelo2                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lRetMod2 := Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,,,,99,aCordw)

Return(.T.)           
