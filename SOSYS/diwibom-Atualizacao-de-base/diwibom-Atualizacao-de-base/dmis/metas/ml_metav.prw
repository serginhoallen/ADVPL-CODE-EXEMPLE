#include "rwmake.ch"

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  Ё ML_METAV Ё Autor Ё Evandro Mugnol        Ё Data Ё Mar/2005 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё MBrowse Visualizacao                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUtilizacaoЁ Especifico para Microsiga Caxias                           Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   Data   Ё Programador   ЁManutencao Efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

User Function ML_METAV()

nOpcx := 2    // Visualiza

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aHeader                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SZM")
nUsado := 0
aHeader:= {}
Do While !Eof() .And. (X3_ARQUIVO == "SZM")
   If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
      If Alltrim(X3_CAMPO)=="ZM_COD"    .Or. Alltrim(X3_CAMPO)=="ZM_DESC"   .Or. ;
         Alltrim(X3_CAMPO)=="ZM_ESTCXS" .Or. Alltrim(X3_CAMPO)=="ZM_ESTDIN" .Or. ;
         Alltrim(X3_CAMPO)=="ZM_ESTTON" .Or. Alltrim(X3_CAMPO)=="ZM_ESTLTS" .Or. ;
         Alltrim(X3_CAMPO)=="ZM_ATIVO"  .Or. Alltrim(X3_CAMPO)=="ZM_ENVDMIS"       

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
DbSelectArea("SZM")
xChv := (xFilial("SZM")+SZM->ZM_VEND+SZM->ZM_ANOMES)
DbSetOrder(1)
DbSeek(xChv)
Do While (xChv == xFilial("SZM")+SZM->ZM_VEND+SZM->ZM_ANOMES)
   AADD(aCols,{SZM->ZM_COD,SZM->ZM_DESC,SZM->ZM_ESTCXS,SZM->ZM_ESTDIN,SZM->ZM_ESTTON,SZM->ZM_ESTLTS,SZM->ZM_ATIVO,SZM->ZM_ENVDMIS, .F.})
   DbSkip()
Enddo
y:=Len(aCols)
DbSeek(xChv)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis do Cabecalho do Modelo 2                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SZM")
_cVendedo := SZM->ZM_VEND   
_cNomeVen := SZM->ZM_NOME   
_cAnoMes  := SZM->ZM_ANOMES         
_cTabPre  := SZM->ZM_TABPRE

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis do Rodape do Modelo 2                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

cCodi    := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZM->ZM_COD"})
cDescri  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZM->ZM_DESC"})
cEstCxs  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZM->ZM_ESTCXS"})
cEstDin  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZM->ZM_ESTDIN"})
cEstTon  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZM->ZM_ESTTON"})
cEstLts  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZM->ZM_ESTLTS"})
cAtivo   := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZM->ZM_ATIVO"})
cEnvDmis := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "SZM->ZM_ENVDMIS"})

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Titulo da Janela                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTitulo := "Estimativa de Vendas"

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
AADD(aC,{"_cVendedo" ,{020,001} ,"Zona"         ,"@!"         ,'ExecBlock("ML_META1",.F.,.F.)',"SA3" ,.F.})
AADD(aC,{"_cNomeVen" ,{020,064} ,"Nome da Zona" ,"@S35"       ,                               ,      ,.F.})
AADD(aC,{"_cAnoMes"  ,{020,320} ,"Ano / MЙs"    ,"@R 9999/99" ,'ExecBlock("ML_META2",.F.,.F.)',      ,.F.})
AADD(aC,{"_cTabPre"  ,{035,001} ,"Tabela PreГo" ,"@!"         ,                               ,"DA0" ,.T.})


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
