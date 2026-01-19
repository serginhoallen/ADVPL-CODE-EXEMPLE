#include 'totvs.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTALCDOC     º Autor ³ Bruno Silva        º Data ³  01/06/16º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUnidade  TRS     	   º Contato ³ bruno.fernando@totvs.com.br        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ O PE MTALCDOC está localizado na função MATXALC()           ±± 
±±?       	   e permite manipular a tabela de documento de alçadas SCR,  º±±
±±?       	   após ter sido gerada ou atualizada.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para Stadtbus                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ ±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function MTALCDOC()

	Local _aArea   := GetArea()
	Local aDoc     := PARAMIXB[1]
	Local dDataRef := PARAMIXB[2] 
	Local nOper    := PARAMIXB[3] 
	
	Local cDocto	:= aDoc[1]
	Local cTipoDoc	:= aDoc[2]
	Local nValDcto	:= aDoc[3]
	Local cAprov   := If(aDoc[4]==Nil,"",aDoc[4])
	Local cUsuario := If(aDoc[5]==Nil,__CUSERID,aDoc[5])
	Local aDadAprov
	Local lEstorno
	            

	/*
	nOper == 1  // Inclusao do Documento
	nOper == 2  // Transferencia da Alcada para o Superior
	nOper == 3  // Exclusao do documento
	nOper == 4  // Aprovacao do documento
	nOper == 5  // Estorno da Aprovacao
	nOper == 6  // Bloqueio manual
	*/

	//Estorno da Aprovacao ou Inclusao e Tipo = PC
	If (nOper == 5 .Or. nOper == 3) .Or. ( ! SC7->C7_SSALDO .And. nOper == 1) .And. cTipoDoc == "PC"
	//If (nOper == 5 .Or. nOper == 3) .And. cTipoDoc == "PC"
		// Volta os saldos de todos, com excecao do ultimo aprovador
		U_RetEstorn(cDocto)			
	EndIf
	
	If SC7->C7_SSALDO
		RecLock("SC7", .F.)
		SC7->C7_SSALDO := .F.
		MsUnlock()	
	EndIf
	
	RestArea(_aArea)

Return


//-- Retorna saldos dos aprovadores, menos do do ultimo
User Function RetEstorn(cDocto)
	
	Local _aArea   := GetArea()
	Local cTipoDoc := "PC"
	local craprov  := SCR->CR_APROV
	local akcod    := SAK->AK_COD
	local cremissao:= SCR->CR_EMISSAO
	dbSelectArea("SAK")
	dbSetOrder(1)
	dbSelectArea("SCR")
	dbSetOrder(1)
	If dbSeek(xFilial("SCR")+cTipoDoc+cDocto)	
		While ! SCR->(Eof()) .And. SCR->CR_FILIAL + SCR->CR_TIPO + Alltrim(SCR->CR_NUM) == xFilial("SCR") + cTipoDoc + Alltrim(cDocto)
			If ! U_LastAprov(SCR->CR_FILIAL, SCR->CR_NUM, SCR->CR_NIVEL ) .AND. SCR->CR_STATUS != "03"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Reposiciona o usuario aprovador.               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SAK")
				dbSeek(xFilial("SAK")+CRAPROV)
				
				dbSelectArea("SCS")
				dbSetOrder(2)
				If dbSeek(xFilial("SCS")+AKCOD+DTOS(MaAlcDtRef(AKCOD,CREMISSAO)))
					RecLock("SCS",.F.)
					SCS->CS_SALDO := SCS->CS_SSLDATU
					MsUnlock()
					//u_avisaSCS(scs->cs_filial, scs->cs_aprov, scs->cs_data, scs->cs_saldo) // machado 49559 16/12/20
				EndIf
			EndIf
			dbSelectArea("SCR")
			dbSkip()
		EndDo
	EndIf				
	RestArea(_aArea)
	
Return

user function avisascs(pfil, papv, pdat, psld)
   Local p4rm    := ALLTRIM(GetMv("MV_RELACNT"))
   Local p5ds    := ""
   Local p5cc    := ""
   Local p5bc    := ""
   Local p6ti    := "Limite Baixo Aprovador "
   Local p7cp    := ""
   Local p8at    := ""
   Local i
   if psld>=100000
      return .t.
   endif	  
   // envia o email
   p5ds:="machado@leef.com.br"
   p7cp:="<html><font face='Courier New'><font size='2'><br>"
   p7cp+="Filial....: "+pfil+"<br>"
   p7cp+="Data......: "+dtoc(pdat)+"<br>"
   p7cp+="Aprovador.: "+papv+"<br>"
   p7cp+="Saldo.....: "+str(psld,10,2)+"<br><br>"
   p7cp+="Pilha ....: <br><br>"
   for i:=1 to 15
       p7cp+=procname(i)+"<br>"
   next
   p7cp+=" #eMail gerado automaticamente pela rotina U_AVISASCS()#<br>"
   p7cp+="</font></html>"
   U_EnvMail(p4rm,p5ds,p5cc,p5bc, p6ti, p7cp, p8at)
return .t.
