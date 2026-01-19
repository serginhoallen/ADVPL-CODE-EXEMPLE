#include "Rwmake.ch"
#include "Topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CAD_SZT  º Autor ³ Cesar Chena        º Data ³  02/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Pendencias de Novos Projetos MBROWSE COM CORES º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function CAD_SZT()

Local cVldAlt  := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc  := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
Local cFiltro  := ' '
Local cGrpGer  := "000001/000002/000003"  // gerentes,coordenacao e adv
Local cUser    := __cUserID
Local aCores   := {}

Private cDelFunc  := ".t." 
Private cCadastro := "Pendências" 

Private aRotina   := { 	{"Pesquisar"    ,"AxPesqui"     ,0,1} ,;
						{"Visualizar"   ,"AxVisual"     ,0,2} ,;
						{"Incluir"      ,"AxInclui"     ,0,3} ,;
						{"Alterar"      ,"AxAltera"     ,0,4} ,;
						{"Excluir"      ,"AxDeleta"     ,0,5} ,;
						{"Legenda"      ,"U_SZT_Leg()"  ,0,7} }

Private aCores   := {	{ "ZT_STATUS = 'A'", "BR_VERMELHO"},;
						{ "ZT_STATUS = 'F'", "BR_VERDE"   } }

Private cString := "SZT"

cgrpvend := POSICIONE("SA3",7,XFILIAL("SA3")+cUser,"A3_GRPREP")

ccodvend := POSICIONE("SA3",7,XFILIAL("SA3")+cUser,"A3_COD")

dbSelectArea(cString)
dbSetOrder(1)

If !cgrpvend$cGrpGer
	cFiltro := 'SZP->ZP_GERTE="'+ccodvend+'"'
Else
	cFiltro := 'SZP->ZP_GERTE<>""'
Endif

              
//msgstop(cFiltro)              
                                                                     
//Set Filter to &cFiltro 
                   
mBrowse(6,1,22,75,cString,,,,,,aCores)

//AxCadastro(cString,oemtoansi("Cadastro de Novos Projetos"),cVldExc,cVldAlt)

//Set Filter to

Return