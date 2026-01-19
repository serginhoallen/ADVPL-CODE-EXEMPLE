//{IX} ================================================================================
//{IX} 000015 = User Function FB203FAT(cAlias,cContrato,nOpc)
//{IX} 000098 = Static Function CriaHeader()
//{IX} 000137 = Static function CriaCols(nOpc)
//{IX} 000168 = User Function f230ok()
//{IX} 000179 = User Function f230liok()
//{IX} 000196 = Static Function Altdados()
//{IX} 000214 = static function geracnc(cNumContr)
//{IX} 000291 = static function geracna(cNumContr, cURev, cPRev)
//{IX} 000323 = static function geracnb(cNumContr, cURev, cPRev)
//{IX} 000357 = static function geracn9(cNumContr, cURev, cPRev)
//{IX} ================================================================================
#Include 'Protheus.ch'
#INCLUDE "TOPCONN.CH"
User Function FB203FAT(cAlias,cContrato,nOpc)
   //-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   // PROGRAMA:   FB203FAT
   //  FUNÇÕES: U_FB203FAT(), U_F230LIOK(),  U_F230OK()
   //-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   //DESCRIÇÃO: Gera Modelo2 da Tabela ZAadmin 2- Consorciados do Contrato
   //-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   //    AUTOR: Nícolas Vartha Chinellato     DATA:  16/06/2015
   //-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   //  CONTATO: nicolas.chinellato@totvs.com.br
   //-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   //|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL
   //+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
   //|Programador| Data   | Motivo da Alteracao
   //+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
   //|           |        |
   //+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
   // LEEF - MACHADO - CH 59575 - 18/03/2022
   // AJUSTADO PARA USAR A TABELA CNC NO LUGAR DA ZA2.
   // -------------------------------------------------
   //Declaração de Variaveis
   Local cLinok := "u_f230liok()"
   Local cTudook := "u_f230ok()"
   Local nOpce := nopc
   Local nLinhas := 9999
   Local aCab := {}
   Local aRodpe := {}
   Local aCoordGet := { 050, 004, 016, 074 }
   Local aButtons := {}
   Private aCpoEnchoice := {}
   Private aAltEnchoice := {}
   Private aAlt := {}
   Private cNumContr := cContrato
   Private cCadastro:="CONSÓRCIO DE CONTRATOS-CNC-15/02/2022"
   Private aRotina:= {}
   Private aCols := {}
   Private aHeader := {}
   Private filcnc:=xFilial('CNC')
   Private filsa1:=xFilial('SA1')
   AADD( aCab, { "cNumContr", { 020, 004 }, "Código do Contrato:" , "@! ", , , .F. } )
   //Criar o vetor aHeader, que eh o vetor que tem as caracteristicas para os campos da Getdados
   CriaHeader()
   //Criar o vetor aCols, que eh o vetor que tem os dados preenchidos pelo usuario, relacionado com o vetor aHeader
   CriaCols(nOpc)
   ///*
   //Parâmetros
   //
   //cTítulo:    Título da janela
   //aCabec:    Array com os campos do cabeçalho
   //aRodapé:    Array com os campos do rodapé
   //aGd:    Array com as posições para edição dos itens (GETDADOS)
   //nOp:    Modo de operação (3 ou 4 altera e inclui itens, 6 altera mas não inclui itens, qualquer outro número só visualiza os itens)
   //cLineOk:    Função para validação da linha
   //cAllOk:    Função para validação de todos os dados (na confirmação)
   //aGetsGD:    Array Gets editáveis (GetDados). (Default: Todos)
   //bF4:    Codeblock a ser atribuído a tecla F4. (Default: Nenhum)
   //cIniCpos:    String com o nome dos campos que devem ser inicializados ao teclar seta para baixo (GetDados).
   //nMax:    Limita o número de linhas (GetDados). (Default: 99)
   //aCordW:    Array com quatro elementos numéricos, correspondendo às coordenadas linha superior, coluna esquerda, linha interior e coluna direita, definindo a área de tela a ser usada. (Default: Área de dados livre)
   //lDelGetD:    Determina se as linhas podem ser deletadas ou não (GetDados) (Default: .T.)
   //lMaximized:    Indica se a janela será maximizada.
   //aButtons:    Array com os botões a serem adicionados à EnchoiceBar.
   //
   //Modelo2(cTitulo, aCabec, aRodape, aGD, nOp, cLineOk, cAllOk, aGetsGD, bF4, cIniCpos, nMax, aCordW, lDelGetD, lMaximized, aButtons)
   //*/
   //Testa se PE foi chamado na Alteração de contratos para mudar opção do Modelo2
   If nOpc == 9
      nOpce := 2
   Else
      nOpce := 4
   EndIf
   lRetMod2 := Modelo2(cCadastro,aCab,aRodpe,aCoordGet,nOpce,cLinok,cTudoOk,       ,    ,         ,  nLinhas   ,        ,        , .F./*Maximizado*/ , aButtons)
   //Se confirmado
   If lRetMod2
      //Se opção for alteração
      If nOpce == 4
         Processa({||Altdados()},cCadastro,"Alterando os dados, aguarde...")
      EndIf
   Else
      RollbackSx8()
   EndIf
