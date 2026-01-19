#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Adm_Hook บAutor  ณ Marcelo Colato     บ Data ณ  05/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta tela para acesso rแpido ao menu de usuแrio.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Compatibilizado com a versใo 10.1 em 02/06/2008 por Marcelo Colato. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

USER FUNCTION Adm_Hook()
Local oBar
Local _lUsuOk	:= .f.
Local _cUsuario	:= Space(25)
Local _cSenha	:= Space(20)
Local _cEmpIni	:= ""
Local _cFilIni	:= ""
Local _cIndTrb	:= CriaTrab(nil, .f.)
Local _n		:= 0
Local _cMenUsu	:= ""
Local _lMdDtBas	:= .f.
Local _nModulo	:= 1
Local _aBkpEmp	:= {}
Private oMenu
Private _aDdUser	:= {}
Private _aDdGrp		:= {}
Private _aMenOri	:= {}
Private _aMenObj	:= Array(4, 2)
Private _cEmpAtu	:= ""
Private _cOldFun	:= ""
Private _aMenus		:= {}
Private _aEmpresas	:= {}
Private _aArqsAbr	:= {"SX5"}
Private aEmpresas	:= {}
Public oMainWnd

USE SIGAMAT.EMP INDEX SIGAMAT.IND ALIAS "SM0" SHARED NEW
DbGoTop()
_cEmpIni	:= SM0->M0_CODIGO
_cFilIni	:= SM0->M0_CODFIL
DbCloseArea()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Prepara o ambiente inicial para valida็ใo do usuแrio. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RpcSetType(3)
RpcSetEnv(_cEmpIni, _cFilIni)
__cInternet		:= nil
lMsHelpAuto		:= nil
lMsFinaLAuto	:= nil

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valida a senha do usuแrio. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_lUsuOk := fGetUser(@_cUsuario, @_cSenha) .and. fGetEmp(@_cEmpIni, @_cFilIni) .and. fGetMod(@_nModulo)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Fecha o ambiente inicial. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RpcClearEnv()

