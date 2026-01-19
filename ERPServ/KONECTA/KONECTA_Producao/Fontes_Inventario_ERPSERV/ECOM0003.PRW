/*
 *******************************************************************************
 Fonte       : ECOM0003.PRW
 Tipo        : Função
 Criado por  : William Campana
 Criado em   : 18/11/2024
 Descrição   : Desenvolvimento inicial.
               Relatório Dados Solicitação / Pedido / Aprovação / Doc Entrada
 Ticket      : #36485               
 *******************************************************************************
*/

#include "protheus.ch"
#include "topConn.ch"

static _PROGRAM   := "ECOM0003"
static _LEFT      := 1
static _CENTER    := 2
static _RIGHT     := 3
static _GENERAL   := 1
static _NUMBER    := 2
static _MONETARIO := 3
static _DATETIME  := 4


/*/{Protheus.doc} ECOM0003
Chamada principla da função
@type function
@version  1.0
@author william.campana
@since 18/11/2024
/*/
user function ECOM0003()
   local   cReturn     as character
   
   private _aStack     as array
   private _cDirectory as array
   private _cFile      as character
   private _cAlias     as character
   private _cSheet1    as character
   private _cSheet2    as character
   private _cTable1    as character
   private _cTable2    as character
   private _oFwMsExcel as object
   
   cReturn := 'NOK' 

   initialize()
    
   while (cReturn <> 'ESC')
      cReturn := input()
      
      if (cReturn == 'OK')
         exit
      elseIf (cReturn == 'ESC') 
         return
      endIf
   endDo
   
   processa({|| doProccess()}, 'Aguarde', 'Gerando Relatório ...', .f.)
return


/*/{Protheus.doc} initialize
Inicialização
@type function
@version  1.0
@author william.campana
@since 15/11/2024
/*/
static function initialize()
   _aStack     := {}
   _cDirectory := "C:\TEMP\"
   _cFile      := _PROGRAM + ".XML"
   _cAlias     := getNextAlias()
   _cSheet1    := "DADOS COMPRAS"
   _cSheet2    := "PARAMETROS"
   _cTable1    := "Dados de Compras"
   _cTable2    := "Parametros"
   _oFwMsExcel := nil

   if (!existDir(_cDirectory))
      fwMakeDir(_cDirectory)
   else
      if (file(_cDirectory + _cFile))
         fErase(_cDirectory + _cFile)
      endIf
   endIf

   aadd(_aStack, space(fwTamSX3("C1_FILIAL")[1]))  // Cod Filial De
   aadd(_aStack, space(fwTamSX3("C1_FILIAL")[1]))  // Cod Filial Ate
   aadd(_aStack, sToD(space(08)))                  // DT Emissao De
   aadd(_aStack, sToD(space(08)))                  // DT Emissao Ate
   aadd(_aStack, space(fwTamSX3("C1_NUM")[1]))     // Num Solicitacao De
   aadd(_aStack, space(fwTamSX3("C1_NUM")[1]))     // Num Solicitacao Ate
   aadd(_aStack, space(fwTamSX3("C7_NUM")[1]))     // Num Pedido Compra De
   aadd(_aStack, space(fwTamSX3("C7_NUM")[1]))     // Num Pedido Compra Ate
   aadd(_aStack, space(fwTamSX3("C1_FORNECE")[1])) // Cod Fornecedor De
   aadd(_aStack, space(fwTamSX3("C1_LOJA")[1]))    // Cod Loja De
   aadd(_aStack, space(fwTamSX3("C1_FORNECE")[1])) // Cod Fornecedor Ate
   aadd(_aStack, space(fwTamSX3("C1_LOJA")[1]))    // Cod Loja Ate
   aadd(_aStack, _cDirectory + _cFile)             // Diretorio + Nome Arquivo
return

