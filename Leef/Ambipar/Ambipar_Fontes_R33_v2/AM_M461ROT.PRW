#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

STATIC dDtIni := CTOD(""), dDtFim := CTOD("")

/**********************************************************************************
Funcao      : MA461ROT
Objetivos   : PE na chamada do menu da geração de notas, para que, seja alterada
              a rotina chamada do padrão, para primeiramente validar os pedidos
	  		     selecionados
EOB - Logithink - 02/02/2021
***********************************************************************************/ 
User Function MA461ROT
LOCAL nPRot := 0
Local cFilAgl := GetMV("AM_AGLPVNF",,"")

If !EMPTY(cFilAgl) .AND. ALLTRIM(cFilAnt) $ cFilAgl
   nPRot := ASCAN(aRotina, {|x| UPPER(x[2])=="MA460NOTA"})
   If nPRot > 0
	   aRotina[nPRot,2] := "U_VlPedsMrk"
   EndIf
EndIf

Return Nil


/**********************************************************************************
Funcao      : VlPedsMrk
Objetivos   : Rotina que percorre os PVs selecionados para geração da NF e consiste cada 
              pedido, verificando se ele foi gerado pelo módulo gestão de contratos, a fim
              de procurar se há pedidos similares não faturados e não marcados que possam 
              ser aglurinados na mesma NF, apresentando mensagem de alerta ao usuário.  
EOB - Logithink - 02/02/2021
***********************************************************************************/ 
USER FUNCTION VlPedsMrk(cAlias)
Local cQuery := "", cQuery2 := "", cMsgAviso := "", cEOL := Chr(13) + Chr(10)
Local cMarca := ThisMark()
Local lInverte  := ThisInv()
Local lGerFat   := .T., aPedsMrk := {}, nP := 0, nPedMrk := 0
Local cCabAviso := "Atenção! Foram encontrados os pedidos abaixo com os mesmos dados dos pedidos selecionados para faturamento:" + cEOL

Pergunte("MT461",.F.)
IF TYPE("MV_PAR11") == "D"
   dDtIni := MV_PAR11
   dDtFim := MV_PAR12
EndIf

cQuery := "SELECT DISTINCT C9_FILIAL, C9_PEDIDO, C9_ITEM FROM " + RetSqlName("SC9") + " SC9 "
cQuery += "INNER JOIN " + RetSqlName("SC5") + " SC5 ON C5_FILIAL = C9_FILIAL AND C5_NUM = C9_PEDIDO AND SC5.D_E_L_E_T_ = ' ' "
cQuery += "WHERE C9_NFISCAL = '" + SPACE(LEN(SC9->C9_NFISCAL)) + "' AND "
cQuery += "C9_BLEST = '" + SPACE(LEN(SC9->C9_BLEST)) + "' AND "
cQuery += "C9_BLCRED = '" + SPACE(LEN(SC9->C9_BLCRED)) + "' AND "
cQuery += "C9_DATALIB >= '" + DTOS(dDtIni) + "' AND C9_DATALIB <= '" + DTOS(dDtFim) + "' AND "
cQuery += "C5_MDCONTR <> ' ' " 
IF lInverte
	cQuery += "AND C9_OK <> '" + cMarca + "'"
ELSE
	cQuery += "AND C9_OK = '" + cMarca + "'"
ENDIF
If !Empty(cQryNFS)
   cQuery += " AND " + cQryNFS
EndIf
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QSC9",.F.,.T.)

SC5->(dbSetOrder(1))
QSC9->(dbGotop())
Do While !QSC9->(Eof())
   If ASCAN(aPedsMrk, QSC9->(C9_FILIAL + C9_PEDIDO + C9_ITEM)) == 0
      AADD(aPedsMrk, QSC9->(C9_FILIAL + C9_PEDIDO + C9_ITEM))
      QSC9->(dbSkip())
   EndIf
EndDo

