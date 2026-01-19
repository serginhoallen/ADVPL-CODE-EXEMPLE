#include "protheus.ch"                 
#include "rwmake.ch"     
#include "tbiconn.ch"



User Function DW_ATUCFD()
	Local cCadastro := "Atualiza Custos de Importacao na Tabela de FCI"
	Local aSays     := {}
	Local aButtons  := {}
	Local nOpca     := 0
	Local lPerg     := .F.                                               

 	cPerg    := "DW_ATUCFD"

	_ValidPerg ()                  


    AADD(aSays,"  Este programa tem como objetivo atualizar os valores          ")
	AADD(aSays,"  referente aos Custos de Importacao na Tabela de FCI.          ")

    AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca := If(( lPerg .Or. Pergunte(cPerg,.T.)) .And. _TudoOk() , 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

	FormBatch( cCadastro, aSays, aButtons )

	If nOpca == 1
	   Processa( { |lEnd| Atualiz() } )
	Endif 
    U_HDPFIS01()	
Return
                                             
// --------------------------------------------------------------------------
Static Function _TudoOk ()
	Local _aArea    := GetArea()
	Local _lRet     := .T.
	RestArea(_aArea)
Return(_lRet)

static function Atualiz()


local _cQuery    := " "
local _cProduto  := " "
local _nDif      := 0                 
local _cOrigAnt  := 0             
local _cOrigNov  := 0 

_dData     := ddatabase
_cDtAtu    := ddatabase
_cDtPos    := MonthSum(_cDtAtu, 1)
_cDtPos    := dtos(_cDtPos) 
_cDtPos    := substr(_cDtPos,5,2)+substr(_cDtPos,1,4)
_cDtAtu    := dtos(_cDtAtu)
_cDtAtu    := substr(_cDtAtu,5,2)+substr(_cDtAtu,1,4)

If ddatabase <> LastDay(ddatabase) // se não for ultimo dia do mes.
	If !MsgYesNo("Data base não é o ultimo dia do mês!","Deseja continuar?")
		Return
	Endif     

Endif 

_cQuery := " SELECT B1_COD PROD, B1_TOTCI CI, B1_VLVENDA VLRV, B1_PERCI PERCI  "
_cQuery += " FROM " + RetSqlName("SB1") + " SB1 "
_cQuery += " WHERE SB1.D_E_L_E_T_ = '' "
_cQuery += "  AND B1_FILIAL = '"+xFilial("SB1") + "'  "
_cQuery += "  AND SB1.B1_COD BETWEEN '" + mv_par01  + "' AND '" + mv_par02 + "'"  
_cQuery += "  AND B1_MSBLQL <> '1'  "
_cQuery += " AND B1_TOTCI >= 0.01 "
//_cQuery += "  AND B1_ORIGEM IN('3', '5', '8') "

                                                                                                               
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "ATUCFD",.F., .T.)           
dbSelectArea("ATUCFD")              



                    
Do While !Eof() 

  dbSelectArea("ATUCFD")     
       
  _nCI       := ATUCFD -> CI
  _nVlrVen   := ATUCFD -> VLRV
  _nPerCI    := ATUCFD -> PERCI
  _cProduto  := ATUCFD -> PROD     
  _nDif      := 0                       
  
                                
  if _nPerCI > 0                                
    
     //Busca ultimo percentual do cadastro
     _cQuery := " "
     _cQuery := " SELECT CFD_COD as PROD, CFD_FCICOD as FCI, CFD_CONIMP as PERCI, CFD_DTATU  "
     _cQuery += " FROM " + RetSqlName("CFD") + " CFD "
     _cQuery += " WHERE CFD.D_E_L_E_T_ = '' "
     _cQuery += "  AND CFD_FILIAL = '"+xFilial("CFD") + "'  "
     _cQuery += "  AND CFD_COD = '" + _cProduto  + "'"
     _cQuery += "  ORDER BY CFD_DTATU DESC "

     dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "CFDINC",.F., .T.)           
     dbSelectArea("CFDINC")              
               
                
     if  !Eof() 
         _nPerc := CFDINC -> PERCI   // percentual anterior
     else
         _nPerc := 0
     endif    
     
     //Verifica qual é a origem do percentual anterior
     If _nPerc < 40	
     	_cOrigAnt := "5"
     ElseIf _nPerc >= 40 .and. _nPerc < 70 
     	_cOrigAnt := "3"
     ElseIf _nPerc > 70 
     	_cOrigAnt := "8"
     Endif     
     
     //Verifica qual é a origem do novo percentual
     If _nPerCI < 40	
     	_cOrigNov := "5"
     ElseIf _nPerCI >= 40 .and. _nPerCI < 70 
     	_cOrigNov := "3"
     ElseIf _nPerCI > 70 
     	_cOrigNov := "8"
     Endif   
     
     if _cOrigNov <> _cOrigAnt
     	_nFCI := ""
     Else
     	_nFCI := CFDINC -> FCI	
     Endif
 
                                                                         
     CFDINC -> (dbclosearea ()) 
    

     dbSelectArea("CFD")                
     DbSetOrder(2)
     If DbSeek(xFilial("CFD")+_cProduto+_cDtPos+_cDtAtu,.F.) // tem que testar, pois senao dá erro por insercao em duplicidade
        RecLock("CFD",.F.)
        Replace CFD_VPARIM With _nCI
        Replace CFD_FCICOD With _nFCI
        Replace CFD_VSAIIE With _nVlrVen
        Replace CFD_CONIMP With _nPerCI
        Replace CFD_DTATU  With _dData
        MsUnlock()
     else
        RecLock("CFD",.T.)
        Replace CFD_FILIAL With xFilial("CFD")
        Replace CFD_COD    With _cProduto    
        Replace CFD_PERCAL With _cDtPos
        Replace CFD_PERVEN With _cDtAtu
        Replace CFD_VPARIM With _nCI
        Replace CFD_FCICOD With _nFCI
        Replace CFD_VSAIIE With _nVlrVen
        Replace CFD_CONIMP With _nPerCI
        Replace CFD_DTATU  With _dData
        MsUnlock()
     endif
  endif
 
  dbselectarea("ATUCFD")
  DbSkip()
EndDo

ATUCFD -> (dbclosearea ())

Return                                                                   

// --------------------------------------------------------------------------
// Cria Perguntas no SX1
Static Function _ValidPerg ()
	local _aRegsPerg := {}
	local _aDefaults := {}

//                     PERGUNT                           TIPO TAM DEC VALID F3        Opcoes                               Help
	aadd (_aRegsPerg, {01, "Produto Inicial               ", "C", 30, 0,  "",   "SB1 ", {},                                 ""})
	aadd (_aRegsPerg, {02, "Produto Final                 ", "C", 30, 0,  "",   "SB1 ", {},                                 ""})

	U_ValPerg2 (cPerg, _aRegsPerg, {}, _aDefaults)
return