/*/{Protheus.doc} input
Filtro dos dados
@type function
@version  1.0
@author william.campana
@since 15/11/2024
@return character, confirmação da chamada
/*/
static function input()

   // Variáveis do ParamBox   
   local   aParamBox   as array                             // Vetor com as configurações
   local   aReturn     as array                             // Vetor passador por referencia que contém o retorno dos parâmetros
   local   aButtons    as array                             // Vetor com mais botões além dos botões de Ok e Cancel
   local   lCenter     as logical                           // Centralizar a janela
   local   lCanSave    as logical                           // Salvar os dados informados nos parâmetros por perfil
   local   lUserSave   as logical                           // Configuração por usuário
   local   bOK         as block                             // Code block para validar o botão Ok
   local   nPosX       as numeric                           // Se não centralizar janela coordenada X para início
   local   nPosY       as numeric                           // Se não centralizar janela coordenada Y para início
   local   oDlgWizard  as object                            // Utiliza o objeto da janela ativa
   local   cLoad       as character                         // Nome do perfil se caso for carregar
   
   // Outras variáveis
   local   cReturn     as character
   local   cTitle      as character
   local   lOK         as logical
   local   nX          as numeric

   aParamBox  := {}
   aReturn    := {}
   aButtons   := {}
   lCenter    := .t.
   lCanSave   := .t.
   lUserSave  := .t.
   bOK        := {|| .t.}
   nPosX      := nil
   nPosY      := nil
   oDlgWizard := nil
   cLoad      := allTrim(_PROGRAM) + ".pbx"
   
   // Outras variáveis
   cReturn    := "OK"
   cTitle     := "Filtro"
   lOK        := .f.
   nX         := 0

   // Montagem do Vetor para a função ParamBox  (1)MSGet, (2)Combo, (3)Radio, (4)Say+CheckBox, (5)CheckBox, (6)File, (7)Expressao Filtro, (8)MSGet PassWord, (9)Somente Mensagem, (10)Range Busca, (11) Memo
   aadd(aParamBox, {1, "Cod. Filial De",       _aStack[01], "",  "", "",    ".t.", 050, .f.})	
   aadd(aParamBox, {1, "Cod. Filial Ate",      _aStack[02], "",  "", "",    ".t.", 050, .f.})
   aadd(aParamBox, {1, "DT. Emissao De",       _aStack[03], "",  "", "",    ".t.", 050, .f.})	
   aadd(aParamBox, {1, "DT. Emissao Ate",      _aStack[04], "",  "", "",    ".t.", 050, .f.})
   aadd(aParamBox, {1, "Num. Solicitação De",  _aStack[05], "",  "", "SC1", ".t.", 050, .f.})	
   aadd(aParamBox, {1, "Num. Solicitação Ate", _aStack[06], "",  "", "SC1", ".t.", 050, .f.})
   aadd(aParamBox, {1, "Num. Pedido De",       _aStack[07], "",  "", "SC7", ".t.", 050, .f.})	
   aadd(aParamBox, {1, "Num. Pedido Ate",      _aStack[08], "",  "", "SC7", ".t.", 050, .f.})
   aadd(aParamBox, {1, "Cod. Fornecedor De",   _aStack[09], "",  "", "FOR", ".t.", 050, .f.})
   aadd(aParamBox, {1, "Cod. Loja De",         _aStack[10], "",  "", "",    ".t.", 050, .f.})
   aadd(aParamBox, {1, "Cod. Fornecedor Ate",  _aStack[11], "",  "", "FOR", ".t.", 050, .f.})
   aadd(aParamBox, {1, "Cod. Loja Ate",        _aStack[12], "",  "", "",    ".t.", 050, .f.})
   aadd(aParamBox, {1, "Diretorio Destino",    _aStack[13], "",  "", "",    ".f.", 090, .t.})

   lOK := paramBox(aParamBox, cTitle, aReturn, bOK, aButtons, lCenter, nPosX, nPosY, oDlgWizard, cLoad, lCanSave, lUserSave);
   
   if (!lOK)
      cReturn := "ESC"
   else
      for nX := 1 to len(aReturn)
         _aStack[nX] := iif(valType(aReturn[nX]) == "N", cValToChar(aReturn[nX]), aReturn[nX])
      next
   endIf
return (cReturn)


/*/{Protheus.doc} doProccess
Processamento do relatório
@type function
@version  1.0
@author william.campana
@since 15/11/2024
/*/
static function doProccess()
   local aArrData as array

   aArrData := {}

   if (!selectData())
      help(nil, nil, "Registro(s) NÃO Encontrado(s)", nil, "Registro(s) ref Seleção dos filtros NÃO Encontrado(s).", 1, 0, nil, nil, nil, nil, nil, {"Validar Filtro(s) Informado(s)."})
      return
   endIf

   loadStruct(@aArrData)

   initExcel()
   bodyExcel(aArrData)
   paramExcel()
   endExcel()

   closeData()
return


