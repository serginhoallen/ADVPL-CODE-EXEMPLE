#include "Totvs.ch"
#include "Protheus.ch"
#Include "RwMake.ch" 
#Include "TbiConn.ch"
#INCLUDE "AP5MAIL.CH"

/*/
========================================================================================
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦|¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦||||||¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦|||||¦¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Programa   ¦ ECMSGEMGCT                                      ¦ Versão ¦    01    ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Autores    ¦ Advpl - Cassiano Mendes - Econsiste             ¦ Data   ¦ 22/07/20 ¦¦¦
¦¦¦            ¦ Html  - Bruna Larissa - Tiunfo                  ¦        ¦          ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Descriçào  ¦ Monta o corpo do Email disparado pelos eventos do módulo SIGAGCT    ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Uso        ¦ Gestão de Contratos - Eventos                                       ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Parâmetros ¦ nWorkflow:  1 - Inclusão de Contrato                                ¦¦¦
¦¦¦            ¦             2 - Revisão de Contrato                                 ¦¦¦
¦¦¦            ¦             3 - Solic. Finalizacao de Contrato                      ¦¦¦
|||            |                                                                     |||
¦¦¦            ¦ aDados[1] -  Dados do Cabeçalho do Contrato                         ¦¦¦
¦¦¦            ¦ aDados[2] -  Dados do Fornecdor/Cliente do Contrato                 ¦¦¦
¦¦¦            ¦ aDados[3] -  Dados da Planilha do Contrato                          ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦||||||¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦|||||¦
========================================================================================
/*/

User Function ECMSGEMGCT(nWorkflow,aDados)

Local nContrato := aDados[1][1] //AAdd(aContrato,cContrato)       // Nr Contrato
Local nRevisao  := aDados[1][2] //AAdd(aContrato,cRevisao)        // Revisão
Local cSituacao := fVerifSit(aDados[1][3]) //AAdd(aContrato,cSituacao)       // Situalçai
Local dDtInicio := DTOC(aDados[1][4]) //AAdd(aContrato,cDtInicio)       // Dt Inicio
Local dDtFim    := DTOC(aDados[1][5]) //AAdd(aContrato,cDtFim)          // Dt Inicio
Local dDtAssinat:= IIF(vazio(aDados[1][6]),"",DTOC(aDados[1][6])) //AAdd(aContrato,cDtAssin)        // Dt Inicio
Local cMedVig   := IIF(aDados[1][7] == "1","Dias", IIF(aDados[1][7] == "2","Meses", IIF(aDados[1][7] == "3","Anos","Indeterminado"))) //AAdd(aContrato,cUMVigen)        // UM. Vigência
Local nVig      := cValtoChar(aDados[1][8]) //AAdd(aContrato,cVigencia)       // Vigência
Local nTpContra := aDados[1][9] //AAdd(aContrato,cDescCont)       // Descricao☺ Tipo de Contrato
Local cGrpAprov := aDados[1][10] //AAdd(aContrato,cGrpAprov)      // Grupo de Aprocação
Local cUsuario  := aDados[1][11] //AAdd(aContrato,UsrFullName())  // Usuário Logado
//Local cCodRev   := aDados[1][12] //AAdd(aContrato,CTipoRev)     // Cod Revisao
Local cTipoRev  := aDados[1][13] //AAdd(aContrato,cDescTpRev)     // Desc Revisao

