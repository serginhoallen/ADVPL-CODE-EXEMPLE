#include "Protheus.ch"
#include "stdwin.ch"    
#include "tbiconn.ch"    

User Function AspInit()

	conout("AspInit ")
	//SET DATE BRITISH
	//SET CENTURY ON             

Return( .t. )     


User Function AspConn()

	Local cReturn  := ''
	Local cAspPage := ''
	//Local nTimer   := Seconds()
	//Local cObs     := ''
	        
	Private _cCodUsr  := '' 
	Private _cPassUsr := '' 
    Private _cCodMot  := ''
	Private _cLjMot   := ''
	Private lLogin    := .f.
	
	cAspPage := Lower(HTTPHEADIN->MAIN)

	conout("AspConn -> " + cAspPage )

	//conout("#### 1 AspConn -> " + cAspPage )
	

    PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01" 
   

	//If cAspPage == "indlog"
	
	//	cReturn := H_INDLOG() 
		
	//ElseIf cAspPage == "login"
	If cAspPage == "login"
	
		cReturn := HtmlLogin('')

		//conout("#### 2 AspConn -> " + cvaltochar(cReturn) )
	
	ElseIf cAspPage == "u_aspconn"  // login e psw
	
		cPage    := HttpGet->idPag
		
		conout("AspConn -> " + cAspPage + " Thread Asp: " + cValtoChar( ThReadID() ) + " cPag: " + cPage )		 
    
		_cCodUsr  := Alltrim(HttpGet->CodUsr) 
		_cPassUsr := AllTrim(HttpGet->PasUsr) 
        //conout("#### 3 AspConn -> " + cAspPage  )
                                                                                                                  
	    If Empty(_cCodUsr) .Or. Empty(_cCodUsr) 
				
			cReturn := HtmlLogin('')
			//conout("#### 4 AspConn -> " + cvaltochar(cReturn) )
	
     	Else    
     		      
     		lLogin  := .f.
     			
     		 			
			cSQl    := " SELECT A2_COD,A2_LOJA "				
			cSQL    += " FROM " + RetSqlName("SA2") + " SA2 "
			cSQL    += " WHERE A2_FILIAL = '" + xFilial("SA2") + "' "
			cSQL    += " AND A2_CODWEB = '" + _cCodUsr  + "'"
			cSQL    += " AND A2_PASWEB = '" + _cPassUsr + "'"
			cSQL    += " AND D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cSQL)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TW1", .F., .T.)
			If !Eof()
				If !Empty(TW1->A2_COD) .And. !Empty(TW1->A2_LOJA)
				
					lLogin  := .t.
					_cCodMot := TW1->A2_COD
					_cLjMot  := TW1->A2_LOJA
					
				EndIf
			EndIf
			//conout("#### 5 AspConn -> " + cvaltochar(_cLjMot) )
	
			TW1->( DbCloseArea() )
			
           	If lLogin 
     			
     		    cReturn := Html200H( _cCodMot , _cLjMot ) //apontamentos certificados
                    
     	 	Else	
    	 		    
    		    cReturn := HtmlLogin( "Login invalido! Tente novamente!" )
	
     	    EndIf
     		    
        EndIf 
		
	ElseIf cAspPage == "u_ipsw210"
		    
		lGravou := .f.
		
		_cIdMot  := HttpGet->IdMot     
		_cData   := HttpGet->data 
		_cCertif := HttpGet->CodCert 
		_cCnpj   := HttpGet->cnpj 
		_cVolume := HttpGet->volume 
		_cValor  := HttpGet->valor 
		 	                                                  
	    _cCodMot := Left(  _cIdMot, 6 )
		//_cLjMot  := Posicione("SA2",1,xFilial("SA2") + cCodMot,"A2_LOJA")
		_cLjMot  := Right( _cIdMot, 2 ) 
 	                                                                                                                                   
		cNomeMot := Posicione("SA2",1,xFilial("SA2") + HttpGet->IdMot,"A2_NREDUZ")
		//conout("#### 6 AspConn -> " + cvaltochar(_cLjMot) +"  -  " + cvaltochar(_cIdMot) )
	
		aRet     := GrvCertif(_cIdMot,_cData,_cCertif,_cCnpj,_cVolume,_cValor)
		
		lGravou  := aRet[1]
		cGravou  := aRet[2]  
		            
		If lGravou  
		
		    //Informa Gravou     
		 	cReturn := Html210H(_cIdMot,_cData,_cCertif,_cCnpj,_cVolume,_cValor, _cCodMot,_cLjMot )        
		 	
	    Else
			
			conout("IPSW210 - ELSE LGRAVOU")
		 	//Volta pra Tela de Apontamento
		    cReturn := Html200H( _cCodMot , _cLjMot , cGravou ) //apontamentos certificados
  	    	    
	    EndIf
	EndIf 
	    
	RESET ENVIRONMENT
	
