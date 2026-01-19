#include "Rwmake.ch"
#include "Topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CAD_SZW  º Autor ³ Cesar Chena        º Data ³  02/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Novos Projetos MBROWSE COM CORES               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function CAD_SZW()

Local cVldAlt  := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc  := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
Local cFiltro  := ' '
Local cGrpGer  := "000001/000002/000003"  // gerentes,coordenacao e adv
Local cUser    := __cUserID
Local aCores   := {}

Private cDelFunc  := ".t." 
Private cCadastro := "Novos Projetos" 

Private aRotina   := { 	{"Pesquisar"    ,"AxPesqui"     ,0,1} ,;
						{"Visualizar"   ,"AxVisual"     ,0,2} ,;
						{"Incluir"      ,"AxInclui"     ,0,3} ,;
						{"Alterar"      ,"AxAltera"     ,0,4} ,;
						{"Excluir"      ,"AxDeleta"     ,0,5} ,;
					   	{"Conhecimentos","MsDocument()" ,0,6} ,;
						{"Legenda"      ,"U_SZW_Leg()"  ,0,7} }

Private aCores   := {	{ "ZW_STATUS = '1'", "BR_BRANCO"  },;
						{ "ZW_STATUS = '2'", "BR_AZUL"    },;
						{ "ZW_STATUS = '3'", "BR_AMARELO" },;
						{ "ZW_STATUS = '4'", "BR_VERMELHO"},;
						{ "ZW_STATUS = 'C'", "BR_PRETO"   },;
						{ "ZW_STATUS = 'E'", "BR_VERDE"   } }

Private cString := "SZW"

cgrpvend := POSICIONE("SA3",7,XFILIAL("SA3")+cUser,"A3_GRPREP")

ccodvend := POSICIONE("SA3",7,XFILIAL("SA3")+cUser,"A3_COD")

dbSelectArea(cString)
dbSetOrder(1)
              
If !cgrpvend$cGrpGer
	cFiltro := 'SZW->ZW_GERTE="'+ccodvend+'"'
Else
	cFiltro := 'SZW->ZW_GERTE<>""'
Endif
              
//msgstop(cFiltro)              
                                                                     
Set Filter to &cFiltro 
                   
mBrowse(6,1,22,75,cString,,,,,,aCores)
//mBrowse(6,1,22,75,cString,,,,,,)
//AxCadastro(cString,oemtoansi("Cadastro de Novos Projetos"),cVldExc,cVldAlt)

Set Filter to

Return