/*/{Protheus.doc} selectData
Seleção dos registros
@type function
@version  1.0
@author william.campana
@since 15/11/2024
@return logical, .t., .f.
/*/
static function selectData()
   local lReturn    as logical
   local cWhereC1   as character
   local cWhereC7   as character

   lReturn  := .f.
   cWhereC1 := getWhereC1()
   cWhereC7 := getWhereC7()

   closeData()

   beginSQL alias _cAlias
      COLUMN C1_DATPRF  AS DATE
      COLUMN C1_EMISSAO AS DATE
      COLUMN C7_EMISSAO AS DATE
      COLUMN C1_XDTAPRO AS DATE
      COLUMN C1_QUANT   AS NUMERIC(12,2)
      COLUMN C1_PRECO   AS NUMERIC(12,2)
      COLUMN C1_TOTAL   AS NUMERIC(12,2)
      COLUMN C7_QUANT   AS NUMERIC(12,2)
      COLUMN C1_QUJE    AS NUMERIC(12,2)
      COLUMN C7_PRECO   AS NUMERIC(12,2)
      COLUMN C7_TOTAL   AS NUMERIC(12,2)
      COLUMN C7_FRETE   AS NUMERIC(12,2)
      COLUMN C7_VLDESC  AS NUMERIC(12,2)

      SELECT DAT.C1_FILIAL,
             DAT.C1_NUM,
             DAT.C1_EMISSAO,
             DAT.C1_DATPRF,
             DAT.C1_OBS,
             DAT.C1_XJUSTIF, 
             DAT.C1_SOLICIT,
             DAT.C1_APROV,
             DAT.C1_NOMAPRO,
             DAT.C1_XDTAPRO,
             DAT.C1_ITEM,
             DAT.C1_PRODUTO,
             DAT.C1_DESCRI,
             DAT.C1_XISOCO,
             DAT.C1_QUANT,
             DAT.C1_PRECO,
             DAT.C1_TOTAL,
             DAT.C7_FILIAL,
             DAT.C7_NUM, 
             DAT.C7_EMISSAO,
             DAT.C7_ITEM, 
             DAT.C7_PRODUTO,
             DAT.C7_DESCRI, 
             DAT.C7_QUANT, 
             DAT.C7_QUJE, 
             DAT.C7_PRECO, 
             DAT.C7_TOTAL, 
             DAT.C7_FRETE, 
             DAT.C7_VLDESC,
             DAT.C7_NUMCOT, 
             DAT.C7_CONAPRO,
             DAT.C7_USER,
             DAT.C7_XFPGTO,
             DAT.E4_CODIGO,
             DAT.E4_DESCRI,
             DAT.CTT_CUSTO,
             DAT.CTT_DESC01,
             DAT.A2_COD,
             DAT.A2_LOJA,
             DAT.A2_NOME,
             SF1.F1_DOC,
             SF1.F1_SERIE
      FROM (
             SELECT SC1.C1_FILIAL,
                    SC1.C1_NUM,
                    SC1.C1_EMISSAO,
                    SC1.C1_DATPRF,
                    SC1.C1_OBS,
                    SC1.C1_XJUSTIF, 
                    SC1.C1_SOLICIT,
                    SC1.C1_APROV,
                    SC1.C1_NOMAPRO,
                    SC1.C1_XDTAPRO,
                    SC1.C1_ITEM,
                    SC1.C1_PRODUTO,
                    SC1.C1_DESCRI,
                    SC1.C1_XISOCO,
                    SC1.C1_QUANT,
                    SC1.C1_PRECO,
                    SC1.C1_TOTAL,
                    SC7.C7_FILIAL,
                    SC7.C7_NUM,
                    SC7.C7_EMISSAO,
                    SC7.C7_ITEM,
                    SC7.C7_PRODUTO,
                    SC7.C7_DESCRI, 
                    SC7.C7_QUANT, 
                    SC7.C7_QUJE, 
                    SC7.C7_PRECO, 
                    SC7.C7_TOTAL, 
                    SC7.C7_FRETE,
                    SC7.C7_VLDESC, 
                    SC7.C7_NUMCOT, 
                    SC7.C7_CONAPRO,
                    SC7.C7_USER,
                    SC7.C7_XFPGTO,
                    SE4.E4_CODIGO,
                    SE4.E4_DESCRI,
                    CTT.CTT_CUSTO,
                    CTT.CTT_DESC01,
                    SA2.A2_COD,
                    SA2.A2_LOJA,
                    SA2.A2_NOME
             FROM      %table:SC1% SC1
             LEFT JOIN %table:SA2% SA2 ON  SA2.A2_FILIAL  = %xFilial:SA2%
                                       AND SA2.A2_COD     = SC1.C1_FORNECE
                                       AND SA2.A2_LOJA    = SC1.C1_LOJA
                                       AND SA2.%notDel%
             LEFT JOIN %table:SC7% SC7 ON  SC7.C7_FILIAL  = SC1.C1_FILIAL
                                       AND SC7.C7_NUMSC   = SC1.C1_NUM
                                       AND SC7.C7_ITEMSC  = SC1.C1_ITEM
                                       AND SC7.%notDel%
             LEFT JOIN %table:SE4% SE4 ON  SE4.E4_FILIAL  = %xFilial:SA4%
                                       AND SE4.E4_CODIGO  = SC7.C7_COND
                                       AND SE4.%notDel%
             LEFT JOIN %table:CTT% CTT ON  CTT.CTT_FILIAL = %xFilial:CTT%
                                       AND CTT.CTT_CUSTO  = SC1.C1_CC
                                       AND CTT.%notDel%
             %exp:cWhereC1%
             AND  SC1.%notDel%

            UNION ALL

             SELECT SC1.C1_FILIAL,
                    SC1.C1_NUM,
                    SC1.C1_EMISSAO,
                    SC1.C1_DATPRF,
                    SC1.C1_OBS,
                    SC1.C1_XJUSTIF, 
                    SC1.C1_SOLICIT,
                    SC1.C1_APROV,
                    SC1.C1_NOMAPRO,
                    SC1.C1_XDTAPRO,
                    SC1.C1_ITEM,
                    SC1.C1_PRODUTO,
                    SC1.C1_DESCRI,
                    SC1.C1_XISOCO,
                    SC1.C1_QUANT,
                    SC1.C1_PRECO,
                    SC1.C1_TOTAL,
                    SC7.C7_FILIAL,
                    SC7.C7_NUM, 
                    SC7.C7_EMISSAO,
                    SC7.C7_ITEM, 
                    SC7.C7_PRODUTO,
                    SC7.C7_DESCRI, 
                    SC7.C7_QUANT, 
                    SC7.C7_QUJE, 
                    SC7.C7_PRECO, 
                    SC7.C7_TOTAL, 
                    SC7.C7_FRETE, 
                    SC7.C7_VLDESC,
                    SC7.C7_NUMCOT, 
                    SC7.C7_CONAPRO,
                    SC7.C7_USER,
                    SC7.C7_XFPGTO,
                    SE4.E4_CODIGO,
                    SE4.E4_DESCRI,
                    CTT.CTT_CUSTO,
                    CTT.CTT_DESC01,
                    SA2.A2_COD,
                    SA2.A2_LOJA,
                    SA2.A2_NOME
             FROM      %table:SC7% SC7
             LEFT JOIN %table:SA2% SA2 ON  SA2.A2_FILIAL  = %xFilial:SA2%
                                       AND SA2.A2_COD     = SC7.C7_FORNECE
                                       AND SA2.A2_LOJA    = SC7.C7_LOJA
                                       AND SA2.%notDel%
             LEFT JOIN %table:SE4% SE4 ON  SE4.E4_FILIAL  = %xFilial:SA4%
                                       AND SE4.E4_CODIGO  = SC7.C7_COND
                                       AND SE4.%notDel%
             LEFT JOIN %table:SC1% SC1 ON  SC1.C1_FILIAL  = SC7.C7_FILIAL
                                       AND SC1.C1_NUM     = SC7.C7_NUMSC
                                       AND SC1.C1_ITEM    = SC7.C7_ITEMSC 
                                       AND SC1.%notDel%
             LEFT JOIN %table:CTT% CTT ON  CTT.CTT_FILIAL = %xFilial:CTT%
                                       AND CTT.CTT_CUSTO  = SC7.C7_CC
                                       AND CTT.%notDel%
             %exp:cWhereC7%  
             AND  SC7.C7_NUMSC = ''
             AND  SC7.%notDel%
      ) DAT
      LEFT JOIN  %table:SD1% SD1 ON  SD1.D1_FILIAL  = DAT.C7_FILIAL
                                 AND SD1.D1_FORNECE = DAT.A2_COD
                                 AND SD1.D1_LOJA    = DAT.A2_LOJA
                                 AND SD1.D1_PEDIDO  = DAT.C7_NUM
                                 AND SD1.D1_ITEMPC  = DAT.C7_ITEM
                                 AND SD1.%notDel%
      LEFT JOIN  %table:SF1% SF1 ON  SF1.F1_FILIAL  = SD1.D1_FILIAL
                                 AND SF1.F1_FORNECE = SD1.D1_FORNECE
                                 AND SF1.F1_LOJA    = SD1.D1_LOJA
                                 AND SF1.F1_DOC     = SD1.D1_DOC
                                 AND SF1.F1_SERIE   = SD1.D1_SERIE
                                 AND SF1.%notDel%
      ORDER BY DAT.C1_FILIAL, DAT.C1_NUM	
   endSQL

   (_cAlias)->(dbGoTop())
   lReturn := !(_cAlias)->(eof())

