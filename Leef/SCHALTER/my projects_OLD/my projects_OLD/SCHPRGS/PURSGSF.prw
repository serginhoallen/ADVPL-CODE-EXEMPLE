#include "protheus.ch"            
#include "topconn.ch"
#include "ap5mail.ch"  
#include "tbiconn.ch"
#INCLUDE "tbicode.ch"  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPURSGSF   บAutor  ณJOSUE VALENTE       บ Data ณ  14/DEZ/12  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para verificacao e aviso no caso de Fornecedor com  บฑฑ   //  fonte de 06/11/17
ฑฑบ          ณ Homologacao Vencida                                        บฑฑ   // 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SCHALTER LTDA                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function PURSGSF(aParam)
    conout(replicate("=",80))
	CONOUT("Iniciando Verificacao da Validade de Fornecedores...")

	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'leef.machado' PASSWORD '741852' TABLES 'SA2' MODULO 'COM'
	
	Private _cStatus	:= ""
	Private _cItens		:= ""
	Private _cQuery		:= ""

	_cItens	:=	"<TABLE WIDTH=90%>" 
	_cItens += "<TR><TD ALIGN=LEFT WIDTH=10% BGCOLOR='#D9ECFF'><FONT SIZE='2'><B>CODIGO			</B></FONT></TD>"
	_cItens += "    <TD ALIGN=LEFT WIDTH=46% BGCOLOR='#D9ECFF'><FONT SIZE='2'><B>RAZAO SOCIAL	</B></FONT></TD>"
	_cItens += "    <TD ALIGN=LEFT WIDTH=13% BGCOLOR='#D9ECFF'><FONT SIZE='2'><B>VENCIMENTO SGS	</B></FONT></TD>"
//	_cItens += "    <TD ALIGN=LEFT WIDTH=18% BGCOLOR='#D9ECFF'><FONT SIZE='2'><B>REQ. APLICAVEL	</B></FONT></TD>"
	_cItens	+= "    <TD ALIGN=LEFT WIDTH=13% BGCOLOR='#D9ECFF'><FONT SIZE='2'><B>STATUS			</B></FONT></TD></TR>"

	CONOUT("Iniciando Selecao...")

	If Select("WA2") # 0
	   WA2->( dbCloseArea() )
	Endif

	_cQuery	+= "SELECT "
	
	_cQuery	+= "SA2.A2_COD, SA2.A2_LOJA, SA2.A2_NOME, SA2.A2_SLIMAVA, SA2.A2_MSBLQL "

	_cQuery	+= "FROM " + RetSQLName("SA2") + " SA2 "

	_cQuery	+= "WHERE SA2.A2_FILIAL = '" + xFilial("SA2") + "' "
	_cQuery	+= "AND SA2.D_E_L_E_T_ <> '*' "

	_cQuery	+= "AND SA2.A2_SSUJAVA = 'S' "
	_cQuery	+= "AND SA2.A2_SLIMAVA <= '" + dTos(dDataBase + 30) + "' "
