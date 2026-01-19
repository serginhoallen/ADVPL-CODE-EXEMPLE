#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบPrograma  บBROWSER   บAutor  บGeorge S. Rodrigues บ Data บ 19/01/12    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDesc.     บUTILIZADO NO BROWSER NA NF DE ENTRADA, QUANDO TIPO=D MOSTRO บฑฑ
ฑฑบ          บO CLIENTE QUANDO NAO O FORNECEDOR.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออหออออออออออออออออออออหออออออออออออออออออออนฑฑ
ฑฑบUso       บ AP10             บExclusivo           บ Aceco / RUST       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออสออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบAlterado  บ                                                            บฑฑ
ฑฑบ          บ                                                            บฑฑ
ฑฑศออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function BROWSER()

LOCAL cDescli
cDescli := ""
IF F1_TIPO <> "D" .AND. F1_TIPO <> "B"               // GEORGE 25/03/2014 INCLUSรO DO BENEFICIAMENTO TIPO = B
   cDescli := POSICIONE("SA2",1,XFILIAL("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA,"A2_NOME")   // forncedor
ELSE   
   cDescli := POSICIONE("SA1",1,XFILIAL("SA1")+SF1->F1_FORNECE+SF1->F1_LOJA,"A1_NOME")  // cliente
ENDIF

RETURN(cDescli)
//POSICIONE("SA2",1,XFILIAL("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA,"A2_NOME")  