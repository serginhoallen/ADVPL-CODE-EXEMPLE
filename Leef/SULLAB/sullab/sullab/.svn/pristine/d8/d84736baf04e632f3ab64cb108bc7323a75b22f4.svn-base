#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"
#Include "AP5Mail.ch"
#INCLUDE "TBICONN.CH"


User Function MA440MNU()        // INCLUI OPCAO NO BOTAO OTRAS ACOES
AADD(aRotina, {'Consulta', 'U_BLQ440', 0, 0, 0, .F.} )
// AADD(aRotina, {'Ret.Lib.Estoque', 'U_RL440', 0, 0, 0, .F.} )
Return 


User Function A440BUT()
Local aBotao :={{"Consulta",{|| U_BLQ440()},"Dica"}}
return(ABotao)



user function BLQ440()
Local aArea := GetArea()
Local SlbProd9 := {}
Local SlbProd6 := {}
Local _BLQCRE  := .f.
Local nopcao   := 1
DbSelectArea("SC9")
DbSetOrder(1)            
If DbSeek(xFilial("SC9") + SC5->C5_NUM)
     do while SC9->(!Eof()) .and. (SC9->C9_PEDIDO=SC5->C5_NUM)
        aadd(SlbProd9,{SC9->C9_PRODUTO,SC9->C9_BLCRED,SC9->C9_NFISCAL})
		SC9->( dbSkip() )
     end do
     DbSelectArea("SC6")
     DbSetOrder(1)
     DbGotop()            
     If DbSeek(xFilial("SC6") + SC5->C5_NUM)
      do while SC6->(!Eof()) .and. (SC6->C6_NUM=SC5->C5_NUM)
        if Empty(SC6->C6_BLQ) 
           aadd(SlbProd6,{SC6->C6_PRODUTO,(SC6->C6_QTDVEN - SC6->C6_QTDENT)})
        endif
        SC6->( dbSkip() )
      end do
     endif
    _NUMC6 := len(SlbProd6)
    _NUMITENSC9 := len(SlbProd9)
   //msgAlert('SC6-> ' + STRZERO(_NUMC6,3) + '      SC9-> ' + STRZERO(_NUMITENSC9,3))  

    if _NUMITENSC9 < _NUMC6
     msgAlert('PEDIDO ' + SC5->C5_NUM + ' Faltam itens a Liberar. No Pedido Tem (' +STRZERO(_NUMC6,3)+ ')  - Já liberado (' +STRZERO(_NUMITENSC9,3)+ ')')   
    endif
	For nopcao := 1 to Len(SlbProd9)	
	    if SlbProd9[nopcao,2] = '01' .and. len(alltrim(SlbProd9[nopcao,3])) = 0
           _BLQCRE  := .T.
	    endif
	Next
  if _BLQCRE 
     msgAlert('PEDIDO ' + SC5->C5_NUM + ' Bloqueado no Financeiro')   
  else      
     msgAlert('PEDIDO ' + SC5->C5_NUM + ' OK !')   
  endif 
else    
    alert ('PEDIDO ' + SC5->C5_NUM + ' Nao Foi Liberado ainda')
endif
Restarea(aArea)
Return

