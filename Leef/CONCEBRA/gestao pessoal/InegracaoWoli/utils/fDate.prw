#INCLUDE "TOTVS.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fDtTime  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/29  	 	  ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Fonte para tratar data no protheus e retornar no formato   ¦¦¦
¦¦¦correto																  ¦¦¦	
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function fDtTime(cTime)
	local aTempo := strtokarr(cTime, ':')
	local nHoras := Val(aTempo[1])
	local cData := ""
	local nDias := 0
	if nHoras > 24
		nDias := round(nHoras/24,0)
		nHoras := nHoras - (24*nDias)
	endif

	cData := DtoC(DaySum(Date(),nDias))+ " "+ PadL(cValtoChar(nHoras),2,"0")  + ":" + aTempo[2]  + ":" + aTempo[3]

return cData

User Function fCtoTime(cTempo,cSeparador)
	local aTempo := {}
	local cTime := ""
	default cTempo := ""
	default cSeparador := ""

	if Empty(cTempo) .OR.Empty(cSeparador)
		MsgStop("Erro, parametros vazios.","Parametros vazios (fCtoTime)")
		return ""
	endif

	if Len(alltrim(cTempo)) > 8
		MsgStop("Formato errado de tempo"+ alltrim(cTempo)+", formato esperado HHsMMsSS s(Separador)","Formato errado (fCtoTime)")
		return ""
	endif

	aTempo := strtokarr(cTempo, cSeparador)
	if len(aTempo) > 3
		MsgStop("Formato errado de tempo"+ alltrim(cTempo)+", formato esperado HHsMMsSS s(Separador)","Formato errado (fCtoTime)")
		return ""
	endif


	if len(aTempo) = 3	
		cHora := PadL( aTempo[1], 2, "0" )
		cMin := PadL( aTempo[2], 2, "0" )
		cSeg := PadL( aTempo[3], 2, "0" )
		cTime := cHora +':'+cMin+':'+cSeg
	endif 
	if len(aTempo) = 2
		cHora := PadL( aTempo[1], 2, "0" )
		cMin := PadL( aTempo[2], 2, "0" )
		cTime := cHora+':'+cMin+':00'
	endif 
	if len(aTempo) = 1
		cHora := PadL( aTempo[1], 2, "0" )
		cTime := cHora +':00:00'
	endif 


return cTime