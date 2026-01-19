#include "protheus.ch"                 
#include "rwmake.ch"     
#include "tbiconn.ch"

       

User Function DW_CALCCI()

	Local cCadastro := "Calcula CI dos componentes e Realiza média de venda dos produtos"
	Local aSays     := {}
	Local aButtons  := {}
	Local nOpca     := 0
	Local lPerg     := .F.

//PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01"

//	private _sArqLog := U_NomeLog ()
//	u_logId ()



 	cPerg    := "DW_CALCCI"

	_ValidPerg ()                  


    AADD(aSays,"  Este programa tem como objetivo calcular o valor                               ")
	AADD(aSays,"  do Custo de Importacao dos componetes e Realiza média de venda dos produtos.   ")

    AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca := If(( lPerg .Or. Pergunte(cPerg,.T.)) .And. _TudoOk() , 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

	FormBatch( cCadastro, aSays, aButtons )
                                           
	If nOpca == 1  
	   if (mv_par03 == 2 .or. mv_par03 == 3)
    	   Processa( { |lEnd| _CalcCI(),"Aguarde...", "Calculando CI" } )
       endif	   
	   if (mv_par03 == 1 .or. mv_par03 == 3)
    	   Processa( { |lEnd| _CalcPV(),"Aguarde...", "Calculando Preco Venda" } )
       endif
 
	Endif
	U_HDPFIS01()	  	 
return

// --------------------------------------------------------------------------
Static Function _TudoOk ()
	Local _aArea    := GetArea()
	Local _lRet     := .T.
	RestArea(_aArea)
Return(_lRet)


//---------------------------------------------------------------------------------------------------------------//
//---------------------------------------------------------------------------------------------------------------//
//---------------------------- CALCULA CUSTO DE IMPORTACAO ------------------------------------------------------//
//---------------------------------------------------------------------------------------------------------------//
//---------------------------------------------------------------------------------------------------------------//
static function _CalcCI ()


local cQuery    := " "
local _nMedia   := 0
local _cProduto := " "
local _cOrigem  := " "
local _dData    := ddatabase  
local _nTotal   := 0

_dData    := daysub(_dData, 30) 
_dData2   := Lastday(_dData)  //mes passado

///////////////////////////////////////
// Calcula para produtos de origem 1
///////////////////////////////////////  
//20131107 - Alterado para ter condição de buscar valor de II no complemente de importação
/*SELECT D1_COD PROD, 
	SUM(Case D1_CIUNIT When 0 
			Then Round((D1_VUNIT - (D1_VALICM/D1_QUANT)) * (Case SUBSTRING(SD1.D1_CLASFIS,1,1) 
																When '2' Then 1
																When '3' Then 1
																When '5' Then 0
																When '8' Then 1
																else 0
																End) ,2)  
			Else D1_CIUNIT  
	 End) / SUM(D1_QUANT)
	 as MED_PON
 FROM SD1010 SD1 
  WHERE SD1.D_E_L_E_T_ = '' 
 AND SD1.D1_COD BETWEEN '             ' AND 'ZZZZZZZZZZZZZZ'
 AND SD1.D1_QUANT > 0   
 AND (SUBSTRING(SD1.D1_CF,1,1) <> '3' AND SUBSTRING(SD1.D1_CLASFIS,1,1) <> '1')
 AND (SD1.D1_CF IN ('2101','2401','1101','1401') AND SUBSTRING(SD1.D1_CLASFIS,1,1) IN ('2','3','5','8'))
AND SD1.D1_DTDIGIT BETWEEN '20120101' and '20131031'  
and NOT EXISTS (Select G1_COD from SG1010 SG1 where SG1.G1_COD = SD1.D1_COD)
GROUP BY D1_COD 


*/
    
    
cQuery := "SELECT D1_COD PROD, "
cQuery += "	SUM( Round((D1_VUNIT - (D1_VALICM/D1_QUANT)) * (Case SUBSTRING(SD1.D1_CLASFIS,1,1) "
//20151007
cQuery += "																When '1' Then 1 "
cQuery += "																When '2' Then 1 "
cQuery += "																When '3' Then 0.5 "
cQuery += "																When '5' Then 0 "
cQuery += "																When '8' Then 1 "
cQuery += "																else 0          "
cQuery += "																End) ,2)        "
cQuery += "			 "
cQuery += "	  * D1_QUANT) / SUM(D1_QUANT)  "
cQuery += "	 as MED1 "
cQuery += " FROM " + RetSqlName("SD1") + " SD1, " + RetSqlName("SB1") + " SB1 , " + RetSqlName("SF4") + " SF4 "
cQuery += " WHERE SD1.D_E_L_E_T_ = '' "
cQuery += " AND SB1.D_E_L_E_T_ = '' "
cQuery += " AND SF4.D_E_L_E_T_ = '' "
cQuery += " AND B1_COD = D1_COD "
cQuery += " AND SB1.B1_TIPO  NOT IN ('PA','BN') "
cQuery += " AND SD1.D1_COD BETWEEN '" + mv_par01  + "' AND '" + mv_par02 + "'"
cQuery += " AND SD1.D1_QUANT > 0 "
cQuery += " AND SF4.F4_CODIGO = SD1.D1_TES "
cQuery += " AND (SF4.F4_DUPLIC = 'S' AND SF4.F4_ESTOQUE = 'S') "
cQuery += " AND SD1.D1_TIPO = 'N' "
//cQuery += " AND (SUBSTRING(SD1.D1_CF,1,1) <> '3' AND SUBSTRING(SD1.D1_CLASFIS,1,1) <> '1') "
cQuery += " AND (SUBSTRING(SD1.D1_CLASFIS,1,1) in ('1','2','3','5','8'))"
cQuery += "AND SD1.D1_DTDIGIT BETWEEN '" +dtos(mv_par04) + "' and '" +dtos(mv_par05) + "' "   
//cQuery += "AND SD1.D1_DTDIGIT BETWEEN '" +dtos(mv_par04) + "' and '" +dtos(mv_par05) + "' "
//20151007 - cQuery += "and NOT EXISTS (Select G1_COD from SG1010 SG1 where SG1.G1_COD = SD1.D1_COD)  "
cQuery += "GROUP BY D1_COD  "              

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "PRDCI",.F., .T.)           
dbSelectArea("PRDCI")              
count to _nTotal
ProcRegua(_nTotal)