nTFil := LEN(SC5->C5_FILIAL)
nTPed := LEN(SC5->C5_NUM)
FOR nP := 1 TO LEN(aPedsMrk)
   cFilPed := LEFT(aPedsMrk[nP],nTFil)
   cNumPed := SUBSTR(aPedsMrk[nP],nTFil+1, nTPed) 
   If SC5->(dbSeek(cFilPed + cNumPed))
      // Verifica se existem pedidos em aberto do mesmo cliente + cond.pgto + ISS + Prestador + Contrato,
      // para avisar o usuário a possibilidade de aglutinação
      cQuery2:="SELECT C6_FILIAL, C6_NUM, C6_ITEM FROM "+RetSqlName("SC6")+ " SC6 "+ cEOL
      cQuery2+="INNER JOIN "+RetSqlName("SC5")+ " SC5 ON C5_FILIAL = C6_FILIAL AND C5_NUM = C6_NUM "+ cEOL 
      cQuery2+="INNER JOIN "+RetSqlName("SC9")+ " SC9 ON C9_FILIAL = C6_FILIAL AND C9_PEDIDO = C6_NUM AND C9_ITEM = C6_ITEM AND SC9.D_E_L_E_T_ = ' ' "+ cEOL 
      cQuery2+="WHERE C6_FILIAL='"+cFilPed+"' AND C5_CLIENTE='"+SC5->C5_CLIENTE+"' AND C5_LOJACLI="+ cEOL
      cQuery2+="'"+SC5->C5_LOJACLI+"' AND C5_CONDPAG='"+SC5->C5_CONDPAG+"' AND C5_MUNPRES='"+SC5->C5_MUNPRES+"' "+ cEOL
      cQuery2+="AND C5_ESTPRES='"+SC5->C5_ESTPRES+"' AND C5_MDCONTR='"+SC5->C5_MDCONTR+"' AND C5_INCISS="+ cEOL
      cQuery2+="'"+SC5->C5_INCISS+"' AND C5_RECISS='"+SC5->C5_RECISS+"' AND C5_NOTA=' ' AND C5_BLQ = ' ' AND "+ cEOL
	   cQuery2+="C9_DATALIB >= '" + DTOS(dDtIni) + "' AND C9_DATALIB <= '" + DTOS(dDtFim) + "' AND " + cEOL
      cQuery2+="C5_NUM <> '"+cNumPed + "' AND SC6.D_E_L_E_T_ = ' ' AND SC5.D_E_L_E_T_ = ' ' "

      dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery2),"PEDS",.F.,.T.)
      If !PEDS->(Eof())
         Do While !PEDS->(Eof())
            nPedMrk := ASCAN(aPedsMrk, PEDS->(C6_FILIAL + C6_NUM + C6_ITEM ))
            If nPedMrk == 0
               cMsg := "Pedido Selecionado: " + cNumPed + ", Pedido do mesmo contrato encontrado: " + PEDS->C6_NUM
               If AT(cMsg, cMsgAviso) == 0
                  cMsgAviso += "Pedido Selecionado: " + cNumPed + ", Pedido do mesmo contrato encontrado: " + PEDS->C6_NUM + cEOL
               EndIf
            EndIf
            PEDS->(dbSkip())
         Enddo
      EndIf
      PEDS->(dbCloseArea())
   EndIf
Next
If !EMPTY(cMsgAviso)
   cMsgAviso+=cEOL + "Favor selecionar os demais pedidos a fim de aglutinar os pedidos, gerando uma NF"
   cMsgAviso+="por contrato. " 
   lGerFat := MsgInfo(cCabAviso + cEOL + cMsgAviso, "Pedidos para aglutinação")
   lGerFat := .F.
EndIf
QSC9->(dbCloseArea())
IF lGerFat
	Ma460Nota(cAlias)
EndIf
RETURN NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} M460QRY

PE utilizado para executar tela de parâmetro complementar e
realizar filtros específicos.
Trabalha em conjunto com o PE M460FIL.PRW

@author	Joaquim Novaes Junior
@since	19/10/2021
@version P12

