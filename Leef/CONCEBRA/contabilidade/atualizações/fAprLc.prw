/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fAprLc  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/12/18	      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Rotina de aprovacao do lancamento contabil				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fAprLc
	local gwData := Date()
	local gwHora := Time()
	local aArea := GetArea()
	public gwLApr := .T.
	
	DbSelectArea("TMP")

	TMP->(DbGoTop())

	While !TMP->(EoF()) 
		TMP->CT2_TPSALD := "1"
		TMP->CT2_XDTAPV := gwData
		TMP->CT2_XHRAPV := gwHora
		TMP->MODIFIED := 1
		TMP->ATUSALDO := 1
//		TMP->CT2_MSBLQL := "2"
		TMP->(DbSkip())
	enddo

	
	//fWFApv()
	restArea(aArea)
return