#INCLUDE "PROTHEUS.CH"
#include "MSOle.Ch"

#include "RWMAKE.ch"
#include "Colors.ch"
#include "Font.ch"
#Include "HBUTTON.CH"
#include "Topconn.ch"
#INCLUDE "AP5MAIL.CH"
#DEFINE CRLF Chr( 13)+Chr( 10)

#define OLECREATELINK  400
#define OLECLOSELINK   401
#define OLEOPENFILE    403
#define OLESAVEASFILE  405
#define OLECLOSEFILE   406
#define OLESETPROPERTY 412
#define OLEWDVISIBLE   "206"
#define WDFORMATTEXT   "2" 
#define WDFORMATPDF    "17" // Formato PDF

User Function ConverteXLS()
Local oDlg, oExcelApp
Local cTemp := GetTempPath()
Local cSystem := Upper(GetSrvProfString("STARTPATH",""))
Local cArqMacro := "ConvXLS.xls"
Local cNomeXLS := Lower(CriaTrab(Nil,.f.))
Local _Nx := 0
Local _cCLIENTE := ""
Local _cVENDEDOR  := ""
Private cArquivo := Space(100)
Private nLin := 18
Private nCol1 := 16
Private nCol2 := 40
Private nCol3 := 170
Private bOk := { || If(ValidaDir(), (lOk:=.T.,oDlg:End()) ,) }
Private bCancel := { || lOk:=.F.,oDlg:End() }

Private TC9	 := GetNextAlias() //Alias Tabela Temporária

Set Deleted On
Define MsDialog oDlg Title "Diretório" From 08,15 To 15,65 Of GetWndDefault()

@nLin,nCol1 Say "Diretorio:" Size 050,10 Of oDlg Pixel
@nLin,nCol2 MsGet cArquivo Size 110,08 Of oDlg Pixel
@nLin,nCol3-15 Button "…" Size 010,10 Action Eval({|| SelectFile() }) Of oDlg Pixel

Activate MsDialog oDlg Centered On Init (EnchoiceBar(oDlg,bOk,bCancel))

If !File(alltrim(cArquivo))
	MsgStop("Caminho ou Arquivo inválido!","Atenção")
Return

Endif

//Apaga o Arquivo XLS do diretorio temporario caso ja exista
If File(cTemp+cNomeXLS+".xls")
fErase(cTemp+cNomeXLS+".xls")
EndIf

//Copia o arquivo XLS para o Temporario para ser executado
If !AvCpyFile(cArquivo,cTemp+cNomeXLS+".xls",.T.) .and. !File(cTemp+cNomeXLS+".xls")
MsgInfo("Problemas na copia do arquivo "+cArquivo+" para "+cTemp+cNomeXLS+".xls" ,"AvCpyFile()")
Return .F.
EndIf


//////   BLOCO NAO NECESSARIO - NAO IREI EXECUTAR MACRO
//If File(cTemp+cArqMacro)
//fErase(cTemp+cArqMacro)
//EndIf
//Copia o arquivo XLA para o Temporario para ser executado
//If !AvCpyFile(cSystem+cArqMacro,cTemp+cArqMacro,.T.) .and. !File(cTemp+cArqMacro)
//MsgInfo("Problemas na copia do arquivo "+cSystem+cArqMacro+" para "+cTemp+cArqMacro ,"AvCpyFile()")
//Return .F.
//EndIf

oExcelApp := MsExcel():New()
// oExcelApp:WorkBooks:Open(cTemp+cArqMacro) //Instancia a macro
oExcelApp:WorkBooks:Open(cTemp+cNomeXLS) 
// oExcelApp:Run(cArqMacro+'!XLS2DBF',cTemp,cNomeXLS,"Exemplo") // Executa a macro
oAS := oExcelApp:WorkSheet("Pedido")
_cCLIENTE  := oAS:Cells( 6 , 3 ):Value
_cVENDEDOR := oAS:Cells( 3 , 10 ):Value
MsgStop("Cliente " + _cCLIENTE ,"Atenção")
MsgStop("Vendedor " + _cVENDEDOR ,"Atenção")
oExcelApp:Quit()
//oExcelApp:Destroy()


//If Select("TMP") > 0
//TMP->(dbCloseArea())
//EndIf

////Exclui o arquivo DBF antigo (se existir) e copia o novo
//If File(cSystem+cNomeXLS+".Dbf")
//fErase(cSystem+cNomeXLS+".Dbf") //Deleta o arquivo DBF de origem
//EndIf

