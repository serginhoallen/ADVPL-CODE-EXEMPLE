#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"   
#include "totvs.ch"   
#INCLUDE "MSOBJECT.CH"

#DEFINE ENTER CHR(13)+CHR(10)

/*/
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������ͻ��
���Programa  MP_ESTJSON � Autor � Romulo Silva	     � Data �  20/01/20   ���
�������������������������������������������������������������������������͹��
���Descricao � PE para Altera��o do Json de Estoque   SERIE 3             ���
���          �                                                            ���
�������������������������������������������������������������������������͹��
���Uso       � Top RIO                                                    ���
�������������������������������������������������������������������������ͼ��
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
/*/


User Function MP_ESTJSON()
	local aContas	:= PARAMIXB[1]	// ARRAY CONTAS
	local cFilMp 	:= PARAMIXB[2]	// FILIAL DA CONTA MEUS PEDIDOS
	local cCtaMp 	:= PARAMIXB[3]	// CODIGO DA CONTA MEUS PEDIDOS
	local nz	 	:= PARAMIXB[4]	// NUMERO DA CONTA EM EXECU��O
	local aItens 	:= PARAMIXB[5]	// ARRAY DO ESTOQUE
	
    Local cJson     := ""   
    Local cEstPad 	:= '01'     
    Local cProdBusc	:= padr( aItens[1] ,TamSx3("B1_COD")[1])


    nEsto01 := Posicione("SB2",1,cFilMp+cProdBusc+cEstPad,"B2_QATU - B2_QEMP - B2_RESERVA")


    cJson := '{'
    cJson +=    '"produto_id": '+cvaltochar(aItens[3])+','
    cJson +=    '"novo_saldo": '+cvaltochar(nEsto01)
    cJson += '}'

Return(cJson)