user function RL440()
Local oNewDialog
Local aArea := GetArea()
Local SlbProd9 := {}
Local SlbProd6 := {}
Local _NUMC9   := 0
Local _NUMC6   := 0
//////  VARIAVEIS TOTALIZADORAS DO PEDIDO
Local _C9_NA   := 0    // C9 Nao Alocados
Local _C9_AL   := 0    // C9 Alocados
Local _C9_DF   := 0    // C9 Data Entrega Futura
Local _C6_TI   := 0    // C6 Total de Itens
Local _C6_JF   := 0    // C6 Já Faturados
Local _LI_TEX1 := ""
Local _LI_TEX2 := ""
Local _LI_TEX3 := ""
Local _CONF_   := "N"
Local nopcao   := 0
Local _Hoje    := date()
DbSelectArea("SC9")
DbSetOrder(1)
DbGotop()
If DbSeek(xFilial("SC9") + SC5->C5_NUM)
     do while SC9->(!Eof()) .and. (SC9->C9_PEDIDO=SC5->C5_NUM)
        aadd(SlbProd9,{SC9->C9_PRODUTO,SC9->C9_BLCRED,SC9->C9_NFISCAL,SC9->C9_DATENT})
        if SC9->C9_BLEST == '02'
           _C9_NA++
           if (SC9->C9_DATENT)>_Hoje
              _C9_DF++
           endif
        endif   
        if SC9->C9_BLEST == '  '
           _C9_AL++
        endif   
		SC9->( dbSkip() )
     end do
     DbSelectArea("SC6")
     DbSetOrder(1)
     DbGotop()            
     If DbSeek(xFilial("SC6") + SC5->C5_NUM)
      do while SC6->(!Eof()) .and. (SC6->C6_NUM=SC5->C5_NUM)
        if Empty(SC6->C6_BLQ) .and. (SC6->C6_QTDVEN - SC6->C6_QTDENT)>0
           aadd(SlbProd6,{SC6->C6_PRODUTO,(SC6->C6_QTDVEN - SC6->C6_QTDENT)})
        endif
        _C6_TI++
        SC6->( dbSkip() )
      end do
     endif
     _NUMC6 := len(SlbProd6)
     _NUMC9 := len(SlbProd9)
     _CONF_ := 'N'
     _LI_TEX1 := 'Existe(m) ' + STRZERO(_C9_NA,3) + ' N. Alocado(s), de ' + STRZERO(_NUMC9,3) + ' Liberados.'
     _LI_TEX2 := 'Dentre este(s) ' + STRZERO(_NUMC9,3) + ' , ' + STRZERO(_C9_AL,3) + ' ja alocado(s).'
     _LI_TEX3 := 'Existe(m) ' +STRZERO(_C9_DF,3) + ' N.Alocados com data maior que hoje ' + dtoc(_Hoje)
  
     DEFINE MSDIALOG oNewDialog TITLE 'Ped. Venda : ' + SC5->C5_NUM + ' - Ajuste para Frete ' FROM 000, 000  TO 250, 600 COLORS 0, 16777215 PIXEL
     @ 010,010 SAY _LI_TEX1 OF oNewDialog PIXEL SIZE 200,009
     @ 020,010 SAY _LI_TEX2 OF oNewDialog PIXEL SIZE 200,009
     @ 030,010 SAY _LI_TEX3 OF oNewDialog PIXEL SIZE 200,009
     @ 040,010 SAY 'Confirma Limpar da Liberação estes N.A. fora da data ?'  OF oNewDialog PIXEL SIZE 200,009
     @ 040,080 MSGET _CONF_ PICTURE "@!" valid _CONF_$('SN') OF oNewDialog PIXEL SIZE 020,009 
     @ 110,010 BUTTON '&Cancela' SIZE 55 ,15 ACTION  oNewDialog:End() Of oNewDialog PIXEL
     @ 110,070 BUTTON '&Grava' SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL 
     ACTIVATE MSDIALOG oNewDialog CENTERED
     if nopcao = 1 .and. _CONF_ = 'S' 
	   if _C9_DF > 0
	     //////////////////////////////////
	     //  Emilinação dos Liberados  -  SC9  - Estoque
	     /////////////////////
         DbSelectArea("SC9")
         DbSetOrder(1)
         DbGotop()
         If DbSeek(xFilial("SC9") + SC5->C5_NUM)
           do while SC9->(!Eof()) .and. (SC9->C9_PEDIDO=SC5->C5_NUM)
             if SC9->C9_BLEST == '02'
                if (SC9->C9_DATENT)>_Hoje
	     /////////////////////////////////////////////////////
	     //// AJUSTE NAS QTD EMPENHADAS DE PV NA TABELA SALDO FISICO SB2 
         /////////////////////////////////////////////////////
                    DbSelectArea("SB2")
                    DbSetOrder(1)
                    DbGotop()            
                    If DbSeek(xFilial("SB2") + SC9->C9_PRODUTO + SC9->C9_LOCAL)
                       RecLock("SB2",.F.)
                       SB2->B2_QPEDVEN := (SB2->B2_QPEDVEN + SC9->C9_QTDLIB)
                       MsUnLock()
                    endif
                    RecLock("SC9",.F.)
                    dbDelete()
                    MsUnLock()
                endif
             endif   
   		     SC9->( dbSkip() )
           end do
	     endif
	     /////////////////////////////////////////////////////
	     //// AJUSTE NO ITENS DO PEDIDO - RETIRADO QTD EMPENHADA-PV , LIBERA CODIGO DE BLOQ.ESTOQUE C6_OP - 
         /////////////////////////////////////////////////////
         DbSelectArea("SC6")
         DbSetOrder(1)
         DbGotop()            
         If DbSeek(xFilial("SC6") + SC5->C5_NUM)
            do while SC6->(!Eof()) .and. (SC6->C6_NUM=SC5->C5_NUM)
               if (SC6->C6_QTDVEN - SC6->C6_QTDENT)>0
                  if (SC6->C6_ENTREG)>_Hoje 
                    RecLock("SC6",.F.)
                    SC6->C6_OP := "  "
                    SC6->C6_QTDEMP := 0
                    SC6->C6_QTDEMP2 := 0
                    MsUnLock()
                  endif

               endif
               SC6->( dbSkip() )
            end do
         endif
       endif 
	 endif 
