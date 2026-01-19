#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Cons_SUS  º Autor ³ Jose Vergani       º Data ³  10/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao criada para importar as informacoes do cadastro de  º±±
±±º          ³ prospects para o cadastro de cliente e atualizar a situa-  º±±
±±º          ³ cao do prospect para 6 (cliente)                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Cons_SUS()

   Local _aAmb     := U_SalvaAmb()
   Local _aArea    := GetArea()
   Local _aArea2   := {}
   
   // Variaveis Locais da Funcao
   Local nOpc      := 0
   Local _lOpc     := .F.
   Local cEdit1	 := Space(06)
   Local cEdit2    := Space(40)
   Local oEdit1
   Local oEdit2

	// Variaveis Private da Funcao
	Private _oDlg				// Dialog Principal
	// Variaveis que definem a Acao do Formulario
	Private VISUAL := .F.
	Private INCLUI := .F.
	Private ALTERA := .F.
	Private DELETA := .F.

	DEFINE MSDIALOG _oDlg TITLE "Consulta de Prospect" FROM 243,296 TO 327,536 PIXEL

	@ 004,052 MsGet oEdit1 Var cEdit1 F3 "SUS" Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 005,002 Say "Codigo do Prospect:" 	    Size 050,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 022,031 Button "OK" 							 Size 037,012 Action(nOpc:=1,_oDlg:End()) PIXEL OF _oDlg
	@ 022,075 Button "Cancelar" 					 Size 037,012 Action(nOpc:=2,_oDlg:End()) PIXEL OF _oDlg

	ACTIVATE MSDIALOG _oDlg CENTERED
	
	If nOpc == 1 //Se for inclusao habilita a possibilidade de importar os dados
                //do cadastro de prospects
        _sEmpresa := FwCodEmp() //20201215 - Marchi 
		DbSelectArea("SUS")
		DbSetOrder(1)
		If DbSeek(xFilial("SUS")+cEdit1+"01")
		   
	   	_lOpc := A030CGC(SUS->US_PESSOA, SUS->US_CGC)
	   	
	   	If !(_lOpc)
	   	   MsgStop("Operação Abortada Pelo Usuário.", "Operação Abortada")
	   		
	   	   U_SalvaAmb(_aAmb)
      	   RestArea(_aArea)
	   	   Return
	   	   //Break
	   	EndIf
		   
		   M->A1_LOJA    := "01"
		   M->A1_VEND    := SUS->US_VEND
		   M->A1_NOME    := SUS->US_NOME
		   M->A1_NREDUZ  := SUS->US_NREDUZ
		   M->A1_PESSOA  := SUS->US_PESSOA
		   M->A1_CGC     := SUS->US_CGC
		   M->A1_INSCR   := SUS->US_INSCR
		   M->A1_TIPO    := "R"
		   M->A1_END     := SUS->US_END
		   M->A1_ENDCOB  := SUS->US_END
		   M->A1_ENDENT  := SUS->US_END
		   M->A1_ENDREC  := SUS->US_END
		   M->A1_BAIRRO  := SUS->US_BAIRRO
		   M->A1_BAIRROE := SUS->US_BAIRRO
		   M->A1_BAIRROC := SUS->US_BAIRRO
		   M->A1_MUN     := SUS->US_MUN
		   M->A1_MUNC    := SUS->US_MUN
		   M->A1_MUNE    := SUS->US_MUN
		   M->A1_CEP     := SUS->US_CEP
		   M->A1_CEPC    := SUS->US_CEP
		   M->A1_CEPE    := SUS->US_CEP
		   M->A1_EST     := SUS->US_EST
		   M->A1_ESTE    := SUS->US_EST
		   M->A1_ESTC    := SUS->US_EST
		   M->A1_TEL     := SUS->US_TEL
		   M->A1_CELULAR := SUS->US_CELULAR
		   M->A1_TEL1    := SUS->US_TEL1
		   M->A1_TEL2    := SUS->US_TEL2
		   M->A1_CONTATO := SUS->US_CONTATO
		   M->A1_COND    := SUS->US_COND
		   M->A1_SOCIO1  := SUS->US_SOCIO1
		   M->A1_CPF1    := SUS->US_CPF1
		   M->A1_SOCIO2  := SUS->US_SOCIO2
		   M->A1_CPF2    := SUS->US_CPF2
		   M->A1_FREQUEN := SUS->US_FREQUEN
		   M->A1_PRAZO   := SUS->US_PRAZO
		   If _sEmpresa == "03" //20210108 - Marchi - Ajuste para WB Congelados. Importação Automática de Clientes
		      M->A1_DIASENT := SUS->US_DIASENT
			  M->A1_PERIENT := SUS->US_PERIENT
			  M->A1_PERIALT := SUS->US_PERIALT
			  M->A1_EMAIL   := SUS->US_EMAIL
			  
			  _sCodMun := RetCodMun(SUS->US_MUN,SUS->US_EST)

			  If !Empty(_sCodMun)
			     M->A1_COD_MUN := _sCodMun
			  EndIf			
		   Endif
		   
         RecLock("SUS",.F.)
         SUS->US_CODCLI  := M->A1_COD
         SUS->US_LOJACLI := "01"
         SUS->US_STATUS  := "6"
         SUS->US_DTCONV  := dDataBase
         MsUnlock("SUS")
         
         _aArea2 := GetArea()
         
         //Atualiza as informacoes nas visitas do prospect
         //prospect virou cliente
         DbSelectArea("ZZ2")
         DbSetOrder(1)
         DbSeek(xFilial("ZZ2")+SUS->US_COD+SUS->US_LOJA)
         Do While !Eof() .And.;
                   SUS->US_COD == ZZ2->ZZ2_CODPRP .And.;
                   SUS->US_LOJA == ZZ2->ZZ2_LOJPRP .And.;
                   Empty(ZZ2->ZZ2_CODCLI)
            
            RecLock("ZZ2",.F.)
            ZZ2_CODCLI := M->A1_COD
            ZZ2_LOJCLI := "01"
            ZZ2_CODVEN := SUS->US_VEND
            MsUnlock("ZZ2") 
            
            DbSelectArea("ZZ2")
            DbSkip()
         EndDo
         
         RestArea(_aArea2)

		EndIf
		
   EndIf
   	
	U_SalvaAmb(_aAmb)
   
   RestArea(_aArea)
Return

Static Function  RetCodMun(_sCid,_sUF)
	Local _aAreaCC2 := GetArea()
	Local _sQuery := ""
    Local _sCodMun := ""    
      
	_sQuery := " SELECT CC2_CODMUN "                           + CRLF
	_sQuery += "   FROM " + RetSqlName("CC2") + " CC2 "        + CRLF
	_sQuery += "  WHERE " + RetSqlCond("CC2")                  + CRLF
	_sQuery += "    AND RTRIM(CC2_MUN) = '" + ALLTRIM(FwCutOff(UPPER(_sCid),.T.)) + "'"  + CRLF
	_sQuery += "    AND CC2_EST = '"+_sUF+"' "  + CRLF
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery), 'CODMUN',.F.,.T.)
	DbGoTop()
	
	If	!Empty(CODMUN->CC2_CODMUN)
	  _sCodMun := CODMUN->CC2_CODMUN
	Endif 

	CODMUN->(DbCloseArea())

	RestArea(_aAreaCC2)
	
Return _sCodMun
