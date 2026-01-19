//{HT} ================================================================================
//{HT} 000006 = user function infmot(pviagem, pa2ret)
//{HT} 000036 = User Function CtbDef(pLp, pChave)
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
user function infmot(pviagem, pa2ret)
   //=====================================================//
   //NOMEAR: CT5.PRW
   //NOMEFU: idmot
   //INICIO: 27/01/2012
   //APL001: Retorna dados do cadastro de fornecedor vinculado ao motorista do acerto
   //CHM001: Lançamento Padrão 903
   //DEP001:
   //PAR001: pViagem  = codigo da viagem que será pesquisada em DUP
   //PAR002: pA2Ret   = campo de SA2 que será retornado pela função
   //=====================================================//
   local minharea:=getarea()
   if pviagem==NIL .and. pa2ret==NIL
      alert("Exemplo : u_infmot('003301','A2_NOME')")
      return NIL
   endif
   vFilori:=xFilial("SDG")
   // procura viagem nos complementos, para identificar o motorista
   dbselectarea("DUP")
   dbsetorder(1)
   dbseek(xFilial("DUP")+vFilori+pViagem)
   // procura o motorista para identificar o codigo de fornecedor
   dbselectarea("DA4")
   dbsetorder(1)
   dbseek(xfilial("DA4")+dup->dup_codmot)
   r_ret:=posicione("SA2",1,xFilial("SA2")+da4->da4_fornec,pa2ret)
   restarea(minharea)
return r_ret
//******************************************************************//
User Function CtbDef(pLp, pChave)
   //=====================================================//
   //NOMEAR: CT5.PRW
   //NOMEFU: CTBDEF(PLP, PCHA
   //INICIO: Fevereiro/2010
   //APL001: Utilizada no lancamento padrão para definir a conta contabil do centro de custo.
   //APL001: a mascara do centro de custo e a respectiva conta contabil ficam em ZCC.
   //APL001: esta função avalia o tamanho da mascara e verifica se pChave se encaixa nela.
   //APL001: Caso ZCC_CHAVE esteja vazia, é considerada como opção SENAO para abusca.
   //CHM001: Lançamento Padrão
   //DEP001: quais funcoes chama
   //PAR001: pLp   = codigo do lancamento padrao
   //PAR002: pChave= centro de custo avaliado
   //ALT001:
   //=====================================================//
   local Retorno:=""
   local ccArea:=GetArea()
   dbselectarea("ZCC")
   DBSETORDER(1)    // FILIAL+CODLAN+CHAVE
   dbseek(xFilial("ZCC")+plp+alltrim(pchave))  // procura completo
   if found()
      retorno:=zcc->zcc_conta
   else
      // se nenhuma chave se encaixou em pCHave, verifica se existe uma chave em branco
      dbseek(xFilial("ZCC")+plp+space(10))
      if found()
         // se existir, ela é considerada como opção SENAO
         retorno:=zcc->zcc_conta
      endif
   endif
   // nao havendo chave correspondente nem SENAO, o retorno é um string vazio.
   RestArea(ccArea)
return retorno
//******************************************************************//