Return
//******************************************
Static Function CriaHeader()
   aHeader:= {}
   aCpoEnchoice := {}
   aAltEnchoice :={}
   dbselectarea("SX3")
   dbsetorder(2)  // campo
   dbseek("CNC_CLIENT")
   aAdd(aHeader,{trim( SX3->X3_titulo),;
   SX3->X3_campo,;
   SX3->X3_picture,;
   SX3->X3_tamanho,;
   SX3->X3_decimal,;
   ""  /*SX3->X3_valid*/,;
   SX3->X3_usado,;
   SX3->X3_tipo,;
   SX3->X3_arquivo,;
   SX3->X3_context})
   dbseek("CNC_LOJACL")
   aAdd(aHeader,{trim( SX3->X3_titulo),;
   SX3->X3_campo,;
   SX3->X3_picture,;
   SX3->X3_tamanho,;
   SX3->X3_decimal,;
   ""  /*SX3->X3_valid*/,;
   SX3->X3_usado,;
   SX3->X3_tipo,;
   SX3->X3_arquivo,;
   SX3->X3_context})
   dbsetorder(1)
   dbseek("SA1")
   While ! eof() .and. SX3->X3_arquivo == "SA1"
      If x3uso(SX3->X3_usado) .and. cnivel >= SX3->X3_nivel
         aAdd(aCpoEnchoice,SX3->X3_campo)
         aAdd(aAltEnchoice,SX3->X3_campo)
      EndIf
      dbskip()
   EndDo
Return
//******************************************
Static function CriaCols(nOpc)
   Local nQtdcpo := 0
   Local i:= 0
   Local nCols := 0
   Local cCliente := ''
   local cQuery
   Local cURev
   local cfilcnc  :=xFilial("CNC")
   //---------------------------------
   // pega a ultima revisao cadastrada no Fornec./Clientes X Contratos.
   cQuery:="SELECT MAX(CNC_REVISA) AS UREV FROM "
   cQuery+=retsqlname("CNC")+" WHERE CNC_FILIAL='"+cfilcnc+"'"
   cQuery+=" AND CNC_NUMERO='"+ cNumContr+"'"
   cQuery+=" AND D_E_L_E_T_<>'*'"
   TCQUERY cQuery NEW ALIAS QCNC
   DBGOTOP()
   cURev:=qcnc->urev                // ultima
   dbclosearea()
   //---------------------------------
   nQtdcpo := len(aHeader)
   aCols:= {}
   aAlt := {}
   dbselectarea("CNC")
   CNC->(dbsetorder(3))  // FILIAL/NUMERO/REVISA/CLIENT/LOJACL antes era ZA2->cod/codcli/lojacli
   If CNC->(msseek( filcnc+ cNumContr+cUrev))
      cCliente := CNC->CNC_CLIENT
      While .Not. CNC->(EOF()) .And. CNC->CNC_FILIAL == filcnc .And. CNC->CNC_NUMERO == cNumContr .and. cnc->cnc_revisa==cURev
         aAdd(aCols,array(nQtdcpo+1))
         nCols++
         For i:= 1 to nQtdcpo
            If aHeader[i,10] <> "V"
               aCols[nCols,i] := Fieldget(Fieldpos(aHeader[i,2]))
            Else
               aCols[nCols,i] := Criavar(aHeader[i,2],.T.)
            EndIf
         Next i
         aCols[nCols,nQtdcpo+1] := .F.
         aAdd(aAlt,Recno())
         dbskip()
      EndDo
   EndIf
Return
//***************************************************
//Criando a função Md2TudOk
//Descrição: Função para validar se a getdados está liberada para gravar os dados conforme o preenchimento
User Function f230ok()
   Local lRet:= .T.
   Local i:=0
   Local nDel :=0
   For i:=1 To len(aCols)
      If aCols[i,len(aHeader)+1]
         nDel++
      EndIf
   Next i
Return(lRet)
//******************************************
User Function f230liok()
   Local lRet := .T.
   LOCAL X
   //Percorre aCols
   For x:=1 to len(aCols)
      //Testa se coluna posicionada esta vazia
      If aCols[n,1] <> Space(6)
         //Testa se a coluna posicionada é igual a alguma outra do aCols
         If aCols[n,1] + aCols[n,2] == aCols[x,1] + aCols[x,2] .And. x <> n .And. aCols[n,3] == .F.
            lRet := .F.
            Alert("O Cliente não pode ser informado mais de uma vez!")
            EXIT
         EndIf
      EndIF
   Next i
