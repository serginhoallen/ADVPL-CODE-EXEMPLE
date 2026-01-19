#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"


user function _AvisaFat(xCodCli, xLojCli, _dDDTVISI,_cPedido)
	
	cWhere := ""
	
	//_cAlias := GetNextAlias()
	//_aArea := getArea()
	
	//FUNCOES PARA ENVIO DE HTML
	oProcess:=TWFProcess():New("WF_PED","Visitas")
	oProcess:NewTask('Inicio',"\WORKFLOW\fontes\visitas_n_reg.htm")
	oHtml   := oProcess:oHtml
/*
	DataIni := substring(DTOS(dDataBase+7),5,4)
	DataFin := substring(DTOS(dDataBase+14),5,4)
	
	cQuery := "select A1_CLASSE, A1_TEL, A1_NOME, A1_COD, A1_DTNASC, A1_VEND "   
	cQuery += " from "+RetSqlName("SA1")+" "  
	cQuery += " where " 
	cQuery += " A1_FILIAL = '" + xFilial("SA1")  + "'"
	cQuery += " and  substr(A1_DTNASC,5,4) >= '" + DataIni + "' and substr(A1_DTNASC,5,4) <= '" + DataFin +"' "
	cQuery += " and "+RetSqlName("SA1")+".D_E_L_E_T_ <> '*' "
	cQuery += " order by A1_VEND, A1_DTNASC, A1_NOME"

	//    alert(cQuery)
	TCQUERY cQuery NEW ALIAS _cAlias
	
	dbGoTop()       
 */	
	oHtml:ValByName( "cPedido", _cPedido)
	
//	While !eof()
		
		AAdd( (oHtml:ValByName( "p.nome"      )),Posicione("SA1",1,xFilial("SA1")+xCodCli+xLojCli,"A1_NOME") )
		AAdd( (oHtml:ValByName( "p.cod"       )),xCodCli)
		AAdd( (oHtml:ValByName( "p.dtvisi"    )),DTOS(_dDDTVISI))
		AAdd( (oHtml:ValByName( "p.pedido"    )),_cPedido )
  //		dbSkip()
	//Enddo
	
	//envia o e-mail
	cUser 				:= Subs(cUsuario,7,15)
	oProcess:ClientName(cUser)
	oProcess:cTo    	:= "rosa@diwibom.com.br;tiago@dwtti.com.br;"
	oProcess:cSubject  	:= "Pedido Sem Visita"
	oProcess:Start()
	
	//dbclosearea(_cAlias)
	//RestArea(_aArea)
	 
//	RESET ENVIRONMENT
Return