//
//	_cQuery += "AND SA2.A2_SLIMAVA <> '        ' "
//	_cQuery += "AND SA2.A2_ULTCOM <= '" + dToS(dDataBase + 365) + "' "
	_cQuery += "AND SA2.A2_MSBLQL <> '1' "  // christian pede receber email so dos novos bloqueios - 27/10/20

    _cQuery	+= "ORDER BY SA2.A2_SLIMAVA, SA2.A2_COD, SA2.A2_LOJA "

	_cQuery := ChangeQuery(_cQuery)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"WA2", .F., .T.)

	TCSetField("WA2","A2_SLIMAVA","D",08,00)
		
	DbSelectArea("WA2")

	Do While !Eof()
	
		dbSelectArea("SA2")
		dbSetOrder(1)
		dbSeek( xFilial("SA2") + WA2->A2_COD + WA2->A2_LOJA )

		If SA2->A2_SLIMAVA < dDataBase

			Begin Transaction

				RecLock("SA2",.F.)
					SA2->A2_MSBLQL	:= "1"				
				MsUnlock()

			End Transaction

			_cStatus	:= "Bloqueado"

		Else
                
			_cStatus	:= "A  Vencer"
			
		Endif

		CONOUT( "Status: " + _cStatus + " - " + AllTrim(SA2->A2_NOME) )		
			
		_cItens += "<TR><TD ALIGN=LEFT WIDTH=10% BGCOLOR='#D9ECFF'><FONT SIZE='2'>" + WA2->A2_COD + " - " + WA2->A2_LOJA +		"</FONT></TD>"
		_cItens += "    <TD ALIGN=LEFT WIDTH=46% BGCOLOR='#D9ECFF'><FONT SIZE='2'>" + WA2->A2_NOME +							"</FONT></TD>"
		_cItens += "    <TD ALIGN=LEFT WIDTH=13% BGCOLOR='#D9ECFF'><FONT SIZE='2'>" + dToc(WA2->A2_SLIMAVA) +					"</FONT></TD>"
//		_cItens += "    <TD ALIGN=LEFT WIDTH=18% BGCOLOR='#D9ECFF'><FONT SIZE='2'>" + x3Combo("A2_TKNREQ",WA2->A2_TKNREQ) +	"</FONT></TD>"
		_cItens += "    <TD ALIGN=LEFT WIDTH=13% BGCOLOR='#D9ECFF'><FONT SIZE='2'>" + _cStatus + 								"</FONT></TD></TR>"

		dbSelectArea("WA2")
		dbSkip()
	
	EndDo

	CONOUT("Verificacao Finalizada!")

	_cItens += "</TABLE>"	

	EnviaMail()

	WA2->(dbCloseArea())

	dbSelectArea("SA2")
	
	RESET ENVIRONMENT

Return()

Static Function EnviaMail()

	Private _cServer	:= AllTrim(GetMV("MV_RELSERV"))
	Private _cConta		:= AllTrim(GetMV("MV_RELACNT"))
	Private _cPass		:= AllTrim(GetMV("MV_RELPSW"))
	Private	lAuth		:= Getmv("MV_RELAUTH")
	Private	lResult		:= .F.
	Private	cError		:= ""


//	CONOUT( "Iniciando Envio de Mail..." + " Serv: " + _cServer + " Conta: " + _cConta + " Pass: " + _cPass )

	CONNECT SMTP SERVER _cServer ACCOUNT _cConta PASSWORD _cPass  RESULT lResult

		// fazendo autenticacao 
		If lResult .And. lAuth

			lResult := MailAuth( _cConta,_cPass )

			If !lResult

				//Erro na conexao com o SMTP Server
				If lMsgError
					GET MAIL ERROR cError
					Conout("Erro de autenticacao "+cError)
				Endif

				Return(Nil)

			Endif
	
		Else
	
			If !lResult
	
				//Erro na conexao com o SMTP Server

				If lMsgError
		  			GET MAIL ERROR cError
					Conout("Erro de conexao com servidor SMTP "+cError)
				Endif

				Return(Nil)

			Endif

		EndIf

		//SEND MAIL FROM _cConta TO "suprimentos@schalter.com.br" BCC "josuev@proupper.com.br" ;
		//SEND MAIL FROM _cConta TO "suprimentos@schalter.com.br" BCC "machado@leef.com.br" ;
		SEND MAIL FROM _cConta TO "suprimentos@schalter.com.br" ;
		SUBJECT "Verificacao SGS SCHALTER - Data: " + dToc(dDatabase) + " - Hora: " + Transform(Time(),"99:99:99") ;
		BODY "<BR>Homolocagacao de Fornecedores" + "<BR><BR>" + _cItens + "<BR>" + ;
		"* TI SCHALTER -> COMPRAS - PE (PURSGFS)" + CHR(13) + CHR(10)

	DISCONNECT SMTP SERVER

//	MsgAlert("Fim","Fim")

Return()