/*/
//-------------------------------------------------------------------

USER FUNCTION M460QRY

Local lValida := SuperGetMv("AM_VIDIGNF",.F.,.F.)
Local cQryTpDoc  := ""
Local nCodQry := PARAMIXB[2]

PUBLIC _cTipoNF := ""
PUBLIC _lPed_Integ := .T.

PUBLIC cQryNFS := PARAMIXB[1]

If lValida .And. nCodQry == 1 .AND. FILTRO_INT()//.And. MV_PAR19 > 0

   If _lPed_Integ
      cQryTpDoc := "  AND EXISTS ( SELECT 1 FROM " + RetSQLName("SZD") + " SZD "
      cQryTpDoc += "              JOIN " + RetSQLName("SC5") + " SC5 "
      cQryTpDoc += "              ON  SC5.C5_FILIAL = SZD.ZD_FILIAL "
      cQryTpDoc += "                  AND  SC5.C5_NUM = SZD.ZD_NUM "
      cQryTpDoc += "                  AND SC5.C5_ZZCODIN = SZD.ZD_CODINTE "
      cQryTpDoc += "              WHERE SZD.ZD_FILIAL = SC9.C9_FILIAL "
      cQryTpDoc += "                    AND SZD.ZD_NUM = SC9.C9_PEDIDO "
      cQryTpDoc += "                    AND SZD.ZD_TIPODOC = '" + _cTipoNF + "' "
      cQryTpDoc += "                    AND SZD.D_E_L_E_T_ = ' ' ) "
   Else
      cQryTpDoc += "  AND NOT EXISTS ( SELECT 1 FROM " + RetSQLName("SZD") + " SZD "
      cQryTpDoc += "              JOIN " + RetSQLName("SC5") + " SC5 "
      cQryTpDoc += "              ON  SC5.C5_FILIAL = SZD.ZD_FILIAL "
      cQryTpDoc += "                  AND  SC5.C5_NUM = SZD.ZD_NUM "
      cQryTpDoc += "                  AND SC5.C5_ZZCODIN = SZD.ZD_CODINTE "
      cQryTpDoc += "              WHERE SZD.ZD_FILIAL = SC9.C9_FILIAL "
      cQryTpDoc += "                    AND SZD.ZD_NUM = SC9.C9_PEDIDO "
      cQryTpDoc += "                    AND SZD.D_E_L_E_T_ = ' ' ) "
   EndIf

   cQryNFS += cQryTpDoc
EndIf

Return cQryNFS


//-------------------------------------------------------------------
/*/{Protheus.doc} FILTRO_INT

Função para exibir tela de parâmetro complementar para tratativas
de integração.

@author	Joaquim Novaes Junior
@since	19/10/2021
@version P12

/*/
//-------------------------------------------------------------------

Static Function FILTRO_INT()

   Local lRet := .T.
   Local lUserSave		:= .T.
	Local lCentered		:= .T.
	Local lCanSave		:= .T.
	Local aParamBox		:= {}
	Local aRetParam		:=	{}
	Local aTipoNF := {"S=NFSe","M=NFE","F=Fatura"}
   Local aPVInteg := {"I=Apenas PVs Integrados","N=Apenas PVs NÃO Integrados"}
	Local bValParam := {|| ValParam(aRetParam)}
	Local cTitulo := "Seleção de Tipos de Pedidos"
	Local cPerg := "M460QRY"

   AADD(aParamBox, {2,	"Seleciona PVs", , aPVInteg, 80, "", .T.})
   AADD(aParamBox, {2,	"Tipo PVs Integrados", , aTipoNF, 80, "", .T.})

	If ParamBox( aParamBox , cTitulo , @aRetParam , bValParam , , lCentered , 0 , 0 , , cPerg , lCanSave , lUserSave )
		If aRetParam[1] == "I"
         _cTipoNF := aRetParam[2]
      Else
         _lPed_Integ := .F.
      EndIf
	Else
      lRet := .F.
   EndIf

Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} ValParam

Função que valida parâmetros informados.

@author	Joaquim Novaes Junior
@since	19/10/2021
@version P12

/*/
//-------------------------------------------------------------------

Static Function ValParam(aRetParam)

	Local lRet := .T.
	

Return(lRet)
