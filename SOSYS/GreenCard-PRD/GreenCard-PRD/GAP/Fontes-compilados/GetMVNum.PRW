#INCLUDE "TOTVS.CH"
/*/
{Protheus.doc}Function GetMVNum
    Função para criar um numero sequencial através de SX6
    @type  Function
    @author Ivan Morelatto Toré
    @since 23/03/2023
    @version 1.0
    @param cMV, Caracter, Nome do Parametro no SX6
    @return _Num, C, Numero Sequencial em Caracter
/*/
User Function GetMVNum( cMV, nTam )

Local _aArea := GetArea()						//Area reservada
Local _cNum  := Replicate("0",nTam - 1) + "1"	//Numero inicial

dbSelectArea( "SX6" ) 
dbSetOrder(1)
If dbSeek( Space(Len(SX6->X6_FIL)) + cMV )
	_cNum := GetMV(cMV)
	_cNum := Soma1( _cNum )
	
	RecLock("SX6", .F.)
	SX6->X6_CONTEUD := _cNum
	SX6->X6_CONTSPA := _cNum
	SX6->X6_CONTENG := _cNum
	MsUnlock()
Else
	RecLock("SX6", .T.)
	SX6->X6_FIL     := Space(Len(SX6->X6_FIL))
	SX6->X6_VAR     := cMV
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := "Numero Sequencial - Controle da GetMVNum()"
	SX6->X6_CONTEUD := _cNum
	SX6->X6_CONTSPA := _cNum
	SX6->X6_CONTENG := _cNum
	SX6->X6_PROPRI  := "U"
	SX6->X6_PYME    := "S"
	MsUnlock()
EndIf

RestArea( _aArea )

Return _cNum
