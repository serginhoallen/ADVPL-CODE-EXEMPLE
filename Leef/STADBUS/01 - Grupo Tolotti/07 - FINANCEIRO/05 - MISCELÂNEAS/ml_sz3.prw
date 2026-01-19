//{IX} ================================================================================
//{IX} 000011 = User Function ML_SZ3()
//{IX} 000041 = User Function ML_SZ3V()
//{IX} 000150 = User Function ML_SZ3I()
//{IX} 000334 = User Function _xOKSZ3()
//{IX} 000339 = User Function ML_SZ3b(_sNum)
//{IX} 000397 = user function ML_SZ3VD()
//{IX} 000406 = user function EV_SZ3TP()
//{IX} ================================================================================
#include "rwmake.ch"
User Function ML_SZ3()
   ///*/
   //ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
   //±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
   //±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
   //±±³Programa  ³ ML_SZ3   ³ Autor ³ Eleandro Casagrande   ³ Data ³ jul/2006 ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Descri‡…o ³ Cadastro de linhas - Urbano                                ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Retorno   ³                                                            ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³          ³               ³                                            ³±±
   //±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
   //±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
   //ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
   ///*/
   DbSelectArea("SZ3")
   DbSetOrder(1)
   cCadastro := OemToAnsi("Cadastro de Linhas - Urbano")
   aRotina := { { "Pesquisar"   , "AxPesqui"             , 0 , 1},;
   { "Visualizar"  , 'ExecBlock("ML_SZ3V")' , 0 , 2},;
   { "Incluir"     , 'ExecBlock("ML_SZ3I")' , 0 , 3},;
   { "Alterar"     , 'ExecBlock("ML_SZ3I")' , 0 , 4},;
   { "Excluir"     , 'ExecBlock("ML_SZ3I")' , 0 , 5} }
   mBrowse( 0, 0, 100, 100,"SZ3",,,,,,)
