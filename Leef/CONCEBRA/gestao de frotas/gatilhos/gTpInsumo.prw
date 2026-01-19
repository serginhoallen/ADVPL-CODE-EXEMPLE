/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ gTpInsumo  ¦ Autor ¦ Eduardo Sousa   ¦ Data ¦ 2019/07/23	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Gatilho para carregar Tipo Insumo							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Dominio: TL_TIPOREG													  ¦¦¦
¦¦¦Contra Dominio: TL_DESTINO									  		  ¦¦¦  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function gTpInsumo
	//local nPosDesti := aScan(aHeader,{|x| AllTrim(x[2]) == "TL_DESTINO" }) //Destino
	local gwLApli := GetMv("MV_XLAPLI",,'000004')
	local gwDestino := ""
	local nPosTIns := aScan(aHeader,{|x| AllTrim(x[2]) == "TL_TIPOREG" }) //Tipo Insumo
	local nPosLApli := aScan(aHeader,{|x| AllTrim(x[2]) == "TL_LOCAPLI" }) //Local de Aplicacaoi
	
	if aCols[N][nPosTIns] == "P"
		gwDestino := "T"
	endif
	
	aCols[N][nPosLApli] := gwLApli
	
return gwDestino