#include "rwmake.ch"

user function CHKEXEC()
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
	ฑฑบPrograma  ณCHEXEC    บAutor  ณGermano             บ Data ณ  11/01/08   บฑฑ
	ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
	ฑฑบDesc.     ณ Rotina que gera um log dos programas utilizados, as        บฑฑ
	ฑฑบ          ณ informa็๕es sใo salvas na tabela SZJ                       บฑฑ
	ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
	ฑฑบUso       ณ AP                                                        บฑฑ
	ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
	*/
	Local cVar := ParamIxb
	Local _sAlias := Alias()

	Local cDescFun := AllTrim( Upper( FunDesc() ))	
	Local cFuncao  := AllTrim( Upper( PARAMIXB ) )	

	If cEmpAnt = '01'
		ChkFile("ZZL")
		lUserFun   := ExistBlock(cVar)  // Retorna se eh Funcao de Usuario
		
		_descri := UPPER(FUNDESC())//descri็ao da fun็ใo (S๓ funciona no SIGAMDI)
		cLinha := AllTrim(ProcName(3)) //Retorno descri็ใo do processo sendo executado
		_tipo  := SUBSTR(cLinha,len(cLinha)-2,1)//tipo definido no menu.
	
		if Empty(_descri)//busca na descri็ใo da fun็ใo
			_descri:= SUBSTR(cLinha, AT(")",cLinha)+4,len(cLinha))
			_descri:= SUBSTR(_descri,AT("'",_descri)+3,len(_descri))
			_descri:= SUBSTR(_descri,1,AT("'",_descri)-1)
		endif

        cFuncao := StrTran( cFuncao, "(", "" )
        cFuncao := StrTran( cFuncao, ")", "" )

		If nModulo <> 46

            If !(ValType(oMainWnd:cTitle) == Nil)
                cDescFun := oMainWnd:cTitle
            Else
                cDescFun := "Nao informada" 
            EndIf
		EndIf			
		
		DbSelectArea("ZZL")
		RecLock("ZZL",.T.)//cria novo log
		ZZL_FILIAL := xFilial("ZZL")
		ZZL_NOMPRO := cFuncao // UPPER(SUBSTR(cVar,1, AT("(",cVar)-1 ))
		ZZL_DESPRO := cDescFun // _descri
		ZZL_MODULO := CMODULO
		ZZL_DATA   := Date()
		ZZL_HORA   := Time()
		ZZL_DATAB  := DDATABASE
		ZZL_USER   := UPPER(CUSERNAME)
		ZZL_COMP   := GetComputerName()
		ZZL_TIPO   := IIF(lUserFun, "CUSTOMIZADO", "PADRAO")
		MsUnlock()
		DbSelectArea(_sAlias)
	Endif		

return