else    
    alert ('PEDIDO ' + SC5->C5_NUM + ' Nao Foi Liberado ainda')
endif
Restarea(aArea)
Return

user function RfzEmp()
Local oNewDialog
Local aArea := GetArea()
Local SlbProd9 := {}
Local SlbProd6 := {}
Local _NUMC9   := 0
Local _NUMC6   := 0
//////  VARIAVEIS TOTALIZADORAS DO PEDIDO
Local _C9_NA   := 0    // C9 Nao Alocados
Local _C9_AL   := 0    // C9 Alocados
Local _C9_DF   := 0    // C9 Data Entrega Futura
Local _C6_TI   := 0    // C6 Total de Itens
Local _C6_JF   := 0    // C6 Já Faturados
Local _LI_TEX1 := ""
Local _LI_TEX2 := ""
Local _LI_TEX3 := ""
Local _CONF_   := "N"
Local nopcao   := 0
DbSelectArea("SC9")
DbSetOrder(1)
DbGotop()
If DbSeek(xFilial("SC9") + SC5->C5_NUM)
     do while SC9->(!Eof()) .and. (SC9->C9_PEDIDO=SC5->C5_NUM)
        aadd(SlbProd9,{SC9->C9_PRODUTO,SC9->C9_BLCRED,SC9->C9_NFISCAL,SC9->C9_DATENT})
        if SC9->C9_BLEST == '02'
           _C9_NA++
           if (SC9->C9_DATENT)>date()
              _C9_DF++
           endif
        endif   
        if SC9->C9_BLEST == '  '
           _C9_AL++
        endif   
		SC9->( dbSkip() )
     end do
     DbSelectArea("SC6")
     DbSetOrder(1)
     DbGotop()            
     If DbSeek(xFilial("SC6") + SC5->C5_NUM)
      do while SC6->(!Eof()) .and. (SC6->C6_NUM=SC5->C5_NUM)
        if Empty(SC6->C6_BLQ) .and. (SC6->C6_QTDVEN - SC6->C6_QTDENT)>0
           aadd(SlbProd6,{SC6->C6_PRODUTO,(SC6->C6_QTDVEN - SC6->C6_QTDENT)})
        endif
        _C6_TI++
        SC6->( dbSkip() )
      end do
     endif
     _NUMC6 := len(SlbProd6)
     _NUMC9 := len(SlbProd9)
     _CONF_ := 'N'
     _LI_TEX1 := 'Existe(m) ' + STRZERO(_C9_NA,3) + ' N. Alocado(s), de ' + STRZERO(_NUMC9,3) + ' Liberados.'
     _LI_TEX2 := 'Dentre este(s) ' + STRZERO(_NUMC9,3) + ' , ' + STRZERO(_C9_AL,3) + ' ja alocado(s).'
     _LI_TEX3 := 'Existe(m) ' +STRZERO(_C9_DF,3) + ' N.Alocados com data maior que hoje ' + dtoc(date())
  
     DEFINE MSDIALOG oNewDialog TITLE 'Ped. Venda : ' + SC5->C5_NUM + ' - Ajuste para Frete ' FROM 000, 000  TO 250, 600 COLORS 0, 16777215 PIXEL
     @ 010,010 SAY _LI_TEX1 OF oNewDialog PIXEL SIZE 200,009
     @ 020,010 SAY _LI_TEX2 OF oNewDialog PIXEL SIZE 200,009
     @ 030,010 SAY _LI_TEX3 OF oNewDialog PIXEL SIZE 200,009
     @ 040,010 SAY 'Confirma Limpar da Liberação destes N.A. fora da data ?'  OF oNewDialog PIXEL SIZE 200,009
     @ 040,120 MSGET _CONF_ PICTURE "@!" valid _CONF_$('SN') OF oNewDialog PIXEL SIZE 020,009 
     @ 110,010 BUTTON '&Cancela' SIZE 55 ,15 ACTION  oNewDialog:End() Of oNewDialog PIXEL
     @ 110,070 BUTTON '&Grava' SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL 
     ACTIVATE MSDIALOG oNewDialog CENTERED
     if nopcao = 1 .and. _CONF_ = 'S' 
	   if _C9_DF > 0
         DbSelectArea("SC9")
         DbSetOrder(1)
         DbGotop()
         If DbSeek(xFilial("SC9") + SC5->C5_NUM)
           do while SC9->(!Eof()) .and. (SC9->C9_PEDIDO=SC5->C5_NUM)
             if SC9->C9_BLEST == '02'
                if (SC9->C9_DATENT)>date()
                   RecLock("SC9",.F.)
                   dbDelete()
                   MsUnLock()
                endif
             endif   
   		     SC9->( dbSkip() )
           end do
	     endif
         DbSelectArea("SC6")
         DbSetOrder(1)
         DbGotop()            
         If DbSeek(xFilial("SC6") + SC5->C5_NUM)
            do while SC6->(!Eof()) .and. (SC6->C6_NUM=SC5->C5_NUM)
               if (SC6->C6_QTDVEN - SC6->C6_QTDENT)>0
                  if (SC6->C6_ENTREG)>date()
                     RecLock("SC6",.F.)
                     SC6->C6_OP := "  "
                     SC6->C6_QTDEMP := 0
                     MsUnLock()
                  endif
               endif
               SC6->( dbSkip() )
            end do
         endif
       endif 
	 endif 