return (lReturn)


/*/{Protheus.doc} getWhereC1
Recuperar a clausula where para select C1
@type function
@version  1.0
@author william.campana
@since 19/11/2024
@return character, clausula where formatada
/*/
static function getWhereC1()
   local cReturn as character
   local cDe     as character
   local cAte    as character

   cReturn := "%"
   cReturn += "WHERE 1 = 1 "

   cDe     := _aStack[01]
   cAte    := iif(empty(_aStack[02]), replicate("Z", fwTamSX3("C1_FILIAL")[1]), _aStack[02])
   cReturn += "AND SC1.C1_FILIAL  BETWEEN '"  + cDe + "' AND '" + cAte + "' "

   cDe     := iif(empty(_aStack[03]), "19000101", dToS(_aStack[03]))
   cAte    := iif(empty(_aStack[04]), "25001231", dToS(_aStack[04]))
   cReturn += "AND SC1.C1_EMISSAO BETWEEN '" + cDe + "' AND '" + cAte + "' "

   cDe     := _aStack[05]
   cAte    := iif(empty(_aStack[06]), replicate("Z", fwTamSX3("C1_NUM")[1]), _aStack[06])
   cReturn += "AND SC1.C1_NUM     BETWEEN '"   + cDe + "' AND '" + cAte + "' "

   cDe     := _aStack[07]
   cAte    := iif(empty(_aStack[08]), replicate("Z", fwTamSX3("C7_NUM")[1]), _aStack[08])
   cReturn += "AND SC7.C7_NUM     BETWEEN '"   + cDe + "' AND '" + cAte + "' "

   cDe     := _aStack[09]
   cAte    := iif(empty(_aStack[11]), replicate("Z", fwTamSX3("C1_FORNECE")[1]), _aStack[11])
   cReturn += "AND SC1.C1_FORNECE BETWEEN '"  + cDe + "' AND '" + cAte + "' "

   cDe     := _aStack[10]
   cAte    := iif(empty(_aStack[12]), replicate("Z", fwTamSX3("C1_LOJA")[1]), _aStack[12])
   cReturn += "AND SC1.C1_LOJA    BETWEEN '"  + cDe + "' AND '" + cAte + "'"

   cReturn += "%"
