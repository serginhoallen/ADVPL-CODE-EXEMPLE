#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_A7C    º Autor ³ AP6 IDE            º Data ³  04/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validacao chamada pela validacao do campo DA7_CLIENT para aº±±
±±º          ³ verificacao de duplicidades nas rotas                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_A7C(_cCodCLi)

	//Declaracao de Variaveis
	Local _aArea    := GetArea()
	Local _aAreaQry := GetArea()
	Local cTmpAlias := GetNextAlias()
	Local _lRet     := .T.
	Local _sQuery   := ""
	Local _cSetor   := ""
	Local _cZona    := ""
	
	Private _cDscSet  := ""
	Private _cCliente := ""
	Private _cPotenci := ""
	
	_sQuery := ""
	_sQuery += " SELECT DA7.DA7_ROTA, "
	_sQuery += "        DA7.DA7_PERCUR "
	_sQuery += "   FROM "+RetSqlName("DA7")+" DA7 "
	_sQuery += "  WHERE DA7.D_E_L_E_T_ = '' "
	_sQuery += "    AND DA7.DA7_FILIAL = '"+xFilial("DA7")+"'"
	_sQuery += "    AND DA7.DA7_CLIENT = '"+ALLTRIM(_cCodCli)+"'"
	_sQuery += "    AND DA7.DA7_LOJA   = '01' "
   DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cTmpALias,.F.,.T.)
	Do While !(cTmpAlias)->(Eof())
      _cSetor := (cTmpAlias)->DA7_ROTA
      _cZona  := (cTmpAlias)->DA7_PERCUR
      
      _cDscSet += ALLTRIM(fBuscaCpo("DA6",1,xFilial("DA6")+_cZona+_cSetor,"DA6_REF")) + " / "
      
      (cTmpAlias)->(DbSkip())
   EndDo
   (cTmpAlias)->(DbCloseArea())
	RestArea(_aAreaQry)
	
	If !Empty(_cDscSet)
	   
	   _cCliente := ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+_cCodCli+"01","A1_NOME"))
	   _cPotenci := ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+_cCodCli+"01","A1_KPOTEN1"))
	   
	   If _cPotenci $ "D"
	      Aviso("Operação proibida!","O cliente "+_cCliente+CHR(10)+CHR(13)+;
	                                 "Pertence ao potencial: "+_cPotenci+CHR(10)+CHR(13)+;
	                                 "E já está cadastrado na(s) rota(s): "+_cDscSet, {"OK"})
	      _lRet := .F.
	   EndIf
	   
	EndIf
	
	RestArea(_aArea)

Return(_lRet)