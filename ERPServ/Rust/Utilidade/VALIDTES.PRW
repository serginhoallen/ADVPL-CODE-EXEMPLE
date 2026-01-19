#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ VALIDTES บ Autor ณGeorge S Rodrigues     บ Data ณ 13/07/11 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบAlerado   ณ                                          บ Data ณ          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Prog para validar o gatilho no pedido de venda utilizando  บฑฑ 
ฑฑบ          ณ a TES inteligente. Campos utilizados: Tipo, grupo tributa  บฑฑ
ฑฑบ          ณ cao, produto e estado                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAltera็ใo ณ     														  บฑฑ
ฑฑบ          ณ 							                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PROTHEUS10 - RESINAR                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
USER FUNCTION VALIDTES()

LOCAL aArea    := GetArea()   	//protejo o ambiente ativo 
LOCAL _cCli    := C5_CLIENTE
LOCAL _cTipMov := C5_RR_TM        // TIPO DE MOVIMENTAวรO
LOCAL _cEst    := '' 
LOCAL _cTS     := ''     
LOCAL _cGrpTrib:= ''

cVar := &(ReadVar())  
// 
DBSELECTAREA("SA1")
_cEst    := A1_EST
_cGrpTrib:= A1_GRPTRIB
// ESTOU AMARRANDO POR TIPO DE MOVIMENTAวรO,PRODUTO E ESTADO.
DBSELECTAREA("SFM")
IF dbSeek(xFilial()+ALLTRIM(_cTipMov)+cVar)
   IF ALLTRIM(FM_EST) = ALLTRIM(_cEst) .AND. ALLTRIM(FM_GRTRIB) = ALLTRIM(_cGrpTrib)
       _cTS := FM_TS
   ELSEIF ALLTRIM(FM_EST) = ALLTRIM(_cEst) .AND. ALLTRIM(FM_GRTRIB) <> ALLTRIM(_cGrpTrib)  
       _cTS := FM_TS
   ELSEIF ALLTRIM(FM_EST) <> ALLTRIM(_cEst) .AND. ALLTRIM(FM_GRTRIB) = ALLTRIM(_cGrpTrib)  
       _cTS := FM_TS                                                                        
   ELSEIF ALLTRIM(FM_EST) <> ALLTRIM(_cEst) .AND. ALLTRIM(FM_GRTRIB) <> ALLTRIM(_cGrpTrib)      
       _cTS := FM_TS
   ENDIF
ELSE 
   _cTS:= ''  
ENDIF        

RestArea(aArea)				// restaura o ambiente ativo
RETURN(_cTS)