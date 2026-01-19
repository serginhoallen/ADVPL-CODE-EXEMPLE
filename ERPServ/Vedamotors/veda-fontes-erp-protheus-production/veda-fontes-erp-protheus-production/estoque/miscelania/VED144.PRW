#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED144     บAutor  ณFabricio Cargnin    บ Data ณ  06/01/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrograma para realizar transfer๊ncia de produdtos entre    บฑฑ
ฑฑบ          ณarmaz้ns                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED144()
**********************
Local cPerg:="VED144"
Local nItens

Private cLocOri144, cLocDes144

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)
	
	MsgRun("Aguarde, selecionando itens para transfer๊ncia...",, {|| nItens:=fSeleciona()})

    If nItens>0
		cLocOri144:=mv_par01
		cLocDes144:=mv_par02

    	Processa({|| ProcTransf(nItens) },"Gerando transfer๊ncias...")
    
    Else
        Alert("Nใo foram localizados saldos em estoques disponํvel no armaz้m origem parametrizado")
    Endif

Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT681INC  บAutor  ณFabricio Cargnin    บ Data ณ  06/01/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a transferencia do material para o armaz้m originalบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSeleciona()
****************************
Local cQueryA:=""
Local cQueryW:=""
Local nItens:=0

cQueryA:=" SELECT COUNT(*) ITENS "

cQueryW+=" FROM "+RetSqlTab("SB2")
cQueryW+=" WHERE "+RetSqlFil("SB2")+" AND B2_COD BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' AND B2_LOCAL='"+mv_par01+"' AND (B2_QATU-B2_RESERVA)>0 AND "+RetSqlDel("SB2")

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQueryA+cQueryW),"TMP2",.T.,.F.)

If TMP2->ITENS>0
	nItens:=TMP2->ITENS

	cQueryA:=" SELECT B2_COD, B2_LOCAL, (B2_QATU-B2_RESERVA) AS SALDO "
	
	If Select("TMP2") <> 0
		TMP2->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQueryA+cQueryW),"TMP2",.T.,.F.)
	
Endif

Return nItens



Static Function ProcTransf(nItens)
**********************************
Local lContinua:=.T.
ProcRegua(nItens)

While TMP2->(!Eof()).and.lContinua

	If !fTransfere()
       	lContinua:=Aviso("Continua","Continua o processamento?",{"Sim","Nao"})==1
	Endif

	TMP2->(DBSkip())
	IncProc()

End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT681INC  บAutor  ณFabricio Cargnin    บ Data ณ  06/01/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a transferencia do material para o armaz้m originalบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTransfere()
****************************
Local aItem:={}
Local aAuto := {}		
Local lRet 	:=.T.

Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

SB2->(DBSetOrder(1))
If !SB2->(DBSeek(xFilial("SB2")+TMP2->B2_COD+cLocDes144))
   CriaSB2(TMP2->B2_COD,cLocDes144)
Endif

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+TMP2->B2_COD))

aadd(aAuto,{NextNumero("SD3",2,"D3_DOC",.T.),dDataBase})  //Cabecalho		