return (cReturn)


/*/{Protheus.doc} getWhereC7
Recuperar a clausula where para select C7
@type function
@version  1.0
@author william.campana
@since 19/11/2024
@return character, clausula where formatada
/*/
static function getWhereC7()
   local cReturn as character
   local cDe     as character
   local cAte    as character

   cReturn := "%"
   cReturn += "WHERE 1 = 1 "

   cDe     := _aStack[01]
   cAte    := iif(empty(_aStack[02]), replicate("Z", fwTamSX3("C7_FILIAL")[1]), _aStack[02])
   cReturn += "AND SC7.C7_FILIAL  BETWEEN '"  + cDe + "' AND '" + cAte + "' "

   cDe     := iif(empty(_aStack[03]), "19000101", dToS(_aStack[03]))
   cAte    := iif(empty(_aStack[04]), "25001231", dToS(_aStack[04]))
   cReturn += "AND SC7.C7_EMISSAO BETWEEN '" + cDe + "' AND '" + cAte + "' "

   cDe     := _aStack[07]
   cAte    := iif(empty(_aStack[08]), replicate("Z", fwTamSX3("C7_NUM")[1]), _aStack[08])
   cReturn += "AND SC7.C7_NUM     BETWEEN '"   + cDe + "' AND '" + cAte + "' "

   cDe     := _aStack[09]
   cAte    := iif(empty(_aStack[11]), replicate("Z", fwTamSX3("C7_FORNECE")[1]), _aStack[11])
   cReturn += "AND SC7.C7_FORNECE BETWEEN '"  + cDe + "' AND '" + cAte + "' "

   cDe     := _aStack[10]
   cAte    := iif(empty(_aStack[12]), replicate("Z", fwTamSX3("C7_LOJA")[1]), _aStack[12])
   cReturn += "AND SC7.C7_LOJA    BETWEEN '"  + cDe + "' AND '" + cAte + "'"

   cReturn += "%"
return (cReturn)


