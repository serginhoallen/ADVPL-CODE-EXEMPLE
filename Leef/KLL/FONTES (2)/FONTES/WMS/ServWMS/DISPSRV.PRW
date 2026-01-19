#Include "Protheus.ch"
#Include "FWMVCDef.ch"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DLGA150.CH"

/*/{Protheus.doc} KLLA108
Execução automática dos serviços para disparo aos coletores

@type function
@author Rafael Scheibler
@since 06/03/2019
@version P12.1.17

@return null
/*/

User Function DISPSRV(lEnd,nPosDCF)

Local aAreaAnt   := GetArea()
Local aAreaDCF   := DCF->(GetArea())
Local nStServ    := 1 //mv_par03
Local cQuery     := ''
Local cAliasNew  := 'DCF'
Local cSrvVazio  := Space(Len(DCF->DCF_SERVIC))
Local aDocsDesfr := {}
Local cDocto     := ''
Local cMensagem  := ''
Local lRadioF    := (SuperGetMV('MV_RADIOF', .F., 'N')=='S') //-- Como Default o parametro MV_RADIOF e verificado

//-- Variaveis utilizadas pela funcao wmsexedcf
Private aLibSDB  := {}
Private aWmsAviso:= {}
Private aWmsDCF  := {}
Private aWmsReab := {}
Private aLogSld  := {}
Private aLogEnd  := {}

	WmsLogEnd(.F.)
	WmsLogSld(.F.)

	dbSelectArea('SD1')
	dbSetOrder(1)

	dbSelectArea('SD2')
	dbSetOrder(3)

	dbSelectArea('SD3')
	dbSetOrder(2)

	dbSelectArea('SC9')
	dbSetOrder(1)

	dbSelectArea('DBN')
	dbSetOrder(1)

	dbSelectArea('DC5')
	dbSetOrder(1)

	dbSelectArea('DC6')
	dbSetOrder(1)

    If cPaisLoc <> "BRA"
		dbSelectArea('SCM')
		dbSetOrder(9)

		dbSelectArea('SCN')
		dbSetOrder(6)
    EndIf
	dbSelectArea('DCF')
	//-- Verificar data do ultimo fechamento em SX6.
    If MVUlmes() >= dDataBase
		Help (' ', 1, 'FECHTO')
		Return Nil
    EndIf
	//-- Status do Servico ? 1-Nao Executados
	//--                     2-Interrompidos
	//--                     3-Ja Executados
	//--                     4-Aptos a Execucao (Nao Executados e Iterrompidos)
	//--                     5-Aptos ao Estorno (Ja Executados e Interrompidos)

	cAliasNew := GetNextAlias()
	cQuery := "SELECT R_E_C_N_O_ RECNODCF,"+SqlOrder(DCF->(IndexKey(IndexOrd())))
	cQuery += "  FROM "+RetSqlName('DCF')
	cQuery += " WHERE DCF_FILIAL = '"+xFilial("DCF")+"'"
    If nStServ == 1         //-- Executa Somente Servicos ainda Nao Executados
		cQuery += " AND DCF_STSERV IN (' ','1')"
    ElseIf nStServ == 2     //-- Executa Somente Servicos Interrompidos
		cQuery += " AND DCF_STSERV = '2'"
    ElseIf nStServ == 4     //-- Executa Somente Servicos Aptos a Execucao (Nao Executados e Iterrompidos)
		cQuery += " AND DCF_STSERV IN ('1','2')"
    EndIf
	cQuery += " AND D_E_L_E_T_ = ' ' AND R_E_C_N_O_ = "+cValtoChar(nPosDCF)+" "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasNew,.F.,.T.)

    If (cAliasNew)->(!Eof())
        While (cAliasNew)->(!Eof()) .And. !lEnd

			DCF->(DbGoTo((cAliasNew)->RECNODCF))

            If DCF->(SimpleLock()) .And. (DCF->DCF_STSERV $ '12')

				WmsExeDCF('1',.F.)

				//-- Usado na regra de sequencia para verificar itens processados anteriormente.
                If aScan(aWmsDCF,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]==DCF->DCF_LOCAL+DCF->DCF_SERVIC+DCF->DCF_CARGA+DCF->DCF_DOCTO+DCF->DCF_CLIFOR+DCF->DCF_LOJA}) == 0
					aAdd(aWmsDCF,{DCF->DCF_LOCAL,DCF->DCF_SERVIC,DCF->DCF_CARGA,DCF->DCF_DOCTO,DCF->DCF_CLIFOR,DCF->DCF_LOJA})
                EndIf

				(cAliasNew)->(DbSkip())
            Else
				(cAliasNew)->(DbSkip())
            EndIf
			DCF->(MsUnLock())
        EndDo
		(cAliasNew)->(DbCloseArea())

		//-- O wms devera avaliar as regras para convocacao do servico e disponibilizar os
		//-- registros do SDB para convocacao
		WmsExeDCF('2')

		//-- Exibe as mensagens de reabastecimento
        If SuperGetMV('MV_WMSEMRE',.F.,.T.) .And. !Empty(aWmsReab)
			TmsMsgErr(aWmsReab, STR0035) //Reabastecimentos pendentes:
        EndIf

        If Len(aLogEnd) > 0 .And. FindFunction("WmsLogEnd") .And. (WmsLogEnd() .Or. SuperGetMV('MV_WMSRLEN',.F.,.F.))
			//-- Se a impressão é forçada, não mostra a mensagem de OS não atendida
            If !SuperGetMV('MV_WMSRLEN',.F.,.F.)
				cMensagem := STR0006+CHR(13)+CHR(10) //"Existem ordens de serviço de endereçamento que não foram totalmente atendidas."
            EndIf
			cMensagem += STR0007 //"Deseja imprimir o relatório de busca de endereços para a armazenagem?"
            If WmsQuestion(cMensagem)
				WMSR120()
            EndIf
        EndIf
        If Len(aLogSld) > 0 .And. FindFunction("WmsLogSld") .And. (WmsLogSld() .Or. SuperGetMV('MV_WMSRLSA',.F.,.F.))
			//-- Se a impressão é forçada, não mostra a mensagem de OS não atendida
            If !SuperGetMV('MV_WMSRLSA',.F.,.F.)
				cMensagem := STR0010+CHR(13)+CHR(10) //"Existem ordens de serviço de apanhe que não foram totalmente atendidas."
            EndIf
			cMensagem += STR0011 //"Deseja imprimir o relatório de busca de saldo para o apanhe?"
            If WmsQuestion(cMensagem)
				WMSR110()
            EndIf
        EndIf

    EndIf
	WmsLogEnd(.F.)
	WmsLogSld(.F.)

	RestArea(aAreaDCF)
	RestArea(aAreaAnt)
Return
