#Include 'Protheus.ch'

User Function CN110PAC()
Local aParcela	:= PARAMIXB[1]
Local aHeader	:= PARAMIXB[2]
Local aColsParc	:= PARAMIXB[3]
Local aHeadParc	:= PARAMIXB[4]

Local aRet	:= {}
//Customizações Específicas

//Alert("CN110PAC")

//U_ShowArray(aParcela)
//U_ShowArray(aHeader)
//U_ShowArray(aColsParc)
//U_ShowArray(aHeadParc)

aRet := U_FB902CNT(aParcela,aHeader,aColsParc,aHeadParc) 

//U_ShowArray(aRet)

Return aRet