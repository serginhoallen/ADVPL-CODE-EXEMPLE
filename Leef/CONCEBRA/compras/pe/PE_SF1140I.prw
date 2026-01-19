#include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SF1140I  ºAutor  ³Diego Bueno         º Data ³  27/08/18    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada depois da inclusao da pre nota de entrada º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

PARAMIXB[1]: Informa se está sendo realizada a inclusão do pré-documento de entrada.
PARAMIXB[2]: informa se está sendo realizada alteração do pré-documento de entrada.
*/

User Function SF1140I
	Local aArea      := GetArea()
	local lInclui := PARAMIXB[1]
	local lAltera := PARAMIXB[2]

	if lInclui
		u_fCamposAdc()
	endif

	RestArea(aArea)    
Return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fCamposAdc  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/10/25	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para gravar dados extras na pre-nota e documento de   ¦¦¦
¦¦¦entrada.																  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function fCamposAdc()
	local lRet := .T.
	local lGrvUsr := GetMv("MV_XF1USR",,.F.)
	local lGrvDtRece := GetMv("MV_XSF1140",,.T.)
	Local aArea := GetArea()
	Local _aSD1 	   := SD1->( GetArea() )
	Local _aSF1	   := SF1->( GetArea() )
	Local ASD1	   := {}


	if lGrvUsr
		SF1->( recLock("SF1",.F.) )
		SF1->F1_XUID  := AllTrim(RetCodUsr()) 				 //Codigo do usuario logado
		SF1->F1_XUSER := Alltrim(UsrFullName(RetCodUsr()))   //Nome do usuario logado
		if lGrvDtRece .AND. Empty(SF1->F1_XDTRECE)
			SF1->F1_XDTRECE := Date()
		endif
		SF1->( msUnlock() )
	endif

	DbselectArea("SD1")
	SD1->(Dbsetorder(1))

	If Dbseek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)

		While SD1->(!EOF()) .AND. SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO) == SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_TIPO)

			if SD1->D1_PEDIDO<>'' .AND. ALLTRIM(POSICIONE('SC7',4,xFilial('SC7')+SD1->(D1_COD+D1_PEDIDO+D1_ITEMPC),'C7_OBS') )<>''
				RecLock("SD1",.F.)
				SD1->D1_OBS	:= POSICIONE('SC7',4,xFilial('SC7')+SD1->(D1_COD+D1_PEDIDO+D1_ITEMPC),'C7_OBS')
				SD1->(MsUnlock())
			EndIf
			SD1->(DbSkip())

		Enddo

	Endif

	RestArea(_aSD1)      
	RestArea(_aSF1)
	RestArea(aArea)    

return 