/*/{Protheus.doc} loadStruct
Carregar dados no array para geração excel
@type function
@version  1.0
@author william.campana
@since 15/11/2024
@param aArrData, array, array que será carregado com os dados para geração excel
/*/
static function loadStruct(aArrData as array)
   local aData     as array
   local aDataApro as array
   local aFilialC1 as array
   local aFilialC7 as array

   default aArrData := {}

   aData     := {}
   aFilialC1 := {}
   aFilialC7 := {}

   (_cAlias)->(dbGoTop())
   while (!(_cAlias)->(eof()))
      aData     := {}
      aDataApro := getDataApro((_cAlias)->(C7_FILIAL), (_cAlias)->(C7_NUM))

      fInfo(@aFilialC1, (_cAlias)->(C1_FILIAL))
      fInfo(@aFilialC7, (_cAlias)->(C7_FILIAL))

      aadd(aData, allTrim((_cAlias)->(C1_FILIAL)))
      aadd(aData, allTrim(aFilialC1[01]))
      aadd(aData, allTrim((_cAlias)->(C1_NUM)))
      aadd(aData, dToC((_cAlias)->(C1_EMISSAO)))
      aadd(aData, dToC((_cAlias)->(C1_DATPRF)))
      aadd(aData, allTrim((_cAlias)->(CTT_CUSTO)))
      aadd(aData, allTrim((_cAlias)->(CTT_DESC01)))
      aadd(aData, allTrim((_cAlias)->(C1_OBS)))
      aadd(aData, allTrim((_cAlias)->(C1_XJUSTIF)))
      aadd(aData, allTrim((_cAlias)->(C1_SOLICIT)))
      aadd(aData, allTrim((_cAlias)->(C1_APROV)))
      aadd(aData, allTrim((_cAlias)->(C1_NOMAPRO)))
      aadd(aData, dToC((_cAlias)->(C1_XDTAPRO)))
      aadd(aData, allTrim((_cAlias)->(C1_ITEM)))
      aadd(aData, allTrim((_cAlias)->(C1_PRODUTO)))
      aadd(aData, allTrim((_cAlias)->(C1_DESCRI)))
      aadd(aData, allTrim((_cAlias)->(C1_XISOCO)))
      aadd(aData, (_cAlias)->(C1_QUANT))
      aadd(aData, (_cAlias)->(C1_PRECO))
      aadd(aData, (_cAlias)->(C1_TOTAL))
      aadd(aData, allTrim((_cAlias)->(C7_FILIAL)))
      aadd(aData, allTrim(aFilialC7[01]))
      aadd(aData, allTrim((_cAlias)->(C7_NUM)))
      aadd(aData, allTrim((_cAlias)->(A2_COD)))
      aadd(aData, allTrim((_cAlias)->(A2_LOJA)))
      aadd(aData, allTrim((_cAlias)->(A2_NOME)))
      aadd(aData, allTrim(usrRetName((_cAlias)->(C7_USER))))
      aadd(aData, allTrim((_cAlias)->(C7_XFPGTO)))
      aadd(aData, allTrim((_cAlias)->(E4_CODIGO)))
      aadd(aData, allTrim((_cAlias)->(E4_DESCRI)))
      aadd(aData, allTrim((_cAlias)->(C7_ITEM)))
      aadd(aData, allTrim((_cAlias)->(C7_PRODUTO)))
      aadd(aData, allTrim((_cAlias)->(C7_DESCRI)))
      aadd(aData, (_cAlias)->(C7_QUANT))
      aadd(aData, (_cAlias)->(C7_QUJE))
      aadd(aData, (_cAlias)->(C7_PRECO))
      aadd(aData, (_cAlias)->(C7_TOTAL))
      aadd(aData, (_cAlias)->(C7_VLDESC))
      aadd(aData, (_cAlias)->(C7_TOTAL) - (_cAlias)->(C7_VLDESC))
      aadd(aData, (_cAlias)->(C7_FRETE))
      aadd(aData, allTrim((_cAlias)->(C7_NUMCOT)))
      aadd(aData, allTrim(aDataApro[01][01]))
      aadd(aData, allTrim(aDataApro[01][02]))
      aadd(aData, dToC(aDataApro[01][03]))
      aadd(aData, allTrim(aDataApro[02][01]))
      aadd(aData, allTrim(aDataApro[02][02]))
      aadd(aData, dToC(aDataApro[02][03]))
      aadd(aData, allTrim((_cAlias)->(F1_DOC)))
      aadd(aData, allTrim((_cAlias)->(F1_SERIE)))

      aadd(aArrData, aData)

      (_cAlias)->(dbSkip())
   endDo
return


/*/{Protheus.doc} initExcel
Preparar planilha excel
@type function
@version  1.0
@author william.campana
@since 19/11/2024
/*/
static function initExcel()
   
   _oFwMsExcel := fwMSExcel():new()
   _oFwMsExcel:addWorkSheet(_cSheet1)
   _oFwMsExcel:addWorkSheet(_cSheet2)
   _oFwMsExcel:addTable(_cSheet1, _cTable1)
   _oFwMsExcel:addTable(_cSheet2, _cTable2)

   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Cód. Filial Solicitação",        _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Nome Filial Solicitação",        _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "NR. Solicitação",                _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "DT. Emissão",                    _CENTER, _DATETIME,  .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "DT. Necessidade",                _CENTER, _DATETIME,  .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Cód. Centro Custo",              _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Desc. Centro Custo",             _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Observação Solicitação",         _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Justificativa Solicitação",      _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Nome Solicitante",               _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Aprovação Solicitação",          _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Nome Aprovador Solicitação",     _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "DT. Aprov/Rej/Bloq Solicitação", _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Cód. Item Solicitação",          _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Cód. Produto Solicitação",       _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Desc. Produto Solicitação",      _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "NR. Isoco",                      _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "QT. Item Solicitação",           _RIGHT,  _NUMBER,    .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Cód. Filial Pedido",             _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Nome Filial Pedido",             _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "NR. Pedido Compra",              _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Cód. Fornecedor",                _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Cód. Loja",                      _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Nome Fornecedor",                _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Nome Comprador",                 _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Forma de Pagamento",             _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Desc. Condição Pagamento",       _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Cód. Item Pedido",               _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Cód. Produto Pedido",            _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Desc. Produto Pedido",           _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "QT. Item Pedido",                _RIGHT,  _NUMBER,    .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "QT. Entregue Pedido",            _RIGHT,  _NUMBER,    .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "VL. Unitário Pedido",            _RIGHT,  _MONETARIO, .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "VL. Total Bruto Pedido",         _RIGHT,  _MONETARIO, .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "VL. Desconto Pedido",            _RIGHT,  _MONETARIO, .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "VL. Total Liquido Pedido",       _RIGHT,  _MONETARIO, .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "VL. Frete Pedido",               _RIGHT,  _MONETARIO, .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "NR. Cotação",                    _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Nome Aprovador Área",            _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "DT. Liberação Área",             _CENTER, _DATETIME,  .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Nome Aprovador CFO",             _LEFT,   _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "DT. Liberação CFO",              _CENTER, _DATETIME,  .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "NR. Nota Fiscal Entrada",        _CENTER, _GENERAL,   .f.)
   _oFwMsExcel:addColumn(_cSheet1, _cTable1, "Serie Nota Fiscal Entrada",      _CENTER, _GENERAL,   .f.)