else    
    alert ('PEDIDO ' + SC5->C5_NUM + ' Nao Foi Liberado ainda')
endif
Restarea(aArea)
Return

//////////////////////////////////////////////////////////////////////////////////////////////////////
/// Area dos Calculos de Comissao envolvendo cadastro de vendedores e faturamento                  ///
///                                                                                                ///
//////////////////////////////////////////////////////////////////////////////////////////////////////

/*
F440BASE
Este ponto de entrada é chamado depois de carregar os dados do SD2 no array aVend que é passado como parâmetro para o ponto. 
O objetivo é modificar esses valores (por exemplo, a base de cálculo).
No caso de ser modificado o valor da base de cálculo da comissão, também deve ser modificado para TODOS os Vendedores, 
e deve ser atualizado o parâmetro nValor.
O SD2 não está posicionado, usando o número de registro passado como parâmetro 11 do array aVend[] . 
O SF2 e SE1 estão posicionados. Todos os valores estão expressos na moeda 1.
*/


USER FUNCTION F440BASE()
Local aDados := ParamIXB 
Local aArea := GetArea()
Local _PrgChm  := FunName()
Local _cNomUsu := UsrRetName( RetCodUsr ()) 
Local _lNorSE3 := .T.
Local _lVdComBlock := .F.
Local crLF := chr(13)+ chr(10)
Local _cCodVen   :=SF2->F2_VEND1
Local _cF2DOC    :=SF2->F2_DOC
Local _cF2Serie  :=SF2->F2_SERIE
Local _cF2Cliente :=SF2->F2_CLIENTE
Local _cF2Loja    :=SF2->F2_LOJA
Local a_cAcao	:=""
/*
ParamIXB[1]cVendedor,;
ParamIXB[2]SE1->E1_VLCRUZ,;
ParamIXB[3]nBaseEmis,;
ParamIXB[4]nBaseBaix,;
ParamIXB[5]nVlrEmis,;
ParamIXB[6]nVlrBaix,;
ParamIXB[7]nPerComis
*/
//aDados[1][3] := (aDados[1][3]) * 1.10                 // soma 10%
//aDados[1][5] := (aDados[1][3]) * (aDados[1][7]/100)   // novo valor
if "MATA460A"$_PrgChm    // Verifica Se foi chamado do calculo da NF.  (MATA460/MATA460A)
	//  Verificar Se Vendedor tem bloqueio , na variavel _lVdComBlock
	SA3->( dbSetOrder(1) )   
	SA3->( dbGoTop() )   
	SA3->( dbSeek(xFilial('SA3')+_cCodVen) )
	if !(SA3->(eof()))
	   _lVdComBlock := iif(SA3->A3_BLQSLB="1",.T.,.F.)
	endif   
    // 
    if _lVdComBlock   // Tem Block/Sullab
		_InfProd := " Block Sullab Vendas -  F400BASE." + crLF +;
        "NAO SERA CALCULADA COMISSAO, % FICARA ZERADO " + crLF +;
        "CONFIRMA COMISSAO ZERADA ? " + crLF +;
        " Nota     : " + _cF2DOC + crLF +; 
        " Cliente  : " + _cF2Cliente + " " + SE1->E1_NOMCLI + crLF +; 
        " Vendedor : " + _cCodVen + " " + SA3->A3_NOME + crLF 
		if MSGYESNO(_InfProd ," Vendedor com Block/Sullab ")
			a_cAcao:=" Nf:"+ _cF2DOC + ",Vnd:" + _cCodVen + "/"+ alltrim(SA3->A3_NREDUZ)
			SD2->( dbSetOrder(3) )   
			SD2->( dbGoTop() )   
			SD2->( dbSeek(xFilial('SD2')+_cF2DOC+_cF2Serie+_cF2Cliente+_cF2Loja) )
			Do While !(SD2->(Eof())) .and. (SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE) == (_cF2DOC+_cF2Serie+_cF2Cliente)
				// Zerando % da comissao nos itens da Nota
   				RecLock("SD2",.F.)
				SD2->D2_COMIS1 := 0.00
				SD2->D2_COMIS2 := 0.00
				SD2->D2_COMIS3 := 0.00
				SD2->D2_COMIS4 := 0.00
				SD2->D2_COMIS5 := 0.00
				MsUnlock()
				SD2->( dbskip())
			enddo