Return(lRet)
//******************************************
Static Function Altdados()
   // leef - machado - 01/04/2022
   // rotina alterada para gravar tabelas CNA, CNB, CNC e CN9
   // adequando ao funcionamento e validações da nova CNTA121
   local agarea   :=getarea()
   local cURev    :="001"
   local cPRev    :="002"
   local aRRev    :={}
   //
   aRRev:=geracnc(cNumContr)         // Fornec./Clientes X Contratos. 
   cURev:=aRRev[1]
   cPRev:=aRRev[2]
   //
   geracna(cNumContr, cURev, cPRev)  // Cabeçalho Planilhas Contratos 
   geracnb(cNumContr, cURev, cPRev)  // Itens das Planilhas Contratos 
   geracn9(cNumContr, cURev, cPRev)  // Contratos                     
   geracnf(cNumContr, cURev, cPRev)  // Cronograma Financeiro Contrato
   restarea(agarea)
return
static function geracnc(cNumContr)
   local cfilcnc  :=xFilial("CNC")
   local na       :=0
   local cquery   :=""
   local cURev    :="001"
   local cPRev    :="002"
   local aAux     :={}
   local aCnC     :={}
   //---------------------------------
   // pega a ultima revisao cadastrada no Fornec./Clientes X Contratos.
   cQuery:="SELECT MAX(CNC_REVISA) AS UREV FROM "
   cQuery+=retsqlname("CNC")+" WHERE CNC_FILIAL='"+cfilcnc+"'"
   cQuery+=" AND CNC_NUMERO='"+ cNumContr+"'"
   cQuery+=" AND D_E_L_E_T_<>'*'"
   TCQUERY cQuery NEW ALIAS QCNC
   DBGOTOP()
   cURev:=qcnc->urev                // ultima
   cPRev:=padl(val(cUrev)+1,3,'0')  // proxima
   dbselectarea("QCNC")
   dbclosearea()
   //---------------------------------
   //obtem os dados ja gravados no Fornec./Clientes X Contratos na ultima revisao
   cQuery:="SELECT * FROM "
   cQuery+=retsqlname("CNC")+" WHERE CNC_FILIAL='"+cfilcnc+"'"
   cQuery+=" AND CNC_NUMERO='"+ cNumContr+"'"
   cQuery+=" AND D_E_L_E_T_<>'*'"
   cQuery+=" AND CNC_REVISA='"+cURev+"'"
   TCQUERY cQuery NEW ALIAS QCNC
   DBGOTOP()
   do while !eof()
      aAux:={qcnc->cnc_filial,; // 1
      qcnc->cnc_numero,;        // 2
      qcnc->cnc_codigo,;        // 3
      qcnc->cnc_loja  ,;        // 4
      qcnc->cnc_coded ,;        // 5
      qcnc->cnc_numpr ,;        // 6
      cPRev          ,;        // 7 já carrega com a proxima revisao
      qcnc->cnc_client,;        // 8
      qcnc->cnc_lojacl}         // 9
      aadd(aCNC, aAux)
      dbskip()
   enddo
   dbselectarea("QCNC")
   dbclosearea()
   //---------------------------------
   //compara dados
   for na:=1 to len(acols)
      if ascan(aCnc, {|x| x[8]==acols[na,1] .and. x[9]==acols[na,2]})==0
         aAux:={aCnc[1][1],; // 1
         aCnc[1][2],; // 2
         aCnc[1][3],; // 3
         aCnc[1][4],; // 4
         aCnc[1][5],; // 5
         aCnc[1][6],; // 6
         cPRev     ,; // 7
         aCols[na][1],;  // 8
         aCols[na][2] }  // 9
         aadd(aCNC, aAux)
      endif
   next
   //---------------------------------
   // grava nova revisao na CNC
   dbselectarea("CNC")
   for na:=1 to len(aCnc)
      reclock("CNC",.t.)
      cnc->cnc_filial:=aCnC[na,1]
      cnc->cnc_numero:=aCnC[na,2]
      cnc->cnc_codigo:=aCnC[na,3]
      cnc->cnc_loja  :=aCnC[na,4]
      cnc->cnc_coded :=aCnC[na,5]
      cnc->cnc_numpr :=aCnC[na,6]
      cnc->cnc_revisa:=aCnC[na,7]
      cnc->cnc_client:=aCnC[na,8]
      cnc->cnc_lojacl:=aCnC[na,9]
      msunlock()
   next
