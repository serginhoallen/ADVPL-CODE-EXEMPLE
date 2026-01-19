/*
 *********************************************************************************************
 Fonte       : ECOM0006.PRW
 Tipo        : Função
 Criado por  : William Campana
 Criado em   : 06/05/2025
 Descrição   : Se foi aprovado, realiza o envio de e-mail para os responsáveis.
               No ponto de entrada MT094END foi adicionado a chamada para este fonte.

 Tipo        : Função
 Criado por  : William Campana
 Criado em   : 08/07/2025
 Descrição   : Atendimento chamado #41469 - Adicao de informacoes no envio do e-mail

 Tipo        : Função
 Criado por  : William Campana
 Criado em   : 17/08/2025
 Descrição   : Atendimento chamado #42463 - Configuração E-mail de Aprovação e Pré Nota
 *********************************************************************************************
*/


#include "totvs.ch"


/*/{Protheus.doc} ECOM0006
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 06/05/2025
@param cC7Filial, character, codigo da filial do pedido de compra
@param cC7Num, character, numero do pedido de compra
@param nOption, numeric, opcao selecionada na aprovacao
/*/
user function ECOM0006(cC7Filial as character, cC7Num as character, nOption as numeric)
   local aArea      as array
   local aAreaSC1   as array
   local aAreaSC7   as array

   aArea      := fwGetArea()
   aAreaSC1   := SC1->(fwGetArea())
   aAreaSC7   := SC7->(fwGetArea())

   sendMail(nOption)

   fwRestArea(aAreaSC7)
   fwRestArea(aAreaSC1)
   fwRestArea(aArea)
return


// /*/{Protheus.doc} isApproved
// Validar se o pedido de compra está aprovado (C7_CONAPRO == 'L')
// @type function
// @version  1.0
// @author william.campana
// @since 06/05/2025
// @param cC7Filial, character, codigo da filial
// @param cC7Num, character, codigo do pedido de compra
// @return logical, .t., .f.
// /*/
// static function isApproved(cC7Filial as character, cC7Num as character)
//    local lReturn as logical

//    lReturn := .f.

//    SC7->(dbSetOrder(1))
//    if (SC7->(msSeek(cC7Filial + cC7Num)))
//       lReturn := SC7->C7_CONAPRO == "L"
//    endIf
// return (lReturn)


