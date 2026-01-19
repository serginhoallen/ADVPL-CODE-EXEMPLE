
#Include "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#include 'FWPrintSetup.ch'
#INCLUDE "RPTDEF.CH"
#include 'parmtype.ch'
#include "tbiconn.ch"
#INCLUDE "RPTDEF.CH"
#Include "Protheus.ch"
User Function LFPDFXML(cNota,cSerie)
	//Local cArquivo 	:= "DANFE_"+alltrim(cNota)+ "_" + dToS(Date()) + "_" + StrTran(Time(), ":", "")
	Local cArquivo  := ''
	Local aAnexo  	:= {}
	Local aArqNFSE	:= {}
	Local cCodVer	:= ''
	local kk		:= 1
	Local lRet      := .F.
	Local cEmail    := ''
	local cArqLoc 	:= GetTempPath()
	local cHBody 	:= ''
	Local cNomCli:=''
	Default cNota 	:= SF2->F2_DOC
	Default cSerie 	:= SF2->F2_SERIE
	if !empty(cNota)
		SF2->(DbSetorder(1))
		SF2->(DbSeek(xfilial("SF2")+ cNota + cSerie))
	endif
	cArquivo  :="RPS_"+cNota + "_" + cSerie
	cDOCPRN:=left(SF2->F2_DOC,4)+"/"+RIGHT(SF2->F2_DOC,5)
	SF3->(dbSetOrder(6))
	SF3->(DbSeek(xfilial("SF3")+ cNota + cSerie))
	cCodVer:=alltrim(SF3->F3_CODNFE)
	SA1->( DbSetOrder(1))  // G1_FILIAL + G1_COMP + G1_COD
	SA1->( DbSeek(xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA ))
	cNomCli:=alltrim(SA1->A1_NREDUZ)
	cEmail:=alltrim(SA1->A1_EMAIL)+iif(len(alltrim(SA1->A1_MAILCOB))>0,','+alltrim(SA1->A1_MAILCOB),'')
	cEmail:=StrTran(cEmail,';',',')
	aAreaNFES:=GETAREA()
	if UPPER(alltrim(cSerie)) == "RPS"
		cHBody := HTMFSE()
		cHBody:= StrTran(cHBody,'%NFSEECORE%',cDOCPRN)
		cHBody:= StrTran(cHBody,'%NFSCODVER%',cCodVer)
		cHBody:= StrTran(cHBody,'%VALORBRUTO%',transform(SF2->F2_VALBRUT,"@E 999,999,999.99"))
		cHBody:= StrTran(cHBody,'%VALORIMPOSTO%',transform(SF2->(F2_VALCSLL + F2_VALCOFI + F2_VALPIS + F2_VALIRRF),"@E 999,999,999.99"))
		if SF2->(F2_VALCSLL + F2_VALCOFI + F2_VALPIS + F2_VALIRRF) >0
			cMesNFSE:= "(1,5% de IR, 0,65% de PIS, 3% de COFINS 1,00% de CSLL  / Total: 6,15%)"
		else
			cMesNFSE:= "(Operação Isenta de retenções)"
		endif
		cHBody:= StrTran(cHBody,'%VENCTO%',dtoc(SE1->E1_VENCREA))
		cHBody:= StrTran(cHBody,'%MESSAGEMIMP%',cMesNFSE)
		cHBody:= StrTran(cHBody,'%VALORTOTAL%',transform(SF2->(F2_VALBRUT - (F2_VALCSLL + F2_VALCOFI + F2_VALPIS + F2_VALIRRF)),"@E 999,999,999.99"))
		U_RPSPDF1(cNota,SA1->A1_COD,cSerie,cArqLoc,cArquivo)
		aAdd(aAnexo,'\spool\'+cArquivo+'.pdf')
		cIdent := RetIdEnti()
		aArqNFSE:=u_LFNFSEX(cIdEnt,cSerie,cNota,cNota,cArqLoc)
		for kk:=1 to len(aArqNFSE)
			_CopyFile( aArqNFSE[kk,1] , '\spool\'+aArqNFSE[kk,2])
			aAdd(aAnexo,'\spool\'+aArqNFSE[kk,2])
		next kk
	endif
	restarea(aAreaNFES)
	if len(azAnexo:=U_LFBOL()) >0
		for kk:=1 to len(azAnexo)
			aadd(aAnexo,azAnexo[kk])
		next
	endif
	if u_Leefer()
		cEmail:='assis@leef.com.br'
		MsgAlert("Os  destinatários serão :" + CRLF + cEmail , "Hey Leefer !")
	endif
	if len(aAnexo) >0
//		lRet:= U_SLMAIL(cEmail,aAnexo,cHBody,,"Envio NFS-e(XML+PDF) e Boleto")
		lRet:= U_SLMAIL(cEmail,aAnexo,cHBody,,"Nota Fiscal N° ("+cDOCPRN+") - " +cNomCli + " - e-Core Soluções em TI")
		if lRet
			//
		endif
	endif
Return

user function LFBOL
	Local aArrBol   := {}
	Local cSeek     := xFilial("SE1")
	Local cCamBol   := ''
	cSeek += PadR( SF2->F2_CLIENTE, TamSX3("E1_CLIENTE")[01])
	cSeek += PadR( SF2->F2_LOJA   , TamSX3("E1_LOJA")[01])
	cSeek += PadR( SF2->F2_PREFIXO, TamSX3("E1_PREFIXO")[01])
	cSeek += PadR( SF2->F2_DOC    , TamSX3("E1_NUM")[01])
	//cSeek += PadR( " "            , TamSX3("E1_PARCELA")[01])
	//cSeek += "NF"
	SE1->(dbSetOrder(2))
	If SE1->(dbSeek(cSeek))
		do while SE1->(E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM) == cSeek
			IF alltrim(SE1->E1_TIPO) <> "NF"
				SE1->(DbSkip())
				loop
			endif
			cCamBol:=U_PrntB33(.F.)
			if len(alltrim(cCamBol)) > 0
				aadd(aArrBol,cCamBol)
			endif
			SE1->(DbSkip())
		enddo
	endif
return(aArrBol)




Static Function HTMFSE()
	Local cHtml:=''
	Local lCobBol := len(alltrim(SE1->E1_CODBAR))>0
	cHtml += '	 <html>'
	cHtml += '	 <head>'
	cHtml += '	     <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />'
	cHtml += '	     <meta charset="utf-8">'
	cHtml += '	     <style>'
	cHtml += '	         td#blocoN {'
	cHtml += '	             border: 0px;'
	cHtml += '	             font-weight: bold;'
	cHtml += '	         }'
	cHtml += '	         table#Fontverdana {'
	cHtml += '	             border: 0px;'
	cHtml += '	             font-family: verdana;'
	cHtml += '	         }'
	cHtml += '	         td#bloco {'
	cHtml += '	             border: 0px;'
	cHtml += '	         }'
	cHtml += '	         td#blocoA {'
	cHtml += '	             border: 0px;'
	cHtml += '	             background-color: yellow;'
	cHtml += '	         }'
	cHtml += '	         span#blocoA {'
	cHtml += '	             border: 0px;'
	cHtml += '	             background-color: yellow;'
	cHtml += '	         }'
	cHtml += '	         td#rodape {'
	cHtml += '	             color: red;'
	cHtml += '	             border: 0px;'
	cHtml += '	             font-style: italic;'
	cHtml += '	         }'
	cHtml += '	     </style>'
	cHtml += '	 </head>'
	cHtml += '	 <body>'
	cHtml += '	     <table>'
	cHtml += '			<tr>'
	cHtml += '	         </tr>'
	cHtml += '	     </table><BR /></BR>'

	cHtml += '	     <table style="width:80%" id="Fontverdana">'
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco">Prezado cliente,</td>'
	cHtml += '	         </tr>'
	cHtml += '	     </table>'
	cHtml += '	     <br>'
	cHtml += '	     <table style="width:80%" id="Fontverdana">'
	if lCobBol
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Segue em anexo cópia da RPS N° %NFSEECORE%, juntamente com o boleto para pagamento.</td>'
		cHtml += '	         </tr>'
	else
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Segue em anexo cópia da RPS N° %NFSEECORE%, junto com os dados bancários para pagamento.</td>'
		cHtml += '	         </tr>'
	endif
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco"><br></td>'
	cHtml += '	         </tr>'
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco">Abaixo segue detalhes do pagamento:</td>'
	cHtml += '	         </tr>'
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco"><br></td>'
	cHtml += '	         </tr>'
	cHtml += '	         <tr>'
	cHtml += '	             <td>Valor Bruto     :    R$  %VALORBRUTO%</td>'
	cHtml += '	         </tr>'
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco">(-) Impostos:     R$   %VALORIMPOSTO%  %MESSAGEMIMP%</td>'
	cHtml += '	         </tr>'
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco">Total a Pagar:    R$   %VALORTOTAL%</td>'
	cHtml += '	         </tr>'
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco"><br></td>'
	cHtml += '	         </tr>'
	if lCobBol
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Forma de Pagamento: Boleto, Parcela única</td>'
		cHtml += '	         </tr>'
	else
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Forma de Pagamento: Depósito, Parcela única</td>'
		cHtml += '	         </tr>'
	endif
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco">Vencimento: %VENCTO%</td>'
	cHtml += '	         </tr>'
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco"><br></td>'
	cHtml += '	         </tr>'
	cHtml += '	         <td id="bloco"><span id="blocoA">Favor confirmar o recebimento deste e-mail.</span></td>'
	cHtml += '	     </table>'
	cHtml += '	     <br><br>'
	cHtml += '	     <table style="width:80%" id="Fontverdana">'
	if cEmpAnt == '01'  .and. !(lCobBol)
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Dados Bancários e-Core Soluções em TI:</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco"></td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Banco: Banco Santander (033)</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Agência: 2090</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Conta Corrente: 13001419-4</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">CNPJ: 03.182.155/0001-84</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Chave PIX: 03182155000184</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Razão Social: E-CORE SOLUÇÕES EM TECNOLOGIA DA INFORMAÇÃO LTDA</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco"><br></td>'
		cHtml += '	         </tr>'
	elseif cEmpAnt == '05' .and. !(lCobBol)
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Dados Bancários MLV</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco"></td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Banco: Banco Santander (033)</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Agência: 3834</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Conta Corrente: 13004209-5</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">CNPJ: 15.111.904/0001-61</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Chave PIX: 15111904000161</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Razão Social: MLV PRODUTOS E SERVICOS EM TECNOLOGIA DA INFORMACA</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco"><br></td>'
		cHtml += '	         </tr>'
	else
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco"><br></td>'
		cHtml += '	         </tr>'
	endif
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco">Qualquer dúvida, estou à disposição.</td>'
	cHtml += '	         </tr>'
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco"><br></td>'
	cHtml += '	         </tr>'

	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco">Para visualizar a NFS-e,  %NFSEECORE% com o Cod. de Verificação (%NFSCODVER%), favor acessar o site da prefeitura de POA pelo link: <a href="https://nfe.portoalegre.rs.gov.br/nfse/pages/consultaNFS-e_cidadao.jsf">https://nfe.portoalegre.rs.gov.br/nfse/pages/consultaNFS-e_cidadao.jsf</a><br></td>'
	cHtml += '	         </tr>'
	if lCobBol
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">Este documento está adequado às normas da Lei Geral de Proteção de Dados Pessoais, LGPD n° 13.709/2018.</td>'
		cHtml += '	         </tr>'
		cHtml += '	         <tr>'
		cHtml += '	             <td id="bloco">O boleto de cobrança anexo está protegido por senha, os 6 primeiros digitos de seu CNPJ/CPF.</td>'
		cHtml += '	         </tr>'
	endif
	cHtml += '	         <tr>'
	cHtml += '	             <td id="bloco"><br></td>'
	cHtml += '	         </tr>'

	cHtml += '	     </table>'
	cHtml += '	 </body>'
	cHtml += '	 </html>'
Return(cHtml)