DbGoTop()
Do While !Eof() 
	IncProc("Produto... " + Alltrim(PRDCI-> PROD))
  	
  dbSelectArea("PRDCI")     
       
//  _cOrigem  := PRDCI-> ORIGEM             
  _nMedia   := PRDCI-> MED1
  _cProduto := PRDCI-> PROD           
                   


  // Posiciona o registro do Produto
  dbSelectArea("SB1")                
  DbSetOrder(1)
  If DbSeek(xFilial("SB1")+_cProduto,.F.)
          
     RecLock("SB1",.F.)
     Replace B1_CI    With _nMedia
     MsUnlock()
  endif

 
  dbselectarea("PRDCI")
  DbSkip()
EndDo

PRDCI -> (dbclosearea ())

 
/////////////////////////////////////////

/////////////////////////////////////////
/*cQuery := " SELECT B1_COD PROD, B1_ORIGEM ORIGEM, AVG((D1_VUNIT - (D1_VALICM/D1_QUANT)))  MED23  "
cQuery += " FROM " + RetSqlName("SB1") + " SB1, "
cQuery += " " + RetSqlName("SF4") + " SF4, "
cQuery += " " + RetSqlName("SD1") + " SD1  "
cQuery += "  WHERE D1_COD = B1_COD "
cQuery += " AND SB1.D_E_L_E_T_ = '' "
cQuery += " AND SD1.D_E_L_E_T_ = '' "
cQuery += " AND SF4.D_E_L_E_T_ = '' "
cQuery += " AND SF4.F4_DUPLIC = 'S' "
cQuery += " AND SF4.F4_CODIGO = SD1.D1_TES  "
cQuery += " AND SB1.B1_COD BETWEEN '" + mv_par01  + "' AND '" + mv_par02 + "'"
cQuery += " AND SD1.D1_QUANT > 0   "

//if mv_par03 == 2
//   cQuery += " AND SD1.D1_EMISSAO >= '" +dtos(_dData) + "' " 
//else
   cQuery += " AND SD1.D1_DTDIGIT BETWEEN '" +dtos(mv_par04) + "' and '" +dtos(mv_par05) + "' "  
//endif
   
cQuery += " AND B1_ORIGEM IN('2') "
cQuery += " GROUP BY B1_COD, B1_ORIGEM "

                                                                                                               
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "PRDCI",.F., .T.)           
dbSelectArea("PRDCI")              
                    
Do While !Eof() 

  dbSelectArea("PRDCI")     
       
  _cOrigem  := PRDCI-> ORIGEM             
  _nMedia   := PRDCI-> MED23
  _cProduto := PRDCI-> PROD           
                   


  // Posiciona o registro do Produto
  dbSelectArea("SB1")                
  DbSetOrder(1)
  If DbSeek(xFilial("SB1")+_cProduto,.F.)
          
     RecLock("SB1",.F.)
     Replace B1_CI    With _nMedia
     MsUnlock()
  endif

 
  dbselectarea("PRDCI")
  DbSkip()
EndDo

PRDCI -> (dbclosearea ())

Return
  */

