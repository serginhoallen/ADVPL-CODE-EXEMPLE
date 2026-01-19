#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fNumTit  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para renumerar titulos ja incluidos 	 			  ¦¦¦											  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fRenumera

	local aPrefixos := {"CC ","VF ","VL ","MM ","TG "}
	local aTipos := {"DP","NCC","PR"}
	local prefixo := 1
	local tipo := 1
	
	for prefixo = 1 to len(aPrefixos)
		for tipo = 1 to len(aTipos)
			fExecuta(aPrefixos[prefixo],aTipos[tipo])
		next tipo
	next prefixo

return

static function fExecuta(cPrefixo,cTipo)
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	
	local NumTit := ""
	local ParTit := ""
	local NovoNumero := '000000000'
	
	cQuery := "SELECT * " +cEoL
	cQuery += "FROM " +RetSqlName("SE1")+ " SE1 " + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*' " +cEoL
	cQuery += "and SE1.E1_XDTCON <> '' and SE1.E1_PREFIXO = '"+cPrefixo+"'" +cEoL
	cQuery += "AND SE1.E1_TIPO = '"+cTipo+"'"+cEoL
	cQuery += "ORDER BY E1_PREFIXO,E1_TIPO,E1_NUM,E1_PARCELA" +cEoL

	MemoWrite("C:\temp\fRenumera.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSE1") > 0
		XSE1->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSE1"

	while !XSE1->(EoF())
		if NumTit <> XSE1->E1_NUM
			NovoNumero := STRZERO(val(NovoNumero)+1,9)
		endif
		
		DbSelectArea("SE1")
		SE1->(DbSetOrder(1))//E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, R_E_C_N_O_, D_E_L_E_T_
		
		if SE1->(DbSeek(XSE1->E1_FILIAL + XSE1->E1_PREFIXO + XSE1->E1_NUM + XSE1->E1_PARCELA + XSE1->E1_TIPO))
			SE1->(Reclock("SE1",.F.))
			SE1->E1_NUM := NovoNumero
			SE1->(msUnlock())
		endif
		
		NumTit := XSE1->E1_NUM
		ParTit := XSE1->E1_PARCELA
				
		XSE1->(DbSkip())
	enddo
	
return