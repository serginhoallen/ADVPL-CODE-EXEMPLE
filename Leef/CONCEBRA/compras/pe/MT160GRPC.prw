#Include "PROTHEUS.CH"    
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT160GRPC  ¦ Autor ¦      ¦ Data ¦ 2018/09/06			  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Localizacao ¦ Executado durante a geração do pedido de compra na 	  ¦¦¦
¦¦¦análise da cotação.													  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Ponto de entrada disponibilizado para gravação de valores e ¦¦¦
¦¦¦campos específicos do Pedido de Compra (SC7).					      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Parametros ¦															  ¦¦¦
¦¦¦ExpA1 Array contendo os fornecedores vencedores da cotação			  ¦¦¦									
¦¦¦ExpA2 Array contendo as informações dos fornecedores					  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Retorno ¦                                                              ¦¦¦
¦¦¦Nil															     	  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function MT160GRPC 
	local aArea := getArea()

	fGrvCmp() //Grava os campos extras da função
	
	restArea(aArea)
return


static function fGrvCmp()
	local lEscMot := GetMv("MV_XESCMO",,.F.)
	local gwCodUser := RetCodUsr()
	local gwUser := UsrRetName(gwCodUser)
	local cTpSocli := ""
	
	If Type("cMotivo") <> "C"
		public cMotivo := ""
	EndIf

	If Type("cDescMo") <> "C"
		public cDescMo := ""
	EndIf

	If Type("cCompMo")<> "C"
		public cCompMo := ""
	EndIf

	if !lEscMot
		return
	endif

	RecLock("SC8",.F.)
	SC8->C8_XMOTIVO := cMotivo
	SC8->C8_XDESCMO := cDescMo
	SC8->C8_XCOMMOT := cCompMo
	SC8->C8_XCODUSR := gwCodUser
	SC8->C8_XUSRCOT := gwUser
	MsUnlock()

	//Tipo Solicitacao
	cTpSocli := POSICIONE("SC1",1,XFILIAL("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC, "C1_XTPSOLI")
	if !Empty(cTpSocli)
		SC7->C7_XTPSOLI := cTpSocli
	else
		SC7->C7_XTPSOLI := "1"
	endif
	
	//Campos de motivo Cotacao
	SC7->C7_XMOTIVO := cMotivo
	SC7->C7_XDESCMO := cDescMo
	SC7->C7_XCOMMOT := cCompMo

	
	//Preencher aprovador no pedido gerado de cotacao
	IF empty(SC7->C7_APROV) 
		IF !Empty(SC7->C7_CC)
			SC7->C7_APROV := Posicione("CTT",1,XFILIAL("CTT")+SC7->C7_CC,"CTT_GRPAPRO")
		else
			SC7->C7_APROV := SC1->C1_GRPAPRO
		endif
	endif
	
	//Preencher os campos de leadtime
	u_fLeadTime("SC7")
	
return 