//---------------------------------------------------------------------------------------------------------------//
//---------------------------------------------------------------------------------------------------------------//
//---------------------------- CALCULA VALOR DE VENDA -----------------------------------------------------------//
//---------------------------------------------------------------------------------------------------------------//
//---------------------------------------------------------------------------------------------------------------//
static function _CalcPV ()

local cQuery    := " "
local _nTotal   := 0
local _cProduto := " "
local _dData    := ddatabase 
Local _nTotal   := 0
_dData    := daysub(_dData, 30)


cQuery := " SELECT B1_COD PROD, Round(AVG((D2_PRCVEN-(D2_VALICM/D2_QUANT))),2) MEDIA     "
cQuery += " FROM " + RetSqlName("SB1") + " SB1, "
cQuery += " " + RetSqlName("SD2") + " SD2,  "
cQuery += " " + RetSqlName("SF4") + " SF4  "
cQuery += "  WHERE D2_COD = B1_COD "
cQuery += " AND F4_CODIGO = D2_TES "
cQuery += " AND F4_DUPLIC = 'S' "    
cQuery += "  AND D2_TIPO = 'N' "
cQuery += "  AND D2_QUANT > 0 "
cQuery += " AND SB1.B1_COD BETWEEN '" + mv_par01  + "' AND '" + mv_par02 + "'"
cQuery += " AND SF4.D_E_L_E_T_ = '' "
cQuery += " AND SB1.D_E_L_E_T_ = '' "
cQuery += " AND SD2.D_E_L_E_T_ = '' "
cQuery += " AND SD2.D2_EMISSAO BETWEEN '" +dtos(mv_par06) + "' and '" +dtos(mv_par07) + "' "  
cQuery += " GROUP BY B1_COD "

                                                                                                          
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "PRDPV",.F., .T.)           
dbSelectArea("PRDPV")              
count to _nTotal
ProcRegua(_nTotal)
                
DbGotop()                    
Do While !Eof() 
	IncProc("Produto... " + Alltrim(PRDPV-> PROD))
  dbSelectArea("PRDPV")     
  
  _nTotal   := PRDPV-> MEDIA
  _cProduto := PRDPV-> PROD           
  _nPerc    := 0
                   


  // Posiciona o registro do Produto
  dbSelectArea("SB1")                
  DbSetOrder(1)
  If DbSeek(xFilial("SB1")+_cProduto,.F.)
 
     RecLock("SB1",.F.)
     Replace B1_VLVENDA With Round(_nTotal,2)
     MsUnlock()
  endif

 
  dbselectarea("PRDPV")
  DbSkip()
EndDo

PRDPV -> (dbclosearea ())

Return
                                   
// --------------------------------------------------------------------------
// Cria Perguntas no SX1
Static Function _ValidPerg ()
	local _aRegsPerg := {}
	local _aDefaults := {}
//                     PERGUNT                           TIPO TAM DEC VALID F3        Opcoes                               Help
	aadd (_aRegsPerg, {01, "Produto Inicial               ", "C", 30, 0,  "",   "SB1 ", {},                                 ""})
	aadd (_aRegsPerg, {02, "Produto Final                 ", "C", 30, 0,  "",   "SB1 ", {},                                 ""})
	aadd (_aRegsPerg, {03, "O que atualizar?              ", "N", 1,  0,  "",   "",     {'Preco Venda', 'CI', 'Ambos'},     "Escolha o que deve ser atualizado"})
	aadd (_aRegsPerg, {04, "Data inicial?                 ", "D", 08, 0,  "",   "", {},                                 ""})
	aadd (_aRegsPerg, {05, "Data final ?                  ", "D", 08, 0,  "",   "", {},                                 ""})
	aadd (_aRegsPerg, {06, "Data inicial Venda?           ", "D", 08, 0,  "",   "", {},                                 ""})
	aadd (_aRegsPerg, {07, "Data final Venda?             ", "D", 08, 0,  "",   "", {},                                 ""})
	U_ValPerg2 (cPerg, _aRegsPerg, {}, _aDefaults)
return
