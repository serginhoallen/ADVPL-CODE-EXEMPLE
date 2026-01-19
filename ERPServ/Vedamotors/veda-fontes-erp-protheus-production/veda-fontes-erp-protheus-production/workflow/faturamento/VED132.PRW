#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED132       ºAutor                 º Data ³  02/05/07       ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Workflow de Entrada de Orçamento de Venda no Sistema       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED132A(_xOrc)

	fEnviaWFOrcamento(_xOrc, "")

Return       

User Function VED132P(_xOrc, _xEmail)

	fEnviaWFOrcamento(_xOrc, _xEmail)

Return              

//-------------------------------------------------------------------------
Static Function fEnviaWFOrcamento(cOrc, cEmPrt)
	
	DbSelectArea("SCJ")
	DbSetOrder(1)
	DbSeek(xFilial("SCJ")+cOrc)
	
	cTitulo := "Orçamento"
	
	cPedido   := SCJ->CJ_NUM
	cRepres   := SCJ->CJ_VEND
	cCli      := SCJ->CJ_CLIENTE
	cLoja     := SCJ->CJ_LOJA
	nFrete    := SCJ->CJ_FRETE
	DbSelectArea("SA1")
	DbSetOrder(1)
	cEmailcli  		:= ""
	cEmailRepres 	:= ""
	if DbSeek(xFilial("SA1")+SCJ->CJ_CLIENTE+SCJ->CJ_LOJA,.T.)
		cEmailcli := SA1->A1_EMAIL
	endif      
	if !Empty(cEmPrt)
		cEmailcli:=cEmPrt
	EndIf
	
	DbSelectArea("SA3")
	DbSetOrder(1)
	DbSeek(xFilial("SA3")+cRepres,.T.)
	cEmailRepres := SA3->A3_EMAIL
	if !empty(cEmailRepres) .OR. !empty(cEmailcli)
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+SCJ->CJ_CLIENTE+SCJ->CJ_LOJA,.T.)
	    
	    cProcess := "105006"
		cStatus  := "105006"
		oProcess := TWFProcess():New(cProcess,OemToAnsi("Inclusão de Orçamento"))
		oProcess:NewTask(cStatus,"\WORKFLOW\INCLUSAOORC.HTM")
		RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,cStatus,"Iniciando Processo de Inclusão de Orcamento","WorkFlow")
		oProcess:cSubject := "Inclusao de Orcamento"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML	 
		//Topo do Orçamento
		oHtml:ValByName("TITULO",cTitulo)
		oHtml:ValByName("TOPPED",cPedido) 
		                    
		//Preenchendo cabeçalho da Confirmação
		//oHtml:ValByName("PEDIDO",cPedido)
		oHtml:ValByName("CLIENTE",SA1->A1_COD+"/"+SA1->A1_LOJA+" - " +SA1->A1_NOME)
		oHtml:ValByName("END",SA1->A1_END)
		oHtml:ValByName("CIDADE",SA1->A1_MUN+" / " + SA1->A1_EST)
		oHtml:ValByName("CNPJ",SA1->A1_CGC)
		oHtml:ValByName("EMISSAO",SCJ->CJ_EMISSAO)
		DbSelectArea("SE4")
		DbSetOrder(1)
		DbSeek(xFilial("SE4")+SCJ->CJ_CONDPAG,.T.)
		oHtml:ValByName("CONDICAO",SE4->E4_DESCRI)
		DbSelectArea("SA4")
		DbSetOrder(1)
		if DbSeek(xFilial("SA4")+SCJ->CJ_TRANSP,.T.)
	    	oHtml:ValByName("TRANSPORTADORA",SA4->A4_NOME) 
	      else
	        oHtml:ValByName("TRANSPORTADORA","")	
	    end if		
		//Preenchendo itens
		DbSelectArea("SCK")
		DbSetOrder(1)
		DbSeek(xFilial("SCK")+cPedido,.T.)	
		//variáveis de totalizacao
		nAcres  := 0
		nIPI    := 0
		nSeguro	:= 0
		nDesp   := 0
		nMerc   := 0
		nTotg   := 0	
		While SCK->CK_NUM = cPedido
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial("SB1")+SCK->CK_PRODUTO)           
			nAliIPI := SB1->B1_IPI/100
			AAdd((oHtml:ValByName("IT.ITEM")) ,SCK->CK_ITEM)
		    AAdd((oHtml:ValByName("IT.CODIGO" )),ALLTRIM(SCK->CK_PRODUTO))
			AAdd((oHtml:ValByName("IT.DESCRICAO" )) ,ALLTRIM(SB1->B1_DESC))
			AAdd((oHtml:ValByName("IT.UM" )) ,SCK->CK_UM)
		    AAdd((oHtml:ValByName("IT.QTDE" )) ,TRANSFORM(SCK->CK_QTDVEN,"@E 999,999.99"))
		    AAdd((oHtml:ValByName("IT.VLRUNIT" )) ,TRANSFORM(SCK->CK_PRCVEN,"@E 999,999.9999"))
			AAdd((oHtml:ValByName("IT.TOTAL" )) ,TRANSFORM(SCK->CK_QTDVEN * Round(SCK->CK_PRCVEN,4),"@E 99,999,999.99"))
			AAdd((oHtml:ValByName("IT.PEDCLI" )) ,SCK->CK_PEDCLI)
			AAdd((oHtml:ValByName("IT.ENTREGA" )) ,SCK->CK_ENTREG)
			//tratamento para buscar IPI
			nITipi := 0
			DbSelectArea("SF4")
			DbSetOrder(1)		
			if DbSeek(xFilial("SF4")+SCK->CK_TES,.T.)
				if SF4->F4_IPI = "S"
				   nITipi := (SCK->CK_QTDVEN * Round(SCK->CK_PRCVEN,4)) * nAliIPI
				end if
			end if		                                                         
			//fim tratamento IPI		
			nIpi     += nITipi
	   	    nMerc    += Round(SCK->CK_PRCVEN * SCK->CK_QTDVEN,2)
			//nTotg    += ROUND(SC6->C6_PRCVEN,4) * SC6->C6_QTDVEN
			DbSelectArea("SCK")
		    DbSkip()
		End                   
		//IPI FRETE
		if nFrete > 0
		   nIpi := nIpi + (((nFrete / nMerc) * (nIpi / nMerc)) * nMerc)
		end if
		//
		DbSelectArea("SCJ")
		oHtml:ValByName("TOTMERCADORIA",TRANSFORM(nMerc,"@E 99,999,999.99"))
		oHtml:ValByName("FRETE",TRANSFORM(SCJ->CJ_FRETE,"@E 99,999,999.99"))
		oHtml:ValByName("SEGURO",TRANSFORM(SCJ->CJ_SEGURO,"@E 99,999,999.99"))
		oHtml:ValByName("DESPESAS",TRANSFORM(SCJ->CJ_DESPESA,"@E 99,999,999.99"))
		oHtml:ValByName("IPI",TRANSFORM(nIpi,"@E 99,999,999.99"))
		oHtml:ValByName("TOTALGERAL",TRANSFORM(nMerc+SCJ->CJ_FRETE+SCJ->CJ_SEGURO+SCJ->CJ_DESPESA+nIpi,"@E 99,999,999.99"))
		//Posicionando no Representante
		cEmail := ""
		if !empty(cEmailRepres) .AND. !empty(cEmailcli)
		   cEmail := alltrim(cEmailRepres) + ";" + alltrim(cEmailcli)
		 else
	       if !empty(cEmailRepres)
	          cEmail := alltrim(cEmailRepres)
	         else
	            cEmail := alltrim(cEmailcli)
	       end if
	    end if
		oProcess:cTo := cEmail
		//Conout("Enviado email de Inclusao de Orcamento.")
		//RastreiaWF(oProcess:fProcessID+'.'+oProcess:fTaskID,oProcess:fProcCode,'101000','Processo de Importacao de Orcamento!')
		oProcess:Start()	
		U_VDGRAVLG("ORCAMENTOINC",cEmail, "Inclusao de Orcamento "+cPedido ,"","I")

		//MsgBox("Workflow de Inclusao de Orcamento enviado para: " + cEmail,"Workflow","INFO")
	EndIf

Return 