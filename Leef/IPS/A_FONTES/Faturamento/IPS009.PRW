#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

// Programa que e chamado pelo IPS007- Alteracao dos dados motorista, placa do veiculo do pedido de vendas
//Data: 18/05/07 -  Paola- SigaPoa

User Function IPS009()

Private _Nome          := AllTrim( SubStr( cUsuario , 7 , 15 ) )
Private _CodTra        := Space(06)
Private _CodTr         := Space(06)
Private _Transp        := Space(50)
Private _Motoris       := Space(50)
Private _Placa         := Space(10)
Private _Placa1        := Space(10)
Private _Placa2        := Space(10)
Private _CRV           := Space(15)
Private _RG            := Space(11)

Private oMens01        := Nil
Private _Mens01        := Space(TamSX3("C5_MENNOTA")[1])
Private _Mens01A       := Space(125) //Space(TamSX3("C5_MENNOTA")[1])
Private oMens02        := Nil
Private _Mens02A       := Space(125) //Space(TamSX3("C5_MENNOTA")[1])
Private oMens03        := Nil
Private _Mens03A       := Space(125) //Space(TamSX3("C5_MENNOTA")[1])
Private oMens04        := Nil
Private _Mens04A       := Space(125) //Space(TamSX3("C5_MENNOTA")[1])

Private _Aferica       := Space(10)
Private _LeiAmbi       := 0
Private _Leigrau       := 0
Private _Densida       := 0
Private _Fatorr        := 0
Private _Laudo         := Space(10)
Private _PesoB         := 0
Private _Pesol         := 0

Private _LeiAmbi1      := 0
Private _Leigrau1      := 0
Private _Densida1      := 0
Private _Fatorr1       := 0
Private _PesoB1        := 0
Private _Pesol1        := 0

DbSelectArea("SC5")

DbSelectArea("SA4")
DbGotop()
DbSetOrder(1)
If DbSeek(Xfilial("SA4") + SC5->C5_Transp)
	_Transp := SA4->A4_NOME	  
Endif

 _CodTr    := SC5->C5_Transp
_Motoris   := Sc5->c5_motoris  // motorista
_Placa     := Sc5->c5_placa    // Placa do caminhao
_Placa1    := Sc5->c5_placa1   // Placa do caminhao
_Placa2    := Sc5->c5_placa2   // Placa do caminhao
_CRV       := Sc5->c5_CRV      // numero CRV
_RG        := Sc5->c5_RG       // numero RG

_Aferica   := Sc5->c5_Aferica
_LeiAmbi   := Sc5->c5_LeiAmbi
_Leigrau   := Sc5->c5_Leigrau
_Densida   := sc5->c5_Densida
_Fatorr    := Sc5->c5_Fatorr
_Laudo     := Sc5->c5_LAUdo
_Tempera   := Sc5->c5_tempera
_PesoL     := Sc5->c5_PesoL
_PesoB     := Sc5->c5_Pbruto                            
                         
// Mensagem da Nota
If !Empty(Sc5->c5_MENNOTA)

	_Mens01A := substr(Sc5->c5_MENNOTA , 001, 125)
	_Mens02A := substr(Sc5->c5_MENNOTA , 126, 125)

	//_Mens01A := PADR(_Mens01A,125)
	//_Mens02A := PADR(_Mens02A,125)

EndIF
                                   


// Mensagem da Nota 2
If !Empty(Sc5->c5_MENNOT2)

	_Mens03A := substr(Sc5->c5_MENNOT2 , 1, 125)
	_Mens04A := substr(Sc5->c5_MENNOT2 , 126, 125) 

	//_Mens03A := PADR(_Mens03A,125)
	//_Mens04A := PADR(_Mens04A,125)

EndIF

