#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_RtD    º Autor ³ Jose Vergani       º Data ³  18/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina que grava o retorno das notas fiscais para o contro-º±±
±±º          ³ le de envio e recebimento de conservadoras                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_RtD()

Local _aArea    := GetArea()
Local _aAreaQry := {}
Local _sQuery   := ""
Local cTmpAlias := ""
Local cEdit1	 :=  space(TamSx3("ZZ0_CODFUN")[1])
Local cEdit2	 := CTOD("")
Local cEdit3	 := CTOD("")
Local oOk 	    := LoadBitmap(GetResources(), "LBOK" )
Local oNo 	    := LoadBitmap(GetResources(), "LBNO" )
Local nX        := 0
Local _xChoice  := .F.
Local oEdit1   
Local oEdit2
Local oEdit3

// Variaveis Private da Funcao
Private _oDlg
Private aListBox1 := {}
Private oListBox1

// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.
Private INCLUI := .F.
Private ALTERA := .F.
Private DELETA := .F.

MsgInfo("Toda(s) a(s) nota(s) devem estar em maos e assinadas pelo portador"+CHR(10)+CHR(13)+;
        "Por favor, verifique todas as informações antes de continuar!")

//Do While Empty(cEdit1) .and. _xChoice ==
		
	DEFINE MSDIALOG _oDlg TITLE "Filtro para Retorno" FROM 300,340 TO 452,550 PIXEL
	@ 005,017 Say "Informe a matricula do funcionario:" Size 083,008 COLOR CLR_BROWN PIXEL OF _oDlg
	@ 037,008 Say "Informe o Intervalo de Datas de Envio:" Size 093,008 COLOR CLR_BROWN PIXEL OF _oDlg
	@ 049,052 Say "A" Size 005,008 COLOR CLR_BROWN PIXEL OF _oDlg
	@ 020,039 MsGet oEdit1 Var cEdit1 F3 "SRA02A" Valid( ExistCpo("SRA",cEdit1) .or. Vazio(cEdit1)  ) Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 049,009 MsGet oEdit2 Var cEdit2 Picture "@D"  Size 038,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 049,061 MsGet oEdit3 Var cEdit3 Picture "@D"  Size 038,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 065,063 Button "OK"             Size 037,012 PIXEL OF _oDlg Action(_oDlg:End())
	ACTIVATE MSDIALOG _oDlg CENTERED
		//.And. NaoVazio(cEdit1)
		//Valid( NaoVazio(cEdit2) )
		//Valid( NaoVazio(cEdit3) )
//End Do

//verifica se o usuario cancelou o processo
If !Empty(cEdit1) .And. !Empty(cEdit2) .And. !Empty(cEdit3)
   _xChoice := .T.
EndIf

//Executa a selecao dos registros	
If _xChoice

	_aAreaQry  := GetArea()
	cTmpAlias := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT ZZ0.ZZ0_NUMNF,"
	_sQuery += "        ZZ0.ZZ0_SERIE, "
	_sQuery += "        ZZ0.ZZ0_CODCLI, "
	_sQuery += "        ZZ0.ZZ0_LOJA, "
	_sQuery += "        ZZ0.ZZ0_CODBEM, "
	_sQuery += "        ZZ0.ZZ0_DTENV, "
	_sQuery += "        ZZ0.ZZ0_CODFUN, "
	_sQuery += "        ZZ0.ZZ0_TPNOTA "
	_sQuery += "   FROM "+RetSqlName("ZZ0")+" ZZ0 "
	_sQuery += "  WHERE ZZ0.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZZ0.ZZ0_FILIAL = '"+xFilial("ZZ0")+"' "
   _sQuery += "    AND ZZ0.ZZ0_DTENV BETWEEN '"+DTOS(cEdit2)+"' AND '"+DTOS(cEdit3)+"' "
   _sQuery += "    AND ZZ0.ZZ0_CODFUN = '"+cEdit1+"' "
   _sQuery += "    AND ZZ0.ZZ0_RETORN = 'N' "
   _sQuery += " ORDER BY ZZ0.ZZ0_NUMNF "
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.F.,.F.)
	If (cTmpAlias)->(EOF())
		MsgInfo("Não foram localizados documentos!")
		Return
	Else
		While !(cTmpAlias)->(EOF())
		   
		   Aadd(aListBox1,{.F.,;
		                   (cTmpAlias)->ZZ0_NUMNF,;
		                   (cTmpAlias)->ZZ0_SERIE,;
		                   (cTmpAlias)->ZZ0_CODCLI,;
		                   (cTmpAlias)->ZZ0_LOJA,;
		                   ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->ZZ0_CODCLI+(cTmpAlias)->ZZ0_LOJA,"A1_NOME")),;
		                   STOD((cTmpAlias)->ZZ0_DTENV),;
		                   IIF((cTmpAlias)->ZZ0_TPNOTA == '1', "Envio", "Retirada"),;
		                   (cTmpAlias)->ZZ0_CODBEM})
		   
			(cTmpAlias)->(dbSkip())
		EndDo
	Endif
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aAreaQry)
	
	DEFINE MSDIALOG _oDlg TITLE "Retorno de Documentos" FROM 208,200 TO 578,941 PIXEL
	@ 003,005 Say "Selecione as notas para a gravacao do Retorno:" Size 117,008 COLOR CLR_BROWN PIXEL OF _oDlg
	//@ 174,289 Button "Cancelar" Size 037,012 PIXEL OF _oDlg Action(_oDlg:End())
	@ 174,331 Button "OK" Size 037,012 PIXEL OF _oDlg Action(_oDlg:End())
	@ 012,004 ListBox oListBox1 Fields ;
		HEADER "","Nota","Serie","Cliente","Loja","Nome","Data","Operacao","Conservadora";
		Size 363,158 Of _oDlg Pixel;
		ColSizes 08,03,08,02,40,08,10,16;
	On DBLCLICK ( aListBox1[oListBox1:nAt,1] := !(aListBox1[oListBox1:nAt,1]), oListBox1:Refresh() )
	
	oListBox1:SetArray(aListBox1)

	oListBox1:bLine := {|| {If(aListBox1[oListBox1:nAT,01],oOk,oNo),;
										aListBox1[oListBox1:nAT,02],;
										aListBox1[oListBox1:nAT,03],;
										aListBox1[oListBox1:nAT,04],;
										aListBox1[oListBox1:nAT,05],;
										aListBox1[oListBox1:nAT,06],;
										aListBox1[oListBox1:nAT,07],;
										aListBox1[oListBox1:nAT,08],;
										aListBox1[oListBox1:nAT,09]}}
  
	ACTIVATE MSDIALOG _oDlg CENTERED
	
	//GRAVA O NOVO STATUS DAS NOTAS
	For nX:=1 To Len(aListBox1)
	   //Grava as notas selecionadas
	   If aListBox1[nX,01] == .T.
	   	DbSelectArea("ZZ0")
	   	DbSetOrder(1)
	   	If DbSeek(xFilial("ZZ0")+aListBox1[nX,02]+aListBox1[nX,03]+;
	   	                         aListBox1[nX,04]+aListBox1[nX,05]+;
	   	                         aListBox1[nX,09])
	   	   RecLock("ZZ0")
	   	   ZZ0->ZZ0_RETORN := 'S'
	   	   ZZ0->ZZ0_DTRET  := dDataBase
	   	   MsUnlock("ZZ0")
	      EndIf
	   EndIf
	Next nX
	
EndIf

RestArea(_aArea)

Return