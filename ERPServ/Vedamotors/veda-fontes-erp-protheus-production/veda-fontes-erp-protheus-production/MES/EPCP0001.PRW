/*
 ****************************************************************************
 Fonte       : EPCP0001.PRW
 Tipo        : Função
 Criado Por  : William Campana
 Criado Em   : 30/11/2024
 Descrição   : Rotina para integração da Ordem de Produção para sistema Syneco
  ****************************************************************************
*/


#include "totvs.ch"
#include "topConn.ch"
#include "tbiConn.ch"

#define   __IMPORT  1
#define   __UPDATE  2
#define   __DELETE  3
#define   __SUCCESS "S"
#define   __ERROR   "E"
#define   __PROGRAM "EPCP0001"


/*/{Protheus.doc} EPCP0001
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 30/11/2024
/*/
user function EPCP0001(cC2Num as character)
   local   aArea     as array

   private _cAlias   as character
   private _cHost    as character
   private _cPath    as character
   private _dC2Emiss as date

   default cC2Num := ""

   aArea := fwGetArea()

   init()
   doProcess(cC2Num)

   fwRestArea(aArea)
return


/*/{Protheus.doc} init
Inicialização
@type function
@version  1.0
@author william.campana
@since 30/11/2024
/*/
static function init()
   _cAlias   := getNextAlias()
   _cHost    := getMV("ES_HOSTSYN", .f., "http://192.168.0.9:9141")
   _cPath    := getMV("ES_PATHADD", .f., "/api/Gateway/run/addOrders")
   _dC2Emiss := getMV("ES_INITSYN", .f., date())   
return


/*/{Protheus.doc} doProcess
Processamento 
@type function
@version  1.0
@author william.campana
@since 30/11/2024
/*/
static function doProcess(cC2Num as character)
   closeAlias()

   if (selectData(cC2Num))
      execute()
   endIf

   closeAlias()
return