IF _lUsuOk
	_cMenUsu	:= _aMenus[_nModulo, 3] + ".XNU"
	IF !File(_cMenUsu)
		Aviso("Acesso!", "Seu acesso ao sistema nใo estแ corretamente configurado!", {"Fechar"}, 1)
	ELSE
		_aBkpEmp	:= AClone(aEmpresas)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Se o usuแrio foi validado, cria o ambiente no qual o mesmo irแ trabalhar. ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RpcSetType(3)
		RpcSetEnv(_cEmpIni, _cFilIni, _cUsuario, _cSenha, _aMenus[_nModulo, 1], "U_ADM_HOOK", {"SA1", "SB1", "SC1", "SC7", "SF1", "SD1"})
		
		aEmpresas		:= AClone(_aBkpEmp)
		__cInternet		:= nil
		lMsHelpAuto		:= .F.
		lMsFinaLAuto	:= nil
		__MvComboBox	:= .t.
		Help			:= .f.
		
		IF Select("SX2") == 0
			Aviso("Acessos simultโneos!", "Foi execedido o n๚mero de acessos simultโneos ao sistema!", {"Fechar"}, 2)
		ELSE
			SetKey(VK_F1, {|a, b| HelProg(, "HELP811") })
			
			AcBrowse		:= "xxxxxxxxxx"
			__lSx8			:= .F.
			cTipTef			:= "1"
			cEstacao		:= "1"
			lLeft			:= .f.
			cVersao			:= "  MP10.1   MSSQL " + Capital(GetEnvServer())
			_cEmpAtu		:= Capital(Alltrim(SM0->M0_NOME) + "/" + Alltrim(SM0->M0_FILIAL))
			
			DEFINE FONT AdvFont NAME "MS Sans Serif" SIZE 0, -9
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Monta a janela principal do sistema. ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			DEFINE WINDOW oMainWnd TITLE "Acesso Rแpido" FROM 000, 000 TO 070, 104 
			oMainWnd:nClrText := 0
			oMainWnd:oFont := AdvFont
			oMenu := MenuBegin()
			
			_lMdDtBas	:= Substr(cAcesso, 36, 1) == "S"
			_aMenOri	:= XNULoad(_cMenUsu)
    	    
			FOR _n := 1 TO Len(_aMenOri)
				_aMenObj[_n][1] := MenuAddItem(_aMenOri[_n][1][1], "", .f.,,,,, oMenu)
				
				IF ValType(_aMenOri[_n][3]) == "A"	//Tem sub
					SubItem(_aMenOri[_n][3], _aMenObj[_n][1])
				ENDIF
			NEXT
			
			Aadd(_aMenObj, Array(2))
			_aMenObj[5][1] := MenuAddItem("Ajuda", "", .f.,,,,, oMenu)
			MenuAddItem("Suporte"	, "", .f.,, {|| Aviso("Onde obter suporte:", "Entre em contato com o departamento de TI " + ;
				"da COPABO pelo e-mail 'suporte@copabo.com.br', informando seu nome, telefone de contato e breve descri็ใo da " + ;
				"ocorr๊ncia!", {"Ok"}, 3)},,, _aMenObj[5][1])
			MenuAddItem("Sobre"		, "", .f.,, {|| AdvAbout()},,, _aMenObj[5][1])
			
			MenuAddItem("Senha"		, "", .f.,, {|| GetNewPass(.T.) },,, oMenu)
			MenuAddItem("Data-base"	, "", .f.,, {|| fChgDtBas(_lMdDtBas) },,, oMenu)
			MenuAddItem("S&pool"	, "", .f.,, {|| OurSpool() },,, oMenu)
			MenuAddItem("&Sair"		, "", .f.,, {|| oMainWnd:End() },,, oMenu)
			
			MainToolBar(@oBar)
	    	
			oMainWnd:SetColor(CLR_BLACK, CLR_WHITE)
			
			SET MESSAGE OF oMainWnd TO cVersao NOINSET
			DEFINE MSGITEM oMsgItem0 OF oMainWnd:oMsgBar PROMPT '     '					SIZE 160
			DEFINE MSGITEM oMsgItem1 OF oMainWnd:oMsgBar PROMPT dDataBase				SIZE 150 ACTION fChgDtBas(_lMdDtBas)
			
			DEFINE MSGITEM oMsgItem2 OF oMainWnd:oMsgBar PROMPT cUserName				SIZE 150
			DEFINE MSGITEM oMsgItem3 OF oMainWnd:oMsgBar PROMPT _cEmpAtu				SIZE 180
			DEFINE MSGITEM oMsgItem4 OF oMainWnd:oMsgBar PROMPT Alltrim(_aMenus[_nModulo, 2])	SIZE 140
			
			ACTIVATE WINDOW oMainWnd MAXIMIZED VALID Iif(Aviso("Finalizar", "Deseja sair do sistema?", {"Sim", "Nใo"}, 1) == 1, ;
				(RpcClearEnv(), __cInternet := nil, lMsHelpAuto := nil, lMsFinaLAuto := nil, DbCommitAll(), DbCloseAll(), ;
				Aviso("Final", "Saํda normal!", {"Fechar"})), .F.) ON INIT RodaRot()
		ENDIF
	ENDIF
ENDIF
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fGetUser บAutor  ณ Marcelo Colato     บ Data ณ  26/06/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a valida็ใo do usuแrio no sistema.                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION fGetUser(_cUsuario, _cSenha)
Local oDlgPss, oBtnCan
Local _n		:= 0
Local _aMenMod	:= {}
Local _aRelMod	:= RetModName()
Local _nPosMod	:= 0
Local _nOpc		:= 0
Private oGetPass, oBtnOk
Private _lUsuOk		:= .f.
Private _lPassOk	:= .f.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a tela de valida็ใo do usuแrio. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlgPss TITLE "Acesso:" FROM 000, 000 TO 125, 190 PIXEL
@ 003, 003 TO 038, 092 PIXEL
@ 008, 008 SAY "Usuแrio:" PIXEL
@ 007, 040 MSGET _cUsuario SIZE 048, 008 PIXEL VALID fVldUser(_cUsuario)
@ 025, 008 SAY "Senha" PIXEL
@ 024, 040 MSGET oGetPass VAR _cSenha SIZE 048, 008 PASSWORD PIXEL WHEN _lUsuOk VALID fVldPass(_cSenha)