Return( cReturn )     
                                           
        
Static Function GrvCertif( _cIdMot,_cData,_cCertif,_cCnpj,_cVolume,_cValor)
		
	Local aRet    := {}
    Local lRet    := .t.
    Local cLog    := ''    
    Local cCodMot := Left( _cIdMot,6)
    //Local cLjMot  := Right(_cIdMot,2)  
	Local cLjMot  := Posicione("SA2",1,xFilial("SA2") + cCodMot,"A2_LOJA")
	
	//Validacao CPF/CNPJ
	lRet := CGC( _cCnpj )
	If !lRet 
	 	cLog := If( Len(_cCnpj) > 11, "CNPJ" , "CPF" ) + " Invalido! Verifique!"	
	Else
	 	//Valida Certificado 			      
        lRet := ValCertif( _cIdMot,_cCertif)
    	If !lRet 
			cLog := "Certificado Invalido! Verifique!"
        EndIf
                                    
    EndIf
	
	conout("gravacertif lret: "+If(lret,"t","f")  + " - cLog: " + cLog )
    //conout("#### 7 AspConn -> " + cvaltochar(cLjMot) )
	If lRet //Validacoes OK - grava
	
		
		dDtCert := StoD(StrTran( _cData , "-", ""))//Converte Data
	    nVolume := Val( _cVolume) //Converte Volume 
		nValor  := Val( _cValor ) //Converte Valor
             
	    cProxApont := ProxApont()
	                      
	    DbSelectArea("ZW1") 
		RecLock("ZW1",.t.)
	    ZW1->ZW1_FILIAL := xFilial("ZW1")
	    ZW1->ZW1_NUMERO := cProxApont
	    ZW1->ZW1_CODMOT := cCodMot
	    ZW1->ZW1_LJMOT  := cLjMot
	    ZW1->ZW1_CERTIF := _cCertif
	    ZW1->ZW1_DATA   := dDtCert
	    ZW1->ZW1_VOLUME := nVolume
	    ZW1->ZW1_VALOR  := nValor
	    ZW1->ZW1_CNPJ   := _cCnpj
	    ZW1->ZW1_STATUS := "A" //A=APONTADA
		ZW1->ZW1_DTINC  := dDataBase
	    MsUnLock()
	 
	    
	EndIf	
	
    
    aAdd( aRet , lRet )
    aAdd( aRet , cLog )
                
Return(aRet)        
                                 

                
Static Function ProxApont()

	Local cRet := Replicate("0",10)

	DbSelectArea("ZW1")
	cSQl    := " SELECT MAX(ZW1_NUMERO) ULTNUM "				
	cSQL    += " FROM " + RetSqlName("ZW1") 
	cSQL    += " WHERE ZW1_FILIAL = '" + xFilial("ZW1") + "' "
	cSQL    += "   AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cSQL)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TW1", .F., .T.)
	If !Eof() 
	    If !Empty(TW1->ULTNUM)
	    
			cRet := TW1->ULTNUM
			
		EndIf
	EndIf
	TW1->( DbCloseArea() )

	cRet := Soma1(cRet)

Return(cRet)
                