return


/*/{Protheus.doc} bodyExcel
Gravar dados corpo planilha
@type function
@version  1.0
@author william.campana
@since 15/11/2024
@param aArrData, array, array contendo dados a serem impressos
/*/
static function bodyExcel(aArrData as array)
   local aData as array
   local nX    as numeric

   nX := 0

   for nX := 1 to len(aArrData)
      aData := {}      

      aadd(aData, {aArrData[nX][01], ;   // codigo filial solicitacao
                   aArrData[nX][02], ;   // nome filial solicitacao
                   aArrData[nX][03], ;   // numero solicitacao
                   aArrData[nX][04], ;   // data emissao
                   aArrData[nX][05], ;   // data necessidade
                   aArrData[nX][06], ;   // codigo centro custo
                   aArrData[nX][07], ;   // descricao centro custo
                   aArrData[nX][08], ;   // observacao
                   aArrData[nX][09], ;   // justificativa
                   aArrData[nX][10], ;   // nome solicitante
                   aArrData[nX][11], ;   // aprovacao solicitacao
                   aArrData[nX][12], ;   // nome aprovador solicitacao
                   aArrData[nX][13], ;   // data aprovacao
                   aArrData[nX][14], ;   // codigo item solicitacao
                   aArrData[nX][15], ;   // codigo produto solicitacao
                   aArrData[nX][16], ;   // descricao produto solicitacao
                   aArrData[nX][17], ;   // numero do isoco
                   aArrData[nX][18], ;   // quantidade solicitacao
                   aArrData[nX][21], ;   // codigo da filial do pedido compra
                   aArrData[nX][22], ;   // nome da filial pedido de compra
                   aArrData[nX][23], ;   // numero pedido de compra
                   aArrData[nX][24], ;   // codigo fornecedor
                   aArrData[nX][25], ;   // codigo loja
                   aArrData[nX][26], ;   // nome fornecedor
                   aArrData[nX][27], ;   // nome comprador
                   aArrData[nX][28], ;   // forma de pagamento
                   aArrData[nX][30], ;   // descricao condicao pagamento
                   aArrData[nX][31], ;   // codigo item pedido
                   aArrData[nX][32], ;   // codigo produto pedido
                   aArrData[nX][33], ;   // descricao produto pedido
                   aArrData[nX][34], ;   // quantidade item pedido
                   aArrData[nX][35], ;   // quantidade entregue pedido
                   aArrData[nX][36], ;   // preco unitario pedido
                   aArrData[nX][37], ;   // preco total bruto pedido
                   aArrData[nX][38], ;   // valor desconto
                   aArrData[nX][39], ;   // valor total liquido pedido
                   aArrData[nX][40], ;   // preco frete pedido
                   aArrData[nX][41], ;   // numero cotacao 
                   aArrData[nX][43], ;   // nome aprovador
                   aArrData[nX][44], ;   // data liberacao
                   aArrData[nX][46], ;   // nome aprovador
                   aArrData[nX][47], ;   // data liberacao
                   aArrData[nX][48], ;   // numero nota fiscal
                   aArrData[nX][49]  ;   // serie nota fiscal
                  })

      _oFwMsExcel:addRow(_cSheet1, _cTable1, aData[1])
   next nX
return


/*/{Protheus.doc} getDataApro
Recuperar dados da aprovação do pedido
@type function
@version  1.0
@author william.campana
@since 21/11/2024
@param cC7Fil, character, codigo da filial do pedido compra
@param cC7Num, character, numero do pedido compra
@return array, array contendo codigo e nome usuário aprovação e data de liberação
/*/
static function getDataApro(cC7Fil as character, cC7Num as character)
   local aReturn   as array
   local cAlias    as character
   local cCodUser  as character
   local cNameUser as character
   local dDTLib    as date

   cAlias  := getNextAlias()
   aReturn := {}

   beginSQL alias cAlias
      COLUMN CR_DATALIB AS DATE

      SELECT CR_USER, CR_USERLIB, CR_DATALIB
      FROM (
            SELECT SCR.CR_USER, SCR.CR_USERLIB, SCR.CR_DATALIB
            FROM   %table:SCR% SCR
            WHERE  1               = 1
            AND    SCR.CR_NUM      = %exp:cC7Num%
            AND    SCR.CR_FILIAL   = %exp:cC7Fil%
            AND    SCR.%notDel%
            ORDER BY CR_NIVEL
           )
      WHERE ROWNUM <= 2
   endSQL

   (cAlias)->(dbGoTop())
   if ((cAlias)->(eof()))
      aadd(aReturn, {"", "", cToD("")})
      aadd(aReturn, {"", "", cToD("")})
   else
      while (!(cAlias)->(eof()))
         cCodUser  := iif(empty((cAlias)->(CR_USERLIB)), (cAlias)->(CR_USER), (cAlias)->(CR_USERLIB))
         cNameUser := usrRetName(cCodUser)
         dDTLib    := (cAlias)->(CR_DATALIB)

         aadd(aReturn, {cCodUser, cNameUser, dDTLib})
   
         (cAlias)->(dbSkip())
      endDo

      if (len(aReturn) == 1)
         aadd(aReturn, {"", "", cToD("")})
      endIf
   endIf

   (cAlias)->(dbCloseArea())
