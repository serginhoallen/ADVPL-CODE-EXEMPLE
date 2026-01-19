#INCLUDE "RWMAKE.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DV_MCE    º Autor ³ Jose Vergani       º Data ³  11/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Workflow que envia as informacoes de movimentacoes de con- º±±
±±º          ³ servadoras realizadas durante a semana pelos vendedores    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function DV_MCE()

//(PARA ISSO FUNCIONAR TEM Q TER O INCLUDE TBICONN.CH)
prepare environment empresa "01" filial "00"

//Processa({|lEnd| BuildInf()}) --nao usar processa! nao pode ser utilizada
//                              --nenhuma rotina visual
BuildInf()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³BuildInf  º Autor ³ Jose Vergani       º Data ³  11/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao que monta as informacoes e manda o e-mail           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BuildInf()

Local _aAreaQry  := GetArea()
Local _aAreaQry2 := ""
Local cTmpAlias  := GetNextALias()
Local cTmpAlias2 := ""
Local _sQuery    := ""

_xEmail          := Space(50)
_cCoordenador    := ""
cMailCoord       := ""

//SELECIONA O COORDENADOR
_sQuery := ""
_sQuery += " SELECT SA3.A3_COD, "
_sQuery += "        SA3.A3_NOME, "
_sQuery += "        SA3.A3_EMAIL "
_sQuery += "   FROM "+RetSQLName("SA3")+" SA3 "
_sQuery += "  WHERE SA3.D_E_L_E_T_ = '' "
_sQuery += "    AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"' "
_sQuery += "    AND SA3.A3_SUPER   = '' "
_sQuery += "    AND SA3.A3_COD     IN ('200   ','201   ','202   ','203   ') "
DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.T.,.F.)
While !(cTmpAlias)->(EOF())

	oProcess := TWFProcess():New( "MCS", "MOV.CONS.SEMANAL" )
	oProcess:NewTask( "Mov. Conservadora", "\fontes\html\MOV_CONS_SEM.HTM")
	oProcess:cSubject := "Mov. Conservadoras Semanal"
	oHTML :=oProcess:oHTML
	
	//EMAIL DO COORDENADOR
	cMailCoord := ALLTRIM((cTmpAlias)->A3_EMAIL)
	
	oHtml:ValByName( "xcoord" , ALLTRIM((cTmpAlias)->A3_COD)+" - "+ALLTRIM((cTmpAlias)->A3_NOME) )

	//BUSCA AS MOVIMENTACOES DOS VENDEDORES DO COORDENADOR POSICIONADO
	_aAreaQry2  := GetArea()
	cTmpAlias2  := GetNextALias()
	_sQuery := ""
	_sQuery += " SELECT SA1.A1_COD, "
	_sQuery += "        SA1.A1_NOME, "
	_sQuery += "        SA1.A1_VEND, "
	_sQuery += "        SZK.ZK_NUMERO, "
	_sQuery += "        SZK.ZK_DTIMPOR, "
	_sQuery += "        SZK.ZK_INICIO, "
	_sQuery += "        SZK.ZK_ADICAO, "
	_sQuery += "        SZK.ZK_SUBST, "
	_sQuery += "        SZK.ZK_ENVIA, "
	_sQuery += "        SZK.ZK_TROCA, "
	_sQuery += "        SZK.ZK_RETIRAD, "
	_sQuery += "        SZK.ZK_DOCMEMO "
	_sQuery += "   FROM "+RetSQLName("SZK")+" SZK, "
	_sQuery += "        "+RetSQLName("SA1")+" SA1 "
	_sQuery += "  WHERE SZK.D_E_L_E_T_ = '' "
	_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "    AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery += "    AND SZK.ZK_FILIAL  = '"+xFilial("SZK")+"' "
	_sQuery += "    AND SZK.ZK_CLIENTE = SA1.A1_COD "
	_sQuery += "    AND SZK.ZK_LOJACLI = SA1.A1_LOJA "
	_sQuery += "    AND SZK.ZK_STATUS  <> '4' "
	_sQuery += "    AND SA1.A1_COORDE  NOT IN ('100   ','101   ','999   ') "
	_sQuery += "    AND SA1.A1_COORDE  = '"+(cTmpAlias)->A3_COD+"' "
	_sQuery += "    AND SZK.ZK_DTIMPOR BETWEEN '"+DTOS(ddatabase-7)+"' AND '"+DTOS(ddatabase)+"' "
	_sQuery += "    AND SZK.ZK_NUMERO  BETWEEN '      ' AND 'ZZZZZZ' "
	_sQuery += "    AND SZK.ZK_CLIENTE BETWEEN '      ' AND 'ZZZZZZ' "
	_sQuery += " ORDER BY SA1.A1_COORDE, "
	_sQuery += "          SA1.A1_VEND, "
	_sQuery += "          SZK.ZK_NUMERO "
	DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias2,.T.,.F.)
	TcSetField(cTmpAlias2,"ZK_DTIMPOR","D")
	While !(cTmpAlias2)->(EOF())
	
	   //VENDEDOR   
	   AAdd( (oHtml:ValByName( "IT.XVENDEDOR"  )), ALLTRIM((cTmpAlias2)->A1_VEND) + " - " +;
	                ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+(cTmpAlias2)->A1_VEND, "A3_NREDUZ")) )
	   
	   //CLIENTE
	   AAdd( (oHtml:ValByName( "IT.XCLIENTE"  )), ALLTRIM((cTmpAlias2)->A1_COD) + " - " +;
	                ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias2)->A1_COD+"01","A1_NOME")) )
	   
	   //TIPO DE MOVIMENTACAO
	   If (cTmpAlias2)->zk_subst == "S" .And. (cTmpAlias2)->zk_troca == "N" .And.;
	      (cTmpAlias2)->zk_inicio == "N" .And. (cTmpAlias2)->zk_adicao == "N" .And.;
	      (cTmpAlias2)->zk_retirad == "N"
	      AAdd( (oHtml:ValByName( "IT.XTIPMOV"  )), "SUBSTITUICAO DE CONSERVADORA" )
	   ElseIf (cTmpAlias2)->zk_subst == "N" .And. (cTmpAlias2)->zk_troca == "S" .And.;
	          (cTmpAlias2)->zk_inicio == "N" .And. (cTmpAlias2)->zk_adicao == "N" .And.;
	          (cTmpAlias2)->zk_retirad == "N"
	      AAdd( (oHtml:ValByName( "IT.XTIPMOV"  )), "TROCA DE RAZAO SOCIAL DO CLIENTE" )
	   ElseIf (cTmpAlias2)->zk_subst == "N" .And. (cTmpAlias2)->zk_troca == "N" .And.;
	          (cTmpAlias2)->zk_inicio == "S" .And. (cTmpAlias2)->zk_adicao == "N" .And.;
	          (cTmpAlias2)->zk_retirad == "N"
	      AAdd( (oHtml:ValByName( "IT.XTIPMOV"  )), "ENVIO DE CONSERVADORA" )
	   ElseIf (cTmpAlias2)->zk_subst == "N" .And. (cTmpAlias2)->zk_troca == "N" .And.;
	          (cTmpAlias2)->zk_inicio == "N" .And. (cTmpAlias2)->zk_adicao == "S" .And.;
	          (cTmpAlias2)->zk_retirad == "N"
	      AAdd( (oHtml:ValByName( "IT.XTIPMOV"  )), "ADICAO DE CONSERVADORA" )
	   Else
	      AAdd( (oHtml:ValByName( "IT.XTIPMOV"  )), "RETIRADA DE CONSERVADORA" )
	   EndIf
	   
	   //DATA QUE A MOVIMENTACAO FOI IMPORTADA
	   AAdd( (oHtml:ValByName( "IT.XDTIMPORT"  )), Transform((cTmpAlias2)->ZK_DTIMPOR, PesqPict("SZK","ZK_DTIMPOR")) )
	   
	   //AQUI PODE SER IMPRESSO A OBSERVACAO DA MOVIMENTACAO
	   (cTmpAlias2)->(DbSkip())
	EndDo
	(cTmpAlias2)->(DbCloseArea())
	RestArea(_aAreaQry2)
   
	//oProcess:cTo   //Destinatario do Email
	//oProcess:cCC   //Copia do Email
	//oProcess:cBCC  //Copia oculta do Email
	
	oProcess:cTo  := cMailCoord
	oProcess:cBCC := "erol@diwibom.com.br"
	oProcess:Start()
	oProcess:Free()

   (cTmpAlias)->(DbSkip())
EndDo
(cTmpAlias)->(DbCloseArea())
RestArea(_aAreaQry)

Return