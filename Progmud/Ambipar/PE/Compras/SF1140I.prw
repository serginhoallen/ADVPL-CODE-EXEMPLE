#INCLUDE "TOTVS.CH"
#INCLUDE "protheus.ch"
#INCLUDE "TOPCONN.CH"


/*/{Protheus.doc} ValidCC
Ponto de Entrada na LinOk da GetDados do MATA103

@type		function
@author		Wilson Jorge
@since 		2024.03.22

@obs		Atualiza os campos F1_XNOMINC e F1_XEMLUSR no momento de inclur uma pré-nota
Se comprador = 002758 (Acqua), Relacionar o campo C7_ZZUSACQ com o campo USR_NOME da tabela SYS_USER e trazer os campos USR_CODIGO e USR_EMAIL.
Se não, traz o nome e e-mail do usuário que está incluindo a pre-nota.
/*/
User Function SF1140I()
Local lInclui       := PARAMIXB[01]
Local aArea         := GetArea()
Local aAreaSF1      := SF1->( GetArea() )
Local cAlias        := GetNextAlias()
Local cNomeUsr 		:= AllTrim(UsrRetName(RetCodUsr()))
Local cEmail   		:= Alltrim(SubStr(UsrRetMail(RetCodUsr()), 1, 50))
Local cNomeSC7 		:= ''
Local cNomeSCW 		:= ''

If lInclui
// Incluido por Wilson em 22/03/2024 - Chamado 202403071416518 
	If AllTrim(FunName()) = 'MATA140'  // Pre Nota   
		cNomeSC7 := ''
		DbSelectArea('SC7')
        (DbSetOrder(1)) // C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN
		If SC7->(dbSeek(xFilial("SC7")+SD1->D1_PEDIDO))
			If SC7->C7_USER = '002758' // Comprador Acqua
			   cNomeSC7  := Alltrim(C7_ZZUSACQ)
			   cNomeSCW  := Substring(C7_ZZUSACQ,1,10)
		       BeginSQL Alias cAlias
			     SELECT USR_CODIGO, USR_EMAIL,USR_NOME
	             FROM SYS_USR  WHERE Substring(USR_NOME,1,10) = %Exp:cNomeSCW% 
			   EndSQL
		       (cAlias)->(DbGoTop())
		       While (cAlias)->(!Eof())
			      If cNomeSC7 $ (cAlias)->USR_NOME
				      Reclock("SF1",.F.)		
				   	    SF1->F1_XNOMINC := (cAlias)->USR_CODIGO
					    SF1->F1_XEMLUSR := (cAlias)->USR_EMAIL
				      MsUnLock("SF1")
					 Exit
				  Else
 			  		  (cAlias)->(dbSkip())
			      EndIf	
		       EndDo
 		       (cAlias)->(dbCloseArea())    
			Else
				Reclock("SF1",.F.)		
				   SF1->F1_XNOMINC := cNomeUsr
   				   SF1->F1_XEMLUSR := cEmail 
				MsUnLock("SF1")
			EndIf
		Else
			Reclock("SF1",.F.)		
			   SF1->F1_XNOMINC := cNomeUsr
			   SF1->F1_XEMLUSR := cEmail 
			MsUnLock("SF1")
		EndIf 
	EndIf         
Endif

RestArea(aAreaSF1)
RestArea(aArea)
Return( Nil )
