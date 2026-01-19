#include 'rwmake.ch'
#include "Protheus.ch"
#Include "TopConn.ch"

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
Local nTemSet //Chamado 55519
Local nQuant
Local nTempo	:= 0
Local cTime		:= "00:00"
Local cTpHr		:= GetMV( 'MV_TPHR' )
Local cForHora	:= If( mv_par03 == 1, "N", "C" )	// parâmetro da tecla F12 dos apontamentos Produção Mod 1 e Mod 2...

SG2->( dbSetOrder( 1 ) )
SG2->( dbSeek( xFilial( 'SG2' ) + M->H6_PRODUTO + If( !Empty( M->H6_CODROT ), M->H6_CODROT, '01' ) + M->H6_OPERAC, .f. ) )

//nTemSet := SG2->G2_TMPSET  //Chamado 55519
//nTemSeth := val(LEFT(nTemSet,3))    //Chamado 55519
nTemSet:= (val(substr(SG2->G2_TMPSET,1,3))/60)
//nTemSetm := (val(substr(nTemSet,5,3))/60)  //Chamado 55519
//nTemSet := nTemSeth + nTemSetm   //Chamado 55519
nLotPad	:= If( SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD )
//nTemPad	:= If( SG2->G2_TEMPAD == 0, 1, SG2->G2_TEMPAD)
//nTemPad	:= If( SG2->G2_TEMPAD == 0, (1 + nTemSet), (SG2->G2_TEMPAD + nTemSet))    //Chamado 55519
nTemPad	:= If( SG2->G2_TEMPAD == 0, 1, SG2->G2_TEMPAD)    
nQuant  := M->H6_QTDPROD + M->H6_QTDPERD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se MV_TPHR for N (Normal) devo converter G2_TEMPAD para            ³
//³ centesimal para permitir multiplicar pela quantidade produzida     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpHr == "N" //"C"
	nTemPad	:= Int( nTemPad ) + ( Mod( nTemPad, 1 ) / 0.6 )
EndIf

If SG2->G2_TPOPER $ " 1"	// operação normal...
	
	nTempo	:= nQuant * nTemPad / nLotPad //aqui ele calcula a regra de 3 para quantidade x tempo padrao
	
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

nTempoS := nTempo + nTemSet

//If cForHora == "N"
	
//	cTime	:= StrZero( Int( nTempo ), 3 ) + ":" + StrZero( Mod( nTempo, 1 ) * 100, 2 )
//	cTime	:= A680ConvHora( cTime, "C", cForHora )

//EndIf

If cForHora == "N"
	cTime := strzero(int(Min2hrs(nTempoS*60)),3)+":"+strzero((Min2hrs(Noround(nTempoS)*60)-int(Min2hrs(Noround(nTempoS)*60)))*100,2)
	
	//cTime := strzero(int(Min2hrs(nTempo*60)),3)+":"+strzero((Min2hrs(Noround(nTempo)*60)-int(Min2hrs(Noround(nTempo)*60)))*100,2)
	
	//									+ ":" +	left(mod(Min2hrs(nTempo*60),2)
	//cTime	:= StrZero( Int( nTempo ), 3 ) + ":" + StrZero( Mod( Noround(nTempo), 1 ) * 100, 5 ) //!!!!!!!!!!
	//StrZero( Mod( nTempo, 1 ) * 100, 2 )
	//cTime	:= IIf(LEFT(cTime,6)="000:00","000:01",cTime) // Incluimos essa condição para evitar tempo zerado --Chamado 53980
	//cTime	:= A680ConvHora( cTime, "C", cForHora )

EndIf
cTime := strzero(int(Min2hrs(nTempoS*60)),3)+":"+strzero((Min2hrs(Noround(nTempoS)*60)-int(Min2hrs(Noround(nTempoS)*60)))*100,2)
//cTime := strzero(int(Min2hrs(nTempo*60)),3)+":"+strzero((Min2hrs(Noround(nTempo)*60)-int(Min2hrs(Noround(nTempo)*60)))*100,2)
cTime := IIf(LEFT(cTime,6)="000:00","000:01",cTime) // Incluimos essa condição para evitar tempo zerado --Chamado 53980
xRet	:= If( cForHora == "N", cTime, cTime ) // Retiramos nTempo para cosiderar apenas tipo N --Chamado 53980
//xRet	:= If( cForHora == "N", cTime, nTempo )

RestArea( aArea )

Return( xRet )


User function fixsh6
   alert("inicio")
   qry:="SELECT * FROM SH6010 WHERE H6_DTAPONT>='20210806' AND H6_DTAPONT<='20210810' AND H6_FILIAL='020001'"
   TCQUERY QRY NEW ALIAS 'XSQL'
   dbgotop()
   mv_par03 := 1
   do while !eof()
      dbselectarea("SH6")
      dbgoto(xsql->r_e_c_n_o_)
      //regtomemory("SH6",.f.)
      M->H6_PRODUTO:=sh6->H6_PRODUTO
      M->H6_CODROT :=sh6->H6_CODROT 
      M->H6_CODROT :=sh6->H6_CODROT 
      M->H6_OPERAC :=sh6->H6_OPERAC 
      M->H6_QTDPROD:=sh6->H6_QTDPROD
      M->H6_QTDPERD:=sh6->H6_QTDPERD
      M->H6_RECURSO:=sh6->H6_RECURSO
      VTEMPO:=u_calctempo()
	  dbselectarea("SH6")
	  dbgoto(xsql->r_e_c_n_o_)
	  reclock("SH6",.f.)
	  sh6->h6_tempo  :=VTEMPO
	  sh6->h6_observa:="#"
	  msunlock()
      dbselectarea("XSQL")
      dbskip()
   enddo
   dbclosearea()
   alert("Terminei")   
return .t.
