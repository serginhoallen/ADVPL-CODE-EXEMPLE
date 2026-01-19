#INCLUDE "PROTHEUS.CH"
/*
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MTCHKNFE    บAutor  ณ Diego Bueno       บ Data ณ  27/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ O ponto de Entrada MTCHKNFE efetua valida็๕es adcionais dosบฑฑ
ฑฑบ          ณ campos contidos na Pasta "Nota Fiscal Eletr๔nica".         บฑฑ 
ฑฑบ          ณ Serแ sempre executado na confirma็ใo da nota fiscal.   	  บฑฑ
ฑฑบ          ณ			      			                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA103                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/   
User Function MTCHKNFE
Local aDadosAbaNFe := PARAMIXB[1]
Local lRet   := .T.
Local cMv_XCODNFE 	:= AllTrim(GetMV('MV_XCODNFE',,.T.))  

if INCLUI .And. AllTrim(cEspecie) $ cMv_XCODNFE .And. Empty(aDadosAbaNFe[02]) //F1_CODNFE
	Aviso("Aten็ใo",'Informar o c๓digo de verifica็ใo da NotaFiscal Eletr๔nica de Especie '+cMv_XCODNFE+'. O c๓digo de verifica็ใo indica a autenticidade da Nota Fiscal eletr๔nica emitida pela prefeitura.',{"OK"})
	lRet   := .F.
Endif

return(lRet)