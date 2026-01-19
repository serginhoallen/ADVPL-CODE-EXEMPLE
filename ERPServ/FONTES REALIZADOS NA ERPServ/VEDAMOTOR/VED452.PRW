#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED452      บAutor  Willian Wamser    บ Data ณ  26/11/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar a tela de adicionar custos    บฑฑ
ฑฑบDesc.     ณ na FNC.                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED452(cRegistro)

	Local aHeader   	:= {}
	Local aCols 		:= {}
    Local cNomeTela:=""
		
	Private oDlg
	Private lConfirma:=.F.

    cNomeTela:="Custos adicionais da FNC: "+cRegistro
	
    oMainWnd:ReadClientCoords()
	oDlg := MsDialog():New(1,1,300,770,OemToAnsi(cNomeTela),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .F.
	oDlg:lEscClose  := .F.

	oPnl := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnl:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	aHeader:=fHeader()
	aCols:= fgetDadZ48(cRegistro,1)

    DbSelectArea("QI2")
    DbSetOrder(2)
    DBSEEK(xFilial("QI2")+cRegistro)

    If(QI2->QI2_STATUS=="3" .OR. QI2->QI2_STATUS=="1"  .and. (INCLUI .or. ALTERA))
        oMark :=MsNewGetDados():New(100,100,100,100,GD_INSERT+GD_UPDATE+GD_DELETE,"AllwaysTrue","AllwaysTrue",,{'Z48_DESCRI','Z48_VALOR'},,,,,,oPnl,aHeader,aCols,/*{||U_VD334ALT()}*/)
    Else
	    oMark :=MsNewGetDados():New(100,100,100,100,/*VISUALIZAR*/,"AllwaysTrue","AllwaysTrue",,/*{'Z48_DESCRI','Z48_VALOR'}*/,,,,,,oPnl,aHeader,aCols,/*{||U_VD334ALT()}*/)
    EndIf
		
	oBotSalvar:= TButton():New(001,002,"&Salvar",oPnlRodape,{|| fBtnSalvar(cRegistro)},55,16,,,,.T.)
	If(QI2->QI2_STATUS=="3" .OR. QI2->QI2_STATUS=="1"  .and. (INCLUI .or. ALTERA))
        oBotSalvar:Enable()
	else
		oBotSalvar:Disable()
    EndIf
	
    oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oMark:oBrowse:lUseDefaultColors := .T. //tiro as cores padr๕es

	ACTIVATE DIALOG oDlg CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED452     บAutor  Willian Wamser    บ Data ณ  26/11/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMark                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader()
	*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))

	//SX3->(dbSeek("Z48_DESCRI"))
	//Aadd(aHdr,{"Descri็ใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , 95 , SX3->X3_DECIMAL,"U_VD452ALT()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	U_SX3RETRG(aHdr,"Z48_DESCRI",4,"Descri็ใo")

	//SX3->(dbSeek("Z48_VALOR"))
	//Aadd(aHdr,{"Valor" , SX3->X3_CAMPO , SX3->X3_PICTURE , 12 , SX3->X3_DECIMAL,"U_VD452ALT()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
    U_SX3RETRG(aHdr,"Z48_VALOR",4,"Valor")

	Aadd(aHdr,{"Registro","RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

    Aadd(aHdr,{"Alterado","EDITADO", "" , 3 , 0,"",.F.,"","","","" ,"","","",""})

Return aHdr


User Function VD452ALT()
	
	oMark:aCols[oMark:nAt][4]:=.T.

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED452     บAutor  Willian Wamser    บ Data ณ  04/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotSalvar บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnSalvar(cRegistro)

	Local nPosDescri:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z48_DESCRI"})
	Local nPosValor:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z48_VALOR"})
	Local i:=1
	Local lAchou:=.F.

	While((i<=Len(oMark:aCols).and.(lAchou=.F.) ))
		If(AllTrim(oMark:aCols[i][nPosDescri])=="" .or. Empty(oMark:aCols[i][nPosDescri]))
		
			Aviso("Custos da FNC: "+cRegistro+" - Salvar","O campo descri็ใo na linha "+cValToChar(i)+" estแ vazio. Por favor, verifique.",{"Ok"})
			lAchou:=.T.
		
		ElseIf(Len(AllTrim(oMark:aCols[i][nPosDescri]))>250)
		
			Aviso("Custos da FNC: "+cRegistro+" - Salvar","A descri็ใo na linha "+cValToChar(i)+" deverแ ser de no mแximo 250 caracteres (Letras e espa็os). Voc๊ usou "+cValToChar(Len(AllTrim(oMark:aCols[i][nPosDescri])))+" caracteres.",{"Ok"})
			lAchou:=.T.

		ElseIf(oMark:aCols[i][nPosValor]<=0)

			Aviso("Custos da FNC: "+cRegistro+" - Salvar","O campo valor na linha "+cValToChar(i)+" deve ter um valor maior que 0. Por favor, verifique.",{"Ok"})
			lAchou:=.T.

		EndIf
		i+=1
	EndDo

	If(!lAchou)
    	fInsAltZ48(cRegistro)
		Aviso("Custos da FNC: "+cRegistro+" - Salvar","Os registros foram salvos com sucesso.",{"Ok"})
		fgetDadZ48(cRegistro,0)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED452      บAutor  Willian Wamser    บ Data ณ  04/10/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados na Z44010.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ48(cRegistro,nOpcao)

	Local cQuery:=""
	Local aItens:={}

	cQuery+=" 	SELECT "
	cQuery+=" 		Z48_DESCRI, "
    cQuery+=" 		Z48_VALOR, "
	cQuery+=" 		R_E_C_N_O_ RECNO "
	cQuery+="	FROM "
	cQuery+=" 		"+RetSqlName("Z48")+" "
	cQuery+=" 	WHERE "
	cQuery+=" 		Z48_CODFNC = '"+cRegistro+"' "
	cQuery+=" 		AND "
	cQuery+=" 		D_E_L_E_T_<>'*' "
	cQuery+=" 		AND "
	cQuery+=" 		Z48_FILIAL='"+xFilial("Z48")+"' "

	If Select("QRYZ48") <> 0
		QRYZ48->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ48"

	While QRYZ48->(!Eof())

		aadd(aItens,{/*"LBNO",*/QRYZ48->Z48_DESCRI,QRYZ48->Z48_VALOR,QRYZ48->RECNO,.F.,.F.})

		QRYZ48->(Dbskip())
	End

	If nOpcao<>1   /// Refresh da tela

		oMark:aCols:=aItens
		oMark:oBrowse:Refresh()

	Endif
Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED452      บAutor  Willian Wamser    บ Data ณ  26/11/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir/alterar os dados na Z48010. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsAltZ48(cRegistro)

	Local i:=1
	Local cquery:=""
	Local nStatusDel:=0
	Local nPosRecno:=gdFieldPos("RECNO" ,oMark:aHeader)
	Local nPosDescri:=gdFieldPos("Z48_DESCRI" ,oMark:aHeader)
	Local nPosValor:=gdFieldPos("Z48_VALOR" ,oMark:aHeader)
	Local cUsuario:=""
	
	cUsuario:=UsrRetName(RetCodUsr())

	while (i<= Len(oMark:aCols))

		If(oMark:aCols[i][5]=.F.)

			If(Empty(oMark:aCols[i][nPosRecno]))

				Reclock("Z48" , .T.)

				Z48->Z48_CODFNC:=cRegistro
                Z48->Z48_DESCRI:=oMark:aCols[i][nPosDescri]
				Z48->Z48_VALOR:=oMark:aCols[i][nPosValor]
				Z48->Z48_DTCADA:=Date()
				Z48->Z48_HRCADA:=Time()
				Z48->Z48_NUSUCA:=cUsuario
				Z48->Z48_DTALTE:=Date()
				Z48->Z48_HRALTE:=Time()
				Z48->Z48_NUSUAL:=cUsuario
				Z48->Z48_FILIAL:= xFilial("Z48")
				
				Z48->(MSUnlock())

			ElseIf(!Empty(oMark:aCols[i][nPosRecno]))

                If(oMark:aCols[i][4])

                    cquery+=" UPDATE "
                    cquery+=" "+RetSqlName("Z48")+" "
                    cquery+=" SET "
                    cquery+=" Z48_DESCRI = '"+oMark:aCols[i][nPosDescri]+"', "
                    cquery+=" Z48_VALOR = "+cValToChar(oMark:aCols[i][nPosValor])+", "
                                    
                    cquery+=" Z48_DTALTE ='"+DTOS(Date())+"', "
                    cquery+=" Z48_HRALTE='"+Time()+"', "
                    cquery+=" Z48_NUSUAL='"+cUsuario+"' "
                    cquery+=" WHERE "
                    cquery+=" R_E_C_N_O_ = '"+cValToChar(oMark:aCols[i][nPosRecno])+"' "
                    cquery+=" AND "
                    cquery+=" D_E_L_E_T_<>'*' "
                    cquery+=" AND "
                    cquery+=" Z48_FILIAL='"+xFilial("Z48")+"' "

                    nStatusDel := TCSqlExec(cquery)

                    if (nStatusDel < 0)
                        //conout("TCSQLError() " + TCSQLError())
						FWLogMsg("INFO", /*cTransactionId*/, "VED452", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
                    endif

                    cquery:=""

                EndIf

			EndIf
		Else
			If(!Empty(oMark:aCols[i][nPosRecno]))
				//Exclui item da base
				fExcluiZ48(oMark:aCols[i][nPosRecno])
			EndIf
		EndIf

		i+=1

	EndDo

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED452      บAutor  Willian Wamser    บ Data ณ  26/11/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registro na Z48. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcluiZ48(nRecno)

	Local cQryDel:=""
	Local nStatusDel:=0

	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z48")+" "
	
    cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*', "
	cQryDel+=" 	Z48_DTALTE ='"+DTOS(Date())+"', "
	cQryDel+=" 	Z48_HRALTE='"+Time()+"', "
	cQryDel+=" 	Z48_NUSUAL='"+UsrRetName(RetCodUsr())+"', "
	cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
	
    cQryDel+=" WHERE "
    cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z48_FILIAL='"+xFilial("Z48")+"' "
	cQryDel+=" 	AND "
    cQryDel+=" 	R_E_C_N_O_='"+cValToChar(nRecno)+"' "
	
	

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		//conout("TCSQLError() " + TCSQLError())
		FWLogMsg("INFO", /*cTransactionId*/, "VED452", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	endif

Return
