//{IX} ================================================================================
//{IX} 000015 = User Function ForFilCo()
//{IX} 000032 = Static Function MenuDef()
//{IX} 000039 = User Function ForFil(nOpcao)
//{IX} 000225 = User function ForFilLinOk()
//{IX} 000229 = User function ForFilTudOk()
//{IX} 000233 = User function ForFilvalid()
//{IX} 000237 = User function ForFilVLCLI()
//{IX} 000241 = user Function GatFMD2(nGat)
//{IX} 000256 = static function PopAcols()
//{IX} ================================================================================
#include "protheus.ch"
#INCLUDE "rwmake.ch"
#include "TopConn.Ch"
//*************************************************
User Function ForFilC()
   Local aArea   := GetArea()
   Local oBrowse
   Local cFunBkp := FunName()
   PRIVATE cCadastro := "CADASTRO DE FORNECEDORES X FILIAIS - 23/12/22 B"
   private pzc1filate:= 0
   private pzc1nomfil:= 0
   private pzc1contat:= 0
   private pzc1nomeco:= 0
   private pzc1ccate := 0
   private pzc1nomecc:= 0
   private pzc1local := 0
   private pzc1id    := 0
   Private lViewAll  := (left(cFilAnt,2)<>"01")  // quando logar pela Stadt(01) nao mostra campos de CC e local.
   aRotina     :=  MenuDef()
   SetFunName("ForFilCo")
   oBrowse:= FWMBrowse():New()
   oBrowse:SetAlias("ZC1")
   oBrowse:SetDescription(cCadastro)
   oBrowse:Activate()
   SetFunName(cFunBkp)
   RestArea(aArea)
Return
//*************************************************
Static Function MenuDef()
   aRotina := {}
   aadd(aRotina,{"Incluir"  , "U_ForFil(3)", 0, 3})
   aadd(aRotina,{"Alterar"  , "U_ForFil(4)", 0, 4})
   aadd(aRotina,{"Excluir"  , "U_ForFil(5)", 0, 5})
