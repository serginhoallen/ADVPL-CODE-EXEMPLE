/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ COMR04  ¦ Autor ¦João Elso      ¦ Data ¦ 2021/09/02	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para imprimir capa do pedido				    	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function COMR04
    
    local _aArea     := getArea()
	local cConaAprov 
	local cFilDoc    
	local cDocto     
	local cTipo      

    cConaAprov := SC7->C7_CONAPRO
	cFilDoc    := SC7->C7_FILIAL
	cDocto     := SC7->C7_NUM
	cTipo      := 'PC'

	if !u_fTudoLiberado(cFilDoc,cDocto,cTipo) .OR. cConaAprov <> 'L'
		MsgInfo("Pedido "+alltrim(cFilDoc)+" "+alltrim(cDocto) +" não foi completamente aprovado! (CRBRA028)")
		return
	else
		if MsgYesNo("Confirma a impressão da Capa do Pedido?", "Atenção")
			u_COMR03()
		endif
	endif


return