Return
User Function ML_SZ3V()
   ///*/
   //ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
   //±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
   //±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
   //±±³Programa  ³ ML_SZ3V  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jun/2006 ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Descricao ³ MBrowse Visualizacao                                       ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Retorno   ³                                                            ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³          ³               ³                                            ³±±
   //±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
   //±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
   //ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
   ///*/
   nOpcx := 2    // Visualiza
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Montando aHeader                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   DbSelectArea("SX3")
   DbSetOrder(1)
   DbSeek("SZ3")
   nUsado := 0
   aHeader:= {}
   Do While !Eof() .And. (X3_ARQUIVO == "SZ3")
      If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
         If Alltrim(X3_CAMPO)=="Z3_COD" .OR. Alltrim(X3_CAMPO)=="Z3_DESCRI" .OR. Alltrim(X3_CAMPO)=="Z3_ABREV"
            nUsado:=nUsado+1
            AADD(aHeader,{TRIM(X3_TITULO),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
         Endif
      Endif
      DbSkip()
   Enddo
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Montando aCols                                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aCols:={}
   DbSelectArea("SZ3")
   nvxChv := (xFilial("SZ3") + SZ3->Z3_COD + SZ3->Z3_HORARIO)
   DbSetOrder(1)
   DbSeek(nvxChv)
   Do While (nvxChv == xFilial("SZ3") + SZ3->Z3_COD + SZ3->Z3_HORARIO )
      AADD(aCols,{SZ3->Z3_HORARIO, SZ3->Z3_SENTIDO,  SZ3->Z3_ABREV,.F.})
      DbSkip()
   Enddo
   y:=Len(aCols)
   DbSeek(nvxChv)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Variaveis do Cabecalho do Modelo 2                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   DbSelectArea("SZ3")
   _cCod     := SZ3->Z3_COD
   _cDescri  := SZ3->Z3_DESCRI
   _cAbrev   := SZ3->Z3_ABREV
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Variaveis do Rodape do Modelo 2                              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cHorario := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z3_HORARIO"})
   cSentido := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z3_SENTIDO"})
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Titulo da Janela                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cTitulo := "Linhas - Urbano"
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
   AADD(aC,{"_cCod"     ,{020,001} ,"Codigo"              ,"@!"     ,'ExecBlock("ML_SZ3a",.F.,.F.)',"SZ3"  ,.T.})
   AADD(aC,{"_cDescri"  ,{020,094} ,"Nome da Linha"       ,"@S35"   ,                              ,       ,.T.})
   AADD(aC,{"_cAbrev"   ,{035,001} ,"Abreviatura"         ,"@!"     ,                              ,       ,.T.})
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
   //AADD(aR,{"cNome"  ,{185,005} ,"Modelo "      ,"@!"           ,,.F.,.F.})
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Array com coordenadas da GetDados no modelo2                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aCGD   := {055,2,175,393}
   aCordw := {115,2,516,800}
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Validacoes na GetDados da Modelo 2                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cLinhaOk := "AllwaysTrue()"
   cTudoOk  := "AllwaysTrue()"
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Chamada da Modelo2                                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   lRetMod2 := Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,,,,99,aCordw)
Return(.T.)
User Function ML_SZ3I()
   ///*/
   //ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
   //±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
   //±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
   //±±³Programa  ³ ML_SZ3I  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jul/2006 ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Descricao ³ MBrowse Inclusao / Alteracao / Exclusao                    ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Retorno   ³                                                            ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Utilizacao³ Especifico para Divibom                                    ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³          ³               ³                                            ³±±
   //±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
   //±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
   //ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
   ///*/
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
   DbSeek("SZ3")
   nUsado  := 0
   aHeader := {}
   Do While !Eof() .And. (X3_ARQUIVO == "SZ3")
      If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
         If Alltrim(X3_CAMPO)=="Z3_HORARIO" .Or. Alltrim(X3_CAMPO)=="Z3_SENTIDO"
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
      DbSeek("SZ3")
      nUsado:=0
      Do While !Eof() .And. (X3_ARQUIVO == "SZ3")
         If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
            If Alltrim(X3_CAMPO)=="Z3_HORARIO"  .Or. Alltrim(X3_CAMPO)=="Z3_SENTIDO"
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
      DbSelectArea("SZ3")
      xChv := (xFilial("SZ3")+SZ3->Z3_COD)
      DbSetOrder(1)
      DbSeek(xChv)
      Do While (xChv == xFilial("SZ3")+SZ3->Z3_COD)
         AADD(aCols, {SZ3->Z3_HORARIO,SZ3->Z3_SENTIDO, .F.})
         DbSkip()
      Enddo
      y:=Len(aCols)
      DbSeek(xChv)
   Endif
   cHorario := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z3_HORARIO"})
   cSentido := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z3_SENTIDO"})
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Variaveis do Cabecalho do Modelo 2                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nOpcx == 3     // Inclusao
      _cCod     := Space(06)
      _cDescri  := Space(40)
      _cTipo    := Space(01)
      _cQtdSec  := Space(02)
   Else              // Alteracao
      _cCod     := SZ3->Z3_COD
      _cDescri  := SZ3->Z3_DESCRI
      _cTipo    := SZ3->Z3_TIPO
      _cQtdSec  := SZ3->Z3_QTDSEC
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Titulo da Janela                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cTitulo :="Linhas - Urbano"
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
   AADD(aC,{"_cCod"     ,{020,001} ,"Codigo"          , "@!"       ,'ExecBlock("ml_sz3vd",.f.,.f.)' ,       , IIF(nOpcx==3,.T.,.F.)})
   AADD(aC,{"_cDescri " ,{020,075} ,"Nome da Linha"   , "@!"       ,                                ,       , .T.})
   AADD(aC,{"_cTipo   " ,{020,400} ,"Tipo"            , "@!"       ,'ExecBlock("ev_sz3tp",.f.,.f.)' ,       , .T.})
   AADD(aC,{"_cQtdSec " ,{020,475} ,"Qtd. Seções"     , "@!"       ,                                ,       , .T.})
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
   cLinhaOk := "U__xOKSZ3()"
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Chamada da Modelo2                                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   lRetMod2 := Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,,,,99,aCordw)
   If lRetMod2 .And. (nOpcx == 3 .Or. nOpcx == 4)  // Incluiu,Alterou e Confirmou
      DbSelectArea("SZ3")
      dbSetOrder(1)
      For x:=1 to Len(aCols)
         RecLock("SZ3",IIF(nOpcx==3 .Or. x>y,.T.,.F.))
         SZ3->Z3_FILIAL  := xFilial("SZ3")
         SZ3->Z3_COD     := _cCod
         SZ3->Z3_DESCRI  := _cDescri
         SZ3->Z3_ABREV   := _cDescri
         SZ3->Z3_TIPO    := _cTipo
         SZ3->Z3_HORARIO := aCols[x][cHorario]
         SZ3->Z3_SENTIDO := aCols[x][cSentido]
         SZ3->Z3_QTDSEC  := StrZero(Val(Alltrim(_cQtdSec)),2)
         If aCols[x][Len(aHeader)+1]
            DbDelete()
         Endif
         MsUnlock()
         DbSkip()
      Next
   Elseif lRetMod2 .And. nOpcx == 5      // Excluiu e Confirmou
      DbSelectArea("SZ3")
      DbSetOrder(1)
      For l:=1 To Len(aCols)
         If DbSeek(xFilial("SZ3")+_cCod)
            RecLock("SZ3",.F.)
            DbDelete()
            MsUnLock()
         Endif
      Next
   Endif
   SysRefresh()
