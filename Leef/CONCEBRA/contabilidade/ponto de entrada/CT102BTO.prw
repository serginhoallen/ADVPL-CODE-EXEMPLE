
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fAprCad  ¦ Autor ¦                ¦ Data ¦ 2018/12/18	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Customização dos botoes em Inclusao de Lancamento Contabeis ¦¦¦
¦¦¦Manuais - Automatizado	  											  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function CT102BTO 
	local gwBotoes := {}
	
	if DtoS(Date()) <= '20190201'
		return
	endif
		
	if ALTERA .AND. u_fAlcLc() //SE FOR ALTERACAO E FOR O APROVADOR LIBERAR BOTAO E CAMPO CT2_TPSALD
		gwBotoes := {{"Aprovar",{|| U_fAprLc()},"Aprovar","Aprovar"}}
	endif

return gwBotoes