return {cURev, cPRev}
static function geracna(cNumContr, cURev, cPRev)
   local cfilcna  :=xFilial("CNA")
   local na       :=0
   local nb       :=0
   local aAux     :={}
   local aCnA     :={}
   local cCampo   :=""
   dbselectarea("CNA")
   dbsetorder(1)  // filial+contra+revisa+numero
   dbseek(cfilcna+cNumContr+cURev)
   do while !eof() .and. cNumContr==cna->cna_contra .and. cna->cna_revisa==cURev
      aAux:={}
      for na:=1 to fcount()
         cCampo:=fieldname(na)
         if cCampo=="CNA_REVISA"
            aadd(aAux, cPRev)
         else
            aadd(aAux, fieldget(na))
         endif
      next
      aadd(aCNA, aAux)
      dbskip()
   enddo
   for na:=1 to len(aCNA)
      reclock("CNA", .t.)
      for nb:=1 to len(aCna[na])
         fieldput(nb, acna[na,nb])
      next
      msunlock()
   next
return
static function geracnb(cNumContr, cURev, cPRev)
   local cfilcnb  :=xFilial("CNB")
   local na       :=0
   local nb       :=0
   local aAux     :={}
   local aCnB     :={}
   local cCampo   :=""
   dbselectarea("CNB")
   dbsetorder(1)  // filial+contra+revisa+numero
   dbseek(cfilcnb+cNumContr+cURev)
   do while !eof() .and. cNumContr==cnb->cnb_contra .and. cnb->cnb_revisa==cURev
      aAux:={}
      for na:=1 to fcount()
         cCampo:=fieldname(na)
         if cCampo=="CNB_REVISA"
            aadd(aAux, cPRev)
         elseif cCampo=="CNB_DTANIV"
            aadd(aAux, dDatabase)
         else
            aadd(aAux, fieldget(na))
         endif
      next
      aadd(aCNB, aAux)
      dbskip()
   enddo
   for na:=1 to len(aCNB)
      reclock("CNB", .t.)
      for nb:=1 to len(aCnB[na])
         fieldput(nb, aCnB[na,nb])
      next
      msunlock()
   next
return
static function geracn9(cNumContr, cURev, cPRev)
   local cfilcn9  :=xFilial("CN9")
   local na       :=0
   local nb       :=0
   local aAux     :={}
   local acn9     :={}
   local cCampo   :=""
   dbselectarea("CN9")
   dbsetorder(1)  // filial+contra+revisa+numero
   dbseek(cfilcn9+cNumContr+cURev)
   do while !eof() .and. cNumContr==cn9->cn9_numero .and. cn9->cn9_revisa==cURev
      aAux:={}
      for na:=1 to fcount()
         cCampo:=fieldname(na)
         if cCampo=="CN9_REVISA"
            aadd(aAux, cPRev)
         elseif cCampo=="CN9_TIPREV"
            aadd(aAux, "007")
         elseif cCampo=="CN9_REVATU"
            aadd(aAux, "")
         elseif cCampo=="CN9_DTREV"
            aadd(aAux, dDatabase)
         elseif cCampo=="CN9_SITUAC"
            aadd(aAux, "05")
         else
            aadd(aAux, fieldget(na))
         endif
      next
      // despois de copiar os campos, acerta as revisoes no registro atual
      reclock("CN9", .f.)
      cn9->cn9_revatu:=cPRev
      cn9->cn9_situac:="10"
      msunlock()
      aadd(acn9, aAux)
      dbskip()
   enddo
   for na:=1 to len(acn9)
      reclock("CN9", .t.)
      for nb:=1 to len(acn9[na])
         fieldput(nb, acn9[na,nb])
      next
      msunlock()
   next
return
static function geracnf(cNumContr, cURev, cPRev)
   local cfilcnf  :=xFilial("CNF")
   local na       :=0
   local nb       :=0
   local aAux     :={}
   local acnf     :={}
   local cCampo   :=""
   dbselectarea("CNF")
   dbsetorder(2)  // filial+contra+revisa+numero+compet
   dbseek(cfilcnf+cNumContr+cURev)
   do while !eof() .and. cNumContr==cnf->cnf_numero .and. cnf->cnf_revisa==cURev
      aAux:={}
      for na:=1 to fcount()
         cCampo:=fieldname(na)
         if cCampo=="CNF_REVISA"
            aadd(aAux, cPRev)
         else
            aadd(aAux, fieldget(na))
         endif
      next
      aadd(acnf, aAux)
      dbskip()
   enddo
   for na:=1 to len(acnf)
      reclock("CNF", .t.)
      for nb:=1 to len(acnf[na])
         fieldput(nb, acnf[na,nb])
      next
      msunlock()
   next
return
//******************************************