////Copia o arquivo DBF do temporário para o System (Rootpath)
//If !AvCpyFile(cTemp+cNomeXLS+".Dbf",cSystem+cNomeXLS+".Dbf",.T.) .or. !File(cSystem+cNomeXLS+".Dbf")
//MsgInfo("Problemas na copia do arquivo "+cTemp+cNomeXLS+".DBF para "+ cSystem+cNomeXLS+".Dbf" ,"AvCpyFile()")
//Return .F.
//EndIf

//dbUseArea(.T.,"DBFCDXADS",cNomeXLS+".Dbf","TMP",.T.,.F.)

//DbSelectArea("TMP")
//DbGoTop()

//Do While TMP->(!Eof())
//
//TMP->(DbSkip())
//Enddo

//DbSelectArea("TMP")
//DbCloseArea()
Return


//————————————————————————————————-//
Static Function SelectFile()
//————————————————————————————————-//
Local cMaskDir := "Arquivos Microsoft Excel (*.xls) |*.xls|"
Local cTitTela := "Arquivo para a integracao"
Local lInfoOpen := .F.
Local lDirServidor := .T.
Local cOldFile := cArquivo

cArquivo := cGetFile("Arquivos Microsoft Excel (*.xls*) |*.xls*|",cTitTela,,cArquivo,lInfoOpen,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE),, )

//    cFile:= cGetFile( "Arquivo NFe (*.xml) | *.xml", "Selecione o Arquivo de Nota Fiscal XML",,'C:\Protheus10\Protheus_Data\system\XmlNfe',.F.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE),, ) //Exerga Unidade Mapeadas - Poliester

If !File(cArquivo)
MsgStop("Arquivo Não Existe!")
cArquivo := cOldFile
Return .F.
EndIf

Return Nil
//————————————————————————————————-//
Static Function ValidaDir()
//————————————————————————————————-//
Local lRet := .T.

If Empty(cArquivo)
MsgStop("Selecione um arquivo","Atenção")
lRet := .F.
ElseIf !File(cArquivo)
MsgStop("Selecione um arquivo válido!","Atenção")
lRet := .F.
EndIf

Return lRet
//————————————————————————————————-//



User Function xaj153
Local oDlg 
Local cTemp := GetTempPath()
Local _Nx := 0
Local _cCLIENTE := ""
Local _ALIAS_ := space(3)
Local _CAMPO_ := space(15)
Local _CAMPOTRO_:= space(15)
Local _CONTEUDO_ := space(15)
Local _cVENDEDOR  := ""
Local cPERFIL := ""
Private cArquivo := Space(100)
Private _dbfstrutura,nCpos,aCpos,aFields   := {}
Private nLin := 18
Private nCol1 := 16
Private nCol2 := 40
Private nCol3 := 170
Private bOk := { || If(ValidaDir(), (lOk:=.T.,oDlg:End()) ,) }
Private bCancel := { || lOk:=.F.,oDlg:End() }
Private _cMarca   := GetMark()
Set Deleted On

DEFINE MSDIALOG oDlg  FROM  50, 050 TO 400,500 TITLE OemToAnsi('Busca de DBF INATIVAR ITENS') PIXEL	
@ 003,005 Say OemToAnsi("Diretorio:") Size 040,030
@ 050,080 MsGet cArquivo Size 110,08 Of oDlg Pixel
@ 050,005 Button "…" Size 010,10 Action Eval({|| Selectdbf() }) Of oDlg Pixel
Activate MsDialog oDlg Centered On Init (EnchoiceBar(oDlg,bOk,bCancel))

If !File(alltrim(cArquivo))
    MsgStop("Caminho ou Arquivo inválido!","Atenção")
    Return
Endif


&("dbUseArea(.T.,'DBFCDXADS',cArquivo,'TMP',.T.,.F.)")

DbSelectArea("TMP")
DbGoTop()
lok := .f.
/*/////////////////////////////////////////////////////////////////////*/
  DbSelectArea("TMP")
  DbGoTop()
  Do While TMP->(!Eof())
   if  DA1->(dbSetOrder(1), dbSeek(xFilial("DA1")+TMP->CODIGO))
      RecLock("DA1",.F.)
      DBDelete()
      MSUnLock()
   endif
   TMP->(DbSkip())
  Enddo

DbSelectArea("TMP")
DbCloseArea()
return




User Function xinativo
Local oDlg 
Local cTemp := GetTempPath()
Local _Nx := 0
Local _cCLIENTE := ""
Local _ALIAS_ := space(3)
Local _CAMPO_ := space(15)
Local _CAMPOTRO_:= space(15)
Local _CONTEUDO_ := space(15)
Local _cVENDEDOR  := ""
Local cPERFIL := ""
Private cArquivo := Space(100)
Private _dbfstrutura,nCpos,aCpos,aFields   := {}
Private nLin := 18
Private nCol1 := 16
Private nCol2 := 40
Private nCol3 := 170
Private bOk := { || If(ValidaDir(), (lOk:=.T.,oDlg:End()) ,) }
Private bCancel := { || lOk:=.F.,oDlg:End() }
Private _cMarca   := GetMark()
Set Deleted On

