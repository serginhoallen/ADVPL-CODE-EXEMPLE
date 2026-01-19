#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch" 
#INCLUDE "TopConn.ch" 
 



User Function BloqCP()



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


Local wUsuLib:= GetMV("MV_LIBCPA")    
Private cCadastro	:= "Cadastro de Data Liberação "
Private cString := "ZA3"
private aRotina:={{"Pesquisar" , "AxPesqui", 0, 1},;
          {"Visualizar", "AxVisual", 0, 2},;
          {"Incluir"   , "U_BLOQINC", 0, 3},;
          {"Alterar"   , "AxAltera", 0, 4},;
          {"Excluir"   , "AxDeleta", 0, 5}}
 

if ALLTRIM(__cUserID)<>"000000"   .and.  ! ALLTRIM(__cUserID) $ wUsuLib 
   MsgInfo('Acesso restrito a usuários autorizados','Alerta') 
   Return  
Endif



dbSelectArea("ZA3")
dbSetOrder(1)

	DbSelectArea(cString)
	(cString)->(DbSetOrder(1))
	(cString)->(DbGotop())

	MBrowse(6,1,22,75,cString)
	
Return

User Function bloqOK(cString, nReg, nOpc)   ///LMTTOK

Local lRet    :=.T.


DbSelectArea("ZA3")
DbSetOrder(1)
   
If nOpc == 3
  If ZA3->(DbSeek(xFilial("ZA3")+dtos(M->ZA3_DTEMIS)))
    MsgStop("Ja existe uma data de liberação cadastrada para esse periodo", "AVISO")
    lRet := .F.
  Endif
Endif  


Return(lRet)

User Function BLOQINC(cString, nReg, nOpc)

Local nOpcao  := 0

nOpcao := AxInclui(cString, nReg, nOpc,,,,"U_bloqOK(cAlias, nReg, nOpc)")
RETURN


