#include "rwmake.ch"

User Function ML_SZOI()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_SZO  ³ Autor ³  Eleandro Casagrande   ³ Data ³ Set/2005 ³±±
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
DbSeek("SZO")
nUsado  := 0
aHeader := {}
Do While !Eof() .And. (X3_ARQUIVO == "SZO")
   If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
      If Alltrim(X3_CAMPO)=="ZO_PRODUTO" .Or. Alltrim(X3_CAMPO)=="ZO_DESCRI"   .Or. ;
         Alltrim(X3_CAMPO)=="ZO_QUANT"   .Or. Alltrim(X3_CAMPO)=="ZO_DATA"
    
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
   DbSeek("SZO")
   nUsado:=0
   Do While !Eof() .And. (X3_ARQUIVO == "SZO")
      If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL 
         If Alltrim(X3_CAMPO)=="ZO_PRODUTO"  .Or. Alltrim(X3_CAMPO)=="ZO_DESCRI"   .Or. ;
            Alltrim(X3_CAMPO)=="ZO_QUANT"    .Or. Alltrim(X3_CAMPO)=="ZO_DATA" 
            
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
   DbSelectArea("SZO")
   xChv := (xFilial("SZO")+SZO->ZO_CLIENTE + SZO->ZO_LOJA)
   DbSetOrder(1)
   DbSeek(xChv)
   Do While (xChv == xFilial("SZO")+SZO->ZO_CLIENTE + SZO->ZO_LOJA)
      AADD(aCols, {SZO->ZO_PRODUTO,SZO->ZO_DESCRI,SZO->ZO_QUANT,SZO->ZO_DATA, .F.})
      DbSkip()
   Enddo
   y:=Len(aCols)
   DbSeek(xChv)
Endif	

cCodi    := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZO_PRODUTO"})
cDescri  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZO_DESCRI"})
cQuanti  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZO_QUANT"})
cData    := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZO_DATA"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Cabecalho do Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx == 3     // Inclusao
   _cCliente := Space(06)
   _cLojaCli := Space(02)
   _cNomeCli := Space(40)    
Else              // Alteracao
   DbSelectArea("SZM")                  
   dbSetOrder(1)
   _cCliente := SZO->ZO_CLIENTE 
   _cLojaCli := SZO->ZO_LOJA   
   _cNomeCli := SZO->ZO_NOME  
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulo da Janela                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo :="Itens Merchandising X Cliente"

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
// aC[n,7] = Se campo e' editavel .T. se nao .F.

AADD(aC,{"_cCliente" ,{020,001} ,"Cliente"         ,"@!"         ,'ExecBlock("ML_SZO1",.F.,.F.)',"SA1" ,IIF(nOpcx==3,.T.,.F.)})
AADD(aC,{"_cLojaCli" ,{020,075} ,"Loja "           ,"@!"         ,                               ,      ,.F.})
AADD(aC,{"_cNomeCli" ,{020,134} ,"Nome "           ,"@S35"       ,                               ,      ,.F.})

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
cLinhaOk := "U__xOKSZO()"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRetMod2 := Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,,,,99,aCordw)

If lRetMod2 .And. (nOpcx == 3 .Or. nOpcx == 4)  // Incluiu,Alterou e Confirmou
   DbSelectArea("SZO")       
   dbSetOrder(1)
   For x:=1 to Len(aCols)
       RecLock("SZO",IIF(nOpcx==3 .Or. x>y,.T.,.F.))
       SZO->ZO_FILIAL  := xFilial("SZO")
       SZO->ZO_CLIENTE := _cCliente
       SZO->ZO_LOJA    := _cLojaCli
       SZO->ZO_NOME    := _cNomeCli
       SZO->ZO_PRODUTO := aCols[x][cCodi]
       SZO->ZO_DESCRI  := aCols[x][cDescri]
       SZO->ZO_QUANT   := aCols[x][cQuanti]
       SZO->ZO_DATA    := aCols[x][cData]
       If aCols[x][Len(aHeader)+1]
          DbDelete()
       Endif
       MsUnlock()
       DbSkip()
   Next
Elseif lRetMod2 .And. nOpcx == 5      // Excluiu e Confirmou
   DbSelectArea("SZO")
   DbSetOrder(1)
   For l:=1 To Len(aCols)
       If DbSeek(xFilial("SZO")+_cCliente+_cLojaCli)
          RecLock("SZO",.F.)
          DbDelete()
          MsUnLock()
       Endif
   Next 
Endif

SysRefresh()

Return(.T.)    
                                         


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da _xLineOkZO                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function _xOKSZO()     
If ! U_ML_SZOD (aCols [N, GDFieldPos ("ZO_PRODUTO")])
   Return(.F.)
Endif

Return(.T.)
