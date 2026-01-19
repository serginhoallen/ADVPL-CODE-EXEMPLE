#Include "TOTVS.ch"
#Include "FWMVCDEF.ch"
#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "TbiConn.ch"

User Function EXEC020()

User Function MATA030()
	Local nOpc := 3 // ----> Inclusão
Local oModel := Nil


Local cCod := "008"
Local cLoja := SA1->A1_LOJA
Local cNome := SA1->A1_NOME
Local cNReduz := SA1->A1_NREDUZ
Local cEnd := SA1->A1_END
Local cBairro := SA1->A1_BAIRRO
Local cEst := SA1->A1_EST
Local cCodMun := SA1->A1_COD_MUN
Local cMun :=SA1->A1_MUN
Local cTipo := "F"
Local cCGC := "88888888888"


oModel := FWLoadModel('MATA020')

oModel:SetOperation(nOpc)
oModel:Activate()

//Cabeçalho
oModel:SetValue('SA2MASTER','A2_COD' ,cCod)
oModel:SetValue('SA2MASTER','A2_LOJA' ,cLoja)
oModel:SetValue('SA2MASTER','A2_NOME' ,cNome)
oModel:SetValue('SA2MASTER','A2_NREDUZ' ,cNReduz)
oModel:SetValue('SA2MASTER','A2_END' ,cEnd)
oModel:SetValue('SA2MASTER','A2_BAIRRO' ,cBairro)
oModel:SetValue('SA2MASTER','A2_EST' ,cEst)
oModel:SetValue('SA2MASTER','A2_COD_MUN',cCodMun)
oModel:SetValue('SA2MASTER','A2_MUN' ,cMun)
oModel:SetValue('SA2MASTER','A2_TIPO' ,cTipo)
oModel:SetValue('SA2MASTER','A2_CGC' ,cCGC)

If oModel:VldData()
     oModel:CommitData()
Endif

oModel:DeActivate()

oModel:Destroy()



Return

Return

