/////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
//	MT103SE2 - Possibilita a adição de campos ao aCols de informação		//
//	Aqui utilizado para incrementar o aCols com os campos referentes à 		//
//	instrução para protesto													//
//	Elaborado por: Dario Jr													//
//	Data:	23/07/2018														//
//	Solicitante: Marcus Gomes (Financeiro - Stadtbus)						//
//////////////////////////////////////////////////////////////////////////////
#INCLUDE "PROTHEUS.CH"

User Function MT103SE2

Local aHead:= PARAMIXB[1]
Local lVisual:= PARAMIXB[2]
Local aRet:= {}

dbSelectArea("SX3")
dbSetOrder(2)
dbGoTop()
If  MsSeek("E2_ZPROTES")   // Título Protestável ?
	AADD(aRet,{ TRIM(X3Titulo()),SX3->X3_CAMPO, SX3->X3_PICTURE,SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL, "",SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,;
				SX3->X3_CBOX, SX3->X3_RELACAO, ".T."})
EndIf
dbGoTop()
If  MsSeek("E2_ZDIASPR")   // Dias para Protesto
	AADD(aRet,{ TRIM(X3Titulo()),SX3->X3_CAMPO, SX3->X3_PICTURE,SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL, "",SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,;
				SX3->X3_CBOX, SX3->X3_RELACAO, ".T."})
EndIf 
dbGoTop()
If  MsSeek("E2_ZDATALI")   // Data Limite para Pagamento
	AADD(aRet,{ TRIM(X3Titulo()),SX3->X3_CAMPO, SX3->X3_PICTURE,SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL, "",SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,;
				SX3->X3_CBOX, SX3->X3_RELACAO, ".T."})
EndIf 
If  MsSeek("E2_CODBAR")   // Código de Barras do Boleto
	AADD(aRet,{ TRIM(X3Titulo()),SX3->X3_CAMPO, SX3->X3_PICTURE,SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL, "",SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,;
				SX3->X3_CBOX, SX3->X3_RELACAO, ".T."})
EndIf 
If  MsSeek("E2_LD")   // Linha Digitável do Código de Barras do Boleto
	AADD(aRet,{ TRIM(X3Titulo()),SX3->X3_CAMPO, SX3->X3_PICTURE,SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL, "",SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,;
				SX3->X3_CBOX, SX3->X3_RELACAO, ".T."})
EndIf

Return (aRet)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