Return(aRotina)
//*************************************************
User Function ForFil(nOpcao)
   Local aCGD        := {230,5,118,315}   // {aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4]} //  {230,5,118,315}   //¦ Array com coordenadas da GetDados no modelo2 ¦
   local acpogd      := {}
   local xxx
   local nI          := 0
   Private aCab      := {}
   Private cFuncao   := FunName()
   Private aCols     := {}
   Private cZC1CNPJ  := Space(14)
   Private cZC1NOME  := Space(80)
   Private cZC1CODFOR:= Space(08)
   Private cZC1LOJFOR:= Space(04)
   Private cGatCnpj  := ''
   Private nUsado    := 0
   Private aColsR    := {}
   Private aCriaCols := {}
   Private aHeader   := {}
   Private aItens    := {}
   Private aGetSD    := {}
   Private i         := 0
   Private nOpcx     := 0
   nOpcx:=nOpcao
   //+-----------------------------------------------+
   //¦ Montando aHeader para a Getdados ¦
   //+-----------------------------------------------+
   dbSelectArea("Sx3")
   dbSetOrder(1)
   dbSeek("ZC1")
   nUsado :=0
   aHeader:={}
   acpogd :={"ZC1_FILATE","ZC1_NOMFIL","ZC1_CONTAT","ZC1_NOMECO"}
   if lViewAll
      aadd(acpogd,"ZC1_CCATE")
      aadd(acpogd,"ZC1_NOMECC")
      aadd(acpogd,"ZC1_LOCAL")
   endif
   aadd(acpogd,"ZC1_ID")
   While !Eof() .And. (sx3->x3_arquivo == "ZC1")
      IF X3USO(sx3->x3_usado) .AND. cNivel >= sx3->x3_nivel
         cX3Campo:=alltrim(SX3->X3_CAMPO)
         IF Ascan(acpogd, {|X| X==cx3campo})>0
            nUsado:=nUsado+1
            AADD(aHeader,{ TRIM(SX3->X3_titulo), SX3->x3_campo, SX3->x3_picture, SX3->x3_tamanho, SX3->x3_decimal, nil,;
            SX3->x3_usado, SX3->x3_tipo, SX3->x3_arquivo, SX3->x3_context})
            Aadd(aGetSD, SX3->X3_CAMPO)
         endif
      Endif
      dbSkip()
   End
   pzc1filate:= aScan( aHeader, { |x| x[2]="ZC1_FILATE" } )
   pzc1nomfil:= aScan( aHeader, { |x| x[2]="ZC1_NOMFIL" } )
   pzc1contat:= aScan( aHeader, { |x| x[2]="ZC1_CONTAT" } )
   pzc1nomeco:= aScan( aHeader, { |x| x[2]="ZC1_NOMECO" } )
   pzc1ccate := aScan( aHeader, { |x| x[2]="ZC1_CCATE" } )
   pzc1nomecc:= aScan( aHeader, { |x| x[2]="ZC1_NOMECC" } )
   pzc1local := aScan( aHeader, { |x| x[2]="ZC1_LOCAL" } )
   pzc1id    := aScan( aHeader, { |x| x[2]="ZC1_ID" } )
   //+-----------------------------------------------+
   //¦ Montando aCols para a GetDados ¦
   //+-----------------------------------------------+
   aCols:={}
   Aadd(aCols,Array(nUsado+1))
   For nI := 1 To nUsado
      aCols[1][nI] := CriaVar(aHeader[nI][2])
   Next
   aCols[1][nUsado+1] := .F.
   //+----------------------------------------------+
   //¦ Variaveis do Cabecalho do Modelo 2 ¦
   //+----------------------------------------------+
   //+----------------------------------------------+
   //¦ Variaveis do Rodape do Modelo 2
   //+----------------------------------------------+
   nLinGetD:=0
   //+----------------------------------------------+
   //¦ Titulo da Janela ¦
   //+----------------------------------------------+
   cTitulo:=cCadastro
   //+----------------------------------------------+
   //¦ Array com descricao dos campos do Cabecalho ¦
   //+----------------------------------------------+
   aC:={}
   AAdd(aC,{"cZC1CODFOR" , {35,160} , "Cod  Fornecedor " , ""        ,""   ,""      ,.f.})
   AAdd(aC,{"cZC1LOJFOR" , {35,300} , "Loja Fornecedor " , ""       ,""   ,""      ,.f.})
   AAdd(aC,{"cZC1CNPJ  " , {35,10}  , "CNPJ            " , "@R 99.999.999/9999-99","U_GatFMD2(2)" ,"SA2PJ2"   ,.T.})
   AAdd(aC,{"cZC1NOME  " , {50,10}  , "Nome Fornecedor " , "@!"       ,""   ,""      ,.F.})
   //+-------------------------------------------------+
   //¦ Array com descricao dos campos do Rodape ¦
   //+-------------------------------------------------+
   aR:={}
   //AADD(aR,{"nLinGetD" ,{120,10},"Linha na GetDados", "@E 999",,,.F.})
   //+------------------------------------------------+
   //¦ Array com coordenadas da GetDados no modelo2 ¦
   //+------------------------------------------------+
   //+----------------------------------------------+
   //¦ Validacoes na GetDados da Modelo 2 ¦
   //+----------------------------------------------+
   cLinhaOk:= "ExecBlock('ForFilLinOk',.f.,.f.)"
   cTudoOk := "ExecBlock('ForFilTudOk',.f.,.f.)"
   //+----------------------------------------------+
   //¦ Chamada da Modelo2 ¦
   //+----------------------------------------------+
   // lRet = .t. se confirmou
   // lRet = .f. se cancelou
   if nOpcx ==4  .or. nOpcx == 5
      cZC1CNPJ  :=ZC1->ZC1_CNPJ
      cZC1CODFOR:=ZC1->ZC1_CODFOR
      cZC1LOJFOR:=ZC1->ZC1_LOJFOR
      U_GatFMD2()
   endif
   lRet:= Modelo2(cCadastro,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,aGetSD, ,"",700,Nil,.T.,.T.)
   If lRet
      if nOpcx = 5
         dbSelectArea("ZC1")
         dbSetOrder(1)  // FILIAL+CODFOR+LOJFOR+FILATE+CCATE+LOCAL
         DbSeek(xFilial("ZC1")+ cZC1CODFOR+cZC1LOJFOR)
         While !ZC1->(EOF()) .And. AllTrim(cZC1CNPJ) == AllTrim(ZC1->ZC1_CNPJ)
            RecLock("ZC1",.F.)
            DBDelete()
            MsUnlock()
            ZC1->(dbSkip())
         Enddo
      else
         lNovo := .f.
         lDeletado := .f.
         xxx := 1
         For xxx := 1 to Len(aCols)
            lDeletado:=aCols[XXX][len(acols[XXX])]
            dbSelectArea("ZC1")
            dbSetOrder(2)  // FILIAL+ID
            DbSeek(xFilial("ZC1")+ aCols[xxx][pZC1ID])
            lNovo:=(ZC1->(EOF()))
            if lNovo
               nzc1id:=prxzc1()
               dbSelectArea("ZC1")
            endif
            If !lDeletado
               RecLock("ZC1", iif(lNovo ,.T. , .F.  ))
               ZC1->ZC1_FILIAL := xFilial('ZC1')
               ZC1->ZC1_CNPJ   := cZC1CNPJ
               ZC1->ZC1_CODFOR := cZC1CODFOR
               ZC1->ZC1_LOJFOR := cZC1LOJFOR
               ZC1->ZC1_FILATE := aCols[xxx][pZC1FILATE]
               ZC1->ZC1_CONTAT := aCols[xxx][pZC1CONTAT]
               if left(cFilAnt,2)<>"01"
                  ZC1->ZC1_CCATE  := aCols[xxx][pZC1CCATE]
                  ZC1->ZC1_LOCAL  := aCols[xxx][pZC1LOCAL]
               endif
               if lNovo
                  ZC1->ZC1_ID:= padl(nzc1id,9,'0')
               endif
               MsUnlock()
            Else
               If !ZC1->(EOF())
                  RecLock("ZC1",.F.)
                  DBDelete()
                  MsUnlock()
               EndIf
            EndIf
         Next xxx
      endif
   EndIf
   dbSelectArea("ZC1")
   dbSetOrder(1)  // FILIAL+CODFOR+LOJFOR+FILATE+CCATE+LOCAL
   DbSeek(xFilial("ZC1")+ cZC1CODFOR+cZC1LOJFOR)