/*/{Protheus.doc} closeAlias
Fechar alias
@type function
@version  1.0
@author william.campana
@since 30/11/2024
/*/
static function closeAlias()
   if (select(_cAlias) # 0)
      dbSelectArea(_cAlias)
      (_cAlias)->(dbCloseArea())
   endIf
return


/*/{Protheus.doc} selectData
Seleção dos dados
@type function
@version  1.0
@author william.campana
@since 30/11/2024
/*/
static function selectData(cC2Num as character)
   local lReturn as logical
   local cWhere  as character

   lReturn := .t.
   cWhere  := getWhere(cC2Num)
   
   beginSQL alias _cAlias
      SELECT SC2.C2_NUM      AS C2_NUM,         
             SC2.C2_ITEM     AS C2_ITEM,
             SC2.C2_SEQUEN   AS C2_SEQUEN,
             SC2.C2_PRODUTO  AS C2_PRODUTO,
             SC2.C2_DATPRI   AS C2_DATPRI,
             SC2.C2_DATPRF   AS C2_DATPRF,
             SC2.C2_QUANT    AS C2_QUANT,
             SC2.C2_XSTAINT  AS C2_XSTAINT,
             SC2.R_E_C_N_O_  AS C2_RECNO,
             SC2.D_E_L_E_T_  AS C2_DELETE,
             SG2.G2_OPERAC   AS G2_OPERAC,
             SG2.G2_DESCRI   AS G2_DESCRI,
             SG2.G2_RECURSO  AS G2_RECURSO,
             SG2.G2_LOTEPAD  AS G2_LOTEPAD,
             SG2.G2_TEMPAD   AS G2_TEMPAD,
             SG2.G2_SETUP    AS G2_SETUP,
             SB1.B1_DESC     AS B1_DESC,
             SH1.H1_CCUSTO   AS H1_CCUSTO,
             SH4.H4_QTDCAV   AS H4_QTDCAV
      FROM       %table:SC2% SC2
      INNER JOIN %table:SG2% SG2 ON  SG2.G2_FILIAL  = %xFilial:SG2%
                                 AND SG2.G2_CODIGO  = SC2.C2_ROTEIRO
                                 AND SG2.G2_PRODUTO = SC2.C2_PRODUTO
                                 AND SG2.%notDel%
      INNER JOIN %table:SB1% SB1 ON  SB1.B1_FILIAL  = %xFilial:SB1%
                                 AND SB1.B1_COD     = SC2.C2_PRODUTO
                                 AND SB1.%notDel%
      INNER JOIN %table:SH1% SH1 ON  SH1.H1_FILIAL  = %xFilial:SH1%
                                 AND SH1.H1_CODIGO  = SG2.G2_RECURSO
                                 AND SH1.%notDel%
      LEFT  JOIN SH4010 SH4 ON   SH4.H4_FILIAL      = %xFilial:SH4%
                                 AND SH4.H4_CODIGO  = SG2.G2_FERRAM
                                 AND SH4.%notDel%
      %exp:cWhere%
      ORDER BY SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN
   endSQL

   dbSelectArea(_cAlias)
   (_cAlias)->(dbGoTop())

   lReturn := !(_cAlias)->(eof())
return (lReturn)


/*/{Protheus.doc} getWhere
Formatar a clausula where para sql principal
@type function
@version  1.0
@author william.campana
@since 01/12/2024
@return character, string da clausula where formatada
/*/
static function getWhere(cC2Num as character)
   local cReturn as character

   cReturn := "%"

   cReturn += "WHERE 1 = 1 "
   cReturn += iif(empty(cC2Num), "AND SC2.C2_MSEXP = '' ", "AND SC2.C2_NUM = '" + cC2Num + "' ")
   cReturn += "AND SC2.C2_EMISSAO >= '" + dToS(_dC2Emiss) + "' "
   cReturn += "AND SC2.C2_XSTAINT <> 'ERR' "

   cReturn += "%"
return (cReturn)


/*/{Protheus.doc} execute
Executar processamento
@type function
@version  1.0
@author william.campana
@since 30/11/2024
/*/
static function execute()
   local aArrC2Num as array
   local aArrC2OP  as array
   local nX        as numeric
   local cC2Num    as character

   aArrC2Num := getIDOP()
   aArrC2OP  := {}
   cC2Num    := ""

   for nX := 1 to len(aArrC2Num)
      aArrC2OP := {}

      cC2Num   := aArrC2Num[nX]
      cJSonOP  := getJSonOP(cC2Num, @aArrC2OP)

      sendPost(cJSonOP, aArrC2OP)
   next nX
return


/*/{Protheus.doc} getIDOP
Recuperar em um array somente o numero de cada OP
@type function
@version  1.0
@author william.campana
@since 30/11/2024
@return array, array contendo o numero de cada OP
/*/
static function getIDOP()
   local aReturn as array
   local cC2Num  as character

   aReturn := {}

   (_cAlias)->(dbGoTop())
   while (!(_cAlias)->(eof()))
      cC2Num := (_cAlias)->(C2_NUM)

      if (aScan(aReturn, {|x| x == cC2Num}) == 0)
         aadd(aReturn, cC2Num)
      endIf    

      (_cAlias)->(dbSkip())
   endDo
return (aReturn)


/*/{Protheus.doc} getJSonOP
Recuperar string JSon da OP passada como parametro
@type function
@version  1.0
@author william.campana
@since 30/11/2024
@param cC2Num, character, numero da ordem de producao
@param aArrC2OP, array, array de retorno contando numero da OP (completo) e o recno
@return character, string do json formatado
/*/
static function getJSonOP(cC2Num as character, aArrC2OP as array)
   local cReturn  as character
   local cFilter  as character
   local cC2OP    as character
   local nC2Recno as numeric
   local aJSon    as array
   local oJSon    as object
   local oJSonOP  as object

   cReturn := ""
   cFilter := "C2_NUM = '" + cC2Num + "'"
   aJSon   := {}
   oJSon   := nil
   oJSonOP := nil

   (_cAlias)->(dbClearFilter())
   (_cAlias)->(dbSetFilter({|| &(cFilter)}, cFilter))
   (_cAlias)->(dbGoTop())

   while (!(_cAlias)->(eof()))
      oJSon                := jSonObject():new()

      oJSon["op"]          := (_cAlias)->(C2_NUM) + (_cAlias)->(C2_ITEM) + (_cAlias)->(C2_SEQUEN)
      oJSon["oper"]        := allTrim((_cAlias)->(G2_OPERAC))
      oJSon["seqOper"]     := allTrim((_cAlias)->(G2_OPERAC))
      oJSon["descOper"]    := allTrim((_cAlias)->(G2_DESCRI))
      oJSon["prodAux1"]    := ""
      oJSon["prodAux2"]    := ""
      oJSon["prodAux3"]    := ""
      oJSon["prodAux4"]    := ""
      oJSon["codPeca"]     := allTrim((_cAlias)->(C2_PRODUTO))
      oJSon["descPeca"]    := allTrim((_cAlias)->(B1_DESC))
      oJSon["maq"]         := allTrim((_cAlias)->(G2_RECURSO))
      oJSon["centroCusto"] := allTrim((_cAlias)->(H1_CCUSTO))
      oJSon["planDtIni"]   := (_cAlias)->(C2_DATPRI)
      oJSon["planHrIni"]   := ""
      oJSon["planDtFim"]   := (_cAlias)->(C2_DATPRF)
      oJSon["planHrFim"]   := ""
      oJSon["planQty"]     := replace(cValToChar((_cAlias)->(C2_QUANT)),   ",", ".")
      oJSon["cycleQty"]    := replace(cValToChar(getCycleQt()), ",", ".")  //replace(cValToChar((_cAlias)->(G2_LOTEPAD)), ",", ".")
      oJSon["cycleTime"]   := replace(cValToChar(getCycleTm()), ",", ".")  //replace(cValToChar((_cAlias)->(G2_TEMPAD)),  ",", ".")  // EM MINUTOS EX: 80 = 80 MINUTOS
      oJSon["PlanTmSetup"] := replace(cValToChar((_cAlias)->(G2_SETUP)),   ",", ".")  // EM MINUTOS 
      oJSon["acao"]        := iif((_cAlias)->(C2_DELETE) == "*", __DELETE, iif(empty((cAlias)->(C2_XSTAINT)), __IMPORT, __UPDATE))

      aadd(aJSon, oJSon)

      cC2OP    := (_cAlias)->(C2_NUM) + (_cAlias)->(C2_ITEM) + (_cAlias)->(C2_SEQUEN)
      nC2Recno := (_cAlias)->(C2_RECNO)

      if (aScan(aArrC2OP, {|x| x[1] == cC2OP}) == 0)
         aadd(aArrC2OP, {cC2OP, nC2Recno})
      endIf    

      (_cAlias)->(dbSkip())
   endDo

   if (!empty(aJSon))
      oJSonOP     := jSonObject():new()
      oJSonOP[""] := aJSon

      cReturn     := oJSonOP:toJSon()
      cReturn     := substr(cReturn, at("[", cReturn), len(cReturn))
      cReturn     := substr(cReturn, 1,                at("]", cReturn))
      cReturn     := fwNoAccent(cReturn)
   endIf

   freeObj(oJSonOP)
   freeObj(oJSon)
return (cReturn)


/*/{Protheus.doc} getCyCleQt
Recuperar a quantidade por ciclo
@type function
@version  1.0
@author william.campana
@since 14/01/2025
@return numeric, tempo por ciclo em minutos
/*/
static function getCycleQt()
   local nReturn as numeric

   nReturn := iif(empty((_cAlias)->(H4_QTDCAV)) .or. (_cAlias)->(H4_QTDCAV) < 1, 1, (_cAlias)->(H4_QTDCAV))
return (nReturn)


/*/{Protheus.doc} getCycleTm
Recuperar o tempo por ciclo
@type function
@version  1.0
@author william.campana
@since 14/01/2025
@return numeric, quantidade por ciclo
/*/
static function getCycleTm()
   local nReturn  as numeric
   local nCicleQt as numeric

   nCicleQt := getCyCleQt()
   nReturn  := (((_cAlias)->(G2_TEMPAD) * 60) / ((_cAlias)->(G2_LOTEPAD) / nCicleQt))
return (nReturn)


/*/{Protheus.doc} sendPost
Realizar o envio para endPoint da Syneco
@type function
@version  1.0
@author william.campana
@since 01/12/2024
@param cJSon, character, string jSon formatada
@param aArrC2OP, array, array contendo numero da op (completa) e o recno
/*/
static function sendPost(cJSon as character, aArrC2OP as array)
   local oRest       as object
   local oJSonResult as object
   local aHeaders    as array
   local cError      as character
   local cResult     as character
   local nStatus     as numeric

   aHeaders    := {"Content-Type: application/json"}
   cError      := ""
   cResult     := ""
   nStatus     := 0
   oJSonResult := jSonObject():new()
   oRest       := fwRest():new(_cHost)

   oRest:setPath(_cPath)
   oRest:setPostParams(cJSon)

   if (oRest:post(aHeaders))
      cError  := ""
      nStatus := httpGetStatus(@cError)
      cResult := fwNoAccent(decodeUTF8(oRest:getResult(), "iso8859-1"))
      cError  := oJSonResult:fromJSon(cResult)  // tenta converter para json o cResult, retornado o erro para cError

      if ((nStatus >= 200) .and. (nStatus <= 299))
         if (!empty(cError))
            updateSC2(aArrC2OP, __ERROR)
            saveLog(aArrC2OP, cError, cJSon, __ERROR)
         else
            if (oJSonResult:getJSonObject("validate"))
               updateSC2(aArrC2OP, __SUCCESS)
               saveLog(aArrC2OP, "OP Integrada com Syneco (" + oRest:getLastError() + ")", oJSonResult:getJSonText("message"), cJSon, __SUCCESS)
            else
               updateSC2(aArrC2OP, __ERROR)
               saveLog(aArrC2OP, oJSonResult:getJSonText("message"), oJSonResult:getJSonText("message"), oJSonResult:getJsonText("data"), __ERROR)
            endIf
         endIf
      else
         updateSC2(aArrC2OP, __ERROR)
         saveLog(aArrC2OP, oJSonResult:getJSonText("message"), oJSonResult:getJSonText("message"), oJSonResult:getJsonText("data"), __ERROR)
      endIf
   else
      updateSC2(aArrC2OP, __ERROR)
      saveLog(aArrC2OP, oRest:getLastError(), oRest:getResult(), cJSon, __ERROR)
   endIf

   freeObj(oRest)
   freeObj(oJSonResult)
return


/*/{Protheus.doc} updateSC2
Atualizar status de envio da tabela SC2 
@type function
@version  1.0
@author william.campana
@since 01/12/2024
@param aArrC2OP, array, array contendo numero da op (completa) e o recno
@param cStatus, character, status
/*/
static function updateSC2(aArrC2OP as array, cStatus as character)
   local nX     as numeric
   local nRecno as numeric

   dbSelectArea("SC2")

   for nX := 1 to len(aArrC2OP)
      nRecno := aArrC2OP[nX][2]
      
      SC2->(dbGoTo(nRecno))
      SC2->(recLock("SC2"), .f.)
         SC2->C2_XSTAINT := cStatus
         SC2->C2_MSEXP   := dToS(date())
      SC2->(msUnlock())
   next nX
return


/*/{Protheus.doc} saveLog
Salvar log da integração
@type function
@version  1.0
@author william.campana
@since 01/12/2024
@param aArrC2OP, array, array contendo numero da op (completo e o recno
@param cDescript, character, descricao do erro
@param cMessage, character, mensagem 
@param cJSonData, character, conteudo dos dados em formato texto
@param cStatus, character, status do log
/*/
static function saveLog(aArrC2OP as array, cDescript as character, cMessage as character, cJSonData as character, cStatus as character)
   //local cStrData  as character
   local oJSonLog  as object
   local nX        as numeric

   //cStrData             := formatData(aJSonData)
   
   for nX := 1 to len(aArrC2OP)
      oJSonLog                := jSonObject():new()
      oJSonLog["company"]     := fwXFilial("ZZ1")
      oJSonLog["id"]          := ""
      oJSonLog["numOP"]       := aArrC2OP[nX][1]
      oJSonLog["dateLog"]     := date()
      oJSonLog["program"]     := __PROGRAM
      oJSonLog["description"] := cDescript
      oJSonLog["message"]     := cMessage
      oJSonLog["json"]        := cJSonData
      oJSonLog["status"]      := cStatus
      oJSonLog["type"]        := "T"      

      U_EPCP0002(oJSonLog)

      freeObj(oJSonLog)
   next nX
return


// /*/{Protheus.doc} formatData
// Formatar em string o array DATA retornado do jSon
// @type function
// @version 1.0  
// @author william.campana
// @since 01/12/2024
// @param aJSonData, array, array de objeto json retornado
// @return character, string formata
// /*/
// static function formatData(aJSonData as array)
//    local cReturn as character
//    local nX      as numeric

//    cReturn := ""

//    if (!empty(aJSonData))
//       for nX := 1 to len(aJSonData)
//          cReturn += "op: "          + aJSonData[nX]["op"]                      + CRLF + ;
//                     "oper: "        + aJSonData[nX]["oper"]                    + CRLF + ;
//                     "seqOper: "     + aJSonData[nX]["seqOper"]                 + CRLF + ;
//                     "descOper: "    + aJSonData[nX]["descOper"]                + CRLF + ;
//                     "prodAux1: "    + aJSonData[nX]["prodAux1"]                + CRLF + ;
//                     "prodAux2: "    + aJSonData[nX]["prodAux2"]                + CRLF + ;
//                     "prodAux3: "    + aJSonData[nX]["prodAux3"]                + CRLF + ;
//                     "prodAux4: "    + aJSonData[nX]["prodAux4"]                + CRLF + ;
//                     "codPeca: "     + aJSonData[nX]["codPeca"]                 + CRLF + ;
//                     "descPeca: "    + aJSonData[nX]["descPeca"]                + CRLF + ;
//                     "maq: "         + aJSonData[nX]["maq"]                     + CRLF + ;
//                     "centroCusto: " + aJSonData[nX]["centroCusto"]             + CRLF + ;
//                     "planDtIni: "   + aJSonData[nX]["planDtIni"]               + CRLF + ;
//                     "planHrIni: "   + aJSonData[nX]["planHrIni"]               + CRLF + ;
//                     "planDtFim: "   + aJSonData[nX]["planDtFim"]               + CRLF + ;
//                     "planHrFim: "   + aJSonData[nX]["planHrFim"]               + CRLF + ;
//                     "planQty: "     + cValToChar(aJSonData[nX]["planQty"])     + CRLF + ;
//                     "cycleQty: "    + cValToChar(aJSonData[nX]["cycleQty"])    + CRLF + ;
//                     "cycleTime: "   + cValToChar(aJSonData[nX]["cycleTime"])   + CRLF + ;
//                     "PlanTmSetup: " + cValToChar(aJSonData[nX]["PlanTmSetup"]) + CRLF + ;
//                     "acao: "        + cValToChar(aJSonData[nX]["acao"])        + CRLF + CRLF
//       next nX
//    endIf
// return (cReturn)