DEFINE MSDIALOG IPS0091 TITLE "Dados pedido de venda  " + SC5->C5_NUM FROM 0,0 TO 500,850 PIXEL
@ 010,010 Say "Transportadora" PIXEL
@ 010,050 Say _Transp SIZE 60,8 OF IPS0091 PIXEL
@ 010,150 Say  "Transportadora? " Pixel
@ 019,170 MsGet _CodTra var _CodTr Size 080,08 Of IPS0091 F3 "SA4" Pixel
@ 030,010 Say "Motorista" PIXEL
@ 030,050 Get _Motoris Size 080,8 OF IPS0091 PIXEL
@ 030,150 Say "RG" PIXEL
@ 030,170 Get _RG      Size 080,8 OF IPS0091 PIXEL
@ 050,010 Say "CRV" PIXEL
@ 050,030 Get _CRV      Size 080,8 OF IPS0091 PIXEL
@ 070,010 Say "Placa da carreta"  PIXEL
@ 070,050 get _placa Size 050,8 OF IPS0091 PIXEL
@ 070,110 Say "Placa1 do veํculo" PIXEL
@ 070,155 get _placa1 Size 050,8 OF IPS0091 PIXEL
@ 070,210 Say "Placa2 do veํculo"  PIXEL
@ 070,260 get _placa2 Size 050,8 OF IPS0091 PIXEL
@ 090,010 Say "Afericao" PIXEL
@ 090,050 get _Aferica Size 050,8 OF IPS0091 PIXEL
@ 090,110 Say "Leit.Ambiente" PIXEL 
@ 090,155 MSGET _LeiAmbi PIXEL PICTURE "@E 999,999,999.999"    //alterado ulisses  de 2 casa para 3
@ 110,010 Say "Temperatura" PIXEL
@ 110,050 get _Tempera Size 050,08 OF IPS0091 PIXEL
@ 110,110 Say "Densidade" PIXEL
@ 110,155 MSGET _Densida PIXEL PICTURE "@E 999.9999"
@ 130,010 Say "Fator" PIXEL
@ 130,050 MSGET _fatorr PIXEL PICTURE "@E 999.9999"
@ 130,110 Say "Leit.20c" PIXEL
@ 130,155 MSGET _Leigrau PIXEL PICTURE "@E 999,999,999.999"    //alterado ulisses
@ 130,220 Say "Laudo" PIXEL
@ 130,240 get _Laudo Size 050,8 OF IPS0091 PIXEL
@ 150,010 Say "Peso Liquido" PIXEL
@ 150,050 MSGET _PesoL  PIXEL PICTURE "@E 999,999,999.99"
@ 150,120 Say "Peso Bruto" PIXEL 
@ 150,155 MSGET _PesoB  PIXEL PICTURE "@E 999,999,999.99"
@ 170,010 Say "MENSAGEM PARA A NOTA:" PIXEL
//@ 170,090 MSget oMens01 var _Mens01 F3 "MM4" Valid ValMenNt(1) Size 125,08 Of IPS0091  Pixel
@ 180,010 MSget oMens01 var _Mens01A F3 "MM4"  Size 410,08 Of IPS0091  Pixel //Valid ValMenNt(1) 
@ 190,010 MSget oMens02 var _Mens02A F3 "MM4"  Size 410,08 Of IPS0091  Pixel  
@ 200,010 MSget oMens03 var _Mens03A F3 "MM4"  Size 410,08 Of IPS0091  Pixel  
@ 210,010 MSget oMens04 var _Mens04A F3 "MM4"  Size 410,08 Of IPS0091  Pixel  
@ 230,010 BUTTON "LIMPAR" SIZE 40,10 PIXEL ACTION FLmpMsg()
@ 230,220 BUTTON "SALVAR" SIZE 40,10 PIXEL ACTION FAlterar()
@ 230,170 BUTTON "SAIR"    SIZE 40,10 PIXEL ACTION Close(IPS0091)
ACTIVATE DIALOG IPS0091 CENTERED

Return


Static Function FAlterar()

Processa( {|| FGrava() },"Gravando altera็ใo..","Aguarde....." )

Return

Static Function FLmpMsg()

_Mens01A := ""
_Mens02A := "" 
_Mens03A := ""
_Mens04A := "" 
                 		
_Mens01A := PADR(_Mens01A,125)
_Mens02A := PADR(_Mens02A,125)
_Mens03A := PADR(_Mens03A,125)
_Mens04A := PADR(_Mens04A,125)

ObjectMethod(oMens01, "Refresh()")
ObjectMethod(oMens02, "Refresh()")
ObjectMethod(oMens03, "Refresh()") 
ObjectMethod(oMens04, "Refresh()") 

Return

Static Function FGrava()