DEFINE MSDIALOG oDlg  FROM  50, 050 TO 400,500 TITLE OemToAnsi('Busca de DBF INATIVAR ITENS') PIXEL	
@ 003,005 Say OemToAnsi("Diretorio:") Size 040,030
@ 050,080 MsGet cArquivo Size 110,08 Of oDlg Pixel
@ 050,005 Button "…" Size 010,10 Action Eval({|| Selectdbf() }) Of oDlg Pixel
Activate MsDialog oDlg Centered On Init (EnchoiceBar(oDlg,bOk,bCancel))

If !File(alltrim(cArquivo))
    MsgStop("Caminho ou Arquivo inválido!","Atenção")
    Return
Endif


&("dbUseArea(.T.,'DBFCDXADS',cArquivo,'TMP',.T.,.F.)")

DbSelectArea("TMP")
DbGoTop()
lok := .f.

/*/////////////////////////////////////////////////////////////////////*/
  DbSelectArea("TMP")
  DbGoTop()
  Do While TMP->(!Eof())
   if  SB1->(dbSetOrder(1), dbSeek(xFilial("SB1")+TMP->CODIGO))
      RecLock("SB1",.F.)
      B1_MSBLQL := "1"
      MSUnLock()
   endif
   TMP->(DbSkip())
  Enddo

DbSelectArea(TC9)
(TC9)->(DbCloseArea())
DbSelectArea("TMP")
DbCloseArea()
return

User Function xperfil
Local oDlg 
Local cTemp := GetTempPath()
Local oAS
Local _cCLIENTE := ""
Local _cVENDEDOR  := ""
Local cPERFIL := ""
Local cNomeXLS := Lower(CriaTrab(Nil,.f.))
Private cArquivo := Space(100)
Private nLin := 18
Private nCol1 := 16
Private nCol2 := 40
Private nCol3 := 170
Private bOk := { || If(ValidaDir(), (lOk:=.T.,oDlg:End()) ,) }
Private bCancel := { || lOk:=.F.,oDlg:End() }
Set Deleted On

DEFINE MSDIALOG oDlg  FROM  50, 050 TO 400,500 TITLE OemToAnsi('Busca de DBF PERFIL') PIXEL	

@ 003,005 Say OemToAnsi("Diretorio:") Size 040,030
@ 003,080 MsGet cArquivo Size 110,08 Of oDlg Pixel
@ 013,005 Button "…" Size 010,10 Action Eval({|| Selectdbf() }) Of oDlg Pixel
Activate MsDialog oDlg Centered On Init (EnchoiceBar(oDlg,bOk,bCancel))

If !File(alltrim(cArquivo))
    MsgStop("Caminho ou Arquivo inválido!","Atenção")
    Return
Endif
MsgStop("cArquivo = " + cArquivo,"Atenção")
&("dbUseArea(.T.,'DBFCDXADS',cArquivo,'TMP',.T.,.F.)")
DbSelectArea("TMP")
DbGoTop()
Do While TMP->(!Eof())
   if TMP->B1_CODFAB="000004"
      cPERFIL:="EQUIPAMENTO"
   elseif TMP->B1_CODFAB="000003"
      cPERFIL:="ACESSORIOS"                                        
   elseif TMP->B1_CODFAB="000001"
      cPERFIL:="REATIVO"
   elseif TMP->B1_CODFAB="000002"
      cPERFIL:="CONSUMIVEIS"
   elseif TMP->B1_CODFAB="000006"
      cPERFIL:="PECA"
   elseif TMP->B1_CODFAB="000005"
      cPERFIL:="SOFTWARE"
   endif
   SB1->(dbSetOrder(1), dbSeek(xFilial("SB1")+TMP->B1_COD))
   RecLock("SB1",.F.)
   SB1->B1_CODFAB := TMP->B1_CODFAB
   SB1->B1_FABRIC := cPERFIL
   MSUnLock()
   TMP->(DbSkip())
Enddo
DbSelectArea("TMP")
DbCloseArea()
return

Static Function Selectdbf()
//————————————————————————————————-//
Local cMaskDir := "Arquivos dBase (*.dbf) |*.dbf|"
Local cTitTela := "Arquivo para a integracao"
Local lInfoOpen := .F.
Local lDirServidor := .T.
Local cOldFile := cArquivo
cArquivo := cGetFile("Arquivos dBase (*.dbf*) |*.dbf*|",cTitTela,,cArquivo,lInfoOpen,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE),, )
If !File(cArquivo)
MsgStop("Arquivo Não Existe!")
cArquivo := cOldFile
Return .F.
EndIf
Return Nil