Local cMsg      := ""
Local cTitulo   := ""
Local lCtrlCor  := .F.
Local cCtrlCor  := 'style="background-color: #DCDCDC"'

    If nWorkflow == 1 
        cTitulo := "Novo Contrato"
    ElseIf nWorkflow == 2 
        cTitulo := "Nova Revisao de Contrato"
    ElseIf nWorkflow == 3
        cTitulo := "Finalizacao de Contrato"
    End

    // cMsg += FwNoAccent( ' <!DOCTYPE html> '+CRLF'
    // cMsg += FwNoAccent( ' <html> '+CRLF'
    // cMsg += FwNoAccent( ' <head> '+CRLF'
    // cMsg += FwNoAccent( ' 	<meta charset="utf-8"> '+CRLF'
    // cMsg += FwNoAccent( ' 	<meta name="viewport" content="width=device-width, initial-scale=1.0" /> '+CRLF'
    // cMsg += FwNoAccent( '</head> ' + CRLF )
    cMsg += FwNoAccent( '<body style="outline: 0; width: 100%; min-width: 100%; height: 100%; -webkit-text-size-adjust: 100%; -ms-text-size-adjust: 100%; font-family: Helvetica, Arial, sans-serif; line-height: 24px; font-weight: normal; font-size: 16px; -moz-box-sizing: border-box; -webkit-box-sizing: border-box; box-sizing: border-box; margin: 0; padding: 0; border: 0; background-color: #ffffff;"> ' + CRLF )
    cMsg += FwNoAccent( '	<div style= "padding: 35px 50px; font-size:18px;" > ' + CRLF )
    cMsg += FwNoAccent( '		<!-- CABEÇALHO --> ' + CRLF )
    cMsg += FwNoAccent( '		<table align="center" cellpadding="10" cellspacing="0" > ' + CRLF )
    cMsg += FwNoAccent( '			<tr> ' + CRLF )
    cMsg += FwNoAccent( '				<td> ' + CRLF )
    cMsg += FwNoAccent( '					<img src="http://172.25.1.189:8000/workflow/imagens/logo.png" alt="Triunfo Concebra" style="display: block;"  /> ' + CRLF )
    cMsg += FwNoAccent( '				</td> ' + CRLF )
    cMsg += FwNoAccent( '				<td> ' + CRLF )
    cMsg += FwNoAccent( '					<p align="center" style="font-size: 24px;">'+cTitulo+'</p> ' + CRLF )
    cMsg += FwNoAccent( '				</td> ' + CRLF )
    cMsg += FwNoAccent( '			</tr> ' + CRLF )
    cMsg += FwNoAccent( '		</table> ' + CRLF )
    cMsg += FwNoAccent( '		<table align="center" cellpadding="10" cellspacing="0" > ' + CRLF )
    cMsg += FwNoAccent( '			<tr> ' + CRLF )
    cMsg += FwNoAccent( ' ' + CRLF )
    cMsg += FwNoAccent( '			</tr> ' + CRLF )
    cMsg += FwNoAccent( '			<tr> ' + CRLF )
    cMsg += FwNoAccent( '				<th align="center" valign="top" style="min-height: 1px; font-weight: normal; width: 50%; margin: 0;"> ' + CRLF )
    cMsg += FwNoAccent( '					<p style="margin: 0;" align="center"><b>Numero do Contrato: </b>'+nContrato+'</p> ' + CRLF )
    cMsg += FwNoAccent( '				</th> ' + CRLF )
    cMsg += FwNoAccent( '				<th align="center" valign="top" style="min-height: 1px; font-weight: normal; width: 50%; margin: 0;"> ' + CRLF )
    cMsg += FwNoAccent( '					<p style="margin: 0;" align="center"><b>Situacao: </b>'+cSituacao+'</p> ' + CRLF )
    cMsg += FwNoAccent( '				</th> ' + CRLF )
    cMsg += FwNoAccent( '			</tr> ' + CRLF )
    cMsg += FwNoAccent( '		</table> ' + CRLF )
    cMsg += FwNoAccent( '		<hr style="margin-bottom: 20px"> ' + CRLF )
    cMsg += FwNoAccent( ' ' + CRLF )
    cMsg += FwNoAccent( '		<!-- TABELA COM AS INFORMACOES DO CONTRATO --> ' + CRLF )
    cMsg += FwNoAccent( '		<table border="0" cellpadding="0" cellspacing="0"> ' + CRLF )
    cMsg += FwNoAccent( '			<tbody> ' + CRLF )
    cMsg += FwNoAccent( '				<tr> ' + CRLF )
    cMsg += FwNoAccent( '					<td align="center" style="line-height: 24px; font-size: 16px; padding: 0 16px;"> ' + CRLF )
    cMsg += FwNoAccent( '						<table align="center" cellpadding="10" cellspacing="0"> ' + CRLF )
    cMsg += FwNoAccent( '							<tbody> ' + CRLF )
    cMsg += FwNoAccent( '								<tr> ' + CRLF )
    cMsg += FwNoAccent( '									<td align="left"> ' + CRLF )
    cMsg += FwNoAccent( '										<h4 style="margin-bottom: 0; font-weight: 500; font-size: 18px; line-height: 28.8px;">Informacoes do Contrato</h4> ' + CRLF )
    cMsg += FwNoAccent( '										<table class="table table-responsive table-striped" cellpadding="0" cellspacing="25" > ' + CRLF )
    cMsg += FwNoAccent( '											<tr align="left"> ' + CRLF )
    cMsg += FwNoAccent( '												<td> ' + CRLF )
    cMsg += FwNoAccent( '													<p style="margin: 0;"><b>Data Inicio: </b>'+dDtInicio+'</p> ' + CRLF )
    cMsg += FwNoAccent( '												</td> ' + CRLF )
    cMsg += FwNoAccent( '												<td> ' + CRLF )
    cMsg += FwNoAccent( '													<p style="margin: 0;"><b>Data Fim: </b>'+dDtFim+'</p> ' + CRLF )
    cMsg += FwNoAccent( '												</td> ' + CRLF )
    cMsg += FwNoAccent( '												<td> ' + CRLF )
    cMsg += FwNoAccent( '													<p style="margin: 0;"><b>Data Assinatura: </b>'+dDtAssinat+'</p> ' + CRLF )
    cMsg += FwNoAccent( '												</td> ' + CRLF )
    cMsg += FwNoAccent( '											</tr> ' + CRLF )

    If nWorkflow == 1
        cMsg += FwNoAccent( '											<tr align="left"> ' + CRLF )
        cMsg += FwNoAccent( '												<td> ' + CRLF )
        cMsg += FwNoAccent( '													<p style="margin: 0;"><b>Medida de Vigencia: </b>'+cMedVig+'</p> ' + CRLF )
        cMsg += FwNoAccent( '												</td> ' + CRLF )
        cMsg += FwNoAccent( '												<td> ' + CRLF )
        cMsg += FwNoAccent( '													<p style="margin: 0;"><b>Vigencia: </b>'+nVig+'</p> ' + CRLF )
        cMsg += FwNoAccent( '												</td> ' + CRLF )
        cMsg += FwNoAccent( '												<td> ' + CRLF )
        cMsg += FwNoAccent( '													<p style="margin: 0;"><b>Tipo de Contrato: </b>'+nTpContra+'</p> ' + CRLF )
        cMsg += FwNoAccent( '												</td> ' + CRLF )
        cMsg += FwNoAccent( '											</tr> ' + CRLF )
    ElseIf nWorkflow == 2
        cMsg += FwNoAccent( '                                           <tr align="left"> ' + CRLF )
        cMsg += FwNoAccent( ' 	                                            <td> ' + CRLF )
        cMsg += FwNoAccent( ' 		                                            <p style="margin: 0;"><b>Revisao: </b>'+nRevisao+'</p> ' + CRLF )
        cMsg += FwNoAccent( ' 	                                            </td> ' + CRLF )
        cMsg += FwNoAccent( '                               	            <td> ' + CRLF )
        cMsg += FwNoAccent( ' 		                                            <p style="margin: 0;"><b>Tipo de Revisao: </b>'+cTipoRev+'</p> ' + CRLF )
        cMsg += FwNoAccent( ' 	                                            </td> ' + CRLF )
        cMsg += FwNoAccent( ' 	                                            <td> ' + CRLF )
        cMsg += FwNoAccent( ' 		                                            <p style="margin: 0;"><b>Tipo de Contrato: </b>'+nTpContra+'</p> ' + CRLF )
        cMsg += FwNoAccent( ' 	                                            </td> ' + CRLF )
        cMsg += FwNoAccent( '                                           </tr> ' + CRLF )    
    EndIf

    IF nWorkflow <> 3
        cMsg += FwNoAccent( '											<tr align="left"> ' + CRLF )
        cMsg += FwNoAccent( '												<td> ' + CRLF )
        cMsg += FwNoAccent( '													<p style="margin: 0;"><b>Grupo Aprovador: </b>'+cGrpAprov+'</p> ' + CRLF )
        cMsg += FwNoAccent( '												</td> ' + CRLF )
        cMsg += FwNoAccent( '											</tr> ' + CRLF )
        cMsg += FwNoAccent( '											<tr align="left"> ' + CRLF )
        cMsg += FwNoAccent( '												<td> ' + CRLF )
        cMsg += FwNoAccent( '													<p style="margin: 0;"><b>Usuario de Inclusao: </b>'+cUsuario+'</p> ' + CRLF )
        cMsg += FwNoAccent( '												</td> ' + CRLF )
        cMsg += FwNoAccent( '											</tr> ' + CRLF )
    ElseIf nWorkflow == 3
        cMsg += FwNoAccent( '                                           <tr align="left"> ' + CRLF )
        cMsg += FwNoAccent( '                                           	<td> ' + CRLF )
        cMsg += FwNoAccent( ' 		                                            <p style="margin: 0;"><b>Revisao: </b>'+nRevisao+'</p> ' + CRLF )
        cMsg += FwNoAccent( ' 	                                            </td> ' + CRLF )
        cMsg += FwNoAccent( '                                       	    <td> ' + CRLF )
        cMsg += FwNoAccent( ' 		                                            <p style="margin: 0;"><b>Usuario de Inclusao: </b>'+cUsuario+'</p> ' + CRLF )
        cMsg += FwNoAccent( ' 	                                            </td> ' + CRLF )
        cMsg += FwNoAccent( '                                           </tr> ' + CRLF )
    EndIf

    cMsg += FwNoAccent( '										</table> ' + CRLF )
    cMsg += FwNoAccent( '									</td> ' + CRLF )
    cMsg += FwNoAccent( '								</tr> ' + CRLF )
    cMsg += FwNoAccent( '							</tbody> ' + CRLF )
    cMsg += FwNoAccent( '						</table> ' + CRLF )
    cMsg += FwNoAccent( '					</td> ' + CRLF )
    cMsg += FwNoAccent( '				</tr> ' + CRLF )
    cMsg += FwNoAccent( '			</tbody> ' + CRLF )
    cMsg += FwNoAccent( '		</table> ' + CRLF )
    cMsg += FwNoAccent( ' ' + CRLF )
    
    If Len(aDados[2]) > 0 
        cMsg += FwNoAccent( '		<!-- TABELA COM OS DADOS DOS FORNECEDORES --> ' + CRLF )
        cMsg += FwNoAccent( '		<table border="0" cellpadding="10" cellspacing="0"> ' + CRLF )
        cMsg += FwNoAccent( '			<tbody> ' + CRLF )
        cMsg += FwNoAccent( '				<tr> ' + CRLF )
        cMsg += FwNoAccent( '					<td align="center" style="line-height: 24px; font-size: 16px; padding: 0 16px;"> ' + CRLF )
        cMsg += FwNoAccent( '						<table align="center" cellpadding="10" cellspacing="0"> ' + CRLF )
        cMsg += FwNoAccent( '							<tbody> ' + CRLF )
        cMsg += FwNoAccent( '								<tr> ' + CRLF )
        cMsg += FwNoAccent( '									<td align="left"> ' + CRLF )
        cMsg += FwNoAccent( '										<h4 style="margin-bottom: 0; font-weight: 500; font-size: 18px; line-height: 28.8px;">Fornecedores</h4> ' + CRLF )
        cMsg += FwNoAccent( '										<table cellpadding="10" cellspacing="0" > ' + CRLF )
        cMsg += FwNoAccent( '											<!-- Cabeçalho da tabela --> ' + CRLF )
        cMsg += FwNoAccent( '											<thead>  ' + CRLF )
        cMsg += FwNoAccent( '												<tr align="left"> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Codigo</th> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Loja</th> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Nome</th> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">CNPJ</th> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Planilha ' + CRLF )
        cMsg += FwNoAccent( '													</th> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Saldo</th> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Valor Total</th> ' + CRLF )
        cMsg += FwNoAccent( '												</tr> ' + CRLF )
        cMsg += FwNoAccent( '											</thead> ' + CRLF )

        For nI:= 1 to Len(aDados[2])

            cCodForCli := aDados[2][nI][1]
            cLojForCli:= aDados[2][nI][2]
            cNomForCli:= aDados[2][nI][3]
            cCgcForCli:= AllTrim(Transform(aDados[2][nI][4],PesqPict("SA1","A1_CGC")))
            cPlaForCli:= aDados[2][nI][5]
            nSaldoPlan:= AllTrim(Transform(aDados[2][nI][6],PesqPict("CNA","CNA_SALDO")))
            nVlrTotPla:= AllTrim(Transform(aDados[2][nI][7],PesqPict("CNA","CNA_VLTOT")))

            cMsg += FwNoAccent( '											<!-- Cada linha da tabela --> ' + CRLF )
            cMsg += FwNoAccent( '											<tr align="left" '+cCtrlCor+'> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+cCodForCli+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+cLojForCli+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+cNomForCli+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+cCgcForCli+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+cPlaForCli+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+nSaldoPlan+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+nVlrTotPla+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '											</tr> ' + CRLF )

            If lCtrlCor
                cCtrlCor := 'style="background-color: #DCDCDC"'
                lCtrlCor := .F.
            Else
                cCtrlCor := ''
                lCtrlCor := .T.
            EndIf

        Next nI

        cMsg += FwNoAccent( '										</table> ' + CRLF )
        cMsg += FwNoAccent( '									</td> ' + CRLF )
        cMsg += FwNoAccent( '								</tr> ' + CRLF )
        cMsg += FwNoAccent( '							</tbody> ' + CRLF )
        cMsg += FwNoAccent( '						</table> ' + CRLF )
        cMsg += FwNoAccent( '					</td> ' + CRLF )
        cMsg += FwNoAccent( '				</tr> ' + CRLF )
        cMsg += FwNoAccent( '			</tbody> ' + CRLF )
        cMsg += FwNoAccent( '		</table> ' + CRLF )
        cMsg += FwNoAccent( ' ' + CRLF )

    EndIf

    If  Len(aDados[3]) > 0 
        cMsg += FwNoAccent( '		<!-- PLANILHAS --> ' + CRLF )
        cMsg += FwNoAccent( '		<table border="0" cellpadding="10" cellspacing="0"> ' + CRLF )
        cMsg += FwNoAccent( '			<tbody> ' + CRLF )
        cMsg += FwNoAccent( '				<tr> ' + CRLF )
        cMsg += FwNoAccent( '					<td align="center" style="line-height: 24px; font-size: 16px; padding: 0 16px;"> ' + CRLF )
        cMsg += FwNoAccent( '						<table align="center" cellpadding="10" cellspacing="0"> ' + CRLF )
        cMsg += FwNoAccent( '							<tbody> ' + CRLF )
        cMsg += FwNoAccent( '								<tr> ' + CRLF )
        cMsg += FwNoAccent( '									<td align="left"> ' + CRLF )
        cMsg += FwNoAccent( '										<h4 style="margin-bottom: 0; font-weight: 500; font-size: 18px; line-height: 28.8px;">Planilhas</h4> ' + CRLF )
        cMsg += FwNoAccent( '										<table cellpadding="10" cellspacing="0" > ' + CRLF )
        cMsg += FwNoAccent( '											<!-- Cabeçalho da tabela --> ' + CRLF )
        cMsg += FwNoAccent( '											<thead>  ' + CRLF )
        cMsg += FwNoAccent( '												<tr align="left"> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Planilha</th> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Codigo do Produto</th> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Descricao do Produto</th> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Unidade Medida</th> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Quantidade ' + CRLF )
        cMsg += FwNoAccent( '													</th> ' + CRLF )
        cMsg += FwNoAccent( '													<th style="border-top-width:1px; border-top-color: #e9ecef; border-top-style: solid;">Preco Unitario ' + CRLF )
        cMsg += FwNoAccent( '													</th> ' + CRLF )
        cMsg += FwNoAccent( '												</tr> ' + CRLF )
        cMsg += FwNoAccent( '											</thead> ' + CRLF )

        cCtrlCor := 'style="background-color: #DCDCDC"'
        lCtrlCor := .F.

        For nI:= 1 to Len(aDados[3])

            cPlanilha:= aDados[3][nI][1]
            cCodProd := aDados[3][nI][2]
            cDescProd:= aDados[3][nI][3]
            cUdProd  := aDados[3][nI][4]
            nQtdProd := AllTrim(Transform(aDados[3][nI][5],PesqPict("CNB","CNB_QUANT")))
            nVlrUnit := AllTrim(Transform(aDados[3][nI][6],PesqPict("CNB","CNB_VLUNIT")))
        
            cMsg += FwNoAccent( '											<!-- Cada linha da tabela --> ' + CRLF )
            cMsg += FwNoAccent( '											<tr align="left" '+cCtrlCor+'> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+cPlanilha+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+cCodProd+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+cDescProd+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+cUdProd+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+nQtdProd+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '												<td><p style="margin: 0;">'+nVlrUnit+'</p></td> ' + CRLF )
            cMsg += FwNoAccent( '											</tr> ' + CRLF )

            If lCtrlCor
                cCtrlCor := 'style="background-color: #DCDCDC"'
                lCtrlCor := .F.
            Else
                cCtrlCor := ''
                lCtrlCor := .T.
            EndIf

        Next nI

        cMsg += FwNoAccent( '										</table> ' + CRLF )
        cMsg += FwNoAccent( '									</td> ' + CRLF )
        cMsg += FwNoAccent( '								</tr> ' + CRLF )
        cMsg += FwNoAccent( '							</tbody> ' + CRLF )
        cMsg += FwNoAccent( '						</table> ' + CRLF )
        cMsg += FwNoAccent( '					</td> ' + CRLF )
        cMsg += FwNoAccent( '				</tr> ' + CRLF )
        cMsg += FwNoAccent( '			</tbody> ' + CRLF )
        cMsg += FwNoAccent( '		</table> ' + CRLF )
    EndIf

    cMsg += FwNoAccent( ' 	</div> '+CRLF )
    cMsg += FwNoAccent( ' </body> '+CRLF )
    // cMsg += FwNoAccent( ' </html> '+CRLF'

Return cMsg

//=====================================
// Verifica situação
//=====================================
Static Function fVerifSit(cSituacao)

Local cRet := ""

    If cSituacao == '01' 
        cRet := "Cancelado"
    ElseIf cSituacao == '02'
        cRet := "Elaboracao"
    ElseIf cSituacao == '03'
        cRet := "Emitido"
    ElseIf cSituacao == '04'
        cRet := "Aprovacao"
    ElseIf cSituacao == '05'
        cRet := "Vigente"
    ElseIf cSituacao == '06'
        cRet := "Paralisa"
    ElseIf cSituacao == '07'
        cRet := "Sol. Finalizacao"
    ElseIf cSituacao == '08'
        cRet := "Finalizado"
    ElseIf cSituacao == '09'
        cRet := "Revisao"
    ElseIf cSituacao == '10'
        cRet := "Revisado"
    EndIf

Return cRet

