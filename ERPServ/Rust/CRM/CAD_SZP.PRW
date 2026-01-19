#include "Rwmake.ch"
#include "Topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CAD_SZP  º Autor ³ Cesar Chena        º Data ³  02/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Novos Projetos MBROWSE COM CORES               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function CAD_SZP()

Local cVldAlt  := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc  := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
Local cFiltro  := ' '
Local cGrpGer  := "000001/000002/000003"  // gerentes,coordenacao e adv
Local cUser    := __cUserID
Local aCores   := {}

Private cDelFunc  := ".t." 
Private cCadastro := "Novos Projetos" 
Private cString := "SZP"
Private aCpos := {"ZP_NUM","ZP_DTINCLU","ZP_NOME","ZP_UFPROJ","ZP_CLIENTE","ZP_LOJA","ZP_ORIGEM","ZP_DTINI","ZP_DTFIM","ZP_VALINV","ZP_VALPRJ","ZP_GERTE","ZP_DESCRIC","ZP_STATUS","ZP_USER","ZP_DATAALT","ZP_HORAALT"}  // CAMPOS que permite edição

Private aRotina   := { 	{"Pesquisar"    ,"AxPesqui"     ,0,1} ,;
						{"Visualizar"   ,"AxVisual"     ,0,2} ,;
						{"Incluir"      ,"AxInclui"     ,0,3} ,;
						{"Alterar"      ,"AxAltera(cString,SZP->(Recno()),4,,,,,,,'U_SZP_LOG()')"     ,0,4} ,;
						{"Excluir"      ,"AxDeleta"     ,0,5} ,;
					   	{"Conhecimento" ,"MsDocument"   ,0,6} ,;
						{"Legenda"      ,"U_SZP_Leg()"  ,0,7} }

Private aCores   := {	{ "ZP_STATUS = '1'", "BR_BRANCO"  },;
						{ "ZP_STATUS = '2'", "BR_AZUL"    },;
						{ "ZP_STATUS = '3'", "BR_AMARELO" },;
						{ "ZP_STATUS = '4'", "BR_LARANJA"},;
						{ "ZP_STATUS = 'E'", "BR_VERDE"   },;
						{ "ZP_STATUS = 'P'", "BR_VERMELHO"   },;						
						{ "ZP_STATUS = 'C'", "BR_PRETO"   } }

cgrpvend := POSICIONE("SA3",7,XFILIAL("SA3")+cUser,"A3_GRPREP")

ccodvend := POSICIONE("SA3",7,XFILIAL("SA3")+cUser,"A3_COD")

dbSelectArea(cString)
dbSetOrder(1)
              
If !cgrpvend$cGrpGer
	cFiltro := 'SZP->ZP_GERTE="'+ccodvend+'"'+' OR SZP->ZP_GERTE1="'+ccodvend+'"'+' OR SZP->ZP_GERTE2="'+ccodvend+'"'
Else
	cFiltro := ""  //'SZP->ZP_GERTE<>""'
Endif
              
//msgstop(cFiltro)              
                                                                     
Set Filter to &cFiltro 
                   
mBrowse(6,1,22,75,cString,,,,,,aCores)
//mBrowse(6,1,22,75,cString,,,,,,)
//AxCadastro(cString,oemtoansi("Cadastro de Novos Projetos"),cVldExc,cVldAlt)

Set Filter to

Return