//Validacao Certificado          
Static Function ValCertif( _cIdMot,_cCertif)
        
	Local lRet := .T.                    
	Local cCod := SubStr( _cIdMot ,1,6)
	Local cLj  := SubStr( _cIdMot ,7,2)
	
    //primeiro verifica se certificado eh do motorista e se nao foi lancado ou cancelado    
	cSQl    := " SELECT ZF7_NUMCER "				
	cSQL    += " FROM " + RetSqlName("ZF7") + " ZF7 "
	cSQL    += " WHERE ZF7_FILIAL = '" + xFilial("ZF7") + "' "
	cSQL    += "   AND ZF7_CODMOT = '" + cCod           + "'"
	cSQL    += "   AND ZF7_LOJMOT = '" + cLj            + "'"
	cSQL    += "   AND ZF7_NUMCER = '" + _cCertif       + "'"
	cSQL    += "   AND ZF7_STATUS = 'A' " 
	cSQL    += "   AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cSQL)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TW1", .F., .T.)
	If !Eof() 
	    If !Empty(TW1->ZF7_NUMCER)
			lRet := .t.
		Else
			lRet := .F.		
		EndIf
	Else
		lRet := .F.	
	EndIf
	TW1->( DbCloseArea() )

    //verifica se ja foi apontado pelo motorista no apontamento web
    cSQl    := " SELECT ZW1_NUMERO "				
	cSQL    += " FROM " + RetSqlName("ZW1") + " ZW1 "
	cSQL    += " WHERE ZW1_FILIAL = '" + xFilial("ZW1") + "' "
	cSQL    += "   AND ZW1_CODMOT = '" + cCod           + "'"
	cSQL    += "   AND ZW1_LJMOT  = '" + cLj            + "'"
	cSQL    += "   AND ZW1_CERTIF = '" + _cCertif       + "'"
	//cSQL    += "   AND ZW1_STATUS = 'A' " 
	cSQL    += "   AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cSQL)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TW2", .F., .T.)
	If !Eof() 
	    If !Empty(TW2->ZW1_NUMERO)
	    
			lRet := .F.
			
		EndIf
		
	EndIf
	TW2->( DbCloseArea() )
				
Return(lRet)


        
//Apontamento gravado        
Static Function Html210H( _cIdMot, _cData, _cCertif, _cCnpj, _cVolume, _cValor, _cCodMot,_cLjMot  ) 

	Local cRet := ""               
	
	DbSelectArea("SA2")
	DbSetOrder(1)
	DbSeek( xFilial("SA2") + _cCodMot + _cLjMot   )
	
	cRet += "<html>"
	cRet += "<TITLE>IPS APPWEB - APONTAMENTO DE CERTIFICADO </TITLE> "
	cRet += "<body><center>"
	cRet += '<font size="5">'
	//cRet += "<b>  IPS APPWEB - Apontamento Certificado </b>" 
	
	 cRet += '	 	<TABLE width="500" border="0" align="center" cellpadding="0" cellspacing="0" '                       
	cRet += '	 			<TR>                                                           '

	cRet += '		 			<TD >'
	cRet += '  <IMG SRC="logo_ips.jpg" ALT="" ALIGN="center" WIDTH="120" HEIGHT="70" BORDER="0" ></img>'
	cRet += '		 			</TD>'
	cRet += '		 		<TD>&nbsp;&nbsp;	</TD>'

	cRet += '		 			<TD >                                               '
	cRet += '		 				<b> IPS APPWEB - Apontamento Certificado </b> '
	cRet += '					</TD>  '                
	cRet += '				</TR>      '
	cRet += '       </TABLE>'

	cRet += "<br> "
	cRet += "<br> "
	cRet += "<b> Certificado Incluido com Sucesso! </b>"
	cRet += "<br> " 
	cRet += "<br> "
	cRet += "<b> Motorista: " + SA2->A2_NREDUZ   + " </b><br>"
	cRet += "<br> "
	cRet += "<b> Data Certif: " + _cData   + " </b><br>"
	cRet += "<b> Certificado: " + _cCertif + " </b><br>"
	cRet += "<b> Cnpj/Cpf   : " + _cCnpj   + " </b><br>"
	cRet += "<b> Volume(Qtd/L)  : " + _cVolume + " </b><br>"
	cRet += "<b> Valor Total(R$): " + _cValor  + " </b><br>"
	cRet += "</font> <br />"
	cRet += "<br> "
	cRet += "<br> "                                      
	cRet += "<table><tr><td>"	 
	cRet += "<input type = 'button' value = 'Voltar' onclick = 'history.go (-1)' />"
	cRet += "</td></tr><table>"
	cRet += "</body></html>" 
		
