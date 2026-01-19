#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSPURAPP   บAutor  ณJosue Valente       บ Data ณ 08/12/2015  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Alteracao de Propriedade de Produtos                       บฑฑ
ฑฑบ          ณ Base deAtendimento                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SCHALTER Ltda.                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function SPURAPP()

	Local aCores		:=	{{	"AA3_CODCLI <> '000495'","BR_VERMELHO"	},;
							{	"AA3_CODCLI == '000495'","BR_VERDE"	} }

	Private cCadastro	:= "Base de Atendimento - Propriedade de Produtos - Gestao de Servicos"
	aac					:= {"Abandona","Confirma"}

	Private aRotina 	:=	{{	"Pesquisar" ,"AxPesqui",0,1},;							//"Pesquisar"
							{	"Visualizar","AxVisual",0,2},;							//"Visual"
                        	{	"Transferir",'Execblock("PualtCli",.F.,.F.)',0,4},;	
                        	{	"Legenda"   ,"U_LegAA3",0,5}}							//"Legenda"

	lAltera		:= .T.
	cdelfunc	:= ".T."

	acampos	:= {{"CLIENTE"		,"AA3_CODCLI"	},;
	          	{"LOJA"			,"AA3_LOJA"		},;
	          	{"PRODUTO"		,"AA3_CODPRO"	},;
	         	{"SERIAL"		,"AA3_NUMSER"	},;
	         	{"INSTAL"		,"AA3_DTINST"	} }

	dbselectarea("AA3")
	Dbsetorder(1)

	mBrowse( 6,1,22,75,"AA3",aCampos,,,,,aCores)

Return()

//ฺฤฤฤฤฤฤฤฤฟ
//ณLegendasณ
//ภฤฤฤฤฤฤฤฤู
User Function LegAA3()

	BrwLegenda(cCadastro,"Legenda",	{{"BR_VERDE"	,"Disponivel para Transferencia"},;
									 {"BR_VERMELHO"	,"Cliente Definido"} })

Return()

//ฺฤฤฤฤฤฤฤฤฤฤฟ
//ณTransferirณ
//ภฤฤฤฤฤฤฤฤฤฤู
User Function PuAltCli()

		Private _cTxt		:= "Informe os Dados para Transferencia de Propriedade"

	    Private _cPassDig	:= Space(6)
	    Private _cPassLib	:= GetMV("SH_PSWTRAN")
		Private _cCliente	:= CriaVar("A1_COD")
		Private _cLoja		:= CriaVar("A1_LOJA")
		Private _dDtInst	:= AA3->AA3_DTINST
		Private _dDtGar		:= AA3->AA3_DTGAR
		Private _dDtVend	:= AA3->AA3_DTVEND
		Private _cNFVend	:= AA3->AA3_NFVEND

	    @ 150,001 TO 410,620 DIALOG oDlg TITLE OemToAnsi("Gestao de Servicos - Transferencia de Cliente Base de Atendimento")

	    @ 002,005 TO 110,305

	    @ 020,010 Say "Cliente"
	    @ 020,055 Get _cCliente	Picture "@!"	Size 50,50	F3 "SA1" VALID ExistCpo("SA1",_cCliente)	Object oCliente
		@ 020,120 Get _cLoja					Size 10,50           VALID !Empty(_cLoja)				Object oLoja

		@ 035,010 Say "Dt Instalacao"
		@ 035,055 Get _dDtInst					Size 50,50												Object oDtInst

		@ 035,120 Say "Dt Garantia"
		@ 035,165 Get _dDtGar					Size 50,50												Object oDtGar

		@ 050,010 Say "Dt Venda"
		@ 050,055 Get _dDtVend					Size 50,50												Object oDtVend

		@ 050,120 Say "NF Venda"
		@ 050,165 Get _cNFVend					Size 50,50												Object oNfVend

		@ 115,010 Say _cTxt
    
	    @ 115,228 BUTTON "_Transferir"     		SIZE 35,12	ACTION TRANSFCLI()							Object oButton1
	    @ 115,268 BUTTON "_Sair"				SIZE 35,12	ACTION CLOSE(oDlg)

		If AA3->AA3_CODCLI <> "000495"	// SCHALTER
		
			@ 065,010 Say "Produto jแ em Cliente. Informe Senha para Transferir."
			@ 080,010 Get _cPassDig Picture "@!"				VALID .T. PASSWORD					Object oPassDig		
		
		Endif 

	    Activate Dialog oDlg Centered

Return(nil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณConfirma Transferenciaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function TRANSFCLI()

	If _cLoja = "  "

		MsgAlert("Transferencia nao Permitida! Verifique campos necessแrios.","ALERTA")
		Close(oDlg)
		Return()

	Endif

	If AA3->AA3_CODCLI <> "000495"	//SCHALTER
	
		If AllTrim(_cPassDig) <> AllTrim(_cPassLib)
		
			MsgAlert("Senha para Transferencia Incorreta!","ALERTA")
			Close(oDlg)
			Return()
	
		Endif

	Endif

	Begin Transaction
		RecLock("AA3",.F.)

				AA3->AA3_CODCLI		:= _cCliente
				AA3->AA3_LOJA		:= _cLoja
				AA3->AA3_DTVEND		:= _dDtVend
				AA3->AA3_DTINST		:= _dDtInst
				AA3->AA3_DTGAR		:= _dDtGar
				AA3->AA3_NFVEND		:= _cNFVend	

		MsUnLock()
	End Transaction

  	MsgInfo("Transferencia Realizada!","AVISO")
 	
  	Close(oDlg)

Return()