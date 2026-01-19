#include 'totvs.ch'
#include 'restful.ch'
#INCLUDE "APWEBSRV.CH"

User Function AMTESTE() //(aParams)
	Local aParams := {"00","32001"}

	RpcSetEnv(aParams[1],aParams[2])

	ACERTA_BASE()	

	RpcClearEnv()

Return


Static Function ACERTA_BASE()

	Local cQuery := ""
	Local cAlias := GetNextAlias()

	SF2->(dbSetOrder(1))

	cQuery := "SELECT F2_DOC,F2_SERIE,C5_ZZIDSGR,F2_ZZISISG,SF2.R_E_C_N_O_ SF2RECNO"
	cQuery += " FROM SF2000 SF2"
	cQuery += " INNER JOIN SD2000 SD2 ON"
	cQuery += " D2_FILIAL = F2_FILIAL AND"
	cQuery += " D2_DOC = F2_DOC AND"
	cQuery += " D2_SERIE = F2_SERIE AND"
	cQuery += " D2_CLIENTE = F2_CLIENTE AND"
	cQuery += " D2_LOJA = F2_LOJA AND"
	cQuery += " SD2.D_E_L_E_T_ = ''"
	cQuery += " INNER JOIN SC5000 SC5 ON"
	cQuery += " C5_FILIAL = D2_FILIAL AND"
	cQuery += " C5_NUM = D2_PEDIDO AND"
	cQuery += " C5_ZZIDSGR IN ('32297','32598','32623','32626','32628','32629','32630','32631','32632','32634','32635','32636','32637','32638','32639','32640','32641','32642','32643','32646','32652','32653','32655','32656','32657','32658','32659','32660','32661','32663','32664','32665','32666','32667','32668','32669','32670','32671','32672','32673','32674','32675','32676','32677','32678','32679','32680','32681','32682','32683','32684','32685','32686','32687','32688','32689','32690','32691','32692','32693','32694','32696','32697','32698','32699','32700','32701','32702','32703','32706','32707','32708','32709','32710','32711','32712','32713','32714','32715','32716','32717','32718','32720','32721','32722','32723','32724','32725','32726','32727','32728','32729','32730','32731','32732','32733','32735','32736','32737','32738','32739','32740','32741','32742','32743','32744','32745','32746','32747','32748','32749','32750','32751','32752','32753','32754','32755','32756','32757','32758','32759','32760','32761','32762','32763','32764','32765','32766','32767','32768','32769','32770','32771','32772','32773','32774','32775','32776','32777','32778','32779','32780','32781','32782','32783','32784','32785','32791','32792','32793','32795','32796','32797','32798') AND"
	cQuery += " SC5.D_E_L_E_T_ = ''"
	cQuery += " WHERE"
	cQuery += " F2_FILIAL = '32001' AND"
	cQuery += " F2_ZZISISG <> 'S' AND"
	cQuery += " SF2.D_E_L_E_T_ = ''"
	dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
	While !(cAlias)->(Eof())
		SF2->(dbGoTo((cAlias)->SF2RECNO))

		RecLock("SF2",.F.)
		SF2->F2_ZZISISG := "S"
		MsUnlock()

		(cAlias)->(dbSkip())
	End
	(cAlias)->(dbCloseArea())

Return