Return( cRet )		


//HTML - Apontamentos certificados
Static Function Html200H( _cCodFor , _cLoja , _cErro ) 

	Local cRet := ""
	
	DbSelectArea("SA2")
	DbSetOrder(1)
	DbSeek( xFilial("SA2") + _cCodFor + _cLoja   )
	
	cRet += '<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Final//EN">               '
	cRet += '<HTML><HEAD>                                                             '
	cRet += '	<TITLE>IPS APPWEB - APONTAMENTO DE CERTIFICADO </TITLE>                             '
	cRet += '	<font size="6">'
	cRet += '	<META http-equiv=Content-Type content="text/html; charset=iso-8859-1"> '
	cRet += '	<LINK href="imagens/estilo.css" type=text/css rel=stylesheet>'

	cRet += '	<SCRIPT language=JavaScript>'
    cRet += '	function jLogin(){'
	cRet += '		 	if( document.form.cCodigo.value == ""  || document.form.cCnpj.value == "" || document.form.cVolume.value == "" || document.form.cValor.value == "" || document.form.cData.value == "")'
	cRet += '		 	alert("Por favor preencha o Campos!");		'
	cRet += '		 	document.form.action = "U_IPSW210.APW?IdMot='+ _cCodFor + _cLoja +'&CodCert="+document.form.cCodigo.value+"&Cnpj="+document.form.cCnpj.value+"&Volume="+document.form.cVolume.value+"&Valor="+document.form.cValor.value+"&Data="+document.form.cData.value ;'
	cRet += '			document.form.submit();                                                                                            '
	cRet += '		 }                                                                                                                    '
	cRet += '	</SCRIPT>                                                                                                                   '

	cRet += '	</HEAD>                                                                                                                    '
	cRet += '		<BODY bgColor=#ffffff leftMargin=0 topMargin=0 marginheight=0 marginwidth=0 onload="document.form.cData.focus();">     '
	cRet += '		<br>                 
	cRet += '		<br>                 
    
    cRet += '	 	<TABLE width="500" border="0" align="center" cellpadding="0" cellspacing="0" '                       
	cRet += '	 			<TR>                                                           '

	cRet += '		 			<TD >'
	cRet += '  <IMG SRC="logo_ips.jpg" ALT="" ALIGN="center" WIDTH="120" HEIGHT="70" BORDER="0" ></img>'
	cRet += '		 			</TD>'
	cRet += '		 		<TD>&nbsp;&nbsp;	</TD>'

	cRet += '		 			<TD class=titulo borderColor=#ffffff colspan=2>                                               '
	cRet += '		 				&nbsp;&nbsp;<SPAN class=tituloLoginGde> IPS APPWEB - Apontamento Certificado </SPAN> '
	cRet += '					</TD>  '                
	cRet += '				</TR>      '
	cRet += '       </TABLE>'

	cRet += '		<br>                    '
	cRet += '		<br>                    '
	
    If !Empty( _cErro)
	  	cRet += '	 	<TABLE width="500" border="0" align="center" cellpadding="0" cellspacing="0" '                       
		cRet += '				<TR><TD> **** ERRO : ' + _cErro + ' - Certificado NAO foi incluido! **** </TD></TR> '
		cRet += '       </TABLE>'
		cRet += '	<br>                    '
		cRet += '	<br>                    '
	EndIf
	
  	cRet += '	 	<TABLE width="435" border="0" align="center" cellpadding="0" cellspacing="0" '                       
	cRet += '				<TR><TD> Motorista: ' +  SA2->A2_NREDUZ + '  </TD></TR> '
	cRet += '       </TABLE>'
	cRet += '		<br>                  '
	cRet += '		<br>                 '
  
  	cRet += '	 <table width="550" border="0" align="center" cellpadding="0" cellspacing="0">                                       '
	cRet += '	 	<tr>                                                                                                            '
	cRet += '	 	<td width=221 valign="top" class=FundoLogin>                                                                   '
	cRet += '	 	<FORM name=form action="" method=post>                                                                        '
	cRet += '	 	<TABLE borderColor=#e5e5e5 cellSpacing=0 cellPadding=0 width=90% align=right border=0>                       '
	cRet += '	 		<TBODY>                                                                                                 '
			
	cRet += '			 	<TR> <TD class=TituloMenor> <SPAN class=TituloLogin>Dt Certif:       </SPAN> </TD> <TD class=titulo> <INPUT type="date"                           class=combo name=cData> </TD> </TR>  '
	cRet += '			 	<TR> <TD class=TituloMenor> <SPAN class=TituloLogin>Certificado:     </SPAN> </TD> <TD class=titulo> <INPUT type="number"                         class=combo name=cCodigo> </TD> </TR>  '
	cRet += '		 		<TR> <TD class=TituloMenor> <SPAN class=TituloLogin>Cnpj/Cpf:        </SPAN> </TD> <TD class=titulo> <INPUT type="number"                         class=combo name=cCnpj>   </TD> </TR>   '
	cRet += '				<TR> <TD class=TituloMenor> <SPAN class=TituloLogin>Volume(Qtd/L):   </SPAN> </TD> <TD class=titulo> <INPUT type="number" min="0,01" max="99999"  class=combo name=cVolume> </TD> </TR>        '
	cRet += '				<TR> <TD class=TituloMenor> <SPAN class=TituloLogin>Valor Total(R$): </SPAN> </TD> <TD class=titulo> <INPUT type="number" min="0,01" max="999999" class=combo name=cValor> </TD> </TR>         '
	
	cRet += '			 	<TR> '
	cRet += '					<TD class=TituloMenor height=33>&nbsp;</TD> <TD class=titulo vAlign=bottom>  '
	cRet += '			  			<INPUT class=Botoes onclick=jLogin() type=button value=Enviar name=Button>' 
	cRet += '			 			<INPUT class=Botoes type=reset value=Limpar name=Submit2>                  '
	cRet += '			 		 </TD>'
	cRet += '		 		</TR>'
	cRet += '		 		</TBODY>'                   
	cRet += '		 	</TABLE>    '
	cRet += '		 	</FORM>     '
	cRet += '		 </td>          '
	cRet += '		 </tr>      '
	cRet += '		 </table> '
	cRet += '		 </BODY>  '
	cRet += "    </font> <br />"
	cRet += '</HTML>'

