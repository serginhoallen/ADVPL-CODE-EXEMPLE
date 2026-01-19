#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fExcProv  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para excluir os titulos provisorios no inicio da     ¦¦¦
¦¦¦rotina de integracao OpenRoad X Protheus      	              		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function fExcProv(gwDtCont,gwCCusto)
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	local lRet := .T.
	
	u_GwLog("\openroad\OP001.log","Inicio fExcProv")
	
	cQuery := "SELECT SE1.E1_PREFIXO,SE1.E1_NUM,SE1.E1_TIPO, SE1.E1_PARCELA,SE1.E1_VALOR, SE1.R_E_C_N_O_" + cEoL
	cQuery += "FROM " +RetSqlName("SE1")+ " SE1 " + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*' " + cEoL
	cQuery += "AND SE1.E1_XDTCON = '"+DtoS(gwDtCont)+"'" + cEoL
	cQuery += "AND SE1.E1_TIPO = 'PR'"+ cEoL
	cQuery += "AND SE1.E1_CCUSTO = '"+gwCCusto+"'"+ cEoL
	cQuery += "AND (SE1.E1_SALDO <> 0 AND SE1.E1_BAIXA = '')"+ cEoL
	u_GwLog("\openroad\fExcProv.log",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP3") > 0
		TMP3->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP3"

	DbSelectArea("SE1")

	DbSelectArea("TMP3")
	while !TMP3->(EoF())
		SE1->(DbGoTo(TMP3->R_E_C_N_O_))
		RecLock("SE1",.F.)
		/*Escrever Log*/
		u_GwLog("\openroad\OpenRoad.log","Exclusao do titulo provisorio Prefixo:"+alltrim(SE1->E1_PREFIXO) +" Numero: "+alltrim(SE1->E1_NUM)+ " Tipo: "+alltrim(SE1->E1_TIPO) +" Parcela: "+alltrim(SE1->E1_PARCELA) +" devido a nova inclusao Data Contabil: "+DtoS(gwDtCont)+ " Centro de Custo: " +alltrim(gwCCusto)) 
		SE1->(DbDelete())
		SE1->(MsUnLock())
		TMP3->(DbSkip())
	enddo
	
	if lRet
		u_GwLog("\openroad\OP001.log","Finalizado fExcProv com sucesso")
	else
		u_GwLog("\openroad\OP001.log","Finalizado fExcProv com erro")
	endif
return lRet