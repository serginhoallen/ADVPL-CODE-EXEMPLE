#include 'Protheus.ch'
#include 'RwMake.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'   

/*
Função-----:EnviaPen 
Descrição--:Envio do email de pendencias
Autor------:Diognes Barazzutti
Data-------:2019/07
*/
user function EnviaPen()

	Local cLINKINT	:= Alltrim(GetMV("WF_LINKINT")) // Link interno workflow                             
	Local cLINKEXT	:= Alltrim(GetMV("WF_LINKEXT")) // workflow link acesso externo                      
	Local cQry		:= ""
	Local aRet 		
	Local cAprov	:= ''
	Local cAprovN	:= ''
	Local cText 	:= ''
	Local _ch := CHR(13) + CHR(10) 
	
	conout("inicio do processo de envio dos pedidos de compra em pendencia - EnviaPen")
	cQry := "Select CR_FILIAL, CR_NUM, CR_NIVEL, CR_USER, 'teste' as CR_PROCESS"
	cQry +=	" from SCR010													"
	cQry +=	" where 														"
	cQry +=	"	CR_STATUS = '02'											"
	cQry +=	"	and  D_E_L_E_T_ = '' and CR_PROCESS <> ''					"
	cQry +=	"	and CR_EMISSAO > '20190101'									"
	cQry +=	" order by CR_USER,CR_FILIAL , CR_NUM							"
	conout(cQry)
	
	MemoWrite("C:\temp\ListaLinks.TXT", cQry)
	aRet  := U_Qry2Array(cQry)
	
	//Caso tenha retorno a aRet
	If len(aRet)>0
		VarInfo("Qry",aRet)
		For n := 1 to len(aRet)    
			//Caso aprovador não seja = aprovador temporario, grava dados
			If cAprov	!= aRet[n][4]  
				//Caso não seja o primeiro aprovador. 
				if altrim(cText) != ''	
					enviaEmail(cText,cText2,cAprov,cAprovN,cEmail)
				EndIf
				cAprov	:= aRet[n][4]
				cText	:= ''
				cText2	:= ''
				cAprovN	:= UsrRetName(cAprov)//"aprovador" 				//Nome  do aprovador
				cEmail	:= UsrRetMail(cAprov)//'diognes@leef.com.br'	//Email do aprovador
				conout(cAprov);conout(cText);conout(cText2);conout(cAprovN);conout(cEmail)
			EndIf
			
			If alltrim(aRet[n][5]) != ''	.and. alltrim(aRet[n][2]) != ''
				cText 	+= '<p><font face="Arial" size=2>Para análise e aprovação do pedido '
				cText 	+= alltrim(aRet[n][2]) + " clique(link acesso interno) <a href='"
				cText	+= "http://"+cLINKINT+"/messenger/emp01/Compras/envio/" + alltrim(aRet[n][5]) + ".htm" 
				cText 	+= "'>Aqui </a> "
				cText	+= "- clique(link acesso externo) <a href='"
				cText	+= "http://"+cLINKEXT+"/messenger/emp01/Compras/envio/" + alltrim(aRet[n][5]) + ".htm" 
				cText	+= "'>Aqui  </a> "
				cText	+= " </font></P>"  + _ch
			EndIf	
		Next n
		if altrim(cText) != ''
			enviaEmail(cText,cText2,cAprov,cAprovN,cEmail)
		EndIf
	EndIf
	Conout("EnviaPen")
Return .T.

/*
Função-----:enviaEmail 
Descrição--:Envio do e-mail
Autor------:Diognes Barazzutti
Data-------:2019/07
*/
static function enviaEmail(cText,cText2,cAprov,cAprovN,cEmail)
	Local 	oProcess 	:= Nil
	Local 	oHTMLRet	:= Nil
	Local 	oHTML		:= Nil
	oProcess := TWFProcess():New( "WfPedPen", "PendenciasPEDIDOCOMPRA") 
	oProcess:NewTask("PendenciasPEDIDOCOMPRA", "\workflow\Compras\WFSOLPend.htm" )     // APROVAÇÃO DE PEDIDO DE COMPRAS
   	oHTML := oProcess:oHTML
	oHtml:ValByName("CTEXT"		,cText	)
	oHtml:ValByName("CAPROV"	,cAprov	)
	oHtml:ValByName("CAPROVN"	,cAprovN)                
	oProcess:cSubject := "Pedido de compra pendente"  
	oProcess:cFromName := "WF"
	oProcess:cTo := "diognes@leef.com.br"
	conout("Enviando email de pendencias de aprovação para " + cEmail )
	oProcess:Start()
	conout("Enviado")
	
Return 




