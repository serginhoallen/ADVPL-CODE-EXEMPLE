#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: CalcTempo    || Autor: Luciano Corrêa        || Data: 25/06/13  ||
||-------------------------------------------------------------------------||
|| Descrição: Calcula o Tempo Padrão de Apontamentos de Produção           ||
||-------------------------------------------------------------------------||
|| Uso:                                                                    ||
|| Criar coluna virtual H6_TPAPONT (1=Tempo Padrao;2=Tempo Real)           ||
|| Criar gatilhos                                                          ||
|| H6_QTDPROD -> H6_TEMPO -> U_CalcTempo()  When  M->H6_TPAPONT == "1"     ||
|| H6_QTDPERD -> H6_TEMPO -> U_CalcTempo()  When  M->H6_TPAPONT == "1"     ||
|| H6_TPAPONT -> H6_TEMPO -> U_CalcTempo()  When  M->H6_TPAPONT == "1"     ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function CalcTempo()

Local aArea		:= GetArea()
Local xRet
Local nLotPad
Local nTemPad
Local nQuant
Local nTempo	:= 0
Local cTime		:= "00:00"
Local cTpHr		:= GetMV( 'MV_TPHR' )
Local cForHora	:= If( mv_par03 == 1, "N", "C" )	// parâmetro da tecla F12 dos apontamentos Produção Mod 1 e Mod 2...

SG2->( dbSetOrder( 1 ) )
SG2->( dbSeek( xFilial( 'SG2' ) + M->H6_PRODUTO + If( !Empty( M->H6_CODROT ), M->H6_CODROT, '01' ) + M->H6_OPERAC, .f. ) )

nLotPad	:= If( SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD )
nTemPad	:= If( SG2->G2_TEMPAD == 0, 1, SG2->G2_TEMPAD )
nQuant  := M->H6_QTDPROD + M->H6_QTDPERD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se MV_TPHR for N (Normal) devo converter G2_TEMPAD para            ³
//³ centesimal para permitir multiplicar pela quantidade produzida     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpHr == "N"
	nTemPad	:= Int( nTemPad ) + ( Mod( nTemPad, 1 ) / 0.6 )
EndIf

If SG2->G2_TPOPER $ " 1"	// operação normal...
	
	nTempo	:= nQuant * nTemPad / nLotPad
	
	If SH1->( dbSeek( xFilial( 'SH1' ) + M->H6_RECURSO, .f. ) ) .and. SH1->H1_MAOOBRA # 0
		
		nTempo	:= Round( nTempo / SH1->H1_MAOOBRA, 5 )
	EndIf
	
ElseIf SG2->G2_TPOPER == "4"	// tempo mínimo...
	
	nQuantAloc	:= nQuant % nLotPad
	nQuantAloc	:= Int( nQuant ) + If( nQuantAloc > 0, nLotPad - nQuantAloc, 0 )
	nTempo	 := Round( nQuantAloc * ( nTemPad / nLotPad ), 5 )
	
	If SH1->( dbSeek( xFilial( 'SH1' ) + M->H6_RECURSO, .f. ) ) .and. SH1->H1_MAOOBRA # 0
		
		nTempo	:= Round( nTempo / SH1->H1_MAOOBRA, 5 )
	EndIf
	
ElseIf SG2->G2_TPOPER == "2" .Or. SG2->G2_TPOPER == "3"		// tempo fixo ou ilimitada...
	
	nTempo	:= nTemPad
EndIf

If cForHora == "N"
	
	cTime	:= StrZero( Int( nTempo ), 3 ) + ":" + StrZero( Mod( nTempo, 1 ) * 100, 2 )
	cTime	:= A680ConvHora( cTime, "C", cForHora )
EndIf

xRet	:= If( cForHora == "N", cTime, nTempo )

RestArea( aArea )

Return( xRet )