/*/{Protheus.doc} sendMail
Preparar e enviar email do pedido de compra
@type function
@version  1.0
@author william.campana
@since 06/05/2025

@history 17/08/2025, william.campana, inclusao do envio de email para quem gerou o pedido quando estiver vazio a solicitacao compra
/*/
static function sendMail(nOption as numeric)
   local aTo        as array
   local aDataSC7   as array
   local cC1XSol    as character
   local cHTML      as character
   local cSubject   as character
   local cMailComp  as character
   local cDSStatus as character
   local nX         as numeric
   local oEMail     as object
  
   aTo      := {}
   aDataSC7 := getDataSC7(SC7->C7_FILIAL, SC7->C7_NUM)
   oEMail   := nil

   if (!(empty(aDataSC7))) 
      cMailComp  := getMV("ES_MAILCIK", .f., "comprasbrasil@grupokonecta.com.br")
      cC1XSol    := getC1Solicit(aDataSC7[1]:getJSonObject("c7_numSC"))
      cDSStatus  := iif(nOption == 1, iif(aDataSC7[1]:getJSonObject("c7_conApro") # "L", "Em Aprovação Alçadas", "Aprovado"), iif(nOption == 6, "Bloqueado", "Rejeitado"))
      cSubject   := cDSStatus + " Pedido de Compra : " + aDataSC7[1]:getJSonObject("c7_num") + "  (" + allTrim(aDataSC7[1]:getJSonObject("m0_nome")) + ")"
      cHTML      := getHTML(aDataSC7, nOption)

      if (empty(aDataSC7[1]:getJSonObject("c7_numSC")))
         aadd(aTo, allTrim(usrRetMail("c7_user")))
      else
         if (cValToChar(nOption) $ "1|5|6")
            if (cValToChar(nOption) $ "5|6" .and. aDataSC7[1]:getJSonObject("c7_conApro") # "L")
               aadd(aTo, allTrim(cMailComp))
               aadd(aTo, allTrim(usrRetMail(cC1XSol)))
            endIf

            if (nOption == 1 .and. aDataSC7[1]:getJSonObject("c7_conApro") == "L")
               aadd(aTo, allTrim(cMailComp))
               aadd(aTo, allTrim(usrRetMail(cC1XSol)))
               aadd(aTo, allTrim(aDataSC7[1]:getJSonObject("a2_email")))
            endIf
         endIf
      endIf

      for nX := 1 to len(aTo)
         if (!empty(aTo[nX]))
            oEMail := tcEMail():new()

            oEMail:setTo(allTrim(aTo[nX]))
            oEMail:setSubject(allTrim(cSubject))
            oEMail:setBody(allTrim(cHTML))
            oEMail:send()
            
            oEMail:destroy(oEMail)     
         endIf
      next nX
   endIf
return


/*/{Protheus.doc} getDataSC7
Recuperar os dados da SC7 para montar e-mail
@type function
@version  1.0
@author william.campana
@since 06/05/2025
@param cC7Filial, character, codigo da filial
@param cC7Num, character, codigo do pedido compra
@return array, array contendo dados do pedido, produto, fornecedor e condicao pagamento

@history 08/07/2025, william.campana, inclusão do campo cnpj   
@history 17/08/2025, william.campana, inclusão do campo c7_user
/*/
static function getDataSC7(cC7Filial as character, cC7Num as character)
   local aReturn as array
   local aFilial as array
   local cAlias  as character
   local oJSon   as object   

   aReturn := {}
   aFilial := {}
   cAlias  := getNextAlias()
   oJSon   := nil

   beginSQL alias cAlias
      COLUMN C7_EMISSAO AS DATE
      COLUMN C7_DATPRF  AS DATE
      COLUMN C7_QUANT   AS NUMERIC(12,2)
      COLUMN C7_PRECO   AS NUMERIC(12,2)
      COLUMN C7_TOTAL   AS NUMERIC(12,2)
      COLUMN C7_VALFRE  AS NUMERIC(12,2)
      COLUMN C7_VLDESC  AS NUMERIC(12,2)
      COLUMN C7_IPI     AS NUMERIC(5,2)

      SELECT SC7.C7_FILIAL, 
             SC7.C7_NUM, 
             SC7.C7_EMISSAO,
             SC7.C7_ITEM, 
             SC7.C7_UM, 
             SC7.C7_QUANT,
             SC7.C7_PRECO, 
             SC7.C7_TOTAL, 
             SC7.C7_VALFRE, 
             SC7.C7_VLDESC, 
             SC7.C7_XISOCO,
             SC7.C7_NUMSC,
             SC7.C7_USER,
             SC7.C7_IPI, 
             SC7.C7_DATPRF,
             SC7.C7_CONAPRO,
             SA2.A2_COD, 
             SA2.A2_LOJA, 
             SA2.A2_NOME,
             SA2.A2_CGC,
             SA2.A2_MUN,
             SA2.A2_EST,
             SA2.A2_EMAIL,
             SB1.B1_COD, 
             SB1.B1_DESC,
             SE4.E4_CODIGO,
             SE4.E4_DESCRI
      FROM       %table:SC7% SC7 
      INNER JOIN %table:SA2% SA2 ON  SA2.A2_FILIAL = %exp:xFilial("SA2")%
                                 AND SA2.A2_COD    = SC7.C7_FORNECE
                                 AND SA2.A2_LOJA   = SC7.C7_LOJA
                                 AND SA2.%notDel%
      INNER JOIN %table:SB1% SB1 ON  SB1.B1_FILIAL = %exp:xFilial("SB1")%
                                 AND SB1.B1_COD    = SC7.C7_PRODUTO
                                 AND SB1.%notDel%
      INNER JOIN %table:SE4% SE4 ON  SE4.E4_FILIAL = %exp:xFilial("SE4")%
                                 AND SE4.E4_CODIGO = SC7.C7_COND
                                 AND SE4.%notDel%
      WHERE 1             = 1
      AND   SC7.C7_FILIAL = %exp:cC7Filial%
      AND   SC7.C7_NUM    = %exp:cC7Num%
      AND   SC7.%notDel%
      ORDER BY SC7.C7_ITEM                                 
   endSQL

   dbSelectArea(cAlias)
   (cAlias)->(dbGoTop())

   fInfo(@aFilial, (cAlias)->(C7_FILIAL))

   while (!(cAlias)->(eof()))
      oJSon               := jSonObject():new()

      oJSon["c7_filial"]  := (cAlias)->(C7_FILIAL)
      oJSon["c7_num"]     := (cAlias)->(C7_NUM)
      oJSon["c7_emissao"] := (cAlias)->(C7_EMISSAO)
      oJSon["c7_item"]    := (cAlias)->(C7_ITEM)
      oJSon["c7_um"]      := (cAlias)->(C7_UM)
      oJSon["c7_quant"]   := (cAlias)->(C7_QUANT)
      oJSon["c7_preco"]   := (cAlias)->(C7_PRECO)
      oJSon["c7_total"]   := (cAlias)->(C7_TOTAL)
      oJSon["c7_frete"]   := (cAlias)->(C7_VALFRE)
      oJSon["c7_vlDesc"]  := (cAlias)->(C7_VLDESC)
      oJSon["c7_xisoco"]  := iif(empty((cAlias)->(C7_XISOCO)), "", cValToChar((cAlias)->(C7_XISOCO)))
      oJSon["c7_numSC"]   := (cAlias)->(C7_NUMSC)
      oJSon["c7_user"]    := (cAlias)->(C7_USER)
      oJSon["c7_ipi"]     := (cAlias)->(C7_IPI)
      oJSon["c7_datPrf"]  := (cAlias)->(C7_DATPRF)
      oJSon["c7_conApro"] := (cAlias)->(C7_CONAPRO)
      oJSon["a2_cod"]     := (cAlias)->(A2_COD)
      oJSon["a2_loja"]    := (cAlias)->(A2_LOJA)
      oJSon["a2_nome"]    := (cAlias)->(A2_NOME)
      oJSon["a2_cnpj"]    := (cAlias)->(A2_CGC)
      oJSon["a2_mun"]     := (cAlias)->(A2_MUN)
      oJSon["a2_est"]     := (cAlias)->(A2_EST)
      oJSon["a2_email"]   := (cAlias)->(A2_EMAIL)
      oJSon["b1_cod"]     := (cAlias)->(B1_COD)
      oJSon["b1_desc"]    := (cAlias)->(B1_DESC)
      oJSon["e4_codigo"]  := (cAlias)->(E4_CODIGO)
      oJSon["e4_descri"]  := (cAlias)->(E4_DESCRI)
      oJSon["m0_nome"]    := aFilial[01]
      oJSon["m0_nomeCom"] := aFilial[03]
      oJSon["m0_endCob"]  := iif(empty(aFilial[04]), "", aFilial[04])
      oJSon["m0_compCob"] := iif(empty(aFilial[14]), "", aFilial[14])
      oJSon["m0_bairCob"] := iif(empty(aFilial[13]), "", aFilial[13])
      oJSon["m0_cepCob"]  := iif(empty(aFilial[07]), "", aFilial[07])
      oJSon["m0_cidCob"]  := iif(empty(aFilial[05]), "", aFilial[05])
      oJSon["m0_estCob"]  := iif(empty(aFilial[06]), "", aFilial[06])
      oJSon["m0_tel"]     := iif(empty(aFilial[10]), "", aFilial[10])
      oJSon["m0_cgc"]     := aFilial[08]
      oJSon["m0_insc"]    := aFilial[09]

      aadd(aReturn, oJSon)      
      freeObj(oJSon)      

      (cAlias)->(dbSkip())
   endDo

   (cAlias)->(dbCloseArea())
return (aReturn)


/*/{Protheus.doc} getC1Solicit
Recuperar usuario solicitante 
@type function
@version  1.0
@author william.campana
@since 06/05/2025
@param cC7NumSC, character, numero da solicitacao de compra
@return character, codigo do solicitante
/*/
static function getC1Solicit(cC7NumSC as character)
   local cReturn  as character
   local aAreaSC1 as array

   aAreaSC1 := SC1->(fwGetArea())
   cReturn  := posicione("SC1", 1, fwXFilial("SC1") + cC7NumSC, "C1_XSOL")

   fwRestArea(aAreaSC1)
return (cReturn)


// /*/{Protheus.doc} getMailA2
// Recuperar e-mail do fornecedor
// @type function
// @version  1.0
// @author william.campana
// @since 06/05/2025
// @param cC7Fornece, character, codigo do fornecedor
// @param cC7Loja, character, codigo da loja
// @return character, e-mail do fornecedor 
// /*/
// static function getMailA2(cC7Fornece as character, cC7Loja as character)
//    local cReturn  as character
//    local aAreaSA2 as array

//    aAreaSA2 := SA2->(fwGetArea())
//    cReturn := posicione("SA2", 1, fwXFilial("SA2") + cC7Fornece + cC7Loja, "A2_EMAIL")

//    fwRestArea(aAreaSA2)
// return (cReturn)


/*/{Protheus.doc} getMailUsr
Recuperar e-mail do usuário 
@type function
@version 1.0 
@author william.campana
@since 06/05/2025
@param cC1XSol   , character, nome do usuário
@return character, e-mail do usuário
/*/
static function getMailUsr(cC1XSol as character)
   local cReturn as character
   local aData   as array

   cReturn := ""
   aData   := {}

   pswOrder(2) // Ordenação por nome
     
   if (pswSeek(cC1XSol, .t.))
      aData   := pswRet(1)
      cReturn := allTrim(aData[1][14])
   endIF
return (cReturn)


/*/{Protheus.doc} getHTML
Montar corpo do e-mail
@type function
@version  1.0
@author william.campana
@since 06/05/2025
@param aData, array, array contendo dados do pedido, fornecedor, produto e condicao pagamento
@return character, corpo do e-mail

@history 27/02/2025, william.campana, alteração de laytou o html de envio.
@history 08/07/2025, william.campana, inclusao do campo cnpj
/*/
static function getHTML(aData as array, nOption as numeric)
   local cReturn    as character
   local cBody      as character
   local cMessage1  as character
   local cMessage2  as character
   local cMessage3  as character
   local cMessage4  as character
   local cMessage5  as character
   local cText      as character
   local nX         as numeric
   local nTotDesc   as numeric
   local nTotFrete  as numeric
   local nVLProduto as numeric

   cMessage1  := "Todas as notas devem ser enviadas ao nfe@konecta.com, sem exceção para evitarmos problemas<br/>com não pagamento."
   cMessage2  := "Na NF tem que estar identificada a informação se é boleto ou deposito em conta, caso seja deposito,<br/>dados da conta."
   cMessage3  := "Data limite de envio, 20 de cada mês, fora isso, deverá ser cancelada para emissão no próximo dia 01."
   cMessage4  := "Mencionar o número do pedido na NF."
   cMessage5  := "O CNPJ emissor da NF deve ser o mesmo informado na proposta."
   cText      := ""
   nTotDesc   := 0
   nTotFrete  := 0
   nVLProduto := 0

   cBody      := '<br/><br/><br/>'

   if (nOption # 1)
      cText := iif(nOption == 6, "PEDIDO BLOQUEADO", "PEDIDO REJEITADO")

      cBody += '<table align="center">'
      cBody += '   <tbody>'
      cBody += '      <tr>'                                                         
      cBody += '         <td class="alinhaCentro negrito textoVermelho" colspan="3">' + cText + '</td>'
      cBody += '      </tr>'
      cBody += '   </tbody>'
      cBody += '</table>'
      cBody += '<br/>'
   endIf

   cBody      += '<table align="center">'
   cBody      += '   <thead>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <th class="alinhaCentro" colspan="3">DADOS DA EMPRESA</th>'
   cBody      += '      </tr>'
   cBody      += '   </thead>'
   cBody      += '   <tbody>'
   cBody      += '      <tr>'
   cBody      += '         <td class="alinhaEsquerda negrito">Nome Empresa</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda negrito">' + allTrim(aData[1]:getJSonObject("m0_nomeCom")) + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">Nome Filial</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">' + allTrim(aData[1]:getJSonObject("m0_nome")) + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">Endereço</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">' + allTrim(aData[1]:getJSonObject("m0_endCob")) + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">Bairro</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">' + allTrim(aData[1]:getJSonObject("m0_bairCob")) + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">Cep</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">' + frmtCep(aData[1]:getJSonObject("m0_cepCob")) + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">Cidade</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">(' + aData[1]:getJSonObject("m0_estCob") + ') ' +  allTrim(aData[1]:getJSonObject("m0_cidCob")) + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">Inscrição CNPJ</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">' + frmtCNPJ(aData[1]:getJSonObject("m0_cgc")) + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">Inscrição Estadual</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">' + aData[1]:getJSonObject("m0_insc") + '</td>'
   cBody      += '      </tr>'
   cBody      += '   </tbody>'
   cBody      += '</table>'
   cBody      += '<br/>'

   cBody      += '<table align="center">'
   cBody      += '   <thead>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <th class="alinhaCentro" colspan="3">DADOS DO PEDIDO</th>'
   cBody      += '      </tr>'
   cBody      += '   </thead>'
   cBody      += '   <tbody>'
   cBody      += '      <tr>'
   cBody      += '         <td class="alinhaEsquerda negrito">NR. Pedido</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda negrito">' + aData[1]:getJSonObject("c7_num") + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">CNPJ Fornecedor</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">' + frmtCNPJ(aData[1]:getJSonObject("a2_cnpj")) + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">Nome Fornecedor</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">' + allTrim(aData[1]:getJSonObject("a2_nome")) + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">Cidade</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">(' + aData[1]:getJSonObject("a2_est") + ') ' +  allTrim(aData[1]:getJSonObject("a2_mun")) + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">DT. Emissão</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">' + dToC(aData[1]:getJSonObject("c7_emissao")) + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">Cond. Pagamento</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">(' + aData[1]:getJSonObject("e4_codigo") + ') ' + aData[1]:getJSonObject("e4_descri") + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">VL. Produtos</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">#VALORPRODUTO#</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">VL. Frete</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">#VALORFRETE#</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">VL. Produto + Frete</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda">#VALORPRODUTOFRETE#</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">VL. Desconto</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda textoVermelho">#VALORDESCONTO#</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <td class="alinhaEsquerda negrito">VL. Negociado</td>'
   cBody      += '         <td class="alinhaCentro">:</td>'
   cBody      += '         <td class="alinhaEsquerda negrito">#VALORNEGOCIADO#</td>'
   cBody      += '      </tr>'
   cBody      += '   </tbody>'
   cBody      += '</table>'
   cBody      += '<br/>'

   cBody      += '<table align="center">'
   cBody      += '   <thead>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <th class="alinhaCentro" colspan="3">OBSERVAÇÕES OBRIGATÓRIAS</th>'
   cBody      += '      </tr>'
   cBody      += '   </thead>'
   cBody      += '   <tbody>'
   cBody      += '      <tr>'
   cBody      += '         <td class="alinhaEsquerda negrito">' + cMessage1 + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'
   cBody      += '         <td class="alinhaEsquerda negrito">' + cMessage2 + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'
   cBody      += '         <td class="alinhaEsquerda negrito">' + cMessage3 + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'
   cBody      += '         <td class="alinhaEsquerda negrito">' + cMessage4 + '</td>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'
   cBody      += '         <td class="alinhaEsquerda negrito">' + cMessage5 + '</td>'
   cBody      += '      </tr>'
   cBody      += '   </tbody>'
   cBody      += '</table>'
   cBody      += '<br/>'

   cBody      += '<table align="center">'
   cBody      += '   <thead>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <th class="alinhaCentro" colspan="09">ITEM(NS) DO PEDIDO</th>'
   cBody      += '      </tr>'
   cBody      += '      <tr>'                                                         
   cBody      += '         <th class="alinhaDireita">NR. Item</th>'
   cBody      += '         <th class="alinhaDireita">Cód. Produto</th>'
   cBody      += '         <th class="alinhaCentro">Descrição Produto</th>'
   cBody      += '         <th class="alinhaCentro">Unidade</th>'
   cBody      += '         <th class="alinhaDireita">QT. Produto</th>'
   cBody      += '         <th class="alinhaDireita">VL. Unitário</th>'
   cBody      += '         <th class="alinhaDireita">VL. Produto</th>'
   //cBody      += '         <th class="alinhaDireita">NR. Isoco</th>'
   cBody      += '         <th class="alinhaDireita">NR. SC</th>'
   cBody      += '         <th class="alinhaCentro">DT. Entrega</th>'
   cBody      += '      </tr>'
   cBody      += '   </thead>'
   cBody      += '   <tbody>'
 
   for nX := 1 to len(aData)
      nTotDesc   += aData[nX]:getJSonObject("c7_vlDesc")
      nTotFrete  += aData[nX]:getJSonObject("c7_frete")
      nVLProduto += aData[nX]:getJSonObject("c7_total")

      cBody      += ' <tr>'
      cBody      += '    <td class="alinhaDireita">'  + aData[nX]:getJSonObject("c7_item")              + '</td>'
      cBody      += '    <td class="alinhaDireita">'  + aData[nX]:getJSonObject("b1_cod")               + '</td>'
      cBody      += '    <td class="alinhaEsquerda">' + aData[nX]:getJSonObject("b1_desc")              + '</td>'
      cBody      += '    <td class="alinhaCentro">'   + aData[nX]:getJSonObject("c7_um")                + '</td>'
      cBody      += '    <td class="alinhaDireita">'  + frmtQtde(aData[nX]:getJSonObject("c7_quant"))   + '</td>'
      cBody      += '    <td class="alinhaDireita">'  + frmtValor(aData[nX]:getJSonObject("c7_preco"))  + '</td>'
      cBody      += '    <td class="alinhaDireita">'  + frmtValor(aData[nX]:getJSonObject("c7_total"))  + '</td>'
      //cBody      += '    <td class="alinhaDireita">'  + aData[nX]:getJSonObject("c7_xisoco")            + '</td>'
      cBody      += '    <td class="alinhaDireita">'  + aData[nX]:getJSonObject("c7_numSC")            + '</td>'
      cBody      += '    <td class="alinhaCentro">'   + dToC(aData[nX]:getJSonObject("c7_datPrf"))      + '</td>'
      cBody      += ' </tr>'
   next nX

   cBody    += '   </tbody>' 
   cBody    += '</table>'    

   cReturn  := U_EGER0001()
   cReturn  := strTran(cReturn, "#CONTEUDO_SUBSTITUIR#", cBody)
   cReturn  := strTran(cReturn, "#MODULO_SUBSTITUIR#",   "COMPRAS")
   cReturn  := strTran(cReturn, "#TITULO_SUBSTITUIR#",   "PEDIDO: " + aData[1]:getJSonObject("c7_num"))

   cReturn  := strTran(cReturn, "#VALORPRODUTO#",      frmtValor(nVLProduto))
   cReturn  := strTran(cReturn, "#VALORFRETE#",        frmtValor(nTotFrete))
   cReturn  := strTran(cReturn, "#VALORPRODUTOFRETE#", frmtValor(nVLProduto + nTotFrete))
   cReturn  := strTran(cReturn, "#VALORDESCONTO#",     frmtValor(nTotDesc))
   cReturn  := strTran(cReturn, "#VALORNEGOCIADO#",    frmtValor(((nVLProduto + nTotFrete) - nTotDesc)))
return (cReturn)   


/*/{Protheus.doc} frmtCNPJ
Formatar CNPJ
@type function
@version  1.0
@author william.campana
@since 06/05/2025
@param cValue, character, numero do cnpj
@return character, valor formatado
/*/
static function frmtCNPJ(cValue as character)
return (transform(cValue, "@R 99.999.999/9999-99"))


/*/{Protheus.doc} frmtCep
Formatar cep
@type function
@version  1.0
@author william.campana
@since 06/05/2025
@param cValue, character, numero do cep
@return character, valor formatado
/*/
static function frmtCep(cValue as character)
return (transform(cValue, "@R 99.999-999"))


/*/{Protheus.doc} frmtQtde
Formatar quantidade
@type function
@version  1.0
@author william.campana
@since 06/05/2025
@param nValue, numeric, valor a ser transformado
@return character, valor formatado 
/*/
static function frmtQtde(nValue as numeric)
return (transform(nValue, "@E 999,999,999,999"))


/*/{Protheus.doc} frmtValor
Formatar valor
@type function
@version  1.0
@author william.campana
@since 06/05/2025
@param nValue, numeric, valor a ser transformado
@return character, valor formatado com ponto e decimal
/*/
static function frmtValor(nValue as numeric)
return (transform(nValue, "@E 999,999,999.99"))