Return lRet
//*************************************************
User function ForFilLinOk()
   //Msginfo("Validando a linha")
Return .t.
//*************************************************
User function ForFilTudOk()
   //Msginfo("Validando o Formulário")
Return .t.
//*************************************************
User function ForFilvalid()
   //Msginfo("Validando")
Return .t.
//*************************************************
User function ForFilVLCLI()
   //Msginfo("Validando")
Return .t.
//*************************************************
user Function GatFMD2
   DbSelectArea("SA2")
   DbSetOrder(3)
   dbseek(xFilial("SA2")+cZC1CNPJ)
   cZC1NOME  := sa2->A2_NOME
   cZC1CODFOR:= sa2->A2_COD
   cZC1LOJFOR:= sa2->A2_LOJA
   dbSelectArea("ZC1")
   if nOpcx == 4  .or. nOpcx == 5
      dbSetOrder(1)  // FILIAL+CODFOR+LOJFOR+FILATE+CCATE+LOCAL
      DbSeek(xFilial("ZC1")+ cZC1CODFOR+cZC1LOJFOR)
      PopAcols()
      GetDRefresh()
   endIf
Return .T.
//*************************************************
static function PopAcols()
   Local nCont       := 0
   dbSelectArea("ZC1")
   dbSetOrder(1)  // FILIAL+CODFOR+LOJFOR+FILATE+CCATE+LOCAL
   DbSeek(xFilial("ZC1")+ cZC1CODFOR+cZC1LOJFOR)
   aCols := {}
   While !ZC1->(EOF()) .And. (cZC1CODFOR+cZC1LOJFOR==ZC1->ZC1_CODFOR+ZC1->ZC1_LOJFOR)
      if  lViewAll
         AADD(aCols,Array(9))
      else   
         AADD(aCols,Array(6))
      endif   
      nCont++
      aCols[nCont][pZC1FILATE]:=ZC1->ZC1_FILATE
      aCols[nCont][pZC1NOMFIL]:=FWFILIALNAME(,ZC1->ZC1_FILATE,1)
      aCols[nCont][pZC1CONTAT]:=ZC1->ZC1_CONTAT
      aCols[nCont][pZC1NOMECO]:=POSICIONE("SU5",1,XFILIAL("SU5") + ZC1->ZC1_CONTAT,"U5_CONTAT")
      if lViewAll
         aCols[nCont][pZC1CCATE] :=ZC1->ZC1_CCATE
         aCols[nCont][pZC1NOMECC]:=POSICIONE("CTT",1, LEFT(ZC1->ZC1_FILATE,2)+SPACE(4) + ZC1->ZC1_CCATE, "CTT_DESC01")
         aCols[nCont][pZC1LOCAL] :=ZC1->ZC1_LOCAL
      endif   
      aCols[nCont][pZC1ID] :=ZC1->ZC1_ID
      aCols[nCont][len(aCols[nCont])]:=.f.
      ZC1->(dbSkip())
   End
