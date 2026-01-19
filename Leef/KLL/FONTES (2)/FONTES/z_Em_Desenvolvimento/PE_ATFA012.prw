#Include "TOTVS.CH"
#Include "PROTHEUS.CH"
#Include "RWMAKE.CH"
#define ENTER Chr(13)+Chr(10)

/*/{Protheus.doc} ATFA012
Ponto de entrada MVC da rotina ATFA012.
Para usar chamada antes da gravação dos dados.
@type function
@author Mauro Silva
@since 07/02/2022
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

User Function ATFA012()
	
	Local aParam	:= PARAMIXB
	Local lRet		:= .T.
	Local oObj		:= ''
	Local cIdPonto	:= ''
	Local cIdModel	:= ''

	Private _cMot	:= ""

	If aParam <> NIL
      
		oObj       := aParam[1]
		cIdPonto   := aParam[2]
		cIdModel   := aParam[3]

		If cIdPonto == "MODELPOS"

			If Empty(Alltrim(M->N1_GRUPO))
				lRet := .F.
				_cMot := "Campo Grupo, em branco. Atencao!!!"
				Help("",1,"ATFA012",,_cMot,1)
				_cMot := ""
			ElseIf !Valsn3(1)
				lRet := .F.
				Help("",1,"ATFA012",,_cMot,1)
				_cMot := ""
			EndIf
			
		EndIf

		// Para tratar o preenchimento de alguns campos.
		//If cIdPonto == "cIdPonto" .And. cIdModel == "SN3DETAIL" .And. !Empty(Alltrim(M->N1_GRUPO))
		If cIdPonto == "FORMLINEPOS" .And. cIdModel == "SN3DETAIL" .And. !Empty(Alltrim(M->N1_GRUPO))
			Valsn3(2)
		EndIf

	EndIf

Return(lRet)



/*/{Protheus.doc} Valsn3
	Valida o preenchimento de campo na grid do SN3.
	@type  Static Function
	@author Mauro - Solutio.
	@since 21/06/2022
	@version version
	@param param_type, param_descr
	@return return_var, return_type, return_description
	@example
	(examples)
	@see (links_or_references)
/*/
Static Function Valsn3(_nOpc)

	Local oModelPad		:= FWModelActive()
	Local oModelGrid	:= oModelPad:GetModel('SN3DETAIL')
	Local _lret 		:= .T.
	Local ncont			:= 0
	Local _cGrp			:= ".(Pode nao estar preenchido no cadastro do grupo)"

	If _nOpc == 1 
		For ncont := 1 To Len(oModelGrid:aCols)

			If Empty(Alltrim(oModelGrid:GetValue('N3_CCONTAB',nCont)))
				_cMot += "Linha "+ StrZer(nCont,3) +" - Campo Conta, nao preenchido"+_cGrp + ENTER
				_lret := .F.
			ElseIf Empty(Alltrim(oModelGrid:GetValue('N3_CDEPREC',nCont)))
				_cMot += "Linha "+ StrZer(nCont,3) +" - Campo Cta Desp Dep, nao preenchido"+_cGrp + ENTER
				_lret := .F.
			ElseIf Empty(Alltrim(oModelGrid:GetValue('N3_CCDEPR',nCont)))
				_cMot += "Linha "+ StrZer(nCont,3) +" - Campo Cta Dep Acum, nao preenchido"+_cGrp + ENTER
				_lret := .F.
			EndIf

		Next nCont
	
	ElseIf _nOpc == 2
	
		For ncont := 1 To Len(oModelGrid:aCols)

			If nCont > 1 .And. oModelGrid:GetValue('N3_TIPO',nCont) <> "01"
				
				If oModelGrid:GetValue('N3_VORIG1',nCont) = 0
					oModelGrid:SetValue('N3_VORIG1',nCont) := oModelGrid:GetValue('N3_VORIG1',1)
				EndIf

				If oModelGrid:GetValue('N3_VORIG2',nCont) = 0
					oModelGrid:SetValue('N3_VORIG2',nCont) := oModelGrid:GetValue('N3_VORIG2',1)
				EndIf

				If oModelGrid:GetValue('N3_VORIG3',nCont) = 0
					oModelGrid:SetValue('N3_VORIG3',nCont) := oModelGrid:GetValue('N3_VORIG3',1)
				EndIf

				If oModelGrid:GetValue('N3_VORIG4',nCont) = 0
					oModelGrid:SetValue('N3_VORIG4',nCont) := oModelGrid:GetValue('N3_VORIG4',1)
				EndIf

				If oModelGrid:GetValue('N3_VORIG5',nCont) = 0
					oModelGrid:SetValue('N3_VORIG5',nCont) := oModelGrid:GetValue('N3_VORIG5',1)
				EndIf

			EndIf
			/*/
			If nCont > 1 .And. Empty(Alltrim(oModelGrid:GetValue('N3_CDEPREC',nCont)))
				oModelGrid:GetValue('N3_CDEPREC',nCont) := oModelGrid:GetValue('N3_CDEPREC',1)
			EndIf
			/*/
		

		Next nCont
	
	EndIf


Return(_lret)
