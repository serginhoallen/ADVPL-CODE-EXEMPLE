#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

// Programa que e chamado pelo IPS007- Alteracao dos dados motorista, placa do veiculo do pedido de vendas
//Data: 18/05/07 -  Paola- SigaPoa


User Function IPS009()

Private _Nome := AllTrim( SubStr( cUsuario , 7 , 15 ) )
Private _Transp        := Space(50)
Private _Motoris       := Space(50)
Private _Placa         := Space(10)
Private _Placa1        := Space(10)
Private _Placa2        := Space(10)
Private _CRV           := Space(15)
Private _RG            := Space(11)
Private _Mens01        := Space(80)
Private _Aferica       := Space(10)
Private _LeiAmbi       := 0
Private _Leigrau       := 0
Private _Densida       := 0
Private _Fatorr        := 0
Private _Laudo         := Space(10)
Private _PesoB         := 0
Private _Pesol         := 0

Private _LeiAmbi1       := 0
Private _Leigrau1       := 0
Private _Densida1       := 0
Private _Fatorr1        := 0
Private _PesoB1         := 0
Private _Pesol1         := 0



DbSelectArea("SC5")

DbSelectArea("SA4")
DbGotop()
DbSetOrder(1)
If DbSeek(Xfilial("SA4") + SC5->C5_Transp)
	_Transp    :=SA4->A4_NOME
Endif

_Motoris   :=Sc5->c5_motoris // motorista
_Placa     :=Sc5->c5_placa  //Placa do caminhao
_Placa1     :=Sc5->c5_placa1  //Placa do caminhao
_Placa2     :=Sc5->c5_placa2  //Placa do caminhao
_CRV       :=Sc5->c5_CRV   // numero CRV
_RG        :=Sc5->c5_RG   // numero RG
_Mens01    :=Sc5->c5_MENNOTA // MEnsagem para a nota
_Aferica   :=Sc5->c5_Aferica
_LeiAmbi   :=Sc5->c5_LeiAmbi
_Leigrau   :=Sc5->c5_Leigrau
_Densida   :=sc5->c5_Densida
_Fatorr    :=Sc5->c5_Fatorr
_Laudo     :=Sc5->c5_LAUdo
_Tempera   :=Sc5->c5_tempera
_PesoL     :=Sc5->c5_PesoL
_PesoB     :=Sc5->c5_Pbruto



DEFINE MSDIALOG IPS0091 TITLE "Dados pedido de venda  " + SC5->C5_NUM FROM 0,0 TO 500,600 PIXEL
@ 010,010 Say "Transportadora" PIXEL
@ 010,050 Say _Transp SIZE 60,8 OF IPS0091 PIXEL
@ 030,010 Say "Motorista" PIXEL
@ 030,050 Get _Motoris Size 080,8 OF IPS0091 PIXEL
@ 050,010 Say "Mensagem para a Nota " PIXEL
@ 050,070 get _Mens01  Size 200,8 OF IPS0091 PIXEL
@ 070,010 Say "Placa da carreta"  PIXEL
@ 070,050 get _placa Size 050,8 OF IPS0091 PIXEL
@ 070,110 Say "Placa1 do veículo" PIXEL
@ 070,155 get _placa1 Size 050,8 OF IPS0091 PIXEL
@ 070,210 Say "Placa2 do veículo"  PIXEL
@ 070,250 get _placa2 Size 050,8 OF IPS0091 PIXEL
@ 090,010 Say "Afericao" PIXEL
@ 090,050 get _Aferica Size 050,8 OF IPS0091 PIXEL
@ 090,110 Say "Leit.Ambiente" PIXEL 
@ 090,155 MSGET _LeiAmbi PIXEL PICTURE "@E 999,999,999.99"
@ 110,010 Say "Temperatura" PIXEL
@ 110,050 get _Tempera Size 050,08 OF IPS0091 PIXEL
@ 110,110 Say "Densidade" PIXEL
@ 110,155 MSGET _Densida PIXEL PICTURE "@E 999.9999"
@ 140,010 Say "Fator" PIXEL
@ 140,050 MSGET _fatorr PIXEL PICTURE "@E 999.9999"
@ 140,110 Say "Leit.20c" PIXEL
@ 140,155 MSGET _Leigrau PIXEL PICTURE "@E 999,999,999.99"
@ 140,220 Say "Laudo" PIXEL
@ 140,250 get _Laudo Size 050,8 OF IPS0091 PIXEL
@ 170,010 Say "Peso Liquido" PIXEL
@ 170,050 MSGET _PesoL  PIXEL PICTURE "@E 999,999,999.99"
@ 170,120 Say "Peso Bruto" PIXEL 
@ 170,155 MSGET _PesoB  PIXEL PICTURE "@E 999,999,999.99"


@ 220,100 BUTTON "Alterar" SIZE 40,10 PIXEL ACTION FAlterar()
@ 220,150 BUTTON "SAIR"    SIZE 40,10 PIXEL ACTION Close(IPS0091)
ACTIVATE DIALOG IPS0091 CENTERED
Return






Static Function FAlterar()

Processa( {|| FGrava() },"Gravando alteração..","Aguarde....." )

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
Sc5->c5_MENNOTA   :=_Mens01
Sc5->c5_Aferica   :=_Aferica  
Sc5->c5_LeiAmbi   :=_LeiAmbi
Sc5->c5_Leigrau   :=_Leigrau
sc5->c5_Densida   :=_Densida
Sc5->c5_Fatorr    :=_Fatorr 
Sc5->c5_LAUdo     :=_LAUdo
Sc5->c5_tempera   :=_tempera
Sc5->c5_PesoL     :=_PesoL
Sc5->c5_Pbruto    :=_Pesob
MsUnlock()


Return
