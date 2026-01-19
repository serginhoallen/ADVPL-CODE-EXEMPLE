#include "rwmake.ch"

User Function ML_SZWI()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_SZWI  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jun/2006 ³±±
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
/*/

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
DbSeek("SZW")
nUsado  := 0
aHeader := {}
Do While !Eof() .And. (X3_ARQUIVO == "SZW")
   If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
      If Alltrim(X3_CAMPO)=="ZW_GRUPO" .or. Alltrim(X3_CAMPO)=="ZW_META" 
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
   DbSeek("SZW")
   nUsado:=0
   Do While !Eof() .And. (X3_ARQUIVO == "SZW")
      If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL 
         If Alltrim(X3_CAMPO)=="ZW_GRUPO"  .Or. Alltrim(X3_CAMPO)=="ZW_META"            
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
   DbSelectArea("SZW")
   xChv := (xFilial("SZW") + SZW->ZW_COORD + SZW->ZW_VEND + SZW->ZW_ANOMES)
   DbSetOrder(1)
   DbSeek(xChv)
   Do While (xChv == xFilial("SZW") + SZW->ZW_COORD + SZW->ZW_VEND + SZW->ZW_ANOMES)
      AADD(aCols,{SZW->ZW_GRUPO, SZW->ZW_META, .F.})
      DbSkip()
   Enddo
   y:=Len(aCols)
   DbSeek(xChv)
Endif	

cGrupo   := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZW_GRUPO"})
cMeta    := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZW_META"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Cabecalho do Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx == 3     // Inclusao
   _cCoord   := Space(6)
   _cNCoord  := Space(35)
   _cVende   := Space(6)     
   _cNVende  := space(35)
   _cAnoMes  := space(06)

Else              // Alteracao

   DbSelectArea("SZM")                  
   dbSetOrder(1)
   _cCoord   := SZW->ZW_COORD  
   _cNCoord  := posicione("SA3",1,xFilial("SA3")+_cCoord,"A3_NOME")
   _cVende   := SZW->ZW_VEND
   _cNVende  := posicione("SA3",1,xFilial("SA3")+_cVende,"A3_NOME")
   _cAnoMes  := SZW->ZW_ANOMES

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulo da Janela                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo :="Metas Coordenadores X Vendedores"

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

AADD(aC,{"_cCoord"   ,{020,001} ,"Coordenador"         ,"@!"     ,'ExecBlock("ML_SZW1",.F.,.F.)',"SA3"  ,IIF(nOpcx==3,.T.,.F.)})
AADD(aC,{"_cNCoord"  ,{020,094} ,"Nome"                ,"@S35"   ,                              ,       ,.F.})
AADD(aC,{"_cVende"   ,{035,001} ,"Vendedor"            ,"@!"     ,'ExecBlock("ML_SZW2",.F.,.F.)',"SA3"  ,IIF(nOpcx==3,.T.,.F.)})
AADD(aC,{"_cNVende"  ,{035,094} ,"Nome"                ,"@!"     ,                              ,       ,.F.})
AADD(aC,{"_cAnoMes"  ,{035,360} ,"Ano/Mes"             ,"@!"     ,'ExecBlock("ML_SZW3",.F.,.F.)',       ,.T.})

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
//aCGD   := {055,2,175,393}
//aCordw := {115,2,516,800}

aCGD   := {065,2,175,193}
aCordw := {115,2,516,850}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes na GetDados da Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTudoOk  := "AllwaysTrue()"
cLinhaOk := "U__xOKSZW()"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRetMod2 := Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,,,,99,aCordw)

If lRetMod2 .And. (nOpcx == 3 .Or. nOpcx == 4)  // Incluiu,Alterou e Confirmou
   DbSelectArea("SZW")       
   dbSetOrder(1)
   For x:=1 to Len(aCols)
       RecLock("SZW",IIF(nOpcx==3 .Or. x>y,.T.,.F.))
       SZW->ZW_FILIAL  := xFilial("SZW")
       SZW->ZW_COORD   := _cCoord
       SZW->ZW_VEND    := _cVende
       SZW->ZW_ANOMES  := _cAnoMes
       SZW->ZW_GRUPO   := aCols[x][cGrupo]
       SZW->ZW_META    := aCols[x][cMeta]
       If aCols[x][Len(aHeader)+1]
          DbDelete()
       Endif
       MsUnlock()
       DbSkip()
   Next

Elseif lRetMod2 .And. nOpcx == 5      // Excluiu e Confirmou

   DbSelectArea("SZW")
   DbSetOrder(1)
   For l:=1 To Len(aCols)
       If DbSeek(xFilial("SZW") + _cCoord + _cVende + _cAnoMes)
          RecLock("SZW",.F.)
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
User Function _xOkSZW()

If ! U_ML_SZWD (aCols [N, GDFieldPos ("ZW_GRUPO")])
   Return(.F.)
Endif

Return(.T.)
