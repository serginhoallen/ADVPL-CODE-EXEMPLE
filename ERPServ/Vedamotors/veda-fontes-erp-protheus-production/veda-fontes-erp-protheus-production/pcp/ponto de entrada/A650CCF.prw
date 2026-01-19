#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A650CCF   ºAutor  ³Fabricio Cargnin    º Data ³  11/22/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE para definir se o produto será fabricado ou comprado     º±±
±±º          ³Utilizado na integração entre filiais para gerar OP ou não  º±±
±±º          ³na filial atual.                                            º±±
±±º          ³                                                            º±±
±±º          ³Implantado integração entre empresas (SERVITEC 99)          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


ExecBlock("A650CCF",.F.,.F.,{aSalvCols[nSG1,nPosCod],cTipo,SC2->C2_DATPRI,nSG1})

*/


User Function A650CCF()
***********************
Local lIntFil	:= SuperGetMV("VD_INTPCPF",.F.,.F.)  /// Define se a integração entre filiais está ou não ligada
Local lIntEmp	:= SuperGetMV("VD_INTPCPE",.F.,.T.)  /// Define se a integração entre empresas está ou não ligada
Local cFilsComp	:= SuperGetMV("VD_FILPCPF",.F.,"/01/") /// Filiais origem de integração entre filiais
Local cEmpsComp	:= SuperGetMV("VD_FILPCPE",.F.,"/01/") /// Empresas origem de integração entre empresas
Local cGrupoSERV:= SuperGetMV("VD_GRPSERV",.F.,"/B.21/") /// Grupos de produtos com influencia na integração entre empresas
Local cProd   	:= PARAMIXB[1]
Local cAcao    	:= PARAMIXB[2]
Local nLin 		:= PARAMIXB[4]
Local nQuant	:= aCols[nLin][GdFieldPos("D4_QUANT")]
Local aSave		:= SB1->(GetArea())


If cFilAnt$cFilsComp .and. lIntFil .and. cAcao=="F"  /// Caso seja fabricado, verifica se fabrica em filial diferente da atual
	cAcao:=U_fVerOPUn(cProd,cAcao)
	If cAcao=="C"
		u_fVerZ08(cProd,nQuant)	
	Endif

ElseIf cAcao=="F" .and. lIntEmp .and. cEmpAnt$cEmpsComp
	SB1->(DBSetOrder(1))
	SB1->(DBSeek(xFilial("SB1")+cProd))
	If SB1->B1_GRUPO$cGrupoSERV
		u_fVerZ08(cProd,nQuant)
	Endif


Endif

RestArea(aSave)

Return cAcao


 