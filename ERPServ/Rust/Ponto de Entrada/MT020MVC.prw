#Include 'TOTVS.CH'
#INCLUDE 'FWMVCDEF.CH'

/*/{Protheus.doc} CUSTOMERVENDOR
P.E. em MVC utilizados no Cadastro de Fornecedor (MATA020).
@type Function
@author Marcos Cavalaro
@since 05/10/2020
@version 1.0
/*/
User Function CUSTOMERVENDOR()

Local lRet:= .T.
Local aParam:= PARAMIXB
Local oObj
Local cIdPonto

If aParam <> NIL

	oObj:= aParam[1]
   cIdPonto:= aParam[2]

	If cIdPonto == "MODELCOMMITNTTS"

		If INCLUI
			FwMsgRun(,{ || fContabil() },'Incluindo Conta Contabil','Aguarde....')
		EndIf
 
	EndIf

EndIf

Return lRet


/*/{Protheus.doc} fContabil
Funcao para verificar CT1 e Gerar nova Conta Contabil p/Fornecedor
@type Function
@author Marcos Cavalaro
@since 05/10/2020
@version 1.0
/*/
Static Function fContabil()

Local cCtaCont:= '2110101001' // Conta Contabil Sintetica
Local cNewCta
Local lGrava

IF SELECT("QRY") > 0
   QRY->(dbCloseArea())
ENDIF

BeginSql alias "QRY"
   SELECT MAX(CT1_CONTA) CT1_CONTA 
   FROM %table:CT1% CT1 
   WHERE SUBSTRING(CT1_CONTA,1,10) = %exp:cCtaCont% AND CT1.%NotDel% 
EndSql

DbSelectArea("QRY")
dbGoTop()

cNewCta:= StrZero( VAL(SUBSTR(QRY->CT1_CONTA,12,5))+1 ,5)

QRY->(dbCloseArea())

lGrava:= fIncCta(cCtaCont+cNewCta,cCtaCont,SA2->A2_NOME)

If lGrava
	Reclock("SA2",.F.)
	SA2->A2_CONTA:= cCtaCont+cNewCta
	MsUnLock()
EndIf	

Return


/*/{Protheus.doc} fIncCta
Funcao para Incluir Conta Contabil (ExecAuto)
@type Function
@author Marcos Cavalaro
@since 05/10/2020
@version 1.0
/*/
Static Function fIncCta(cCtaC,cCtaSup,cNomeFor)

Local nOpcAuto:= 3
Local nX
Local oCT1
Local aLog
Local cLog :=""
Local lRet := .T.
Local cGrpCont:= '2000'	// Grupo Contabil Utilizado em Algumas Empresas
Local oModelAut
Local lExistGrp

CTR->(DbSetOrder(1))

lExistGrp:= CTR->(DbSeek(xFilial("CTR")+cGrpCont))

If oModelAut == Nil
   oModelAut := FWLoadModel('CTBA020')
EndIf

oModelAut:SetOperation(nOpcAuto) // 3 - Inclusão | 4 - Alteração | 5 - Exclusão
oModelAut:Activate() //ativa modelo

// Preencho os valores da CT1
oCT1 := oModelAut:GetModel('CT1MASTER') //Objeto similar enchoice CT1 
oCT1:SETVALUE('CT1_CONTA' 	, cCtaC )
oCT1:SETVALUE('CT1_DESC01'	, cNomeFor )
oCT1:SETVALUE('CT1_CLASSE'	, '2')
oCT1:SETVALUE('CT1_NORMAL'	, '1')
oCT1:SETVALUE('CT1_CTASUP'	, cCtaSup )
oCT1:SETVALUE('CT1_BOOK'	, '001' )
If lExistGrp
	oCT1:SETVALUE('CT1_GRUPO'	, cGrpCont )
EndIf
oCT1:SETVALUE('CT1_NTSPED'	, '02' )
oCT1:SETVALUE('CT1_SPEDST'	, '2' )
oCT1:SETVALUE('CT1_NATCTA'	, '02' )

If oModelAut:VldData() // Validacao dos dados pelo modelo
	oModelAut:CommitData() // Gravacao dos dados
Else

	aLog := oModelAut:GetErrorMessage() //Recupera o erro do model quando nao passou no VldData
	
	// Laco para gravar em string cLog conteudo do array aLog
	For nX := 1 to Len(aLog)
		If !Empty(aLog[nX])
			cLog += Alltrim(aLog[nX]) + CRLF
		EndIf
	Next nX
	
	lMsErroAuto := .T. // Seta variavel private como erro
	AutoGRLog(cLog) //grava log para exibir com funcao mostraerro
	MostraErro()
	lRet := .F. //retorna false

EndIf

oModelAut:DeActivate() //desativa modelo

Return lRet