@ 045, 008 BUTTON oBtnOk PROMPT "Ok" SIZE 037, 013 ACTION (_nOpc := 1, oDlgPss:End()) PIXEL WHEN (_lUsuOk .AND. _lPassOk)
@ 045, 050 BUTTON oBtnCan PROMPT "Cancela" SIZE 037, 013 ACTION oDlgPss:End() PIXEL
ACTIVATE MSDIALOG oDlgPss CENTER

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Recupera as permiss๕es do usuแrio. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
IF _lPassOk .AND. _nOpc == 1
	_aDdUser	:= PswRet()
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se as permiss๕es por grupo sใo priorizadas. ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	IF _aDdUser[2][11]
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Recupera as permiss๕es por grupo. ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		PswOrder(1)
		IF PswSeek(_aDdUser[1][10][1], .f.)
			_aDdGrp		:= PswRet()
			_aMenMod	:= Aclone(_aDdGrp[2])
			_aEmpresas	:= Aclone(_aDdGrp[1, 11])
		ENDIF
	ELSE
		_aMenMod	:= Aclone(_aDdUser[3])
		_aEmpresas	:= Aclone(_aDdUser[2, 6])
	ENDIF
	
	FOR _n := 1 TO Len(_aMenMod)
		_nPosMod	:= Ascan(_aRelMod, {|z| z[1] == Val(Left(_aMenMod[_n], 2))})
		IF Substr(_aMenMod[_n], 3, 1) # "X" .AND. _nPosMod > 0 .AND. _aRelMod[_nPosMod, 4]
			Aadd(_aMenus, {Left(_aRelMod[_nPosMod, 5], 3), _aRelMod[_nPosMod, 3], Right(_aMenMod[_n], Len(_aMenMod[_n]) - 3)})
		ENDIF
	NEXT
	FOR _n := 1 TO Len(_aMenus)
		IF Left(_aMenus[_n, 3], 1) == "\"
			_aMenus[_n, 3]	:= Right(_aMenus[_n, 3], Len(_aMenus[_n, 3]) - 1)
		ENDIF
		WHILE "\" $ _aMenus[_n, 3]
			_aMenus[_n, 3]	:= Right(_aMenus[_n, 3], Len(_aMenus[_n, 3]) - At("\", _aMenus[_n, 3]))
		ENDDO
		IF "." $ _aMenus[_n, 3]
			_aMenus[_n, 3]	:= Left(_aMenus[_n, 3], At(".", _aMenus[_n, 3]) - 1)
		ENDIF
	NEXT
	
	IF Len(_aMenus) == 0
		_lPassOk	:= .f.
		Aviso("Permissใo", "Permiss๕es de acesso nใo definidas!", {"Fechar"}, 1)
	ENDIF
ELSEIF _nOpc # 1
	_lPassOk	:= .f.
ENDIF

Return(_lPassOk)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fVldUser บAutor  ณ Marcelo Colato     บ Data ณ  26/06/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a valida็ใo do usuแrio passado como parโmetro.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION fVldUser(_cUsuario)
Local _lRet		:= .f.

IF !Empty(_cUsuario)
	PswOrder(2)
	
	IF PswSeek(_cUsuario)
		_lRet		:= .t.
		_lUsuOk		:= .t.
		oGetPass:SetFocus()
	ENDIF
ELSE
	_lRet := .t.
ENDIF
Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fVldPass บAutor  ณ Marcelo Colato     บ Data ณ  26/06/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a senha do usuแrio atual.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION fVldPass(_cSenha)
Local _lRet := .f.

IF !Empty(_cSenha)
	IF PswName(_cSenha)
		_lRet		:= .t.
		_lPassOk	:= .t.
		oBtnOk:SetFocus()
	ENDIF
ELSE
	_lRet := .t.
ENDIF
Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fGetEmp  บAutor  ณ Marcelo Colato     บ Data ณ  05/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Permite a sele็ใo da empresa para montagem do ambiente.    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION fGetEmp(_cEmpIni, _cFilIni)
Local oDlgEmp, oBtnOk, oBtnCan, oEmps
Local _lRet		:= .f.
Local _aCods	:= Aclone(_aEmpresas)
Local _aEmps	:= {}
Local _n		:= 0
Local _cEmp		:= ""

IF Len(_aCods) == 0
	Aviso("Permissใo", "Permiss๕es de acesso nใo definidas!", {"Fechar"}, 1)
ELSEIF _aCods[1] == "@@@@"
	_aCods	:= {}
	
	DbSelectArea("SM0")
	DbGoTop()
	WHILE !Eof()
		Aadd(_aCods, SM0->(M0_CODIGO + M0_CODFIL))
		Aadd(aEmpresas, SM0->(M0_CODIGO + M0_CODFIL))
		Aadd(_aEmps, Capital(SM0->(Alltrim(M0_NOME) + " / " + Alltrim(M0_FILIAL))))
		DbSkip()
	ENDDO
ELSE
	aEmpresas	:= AClone(_aCods)
	DbSelectArea("SM0")
	FOR _n := 1 TO Len(_aCods)
		IF DbSeek(_aCods[_n])
			Aadd(_aEmps, Capital(SM0->(Alltrim(M0_NOME) + " / " + Alltrim(M0_FILIAL))))
		ENDIF
	NEXT
ENDIF

IF Len(_aEmps) > 0
	_cEmp	:= _aEmps[1]
	_n		:= 1
	
	DEFINE MSDIALOG oDlgEmp TITLE "Selecione a Empresa:" FROM 000, 000 TO 100, 280 PIXEL
	@ 003, 005 TO 027, 135 PIXEL
	@ 010, 010 COMBOBOX oEmps VAR _cEmp ITEMS _aEmps SIZE 120, 008 PIXEL ON CHANGE (_n := oEmps:nAt)

	@ 035, 055 BUTTON oBtnOk	PROMPT "Ok"		SIZE 037, 013 PIXEL ACTION (_lRet := .t., oDlgEmp:End())
	@ 035, 098 BUTTON oBtnCan	PROMPT "Cancela"	SIZE 037, 013 PIXEL ACTION oDlgEmp:End()
	ACTIVATE MSDIALOG oDlgEmp CENTER
    
	_cEmpIni	:= Left(_aCods[_n], 2)
	_cFilIni	:= Right(_aCods[_n], 2)
ENDIF
Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ SubItem  บAutor  ณ Marcelo Colato     บ Data ณ  05/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a montagem da แrvore de menus.                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION SubItem(_aMenVez, _oMenPai)
Local _oMenAtu
Local _n	:= 0
Local _z	:= 0

FOR _n := 1 TO Len(_aMenVez)
	IF _aMenVez[_n][2] == "E"
		IF ValType(_aMenVez[_n][3]) == "A"
			_oMenAtu := MenuAddItem(_aMenVez[_n][1][1], "", .f.,,,,, _oMenPai)
			SubItem(_aMenVez[_n][3], _oMenAtu)
		ELSE
			MenuAddItem(_aMenVez[_n][1][1], "", .f.,, &("{|| nModulo := Val('" + _aMenVez[_n, 6] + "'), AcBrowse := '" + ;
				_aMenVez[_n, 5] + "', SetHelProg('" + Alltrim(_aMenVez[_n, 3]) + "'), _cOldFun := FunName(), SetFunName('" + ;
				Iif(_aMenVez[_n, 7] == 3, "U_", "") + Upper(Alltrim(_aMenVez[_n, 3])) + "'), oMenu:Hide(), MenuEnd(), " + ;
				Iif(_aMenVez[_n, 7] == 3, "U_", "") + Alltrim(_aMenVez[_n, 3]) + "(), SetHelProg('HELP811'), oMenu:Show(), " + ;
				"SetFunName(_cOldFun)}"),,, _oMenPai)
			FOR _z := 1 TO Len(_aMenVez[_n][4])
				IF Ascan(_aArqsAbr, {|z| z == _aMenVez[_n][4][_z]}) == 0
					Aadd(_aArqsAbr, _aMenVez[_n][4][_z])
				ENDIF
			NEXT
		ENDIF
	ENDIF
NEXT
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fChgDtBasบAutor  ณ Marcelo Colato     บ Data ณ  05/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta tela para que o usuแrio informe a nova data base a   บฑฑ
ฑฑบ          ณ ser adotada pelo sistema.                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION fChgDtBas(_lMdDtBas)
Local oDlgBas
Local _dNwDt	:= dDataBase
Local _lContDia	:= _aDdUser[1][23][1]
Local _nDiasR	:= _aDdUser[1][23][2]
Local _nDiasA	:= _aDdUser[1][23][3]

IF _lMdDtBas
	DEFINE MSDIALOG oDlgBas TITLE "Data-base" FROM 000, 000 TO 100, 210 PIXEL
	@ 003, 005 TO 023, 103 PIXEL
	@ 009, 008 SAY "Nova data-base:" PIXEL
	@ 008, 050 MSGET _dNwDt SIZE 048, 008 PIXEL VALID (!_lContDia .OR. fValDt(_dNwDt, _nDiasR, _nDiasA))
	@ 030, 017 BUTTON "Ok"			SIZE 037, 013 ACTION (dDataBase := _dNwDt, oMsgItem1:SetText(Dtoc(dDataBase)), ;
		oMsgItem1:Refresh(), oDlgBas:End()) PIXEL
	@ 030, 059 BUTTON "Cancela"	SIZE 037, 013 ACTION oDlgBas:End() PIXEL
	ACTIVATE MSDIALOG oDlgBas CENTER
ELSE
	Iw_MsgBox("Voc๊ nใo tem permissใo para alterar a data-base!", "Aten็ใo", "INFO")
ENDIF
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fValDt   บAutor  ณ Marcelo Colato     บ Data ณ  05/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a data base informada pelo usuแrio.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION fValDt(_dNwDt, _nDiasR, _nDiasA)
Local _lRet		:= .t.
Local _nDias	:= dDataBase - _dNwDt

IF _nDias > 0
	IF !(_lRet := _nDiasR >= _nDias)
		Iw_MsgBox("O usuแrio nใo pode retrodecer a data base mais que " + Alltrim(Str(_nDiasR)) + " dia(s).")
	ENDIF
ELSEIF _nDias < 0
	IF !(_lRet := _nDiasA >= Abs(_nDias))
		Iw_MsgBox("O usuแrio nใo pode avan็ar a data base mais que " + Alltrim(Str(_nDiasA)) + " dia(s).")
	ENDIF
ENDIF
Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fGetMod  บAutor  ณ Marcelo Colato     บ Data ณ  18/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Permite ao usuแrio efetuar a escolha do m๓dulo a ser utili-บฑฑ
ฑฑบ          ณ zado na abertura do sistema.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION fGetMod(_nModulo)
Local oDlgMod, oMods
Local _lRet		:= .f.
Local _aMods	:= {}
Local _n		:= 0
Local _cMods	:= ""
Local _aPos		:= {}

FOR _n := 1 TO Len(_aMenus)
	Aadd(_aMods, _aMenus[_n, 2])
	Aadd(_aPos, {_aMenus[_n, 2], _n})
NEXT
_aMods		:= Asort(_aMods)
_aPos		:= Asort(_aPos,,, {|x,y| x[1] < y[1]})
_nModulo	:= _aPos[1, 2]

DEFINE MSDIALOG oDlgMod TITLE "Selecione o M๓dulo:" FROM 000, 000 TO 100, 280 PIXEL
@ 003, 005 TO 027, 135 PIXEL
@ 010, 010 COMBOBOX oMods VAR _cMods ITEMS _aMods SIZE 120, 008 PIXEL ON CHANGE (_nModulo := _aPos[oMods:nAt, 2])
@ 035, 055 BUTTON oBtnOk	PROMPT "Ok"		SIZE 037, 013 PIXEL ACTION (_lRet := .t., oDlgMod:End())
@ 035, 098 BUTTON oBtnCan	PROMPT "Cancela"	SIZE 037, 013 PIXEL ACTION oDlgMod:End()
ACTIVATE MSDIALOG oDlgMod CENTER

IF !_lRet
	Aviso("Finalizado", "Finalizado pelo usuแrio!", {"Ok"}, 1)
ENDIF
Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ RodaRot  บAutor  ณ Marcelo Colato     บ Data ณ  18/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executa as rotinas programadas no campo X2_ROTINA para os  บฑฑ
ฑฑบ          ณ arquivos do menu do usuแrio.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION RodaRot()
Local _n		:= 0
Local _cAlias	:= Alias()

SX2->(DbSetOrder(1))
FOR _n := 1 TO Len(_aArqsAbr)
	IF SX2->(DbSeek(_aArqsAbr[_n], .f.)) .AND. !Empty(Alltrim(SX2->X2_ROTINA))
		&(Alltrim(SX2->X2_ROTINA))
	ENDIF
NEXT

IF !Empty(Alltrim(_cAlias)) .AND. Select(_cAlias) > 0
	DbSelectArea(_cAlias)
ENDIF
RETURN