/*  COMENTARIO INCLUSO EM 02/03/18 APOS CONVERSA COM RAFAEL E LUANA, VERIFICAR
			RecLock("SE3",.T.)
			SE3->E3_BASE    := aDados[1][3]
			SE3->E3_COMIS   := 0.00
			SE3->E3_FILIAL  := xFilial()          
			SE3->E3_VEND    := SE1->E1_VEND1
			SE3->E3_NUM     := SE1->E1_NUM        
			SE3->E3_SERIE   := SE1->E1_SERIE
			SE3->E3_PORC    := 0.00
			SE3->E3_CODCLI  := SE1->E1_CLIENTE    
			SE3->E3_LOJA    := SE1->E1_LOJA       
			SE3->E3_EMISSAO := SE1->E1_EMISSAO    
			SE3->E3_PREFIXO := SE1->E1_PREFIXO    
			SE3->E3_PARCELA := SE1->E1_PARCELA 
			SE3->E3_TIPO    := SE1->E1_TIPO       
			SE3->E3_PEDIDO  := SE1->E1_PEDIDO
			SE3->E3_ORIGEM  := "F"
			SE3->E3_VENCTO  := SE1->E1_VENCTO
			MsUnlock()
*/			
	       	RecLock("SE1",.F.)
			SE1->E1_COMIS1  := 0.00
			MsUnlock()
			aDados[1][7] := 0.00   // zera percentual de comissao 
			aDados[1][5] := 0.00   // recalcula comissao com zero 
		    U_LogZ9("F440BASE","0% Comissao(SD2,SE1,SE3)->" + a_cAcao,"ALTERA")
			// log/
		endif
	endif	
endif
Restarea(aArea)
RETURN aDados


User function MA040DAL()
Return

User function MA040TOK()
Local a_cAcao:=""
if M->A3_BLQSLB <> SA3->A3_BLQSLB
	if SA3->A3_BLQSLB$"2 "
		a_cAcao:="Livre para Bloqueado # Vendedor: " + SA3->A3_COD + " " + SA3->A3_NREDUZ
	elseif  M->A3_BLQSLB = "2" 
		a_cAcao:="Bloqueado para Livre # Vendedor: " + SA3->A3_COD + " " + SA3->A3_NREDUZ
	endif
    U_LogZ9("MA040TOK","Block Sullab(A3_BLQSLB) de -> " + a_cAcao,"ALTERA")
else
	if ALTERA 
//	    alert('variavel ALTERA esta positivo no MA040TOK')
	endif
	U_ASRGRVLOG("SA3","MA040TOK","ALTERA")
endif
return(.T.)

USer Function MT040VDE()
// MT040VDE - Complementar validação da exclusão de vendedor ( ) --> ExpL1
// Este ponto de entrada é executado durante a validação da exclusão de um vendedor. 
// Ele somente será chamado caso as validações do sistema permitam a exclusão do vendedor, sendo um complemento a elas.
// Atualizar campo/arquivo , ideal para um Log.
Local x_cAcao := ""
x_cAcao:="Vendedor " + SA3->A3_COD  + "-" +SA3->A3_NREDUZ
// LogZ9(_cOrigem,_cAcao,_cTipop)
U_ASRGRVLOG("SA3","MA040VDE","DELETE",x_cAcao)
// ASRGRVLOG(c_cAlias,c_cOrigem,c_cTIPOP,c_cAcao)

//U_LogZ9("MT040VDE",x_cAcao,"DELETE")
Return(.T.)

User Function MT040DEL()
return Nil