Return aCols
//*************************************************
user function crgZc1
   local cfilzc1:=xfilial("ZC1")
   local cfilsa2:=xfilial("SA2")
   local dDataIn:=ctod("01/01/2022")
   local nzc1id :=1
   //
   dbSelectArea("ZC1")
   dbSetOrder(1)  // FILIAL+CODFOR+LOJFOR+FILATE+CCATE+LOCAL
   DbSelectArea("SD1")
   dbgotop()
   do while !eof()
      if sd1->d1_emissao<dDataIn
         dbskip()
         loop
      endif   
      DbSelectArea("ZC1")
      dbSetOrder(1)  // FILIAL+CODFOR+LOJFOR+FILATE+CCATE+LOCAL
      IF left(sd1->d1_filial,2)=='02'
         dbseek(cfilzc1+sd1->d1_fornece+sd1->d1_loja+sd1->d1_filial+LEFT(sd1->d1_cc,4)+sd1->d1_local)
      else   
         dbseek(cfilzc1+sd1->d1_fornece+sd1->d1_loja+sd1->d1_filial+cspace6)
      endif
      if !found()
         DbSelectArea("SA2")
         dbseek(cFilSa2+sd1->d1_fornece+sd1->d1_loja)
         DbSelectArea("ZC1")
         RecLock("ZC1", .t.)
         zc1->zc1_CNPJ  :=SA2->A2_CGC
         zc1->zc1_FILATE:=SD1->d1_filial
         zc1->zc1_CONTAT:=sa2->a2_contato
         zc1->zc1_CODFOR:=SD1->d1_fornece
         zc1->zc1_LOJFOR:=SD1->d1_loja
         if left(sd1->d1_filial,2)=='02'
            zc1->zc1_CCATE :=LEFT(SD1->D1_CC,4)
            zc1->zc1_LOCAL :=SD1->D1_LOCAL
         endif   
         zc1->zc1_id:=padl(nzc1id, 9, '0')
         MsUnlock()
         nzc1id:=nzc1id+1
      endif
      DbSelectArea("SD1")
      dbskip()
   enddo
   alert("fim")
RETURN
//*************************************************
static function prxzc1
   local cprxzc1:='000000001'
   local zc1area:=getarea()
   local cqry:="SELECT MAX(ZC1_ID) AS ULTID FROM "+retsqlname("ZC1")
   tcquery cqry new alias "XZC1"
   dbgotop()
   if !eof()
      cprxzc1:=padl(val(xzc1->ULTID)+1,9,'0')
   endif
   DBCLOSEAREA()
   restarea(zc1area)   
return cprxzc1
//*************************************************
