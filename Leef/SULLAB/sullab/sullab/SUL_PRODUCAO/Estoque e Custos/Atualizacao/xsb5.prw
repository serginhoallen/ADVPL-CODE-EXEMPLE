#include 'protheus.ch'

/*/{Protheus.doc} xsb5
//Gatilho B1_DESC para automatizar as informacoes dos campo da SB5 - B5_CEME e B5_UMIND
@author Celso Rene
@since 13/03/2020
@version 1.0
@type function
/*/ 
User Function xsb5()

	Local oModel	:= FWModelActive()	
	Local oModSb5	:= oModel:GetModel("SB5DETAIL")
	Local cCeme		:= Alltrim(M->B1_DESC)

	If (oModSb5 <> NIL)
		oModSb5:SetValue("B5_CEME" ,Alltrim(cCeme))
		oModSb5:SetValue("B5_UMIND","1")
		//M->B5_UMIND := "1"
		//M->B5_CEME  := Alltrim(M->B1_DESC)
		oModSb5:oFormmodel:AALLSUBMODELS[2]:ADATAMODEL[1][AScan(oModSb5:oFormmodel:AALLSUBMODELS[2]:ADATAMODEL[1], {|x| AllTrim(x[1]) == "B5_CEME"})][2]:= cCeme 
		oModSb5:oFormmodel:AALLSUBMODELS[2]:ADATAMODEL[1][AScan(oModSb5:oFormmodel:AALLSUBMODELS[2]:ADATAMODEL[1], {|x| AllTrim(x[1]) == "B5_UMIND"})][2]:= "1"
	EndIf

	GetDRefresh()	
	SysRefresh()

Return(M->B1_DESC)



User Function xIncSB5()

	dbSelectArea("SB1")
	dbSetOrder(1)
	do While !SB1->(Eof())
		if (SB1->B1_MSBLQL <> "1")
			dbSelectArea("SB5")
			dbSetOrder(1)
			if (!DBSeek(xFilial("SB5") + SB1->B1_COD))
				//ExecAuto para gerar SB5, caso não exista ...
				Reclock("SB5",.T.)
				SB5->B5_FILIAL 	:= xFilial("SB5")
				SB5->B5_COD		:= SB1->B1_COD
				SB5->B5_CEME	:= SB1->B1_DESC
				SB5->B5_UMIND   := "1"
				//SB5->B5_NPULMAO	:= "2"
				//SB5->B5_WMSEMB	:= "2"
				//SB5->B5_COMPEND := "1"
				//SB5->B5_CTRWMS 	:= '1'
				SB5->(MsUnlock())
			endif
		endif
		SB1->(dbSkip())
	EndDo	

Return()
