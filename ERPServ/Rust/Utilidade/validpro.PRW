#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VALIDPRO  ºAutor  ³George S. Rodrigues º Data ³ 15/09/11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida o cadastro produto da tabela SB1, 99.99.999xx        º±±
±±º          ³FUNÇÃO GENÉRICA.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10             ³Exclusivo           ³ RUST               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlterado  ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function VALIDPRO()
LOCAL _lRet := .T.
LOCAL _cVer
//
// Estrutura código do produto => 99.99.999XX
//
// __READVAR => GUARDA O NOME DA VARIAVEL DE MEMORIA
// PEGO O TAMANHO DO CAMPO
If cEmpAnt <> "05"
	IF LEN(ALLTRIM(&__READVAR)) < 9 .OR. LEN(ALLTRIM(&__READVAR)) > 11
		_LRET:= .F.
		MsgBox("Código fora do padrão, por favor, corrija!!!","A T E N C A O","ALERT")
	ELSE
		FOR P := 1 TO LEN(ALLTRIM(&__READVAR))
			IF CVALTOCHAR(P)$("1/2/4/5/7/8/9")
				IF SUBSTR(&__readvar,P,1) $ ("0123456789")
					_LRET := .T.
				ELSE
					_LRET := .F.
				ENDIF
			ELSEIF CVALTOCHAR(P)$("3/6")
				IF SUBSTR(&__readvar,P,1) <> "."
					_LRET := .F.
				ENDIF
			ELSEIF CVALTOCHAR(P)$("10/11")
				IF SUBSTR(&__readvar,P,1) $ ("ABCDEFGHIJKLMNOPQRSTUVXZ")
					_LRET := .T.
				ELSE
					_LRET := .F.
				ENDIF
			ENDIF
			IF _lRET = .F.
				msgBox("Código fora do padrão, por favor, corrija!!!","A T E N C A O","ALERT")
				EXIT
			ELSE
				M->B1_DTCAD = DATE()
			ENDIF
		NEXT P
	ENDIF
EndIf
Return(_lRet)
