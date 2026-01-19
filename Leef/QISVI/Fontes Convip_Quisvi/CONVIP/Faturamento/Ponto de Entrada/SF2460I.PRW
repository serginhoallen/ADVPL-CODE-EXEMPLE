#include "rwmake.ch"       

User Function Sf2460i()    

Local xPeso_Liquid := 0
Local xPeso_Bruto := 0
Local _cPedido:= ""
Local _aAreaAtu := GetArea()

SetPrvt("CSAVTRB,CCOR,_ACRA,_NOPC,_NVOLUMES,_CTIPOVOL")
SetPrvt("_NPESOBRUTO,_NPESOLIQ,_CPLACA,_CUF,_CNUMNF,_CSERIE")
SetPrvt("_NVALFIS,_CCURALIAS,_ACOMBO,_CCOMBO,CSAVSCR1,")

/*
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ SF2460I  ³ Autor ³                       ³ Data ³ 18-08-04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Ponto de Entrada p/ dados da NF                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Brasmolde - Marcos R C Martins                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Define variaveis                     ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_cCurAlias := ALIAS()

dbSelectArea("SD2")
dbSetOrder(3)      
dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
While !Eof() .And. SD2->D2_DOC==SF2->F2_DOC .And. SD2->D2_SERIE==SF2->F2_SERIE .And. SD2->D2_CLIENTE==SF2->F2_CLIENTE
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+SD2->D2_COD)
	
	xPESO_LIQUID  += SD2->D2_QUANT
	xPESO_BRUTO   += (SB1->B1_PesBru * SD2->D2_QUANT)
	_cPedido := SD2->D2_PEDIDO
	
	dbSelectArea("SD2")
	dbSkip()
End

dbSelectArea("SC5")
dbSetOrder(1)
dbSeek(xFilial("SC5")+_cPedido)

If !Eof()
	RecLock("SC5",.F.)
		SC5->C5_PESOL := xPeso_Liquid
		SC5->C5_PBRUTO := xPeso_Bruto
	MsUnLock()
EndIf

dbSelectArea("SF2")
RecLock("SF2",.F.)
		SF2->F2_PLIQUI := xPeso_Liquid
		SF2->F2_PBRUTO := xPeso_Bruto
MsUnLock()

@ 200,001 To 500,650 Dialog oDlg Title "Volume e Peso"
@ 003,018 TO 110,215
//@ 005,023 SAY "Numero da DI ?"
//@ 015,023 SAY "Data da DI ?"
//@ 025,023 SAY "Obs ?"
//@ 035,023 SAY "Peso Liquido ?"
//@ 045,023 SAY "Peso Bruto ?"
@ 055,023 SAY "Volume ?"
@ 065,023 SAY "Especie ?"
//@ 075,023 SAY "Marca ?"
//@ 085,023 SAY "Transportador ?"
//@ 095,023 SAY "II ?"

_cDI:=  Space(10)
_dDI:=  dDataBase
_cOBS:= Space(100)
_nPesoL:= 0.00
_nPesoB:= 0.00
_nVolume:= 0
_cEspecie:= Space(20)
_cMarca:= Space(20)
_cTransp:= Space(6)
_nII    := 0

//@ 05,100 get _cDI	   PICTURE "@!"   Object _oGet
//@ 15,100 get _dDI	   PICTURE "@D"   Object _oGet
//@ 25,100 get _cOBS	   PICTURE "@!"   Object _oGet
//@ 35,100 get _nPesoL   PICTURE "@E 999,999,999.999"   Object _oGet
//@ 45,100 get _nPesoB   PICTURE "@E 999,999,999.999"   Object _oGet
@ 55,100 get _nVolume  PICTURE "@E 999,999"   Object _oGet
@ 65,100 get _cEspecie PICTURE "@!"   Object _oGet
//@ 75,100 get _cMarca   PICTURE "@!"   Object _oGet
//@ 85,100 get _cTransp  F3 'SA4' PICTURE "@!"   Object _oGet
//@ 95,100 get _nII   PICTURE "@E 999,999,999.999"   Object _oGet
ObjectMethod(_oGet,"Refresh()")
@ 105,25 BMPBUTTON TYPE 01 ACTION Altera()
@ 105,65 BMPBUTTON TYPE 02 ACTION Close(oDlg)

Activate Dialog oDlg Centered

//EndIf

Return


Static Function Altera()

Close(oDlg)

dbSelectArea("SF2")

Reclock("SF2",.F.)
//SF1->F1_DI     := _cDI
//SF1->F1_DTDI   := _dDI
//SF1->F1_OBS    := _cOBS
//SF1->F1_PLIQUI := _nPesoL
//SF1->F1_PBRUTO := _nPesoB
IF _nVolume <> 0
	SF2->F2_VOLUME1:= _nVolume
	SF2->F2_ESPECI1:= _cEspecie
EndIf
//SF1->F1_MARCA  := _cMarca
//SF1->F1_TRANSP := _cTransp
//SF1->F1_II     := _nII
MsUnLock()

dbSelectArea("SD2")
dbSetOrder(3)      
dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
If !Eof() .And. SD2->D2_DOC==SF2->F2_DOC .And. SD2->D2_SERIE==SF2->F2_SERIE .And. SD2->D2_CLIENTE==SF2->F2_CLIENTE
	If SD2->D2_TES $ "501,502,505,508,513,514,518,527,528,531,535,609,613"
		dbSelectArea("SZ3")
		RecLock("SZ3",.T.)
			SZ3->Z3_FILIAL:=	xFilial("SZ3")
			SZ3->Z3_DATA:=		SF2->F2_EMISSAO
			SZ3->Z3_DOC:=		SF2->F2_DOC
			SZ3->Z3_TIPO:=		"000001"
			SZ3->Z3_VLRTOT:=	SF2->F2_VALBRUT
			SZ3->Z3_PIS:=		(SF2->F2_VALBRUT*1.65)/100
			SZ3->Z3_COFINS:=	(SF2->F2_VALBRUT*7.6)/100
			SZ3->Z3_CSLL:=		0
			SZ3->Z3_IRRJ:=		(SF2->F2_VALBRUT*1.5)/100
			SZ3->Z3_IPI:=		SF2->F2_VALIPI
			SZ3->Z3_ICMS:=		SF2->F2_VALICM
			SZ3->Z3_II:=0
		MsUnLock()
	EndIf
	If SD2->D2_TES $ "503,504,506,507,510,512,515,517,519,523,524,529,532,610,611,614,615,616"
		dbSelectArea("SZ3")
		RecLock("SZ3",.T.)
			SZ3->Z3_FILIAL:=xFilial("SZ3")
			SZ3->Z3_DATA:=SF2->F2_EMISSAO
			SZ3->Z3_DOC:=SF2->F2_DOC
			SZ3->Z3_TIPO:="000002"
			SZ3->Z3_VLRTOT:=SF2->F2_VALBRUT
			SZ3->Z3_PIS:=(SF2->F2_VALBRUT*1.65)/100
			SZ3->Z3_COFINS:=(SF2->F2_VALBRUT*7.6)/100
			SZ3->Z3_CSLL:=0
			SZ3->Z3_IRRJ:=(SF2->F2_VALBRUT*1.5)/100
			SZ3->Z3_IPI:=SF2->F2_VALIPI
			SZ3->Z3_ICMS:=SF2->F2_VALICM
			SZ3->Z3_II:=0
		MsUnLock()
	EndIf
	If SD2->D2_TES $ "509,520,522,526,533,534,595,598,599,612"
		dbSelectArea("SZ3")
		RecLock("SZ3",.T.)
			SZ3->Z3_FILIAL:=xFilial("SZ3")
			SZ3->Z3_DATA:=SF2->F2_EMISSAO
			SZ3->Z3_DOC:=SF2->F2_DOC
			SZ3->Z3_TIPO:="000003"
			SZ3->Z3_VLRTOT:=SF2->F2_VALBRUT
			SZ3->Z3_PIS:=(SF2->F2_VALBRUT*1.65)/100
			SZ3->Z3_COFINS:=(SF2->F2_VALBRUT*7.6)/100
			SZ3->Z3_CSLL:=0
			SZ3->Z3_IRRJ:=(SF2->F2_VALBRUT*1.5)/100
			SZ3->Z3_IPI:=SF2->F2_VALIPI
			SZ3->Z3_ICMS:=SF2->F2_VALICM
			SZ3->Z3_II:=0
		MsUnLock()
	EndIf
	If SD2->D2_TES $ "511"
		dbSelectArea("SZ3")
		RecLock("SZ3",.T.)
			SZ3->Z3_FILIAL:=xFilial("SZ3")
			SZ3->Z3_DATA:=SF2->F2_EMISSAO
			SZ3->Z3_DOC:=SF2->F2_DOC
			SZ3->Z3_TIPO:="000004"
			SZ3->Z3_VLRTOT:=SF2->F2_VALBRUT
			SZ3->Z3_PIS:=(SF2->F2_VALBRUT*1.65)/100
			SZ3->Z3_COFINS:=(SF2->F2_VALBRUT*7.6)/100
			SZ3->Z3_CSLL:=0
			SZ3->Z3_IRRJ:=(SF2->F2_VALBRUT*1.5)/100
			SZ3->Z3_IPI:=SF2->F2_VALIPI
			SZ3->Z3_ICMS:=SF2->F2_VALICM
			SZ3->Z3_II:=0
		MsUnLock()
	EndIf
	If SD2->D2_TES $ "521"
		dbSelectArea("SZ3")
		RecLock("SZ3",.T.)
			SZ3->Z3_FILIAL:=xFilial("SZ3")
			SZ3->Z3_DATA:=SF2->F2_EMISSAO
			SZ3->Z3_DOC:=SF2->F2_DOC
			SZ3->Z3_TIPO:="000005"
			SZ3->Z3_VLRTOT:=SF2->F2_VALBRUT
			SZ3->Z3_PIS:=(SF2->F2_VALBRUT*1.65)/100
			SZ3->Z3_COFINS:=(SF2->F2_VALBRUT*7.6)/100
			SZ3->Z3_CSLL:=0
			SZ3->Z3_IRRJ:=(SF2->F2_VALBRUT*1.5)/100
			SZ3->Z3_IPI:=SF2->F2_VALIPI
			SZ3->Z3_ICMS:=SF2->F2_VALICM
			SZ3->Z3_II:=0
		MsUnLock()
	EndIf
	If SD2->D2_TES $ "525,536"
		dbSelectArea("SZ3")
		RecLock("SZ3",.T.)
			SZ3->Z3_FILIAL:=xFilial("SZ3")
			SZ3->Z3_DATA:=SF2->F2_EMISSAO
			SZ3->Z3_DOC:=SF2->F2_DOC
			SZ3->Z3_TIPO:="000006"
			SZ3->Z3_VLRTOT:=SF2->F2_VALBRUT
			SZ3->Z3_PIS:=(SF2->F2_VALBRUT*1.65)/100
			SZ3->Z3_COFINS:=(SF2->F2_VALBRUT*7.6)/100
			SZ3->Z3_CSLL:=0
			SZ3->Z3_IRRJ:=(SF2->F2_VALBRUT*1.5)/100
			SZ3->Z3_IPI:=SF2->F2_VALIPI
			SZ3->Z3_ICMS:=SF2->F2_VALICM
			SZ3->Z3_II:=0
		MsUnLock()
	EndIf
	If SD2->D2_TES $ "530"
		dbSelectArea("SZ3")
		RecLock("SZ3",.T.)
			SZ3->Z3_FILIAL:=xFilial("SZ3")
			SZ3->Z3_DATA:=SF2->F2_EMISSAO
			SZ3->Z3_DOC:=SF2->F2_DOC
			SZ3->Z3_TIPO:="000007"
			SZ3->Z3_VLRTOT:=SF2->F2_VALBRUT
			SZ3->Z3_PIS:=(SF2->F2_VALBRUT*1.65)/100
			SZ3->Z3_COFINS:=(SF2->F2_VALBRUT*7.6)/100
			SZ3->Z3_CSLL:=0
			SZ3->Z3_IRRJ:=(SF2->F2_VALBRUT*1.5)/100
			SZ3->Z3_IPI:=SF2->F2_VALIPI
			SZ3->Z3_ICMS:=SF2->F2_VALICM
			SZ3->Z3_II:=0
		MsUnLock()
	EndIf
EndIf

Return