Return( cRet )
              

//HTML - LOGIN
Static Function HtmlLogin( _cObs ) 

	Local cRet := ""
	//Logo_IPS.jpg
	cRet += '<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Final//EN">               '
	//cRet += '<IMG SRC="file:http://10.0.0.21:8088/logo_ips.jpg" ALT="" ALIGN="Left" WIDTH="200" HEIGHT="150" BORDER="1" >'
	//cRet += '<IMG SRC="logo_ips.jpg" ALT="" ALIGN="Left" WIDTH="200" HEIGHT="115" BORDER="1" ></img>'
	//cRet += '<IMG SRC="logo_ips.jpg" ALT="" ALIGN="center" WIDTH="200" HEIGHT="115" BORDER="1" ></img>'
		
	cRet += '<HTML><HEAD>                                                             '
	cRet += '     <TITLE> IPS APPWEB - LOGIN </TITLE>                                    '
	cRet += '	 <META http-equiv=Content-Type content="text/html; charset=iso-8859-1"> '
	cRet += '	 <LINK href="imagens/estilo.css" type=text/css rel=stylesheet>'
	cRet += '	<font size="6">'
	

	cRet += '	 <SCRIPT language=JavaScript>'
         
	cRet += '	 function jLogin(){                                                                                                              '
	cRet += '	 	if( document.form.cCodigo.value == ""  || document.form.cSenha.value == "" )                                                '
	cRet += '	 	alert("Por favor preencha o Codigo e a Senha");		                                                                       '
	cRet += '	 	document.form.action = "U_ASPCONN.APW?IdPag=2&CodUsr="+document.form.cCodigo.value+"&PasUsr="+document.form.cSenha.value ;'
	cRet += '	 	document.form.submit();                                                                                              '
	cRet += '	 }                                                                                                                      '
	cRet += '	 </SCRIPT>                                                                                                             '
	cRet += '	 </HEAD>                                                                                                              '
	cRet += '	 <BODY bgColor=#ffffff leftMargin=0 topMargin=0 marginheight=0 marginwidth=0 onload="document.form.cCodigo.focus();">'
	cRet += '	 	<br>                                                                                                     '
	
	cRet += '	 	<TABLE width="550" border="0" align="center" cellpadding="0" cellspacing="0" '                       
	cRet += '		 		<TR>                                                                                      '
	cRet += '		 			<TD >'
	cRet += '  <IMG SRC="logo_ips.jpg" ALT="" ALIGN="center" WIDTH="120" HEIGHT="70" BORDER="0" ></img>'
	cRet += '		 			</TD>'

	cRet += '		 			<TD class=titulo borderColor=#ffffff colspan=2>                                      '
	cRet += '		 				<SPAN class=tituloLoginGde> IPS APPWEB - Login </SPAN> '
	cRet += '		 			</TD>' 
	cRet += '		 		</TR> '
	cRet += '       </TABLE>'
                                     
  	cRet += '	<br>               	   '
	cRet += '	<br>                 '

 	If !Empty( _cObs )
	  	
	  	cRet += '	 	<TABLE width="400" border="0" align="center" cellpadding="0" cellspacing="0" '                       '
		cRet += '		 		<TR>                                                                                      '
		cRet += '		 			<TD> *** ' + _cObs + ' **** </TD>' 
		cRet += '		 		</TR> '
		cRet += '       </TABLE>'
		cRet += '	<br>               	   '
		cRet += '	<br>                 '

	EndIf
		  
  
  	cRet += '	 <table width="550" border="0" align="center" cellpadding="0" cellspacing="0">                                       '
	cRet += '	 	<tr>                                                                                                            '
	cRet += '	 	<td width=221 valign="top" class=FundoLogin>                                                                   '
	cRet += '	 	<FORM name=form action="" method=post>                                                                        '
	cRet += '	 	<TABLE borderColor=#e5e5e5 cellSpacing=0 cellPadding=0 width=90% align=right border=0>                       '
	cRet += '	 		<TBODY>                                                                                                 '
			
	cRet += '		 		<TR> <TD class=TituloMenor width="26%"> &nbsp;&nbsp;&nbsp;&nbsp;<SPAN class=TituloLogin>&nbsp;Codigo:</SPAN> </TD> <TD class=titulo width="74%"> <INPUT type="number"     class=combo  name=cCodigo> </TD> </TR> ' 
	cRet += '		 		<TR> <TD class=TituloMenor>  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<SPAN class=TituloLogin>Senha:</SPAN> </TD> <TD class=titulo>                         <INPUT type="password" class=combo  name=cSenha> </TD> </TR> '
		
	cRet += '		 		<TR> <TD class=TituloMenor height=33>&nbsp;</TD> <TD class=titulo vAlign=bottom>    '
	cRet += '		  				<INPUT class=Botoes onclick=jLogin() type=button value=Enviar name=Button> '
	cRet += '		 				<INPUT class=Botoes type=reset value=Limpar name=Submit2> '
	cRet += '		 			 </TD>' 
	cRet += '		 		</TR>'    
		
	cRet += '	 		</TBODY>' 
	cRet += '	 	</TABLE>  '
	cRet += '	 	</FORM>  '
	cRet += '	 </td>      '
	cRet += '	 	</tr>  '
	cRet += '	 </table> '
	cRet += '	 </BODY> '
	cRet += "    </font> <br />"
	cRet += '</HTML>'
         

Return( cRet )
                    