//Itens a Incluir				
/*
Titulo     Campo      Tipo Tamanho Decimal
---------- ---------- ---- ------- -------
Prod.Orig. D3_COD      C        15       0
Desc.Orig. D3_DESCRI   C        30       0
UM Orig.   D3_UM       C         2       0
Armazem Or D3_LOCAL    C         2       0
Endereco O D3_LOCALIZ  C        15       0
Prod.Desti D3_COD      C        15       0
Desc.Desti D3_DESCRI   C        30       0
UM Destino D3_UM       C         2       0
Armazem De D3_LOCAL    C         2       0
Endereco D D3_LOCALIZ  C        15       0
Numero Ser D3_NUMSERI  C        20       0
Lote       D3_LOTECTL  C        10       0
Sub-Lote   D3_NUMLOTE  C         6       0
Validade   D3_DTVALID  D         8       0
Potencia   D3_POTENCI  N         6       2
Quantidade D3_QUANT    N        12       3
Qt 2aUM    D3_QTSEGUM  N        12       2
Estornado  D3_ESTORNO  C         1       0
Sequencia  D3_NUMSEQ   C         6       0
Lote Desti D3_LOTECTL  C        10       0
Validade D D3_DTVALID  D         8       0
Item Grade D3_ITEMGRD  C         3       0
Observa็ใo D3_OBSERVA  C        30       0


Prod.Orig. D3_COD      C        15       0
Desc.Orig. D3_DESCRI   C        30       0
UM Orig.   D3_UM       C         2       0
Armazem Or D3_LOCAL    C         2       0
Endereco O D3_LOCALIZ  C        15       0
Prod.Desti D3_COD      C        15       0
Desc.Desti D3_DESCRI   C        30       0
UM Destino D3_UM       C         2       0
Armazem De D3_LOCAL    C         2       0
Endereco D D3_LOCALIZ  C        15       0
Numero Ser D3_NUMSERI  C        20       0
Lote       D3_LOTECTL  C        10       0
Sub-Lote   D3_NUMLOTE  C         6       0
Validade   D3_DTVALID  D         8       0
Potencia   D3_POTENCI  N         6       2
Quantidade D3_QUANT    N        12       3
Qt 2aUM    D3_QTSEGUM  N        12       2
Estornado  D3_ESTORNO  C         1       0
Sequencia  D3_NUMSEQ   C         6       0
Lote Desti D3_LOTECTL  C        10       0
Validade D D3_DTVALID  D         8       0
Item Grade D3_ITEMGRD  C         3       0
Observa็ใo D3_OBSERVA  C        30       0

*/

aadd(aItem,SB1->B1_COD		) //Prod.Origem
aadd(aItem,SB1->B1_DESC		) //Desc.Orig.
aadd(aItem,SB1->B1_UM		) //UM Orig.
aadd(aItem,cLocOri144		)///Armazem Orig.
aadd(aItem,""				) //Endereco Orig.
aadd(aItem,SB1->B1_COD		) //Prod.Destino
aadd(aItem,SB1->B1_DESC		) //Desc.Destino
aadd(aItem,SB1->B1_UM		) //UM Destino
aadd(aItem,cLocDes144		)///Armazem Destino.
aadd(aItem,""				) //Endereรงo Destino
aadd(aItem,""				) //Numero Serie
aadd(aItem,""				) //Lote
aadd(aItem,""				) //Sub-Lote
aadd(aItem,CTOD("")			) //Validade
aadd(aItem,0				) //Potencia
aadd(aItem,TMP2->SALDO		) //Quantidade
aadd(aItem,0				) ////Qt 2aUM
aadd(aItem,""				) //Estornado
aAdd(aItem," "				)//D3_NUMSEQ
aAdd(aItem,""				)//D3_LOTECTL
aAdd(aItem,cTod(" ")		)//D3_DTVALID
aAdd(aItem," "				)//D3_ITEMGRD
///aAdd(aItem," "				)//D3_IDDCF
aAdd(aItem,"Transf.Mod3 (VED144)")//D3_OBSERVA

aadd(aAuto,aItem)								


MSExecAuto({|x,y| mata261(x,y)},aAuto,3)				

If lMsErroAuto			
	MostraErro()
	lRet:=.F.
EndIf		

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED144    บAutor  ณMicrosiga           บ Data ณ  11/01/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjusSX1(cPerg)
*******************************
Local aHelpPor:={}

aadd(aHelpPor,"Informe o Armaz้m Origem")
U_XPutSx1(cPerg,"01","Armaz้m Origem"			,"","","mv_ch1","C",2,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor:={} ;aadd(aHelpPor,"Informe o Armaz้m Destino")
U_XPutSx1(cPerg,"02","Armaz้m Destino"			,"","","mv_ch2","C",2,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,{""},{""})

aHelpPor:={} ;aadd(aHelpPor,"Informe o Produto Inicial")
U_XPutSx1(cPerg,"03","Produto Incial"			,"","","mv_ch3","C",15,0,1,"G","","SB1"	,"","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,{""},{""})

aHelpPor:={} ;aadd(aHelpPor,"Informe o Produto Final")
U_XPutSx1(cPerg,"04","Produto Final"			,"","","mv_ch4","C",15,0,1,"G","","SB1"	,"","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,{""},{""})

Return