return (aReturn)


// static function getDataApro(cC7Fil as character, cC7Num as character)
//    local aReturn as array
//    local cAlias  as character

//    cAlias  := getNextAlias()
//    aReturn := {}

//    beginSQL alias cAlias
//       COLUMN CR_DATALIB AS DATE

//       SELECT AK_COD, AK_NOME, CR_DATALIB
//       FROM (
//             SELECT SAK.AK_COD, SAK.AK_NOME, SCR.CR_DATALIB
//             FROM      %table:SCR% SCR
//             LEFT JOIN %table:SAK% SAK ON  SAK.AK_FILIAL = %xFilial:SAK%
//                                       AND SAK.AK_COD    = SCR.CR_LIBAPRO
//                                       AND SAK.%notDel%
//             WHERE  1               = 1
//             AND    SCR.CR_LIBAPRO <> ''
//             AND    SCR.CR_STATUS   = '03'
//             AND    SCR.CR_NUM      = %exp:cC7Num%
//             AND    SCR.CR_FILIAL   = %exp:cC7Fil%
//             AND    SCR.%notDel%
//             ORDER BY CR_NIVEL
//            )
//       WHERE ROWNUM <= 2
//    endSQL

//    (cAlias)->(dbGoTop())
//    if ((cAlias)->(eof()))
//       aadd(aReturn, {"", "", cToD("")})
//       aadd(aReturn, {"", "", cToD("")})
//    else
//       while (!(cAlias)->(eof()))
//          aadd(aReturn, {(cAlias)->(AK_COD), (cAlias)->(AK_NOME), (cAlias)->(CR_DATALIB)})
   
//          (cAlias)->(dbSkip())
//       endDo

//       if (len(aReturn) == 1)
//          aadd(aReturn, {"", "", cToD("")})
//       endIf
//    endIf

//    (cAlias)->(dbCloseArea())
// return (aReturn)



/*/{Protheus.doc} paramExcel  
Parâmetros utlizados
@type function
@version  1.0
@author william.campana
@since 15/11/2024
/*/
static function paramExcel()
   _oFwMsExcel:addColumn(_cSheet2, _cTable2, "Descrição",  _CENTER,  _GENERAL, .f.)
   _oFwMsExcel:addColumn(_cSheet2, _cTable2, "Conteúdo",   _CENTER,  _GENERAL, .f.)

   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"Cod. Filial De",         _aStack[1]})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"Cod. Filial Ate",        _aStack[2]})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"DT. Emissao De",         dToC(_aStack[3])})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"DT. Emissao Ate",        dToC(_aStack[4])})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"Num. Solicitacao De",    _aStack[05]})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"Num. Solicitacao Ate",   _aStack[06]})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"Num. Pedido Compra De",  _aStack[07]})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"Num. Pedido Compra Ate", _aStack[08]})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"Cod. Fornecedor De",     _aStack[09]})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"Cod. Loja De",           _aStack[10]})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"Cod. Fornecedor Ate",    _aStack[11]})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"Cod. Loja Ate",          _aStack[12]})
   _oFwMsExcel:addRow(_cSheet2, _cTable2, {"Diretório Arquivo",      _aStack[13]})
return


/*/{Protheus.doc} endExcel
Finalizar gravação planilha e abrir excel
@type function
@version  1.0
@author william.campana
@since 15/11/2024
/*/
static function endExcel()
   local oExcel as object
   
   oExcel := nil
   _oFwMsExcel:activate()
   _oFwMsExcel:getXMLFile(_cDirectory + _cFile)

   //Abrindo o excel e abrindo o arquivo xml
   oExcel := msExcel():new()                    // Abre uma nova conexão com Excel
   oExcel:workBooks:open(_cDirectory + _cFile)  // Abre uma planilha
   oExcel:setVisible(.t.)                       // Visualiza a planilha
   oExcel:destroy()                             // Encerra o processo do gerenciador de tarefas
return


/*/{Protheus.doc} closeData
Fechar Query
@type function
@version  1.0
@author william.campana
@since 18/11/2024
/*/
static function closeData()
   if (select(_cAlias) <> 0)
      dbSelectArea(_cAlias)
      (_cAlias)->(dbCloseArea())
   endIf
return