Return(.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da _xLineOkZ3                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function _xOKSZ3()
   //If ! U_ML_SZ3D (aCols [N, GDFieldPos ("Z3_HORARIO")])
   //   Return(.F.)
   //Endif
Return(.T.)
User Function ML_SZ3b(_sNum)
   ///*/
   //ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
   //±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
   //±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
   //±±³Programa  ³ ML_SZ3b  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jun/2006 ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Descricao ³ Verifica duplicidade                                       ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Retorno   ³                                                            ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
   //±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
   //±±³          ³               ³                                            ³±±
   //±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
   //±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
   //ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
   ///*/
   local _nLinha   := 0
   local _aAreaAnt := getarea ()
   // Caso a OS nao seja passada como parametro (linha OK)
   _sNum = iif (_sNum == NIL, aCols [N, GDFieldPos ("Z3_HORARIO")], _sNum)
   // Percorre aCols procurando duplicidade do produto
   for _nLinha = 1 to len (aCols)
      // Nao adianta comparar a linha com ela mesma
      if _nLinha != N
         // Nao adianta comparar linhas deletadas
         if ! GDDeleted (_nLinha) .and. ! GDDeleted (N)
            if aCols [_nLinha, GDFieldPos ("Z3_HORARIO")] == _sNum
               msgbox ("Horario ja digitado na linha " + alltrim (str (_nLinha)))
               return .F.
            endif
         endif
      endif
   next
   restarea (_aAreaAnt)
return .T.
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ ML_SZ3VD ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Cadastro de linhas - Urbano - Validacoes                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³               ³                                            ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
user function ML_SZ3VD()
   local _aArea := getarea()
   dbselectarea("SZ3")
   dbsetorder(1)
   if dbseek(xFilial("SZ3") + _cCod )
      msginfo("Codigo ja existente para esta operacao !","Aviso")
      return(.f.)
   endif
return(.t.)
user function EV_SZ3TP()
   local _aArea := getarea()
   If !( _cTipo $ "UERO" )
      msginfo("Informe somente Urbano, Especial, Rural ou Outros !","Aviso")
      return(.f.)
   EndIf
return(.t.)
