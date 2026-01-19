#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AMACRAT  ºAutor  ³Marcos Quebralha    º Data ³ 17/03/2014  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para ajustar o valor dos rateios                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function AMACRAT

DbSelectArea("SF1")
DbGotop()
While !Eof()

  _nTotNF   :=0
  _nTOTPis  :=0
  _nTotCof  :=0

  _lRat:=.F.                                                  
  _nTotNFRT:=0
  _nTotPIRT:=0
  _nTotCORT:=0
  DbSelectArea("SD1")
  DbSetOrder(1)
  Dbseek(SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
  While !eof() .and. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
     If SD1->D1_RATEIO == "1"                                                                 

        _nTotNF   +=SD1->D1_TOTAL-SD1->D1_VALICM-SD1->D1_VALIMP5-SD1->D1_VALIMP6
        _nTOTPis  +=SD1->D1_VALIMP6
	    _nTotCof  +=SD1->D1_VALIMP5

        _lRat:=.T.
      	DbSelectArea("SDE")
        DbSetOrder(1)
        Dbseek(SF1->F1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_ITEM)
        If Found()  
            While !Eof() .and. SDE->DE_FILIAL+SDE->DE_DOC+SDE->DE_SERIE+SDE->DE_FORNECE+SDE->DE_LOJA+SDE->DE_ITEMNF == SF1->F1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_ITEM
     	        DbSelectArea("SDE")
		        Reclock("SDE",.F.)
		        SDE->DE_AMVALOR:=(SD1->D1_TOTAL-SD1->D1_VALICM-SD1->D1_VALIMP5-SD1->D1_VALIMP6)*(SDE->DE_PERC/100)
		        SDE->DE_AMPIS  :=SD1->D1_VALIMP6*(SDE->DE_PERC/100)
		        SDE->DE_AMCOF  :=SD1->D1_VALIMP5*(SDE->DE_PERC/100)
		        MsUnlock()
       
				_nTotNFRT+=SDE->DE_AMVALOR
				_nTotPIRT+=SDE->DE_AMPIS
				_nTotCORT+=SDE->DE_AMCOF
       
                Dbskip()
             EndDO   
        EndIf
     EndIf

     DbSelectArea("SD1")
     DbSkip()
  EndDo      
      
  IF _lRat .AND. _nTotNF > 0
	//  _nTotNF   :=SF1->F1_VALBRUT-SF1->F1_VALICM-SF1->F1_VALIMP5-SF1->F1_VALIMP6
	//  _nTOTPis  :=SF1->F1_VALIMP6
	//  _nTotCof  :=SF1->F1_VALIMP5
	
	  dbSelectArea("SDE")
	  DbSkip(-1)
	  _nDifNF:=0
	  _nDifPI:=0
	  _nDifCO:=0
	  
	  //Verifica diferença no total da nota e ajusta no ultimo registro do rateio
	  IF _nTotNF > _nTotNFRT
	     _nDifNF:=_nTotNF - _nTotNFRT
	     Reclock("SDE",.F.)
	     SDE->DE_AMVALOR:=SDE->DE_AMVALOR + _nDifNF
	     MsUnlock()
	  EndIF
	  IF _nTotNFRT > _nTotNF 
	     _nDifNF:=_nTotNFRT - _nTotNF 
	     Reclock("SDE",.F.)
	     SDE->DE_AMVALOR:=SDE->DE_AMVALOR - _nDifNF
	     MsUnlock()
	  EndIF
	  
	  //Verifica diferença no total do pis e ajusta no ultimo registro do rateio
	  IF _nTotPis > _nTotPIRT
	     _nDifPI:=_nTotPis - _nTotPIRT
	     Reclock("SDE",.F.)
	     SDE->DE_AMPIS:=SDE->DE_AMPIS+_nDifPI
	     MsUnlock()
	  EndIF
	  IF _nTotPIRT > _nTotPis  
	     _nDifPI:=_nTotPIRT - _nTotPis
	     Reclock("SDE",.F.)
	     SDE->DE_AMPIS:=SDE->DE_AMPIS - _nDifPI
	     MsUnlock()
	  EndIF
	  
	  //Verifica diferença no total do cofins  e ajusta no ultimo registro do rateio
	  IF _nTotCof > _nTotCORT
	      _nDifCO:=_nTotCof - _nTotCORT
	     Reclock("SDE",.F.)
	     SDE->DE_AMCOF:=SDE->DE_AMCOF + _nDifCO
	     MsUnlock()
	  EndIF
	  IF _nTotCORT > _nTotCof  
	     _nDifCO:=_nTotCORT - _nTotCof
	     Reclock("SDE",.F.)
	     SDE->DE_AMCOF:=SDE->DE_AMCOF - _nDifCO
	     MsUnlock()
	  EndIF
  ENDIF
  
  DbSelectArea("SF1")
  DbSkip()
EndDO

MsgAlert("FIM DO PROCESSAMENTO")

Return(.T.)