DbSelectArea("SC5")
Reclock("SC5",.F.)
Sc5->c5_Motoris   :=_Motoris
Sc5->c5_Placa     :=_Placa
Sc5->c5_Placa1    :=_Placa1
Sc5->c5_Placa2    :=_Placa2
Sc5->c5_crv       :=_Crv
Sc5->c5_RG        :=_RG
Sc5->c5_MENNOTA   := AllTrim(_Mens01A) +" "+ AllTrim(_Mens02A)
Sc5->c5_MENNOT2   := AllTrim(_Mens03A) +" "+ AllTrim(_Mens04A)
Sc5->c5_Aferica   :=_Aferica  
Sc5->c5_LeiAmbi   :=_LeiAmbi
Sc5->c5_Leigrau   :=_Leigrau
sc5->c5_Densida   :=_Densida
Sc5->c5_Fatorr    :=_Fatorr 
Sc5->c5_LAUdo     :=_LAUdo
Sc5->c5_tempera   :=_tempera
Sc5->c5_PesoL     :=_PesoL
sc5->c5_Pbruto    :=_Pesob
SC5->C5_Transp    :=_CodTr
MsUnlock()
Close(IPS0091)
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ValMenNt    บAutor  ณFilipe Bertol       บ Data ณ  02/10/12  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ValMenNt ( nVal )

Local aArea    := GetArea()
Local lReturn  := .f.      

If nVal == 1	
	If !Empty(_Mens01A)                  
		_Mens01X := _Mens01A
	    
	    If !Empty(substr(_Mens01X, 001, 125))
			_Mens01A := substr(_Mens01X, 001, 125)
		EndIf
		
		If !Empty(substr(_Mens01X, 126, 125))
			_Mens02A := substr(_Mens01X, 126, 125) 
		EndIf
		
		If !Empty(substr(_Mens01X, 251, 125))
			_Mens03A := substr(_Mens01X, 251, 125) 
		EndIf
		
		If !Empty(substr(_Mens01X, 376, 125))
			_Mens04A := substr(_Mens01X, 376, 125)  
		EndIf		
		                		
		_Mens01A := PADR(_Mens01A,500)
		_Mens02A := PADR(_Mens02A,500)
		_Mens03A := PADR(_Mens03A,500)
		_Mens04A := PADR(_Mens04A,500)
		
		ObjectMethod(oMens01, "Refresh()")
		ObjectMethod(oMens02, "Refresh()")
		ObjectMethod(oMens03, "Refresh()") 
		ObjectMethod(oMens04, "Refresh()")  
		                 
		_Mens01X := ""
		lReturn  := .T.                                                               	
	EndIf
EndIf
      
If nVal == 2	
	If !Empty(_Mens02A)                  
		_Mens01X := _Mens02A

	    If !Empty(substr(_Mens01X, 001, 125))
			_Mens02A := substr(_Mens01X, 001, 125) 
		EndIf
		
		If !Empty(substr(_Mens01X, 126, 125))
			_Mens03A := substr(_Mens01X, 126, 125)
		EndIf	
		
		If !Empty(substr(_Mens01X, 251, 125))
			_Mens04A := substr(_Mens01X, 251, 125) 
		EndIf
		
		_Mens02A := PADR(_Mens02A,500)
		_Mens03A := PADR(_Mens03A,500)
		_Mens04A := PADR(_Mens04A,500)
		
		ObjectMethod(oMens02, "Refresh()")
		ObjectMethod(oMens03, "Refresh()") 
		ObjectMethod(oMens04, "Refresh()")  
		
		_Mens01X := ""
		lReturn  := .T.                                                             	
	EndIf
EndIf

If nVal == 3	
	If !Empty(_Mens03A)                  
		_Mens01X := _Mens03A

		If !Empty(substr(_Mens01X, 001, 125))
	   		_Mens03A := substr(_Mens01X, 001, 125)
		EndIf
		
		If !Empty(substr(_Mens01X, 126, 125))
	   		_Mens04A := substr(_Mens01X, 126, 125)
		EndIf 
		
		_Mens03A := PADR(_Mens03A,500)
		_Mens04A := PADR(_Mens04A,500)
		
		ObjectMethod(oMens03, "Refresh()") 
		ObjectMethod(oMens04, "Refresh()")  
		
		_Mens01X := ""
		lReturn  := .T.                                                            	
	EndIf
EndIf

If nVal == 4	
	If !Empty(_Mens04A)                  
		_Mens01X := _Mens04A
	
	     
		If !Empty(substr(_Mens01X, 001, 125))
	   		_Mens04A := substr(_Mens01X, 001, 125)
		EndIf 
		
		_Mens04A := PADR(_Mens04A,500)
		
		ObjectMethod(oMens04, "Refresh()")  
		
		_Mens01X := ""
		lReturn  := .T.                                                              	
	EndIf
EndIf

Return ( lReturn )