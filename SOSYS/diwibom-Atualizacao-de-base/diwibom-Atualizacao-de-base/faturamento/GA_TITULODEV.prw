#include "protheus.ch"
#include "report.ch"
#include "topconn.ch"
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH"
#include "rwmake.ch"

User Function GA_TITULODEV()

  //	_validPerg()
  //	Pergunte(cPerg,.F.) 
  
  nCliente:=M->C5_CLIENTE 
  
  cQuery:= " SELECT E1_CLIENTE, E1_NOMCLI, E1_NUM, E1_VENCREA, E1_SALDO "
	cQuery += " FROM "+RetSqlName("SE1")+ " SE1 "
	cQuery += " WHERE SE1.D_E_L_E_T_ = ''"
	cQuery += " AND SE1.E1_CLIENTE='" + cliente + "'" 
	cQuery += " AND E1_BAIXA='' "
	cQuery += " AND E1_SALDO>0 "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"TMP",.f.,.f.) 
	
	U_showtrb(TMP)
	

Return cliente

Static Function _ValidPerg ()
	local _aRegsPerg := {}

	//                     PERGUNT                           TIPO TAM DEC VALID  F3      Opcoes   Help
	aadd (_aRegsPerg, {07, "Data Inicial              ?", "D", 08,  0,  "",   "",     {},      "Informe a Data de Emissao Inicial"})
	aadd (_aRegsPerg, {08, "Data Final                ?", "D", 08,  0,  "",   "",     {},      "Informe a Data de Emissao Final"})

	
	U_ValPerg (cPerg, _aRegsPerg)
Return	
