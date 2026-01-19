#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_METAI ³ Autor ³ Evandro Mugnol        ³ Data ³ Mar/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ MBrowse Inclusao / Alteracao / Exclusao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_METAI()

If Inclui 
   nOpcx := 3    // Inclusao
Elseif Altera
   nOpcx := 4    // Alteracao
Else 
   nOpcx := 5    // Exclusao
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aHeader                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SZM")
nUsado  := 0
aHeader := {}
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx == 3     // Inclusao
   aCols := Array(1,nUsado+1)    
   DbSelectArea("SX3")
   DbSeek("SZM")
   nUsado:=0
   Do While !Eof() .And. (X3_ARQUIVO == "SZM")
      If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL 
         If Alltrim(X3_CAMPO)=="ZM_COD"    .Or. Alltrim(X3_CAMPO)=="ZM_DESC"   .Or. ;
            Alltrim(X3_CAMPO)=="ZM_ESTCXS" .Or. Alltrim(X3_CAMPO)=="ZM_ESTDIN" .Or. ;
            Alltrim(X3_CAMPO)=="ZM_ESTTON" .Or. Alltrim(X3_CAMPO)=="ZM_ESTLTS" .Or. ;
            Alltrim(X3_CAMPO)=="ZM_ATIVO"  .Or. Alltrim(X3_CAMPO)=="ZM_ENVDMIS"       
            
            nUsado:=nUsado+1
            If nOpcx == 3         // Incluir
               If X3_TIPO == "C"
                  aCOLS[1][nUsado] := Space(X3_TAMANHO)
               Elseif X3_TIPO == "N"
                  aCOLS[1][nUsado] := 0
               Elseif X3_TIPO == "D"
                  aCOLS[1][nUsado] := dDataBase
               Elseif X3_TIPO == "M"
                  aCOLS[1][nUsado] := ""
               Else
                  aCOLS[1][nUsado] := .F.
               Endif
            Endif
         Endif
      Endif
      DbSkip()
   Enddo
   aCOLS[1][nUsado+1] := .F. 
   y:=Len(acols)
Else         // Alteracao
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
Endif	

cCodi    := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_COD"})
cDescri  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_DESC"})
cEstCxs  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ESTCXS"})
cEstDin  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ESTDIN"})
cEstTon  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ESTTON"})
cEstLts  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ESTLTS"})
cAtivo   := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ATIVO"})
cEnvDmis := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ENVDMIS"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Cabecalho do Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx == 3     // Inclusao
   _cVendedo := Space(6)
   _cNomeVen := Space(35)
   _cAnoMes  := Space(6)     
   _cTabPre  := space(03)
Else              // Alteracao
   DbSelectArea("SZM")                  
   dbSetOrder(1)
   _cVendedo := SZM->ZM_VEND    
   _cNomeVen := SZM->ZM_NOME 
   _cAnoMes  := SZM->ZM_ANOMES
   _cTabPre  := SZM->ZM_TABPRE
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulo da Janela                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo :="Estimativa de Vendas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Cabecalho do Modelo 2      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aC:={} 
// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.

AADD(aC,{"_cVendedo" ,{020,001} ,"Zona"         ,"@!"         ,'ExecBlock("ML_META1",.F.,.F.)',"SA3" ,IIF(nOpcx==3,.T.,.F.)})
AADD(aC,{"_cNomeVen" ,{020,064} ,"Nome da Zona" ,"@S35"       ,                               ,      ,.F.})
AADD(aC,{"_cAnoMes"  ,{020,320} ,"Ano / Mês"    ,"@R 9999/99" ,'ExecBlock("ML_META2",.F.,.F.)',      ,IIF(nOpcx==3,.T.,.F.)})
AADD(aC,{"_cTabPre"  ,{035,001} ,"Tabela Preço" ,"@!"         ,                               ,"DA0" ,.T.})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Rodape do Modelo 2         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aR:={}
// aR[n,1] = Nome da Variavel Ex.:"cCliente"
// aR[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aR[n,3] = Titulo do Campo
// aR[n,4] = Picture
// aR[n,5] = Validacao
// aR[n,6] = F3
// aR[n,7] = Se campo e' editavel .t. se nao .f.
//AADD(aR,{"cNome" ,{185,005} ,"Modelo"     ,"@!"           ,,.F.,.F.})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com coordenadas da GetDados no modelo2                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCGD   := {055,2,175,393}
aCordw := {115,2,516,800}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes na GetDados da Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTudoOk  := "AllwaysTrue()"
cLinhaOk := "U__xLineOK()"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRetMod2 := Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,,,,99,aCordw)

If lRetMod2 .And. (nOpcx == 3 .Or. nOpcx == 4)  // Incluiu,Alterou e Confirmou
   DbSelectArea("SZM")       
   dbSetOrder(1)
   For x:=1 to Len(aCols)
       RecLock("SZM",IIF(nOpcx==3 .Or. x>y,.T.,.F.))
       SZM->ZM_FILIAL  := xFilial("SZM")
       SZM->ZM_VEND    := _cVendedo
       SZM->ZM_NOME    := _cNomeVen
       SZM->ZM_ANOMES  := _cAnoMes
       SZM->ZM_TABPRE  := _cTabPre
       SZM->ZM_COD     := aCols[x][cCodi]
       SZM->ZM_DESC    := aCols[x][cDescri]
       SZM->ZM_ESTCXS  := aCols[x][cEstCxs]
       SZM->ZM_ESTDIN  := aCols[x][cEstDin]
       SZM->ZM_ESTTON  := aCols[x][cEstTon]
       SZM->ZM_ESTLTS  := aCols[x][cEstLts]
       SZM->ZM_ATIVO   := aCols[x][cAtivo]
       SZM->ZM_ENVDMIS := aCols[x][cEnvDmis]
       If aCols[x][Len(aHeader)+1]
          DbDelete()
       Endif
       MsUnlock()
       DbSkip()
   Next
Elseif lRetMod2 .And. nOpcx == 5      // Excluiu e Confirmou
   DbSelectArea("SZM")
   DbSetOrder(1)
   For l:=1 To Len(aCols)
       If DbSeek(xFilial("SZM")+_cVendedo+_cAnoMes)
          RecLock("SZM",.F.)
          DbDelete()
          MsUnLock()
       Endif
   Next 
Endif

SysRefresh()

Return(.T.)    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da _xLineOk                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function _xLineOk()     
If ! U_ML_METAD (aCols [N, GDFieldPos ("ZM_COD")])
   Return(.F.)
Endif

Return(.T.)