Static Function CRIA_TC9

If Select("TC9") <> 0
	(TC9)->(dbCloseArea())
Endif

aFields   := {}
AADD(aFields,{"T9_OK"     ,"C",02,0})
AADD(aFields,{"T9_CAMPO"  ,"C",15,0})

//cArq:=Criatrab(aFields,.T.)
//DBUSEAREA(.t.,,cArq,"TC9")

//-------------------
//Criação do objeto
//-------------------
If (Select(TC9) > 0)
    oTempTab1:Delete()
EndIf
oTempTC9 := FWTemporaryTable():New( TC9, aFields )
oTempTC9:AddIndex("01", { aFields[2][1] } )	
oTempTC9:Create()	



return

Static Function MarcarTudo()
DbSelectArea(TC9)
(TC9)->(dbGoTop())
While !Eof()
	MsProcTxt('Aguarde...')
	RecLock(TC9,.F.)
	(TC9)->T9_OK := _cMarca
	(TC9)->(MsUnlock())
	(TC9)->(DbSkip())
EndDo
(TC9)->(DbGoTop())
DlgRefresh(oDlgPedidos)
SysRefresh()
Return(.T.)

******************************************
Static Function DesmarcaTudo()
DbSelectArea(TC9)
(TC9)->(dbGoTop())
While !Eof()
	MsProcTxt('Aguarde...')
	RecLock((TC9),.F.)
	(TC9)->T9_OK := ThisMark()
	(TC9)->(MsUnlock())
	(TC9)->(DbSkip())
EndDo
(TC9)->(DbGoTop())
DlgRefresh(oDlgPedidos)
SysRefresh()
Return(.T.)


******************************************
Static Function Marcar()
DbSelectArea(TC9)
RecLock(TC9,.F.)
If Empty((TC9)->T9_OK)
	(TC9)->T9_OK := _cMarca
Endif
(TC9)->(MsUnlock())
SysRefresh()
Return(.T.)

******************************************************

User Function BACALHA

@ 110,005 Say OemToAnsi("ALIAS:") Size 040,30
@ 110,090 MSGET _ALIAS_ PICTURE "@!"  OF oDlgPedidos PIXEL SIZE 070,009 
@ 120,005 Say OemToAnsi("CAMPO A COMPARAR ") Size 150,030
@ 120,090 MSGET _CAMPO_ PICTURE "@!"  OF oDlgPedidos PIXEL SIZE 070,009 
@ 130,005 Say OemToAnsi("TROCAR POR CAMPO ?") Size 150,030
@ 130,090 MSGET _CAMPOTRO_ PICTURE "@!"  OF oDlgPedidos PIXEL SIZE 070,009 
@ 140,005 Say OemToAnsi("CONTEUDO ?") Size 150,030
@ 140,090 MSGET _CONTEUDO_ PICTURE "@!"  OF oDlgPedidos PIXEL SIZE 070,009 
DbSelectArea(TC9)
_oBrwPed:bMark := {|| Marcar()}
CRIA_TC9()

marcartudo()
desmarcatudo()

ACTIVATE DIALOG oDlgPedidos CENTERED
/*/////////////////////////////////////////////////////////////////////*/
	dbSelectArea(TC9) //dbSelectArea("TC9")
	(TC9)->(dbGoTop())
	ProcRegua(Reccount())
	_nome_campo  :=""
	lMarcou := .f.
	While !Eof() .And. lOk
		IncProc()
		If (TC9)->T9_OK  <> _cMarca
			dbSelectArea(TC9)
			(TC9)->(dbSkip(1));Loop
		Else
			lMarcou := .t.
        	_nome_campo  := (TC9)->T9_CAMPO
			Exit
		Endif
		(TC9)->(dbSkip(1))
	Enddo
if ! lMarcou
    MsgStop("Não Marcou campo algum!","Atenção")
   return
endif
MsgStop("_ALIAS_ = " + _ALIAS_ ,"Atenção")
MsgStop("_CAMPO_ = " + _CAMPO_ ,"Atenção")
MsgStop("_CAMPOTRO_ = " + _CAMPOTRO_,"Atenção")
MsgStop("_CONTEUDO_ = " + _CONTEUDO_ ,"Atenção")
MsgStop("_nome_campo = " + _nome_campo ,"Atenção")
_wtroca   := _ALIAS_ + "->(" + _CAMPOTRO_ + ")"
_wprocura := _ALIAS_ + "->(" +_CAMPO_ + ")"
_wpulo    := _ALIAS_ + "->(DbSkip())"
return