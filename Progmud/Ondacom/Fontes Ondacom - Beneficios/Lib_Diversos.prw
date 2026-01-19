#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "tbiconn.ch"
#INCLUDE "tbicode.ch"
#INCLUDE "shell.ch"
#DEFINE  cEol  Chr(13)+Chr(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma       ณLIB_DIVER บAutor  ณ Adilson Silva      บ Data ณ 28/04/2006  บฑฑ
ฑฑฬอออออออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.          ณ Funcoes Diversas.                                          บฑฑ
ฑฑบ               ณ                                                            บฑฑ
ฑฑฬอออออออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฬอออออออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ fSomaDia      ณ Funcao para Somar Dias a Uma Data.                         บฑฑ
ฑฑฬอออออออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศอออออออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TemBenef บAutor  ณ Adilson Silva      บ Data ณ 28/04/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para Informar Campos Virtuais de Relacionamentos    บฑฑ
ฑฑบ          ณ do Cadastro de Funcionarios.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function TemBenef( xAlias, xCondicao )

 Local cRet := "N"
 Local nAliasOrd, nAliasRec, cPrefix, cChave, nOrder
 Local cRetOrder, cWhile

 DEFAULT xAlias    := ""
 DEFAULT xCondicao := ""
 
 If Empty(xAlias + xCondicao)
    Return( cRet )
 EndIf
 
 nAliasOrd := ( xAlias )->( IndexOrd() )
 nAliasRec := ( xAlias )->( Recno() )

 cPrefix   := If( Left(xAlias,1)=="S",Right(xAlias,2),xAlias+"_" )
 cRetOrder := cPrefix + "_FILIAL+" + cPrefix + "_MAT"
 nOrder    := RetOrder( xAlias, cRetOrder )
 nOrder    := If( nOrder==0,1,nOrder )
 cWhile    := xAlias + "->(" + cRetOrder + ")"
 cChave    := "SRA->(RA_FILIAL+RA_MAT)"
 xCondicao := If( !Empty(xCondicao),xAlias + "->" + xCondicao,xCondicao )
 
 If ( xAlias )->(FieldPos( cPrefix + "_MAT" )) > 0
    ( xAlias )->(dbSetOrder( nOrder ))
   
    If ( xAlias )->(dbSeek( &( cChave ) ))
       Do While !( xAlias )->(Eof()) .And. &( cWhile )  == &( cChave )
          If Empty(xCondicao)
             cRet := "S"
          Else
             If &( xCondicao )
                cRet := "S"
             EndIf
          EndIf
          
          ( xAlias )->( dbSkip() )
       EndDo
    EndIf
 EndIf

 ( xAlias )->(dbSetOrder( nAliasOrd ))
 ( xAlias )->(dbGoTo( nAliasRec ))

Return( cRet )

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณfSelectWordณ Autor ณ Adilson Silva        ณ Data ณ 01/02/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Selecao de Modelos na Emissao dos Relatorios via Word.     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function fSelectWord()

Local aOld := GETAREA()
Local nX   := 0 
Local lRet := .T.
Local cRet := ""
Local oOk  := LoadBitmap( GetResources(), "Enable" )
Local oNo  := LoadBitmap( GetResources(), "LBNO" )

Local oSelect

Local l1Elem      := .T.
Local nElemRet    := 1
Local lMultSelect := .F.

Local aArquivos   := {}
Local aDirect     := {}
Local cDirect     := GETMV( "MV_DIRWORD" )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se ha XML a processar                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDirect := Directory( cDirect + "*.DOT" )
For nX := 1 To Len( aDirect )
   Aadd( aArquivos, {.F., aDirect[nX,1]} )
Next nX

If Len( aArquivos ) == 0
   Aviso("ATENCAO", "NAO FOI ENCONTRADO NENHUM ARQUIVO NO DIRETORIO INDICADO NO PARAMETRO MV_DIRWORD", {"Ok"})
   Return( .F. )
EndIf

SETAPILHA()
DEFINE MSDIALOG oDlg TITLE OemToAnsi( "Selecao Arquivos" ) FROM 026,043 TO 273,482 PIXEL OF oMainWnd
    
   @ 15,00 LISTBOX oSelect FIELDS HEADER " ", OemtoAnsi( "Sele็ใo de Arquivos" ) OF oDlg PIXEL SIZE 217,093;
   ON CHANGE (nPesq:=oSelect:nAt) ON DBLCLICK (aArquivos:=RspTrocaMarca(oSelect:nAt,aArquivos,l1Elem,nElemRet,lMultSelect,"M"), oSelect:Refresh(.f.))
   oSelect:SetArray(aArquivos)
   oSelect:bLine := { ||{  If(aArquivos[oSelect:nAt,1],oOk,oNo),;
                     aArquivos[oSelect:nAt,2] }}
   oSelect:nFreeze := 1                                           

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| lRet:= .T., oDlg:End()  },{|| lRet:=.F. ,oDlg:End()} )
SetaPilha()

DeleteObject(oOk)
DeleteObject(oNo)

If !lRet
   Aviso("ATENCAO","NENHUM ARQUIVO SELECIONADO",{"Sair"})
   Return( .F. )
EndIf

Aeval( aArquivos,{|x| cRet := If(x[1],x[2],cRet)} )
mv_par25 := cRet

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLimpa o parametro para a Carga do Novo Arquivo                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
// 16/03/2023 - REVISAR ESTE BLOCO. SISTEMA NรO ESTม PERMITINDO MANIPULAR DICIONมRIOS DE DADOS.
If SX1->(dbSeek( "GPWORD" + "25" , .T. )) 
   RecLock("SX1",.F.,.T.)
   SX1->X1_CNT01 := Space( Len( SX1->X1_CNT01 ) )
   mv_par25 := cRet
   MsUnLock()
EndIf 
// 16/03/2023 - REVISAR ESTE BLOCO. SISTEMA NรO ESTม PERMITINDO MANIPULAR DICIONมRIOS DE DADOS.

RESTAREA( aOld )

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FSQLIN   บAutor  ณ Adilson Silva      บ Data ณ  04/02/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para Montar a Selecao da Clausula IN do SQL.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fSqlIN( cTexto, nStep )

 Local cRet := ""
 Local nX
 
 DEFAULT nStep := 1
 
 cTexto := Rtrim( cTexto )
 If Len( cTexto ) > 0
    For nX := 1 To Len( cTexto ) Step nStep
        cRet += "'" + SubStr( cTexto, nX, nStep ) + "'"
        
        If nX + nStep <= Len( cTexto )
           cRet += ","
        EndIf
    Next
 EndIf

Return( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfZapTable บAutor  ณ Adilson Silva      บ Data ณ 10/04/2007  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Limpar Base de Dados.                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fZapTable( cAlias )

 Local lRet := .F.

 If Ma280Flock( cAlias )
    OpenIndX(cAlias,.F.)
     Zap
    dbCloseArea()
    ChkFile(cAlias,.F.)
    lRet := .T.
 EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfSqlDeleteบAutor  ณMicrosiga           บ Data ณ  08/23/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fSqlDelete( aItens )
                                  
 Local cTxt   := ""
 Local lAS400 := TcSrvType() == "AS/400"
 //Local cBanco := TCGetDB()

 Local cAnd, nX

 DEFAULT aItens := {}
 
 If Len( aItens ) > 0
    For nX := 1 To Len( aItens )
        cAnd := If(nX==Len( aItens ),""," AND")
        If lAS400
           cTxt += " " + aItens[nX] + ".@DELETED@ <> '*'" + cAnd
        Else
           cTxt += " " + aItens[nX] + ".D_E_L_E_T_ <> '*'" + cAnd
        EndIf
    Next
 Else
    If lAS400
       cTxt += " @DELETED@ <> '*'"
    Else
       cTxt += " D_E_L_E_T_ <> '*'"
    EndIf
 EndIf

Return( cTxt )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfSqlDeleteบAutor  ณMicrosiga           บ Data ณ  08/23/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fSqlFunction( cString )
                                  
 Local cBanco   := TCGetDB()
 Local aTroca   := {}
 Local nX

 DEFAULT cString := ""

 Aadd(aTroca,{ "ISNULL"    ,  "NVL"    })
 Aadd(aTroca,{ "SUBSTRING" ,  "SUBSTR" })
 Aadd(aTroca,{ "+"         ,  "||"     })
 
 cString  := Upper(Alltrim( cString ))
 
 For nX := 1 To Len( aTroca )
     If cBanco == "ORACLE"
        cString := " " + StrTran(cString,aTroca[nX,1],aTroca[nX,2])
     EndIf
 Next

Return( cString )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfSqlDeleteบAutor  ณMicrosiga           บ Data ณ  08/23/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fDropTable( cTabela )

 Local cQuery := ""

 If TCGetDB() == "ORACLE"
    If MsFile( cTabela )
       cQuery := " DROP TABLE " + cTabela + " PURGE"
    EndIf
 Else
    If MsFile( cTabela )
       cQuery := " DROP TABLE " + cTabela
    EndIf
 EndIf
 // Executa a Query
 If Len( cQuery ) > 0
    TcSqlExec( cQuery )
 EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfSqlDeleteบAutor  ณMicrosiga           บ Data ณ  08/23/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fSelectInto( cTabela, lTipo, xAlias, aOrder )

 Local cRet   := ""
 Local nX
 
 DEFAULT aOrder := {}
 DEFAULT xAlias := "TMP" + Right(Str(Seconds(),6),3)

 If TCGetDB() == "ORACLE"
    If lTipo
       cRet := "CREATE TABLE " + cTabela + " AS SELECT * FROM ( "
    Else
       cRet := " ) " + xAlias
    EndIf
 Else
    If lTipo
       cRet := "SELECT * INTO " + cTabela + " FROM ( "
    Else
       cRet := " ) " + xAlias
    EndIf
 EndIf
 
 If Len( aOrder ) > 0
    cRet += " ORDER BY "
    For nX := 1 To Len( aOrder )
        cRet += xAlias + "." + aOrder[nX]
        If nX < Len( aOrder )
           cRet += ","
        EndIf
    Next
 EndIf

Return( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfSqlDeleteบAutor  ณMicrosiga           บ Data ณ  08/23/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fDropTemp( uTabela )

 Local cQuery, nX
 
 If ValType( uTabela ) == "C"
    U_fDropTable( uTabela )
 ElseIf ValType( uTabela ) == "A" .And. Len( uTabela ) > 0
    For nX := 1 To Len( uTabela )
        cQuery := U_fDropTable( uTabela[nX] )
        TcSqlExec( cQuery )
    Next
 EndIf    

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fLastReg บAutor  ณMicrosiga           บ Data ณ  08/23/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fLastReg( nSkip )

 Local nReg := 0
 
 DEFAULT nSkip := 20
 
 dbGoTop()
 Do While !Eof()
    dbSkip( nSkip )
    If !Eof()
       nReg := Recno()
    EndIf
 EndDo
 dbGoTop()

Return( nReg )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fMtaInss บAutor  ณ Adilson Silva      บ Data ณ 15/01/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta a Tabela do INSS - SRX                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fMtaInss( aINSSTab, dDtRef )

 Local aOldAtu := GETAREA()
 Local aOldSrx := SRX->(GETAREA())
 Local cChave  := ""
 
 DEFAULT aINSSTab := {}
 DEFAULT dDtRef   := dDataBase
 
 dbSelectArea( "SRX" )
 dbSetOrder( 1 )
 
 aINSSTab := {0,0,0,0,0,0,0,0,0,0,0,0}

 cChave := xFilial( "SRX" ) + "08" + MesAno( dDtRef ) + "1"
 If dbSeek( cChave )
    aINSSTab[01] := Val(SubStr(SRX->RX_TXT,01,12))       // Limite 1
    aINSSTab[02] := Val(SubStr(SRX->RX_TXT,13,12))       // Limite 2
    aINSSTab[03] := Val(SubStr(SRX->RX_TXT,25,12))       // Limite 3
    aINSSTab[05] := Val(SubStr(SRX->RX_TXT,37,07))       // Perc Desconto 1
    aINSSTab[06] := Val(SubStr(SRX->RX_TXT,44,07))       // Perc Desconto 2
    aINSSTab[07] := Val(SubStr(SRX->RX_TXT,51,07))       // Perc Desconto 3
    cChave := xFilial( "SRX" ) + "08" + MesAno( dDtRef ) + "2"
    If dbSeek( cChave )
       aINSSTab[09] := Val(SubStr(SRX->RX_TXT,01,07))    // Perc Deducao IR 1
       aINSSTab[10] := Val(SubStr(SRX->RX_TXT,08,07))    // Perc Deducao IR 2
       aINSSTab[11] := Val(SubStr(SRX->RX_TXT,15,07))    // Perc Deducao IR 3
       aINSSTab[04] := Val(SubStr(SRX->RX_TXT,22,12))    // Limite 4
       aINSSTab[08] := Val(SubStr(SRX->RX_TXT,34,07))    // Perc Desconto 4
       aINSSTab[12] := Val(SubStr(SRX->RX_TXT,41,07))    // Perc Deducao IR 4
    EndIf
 Else
    cChave := xFilial( "SRX" ) + "08" + Space( 06 ) + "1"
    If dbSeek( cChave )
       aINSSTab[01] := Val(SubStr(SRX->RX_TXT,01,12))       // Limite 1
       aINSSTab[02] := Val(SubStr(SRX->RX_TXT,13,12))       // Limite 2
       aINSSTab[03] := Val(SubStr(SRX->RX_TXT,25,12))       // Limite 3
       aINSSTab[05] := Val(SubStr(SRX->RX_TXT,37,07))       // Perc Desconto 1
       aINSSTab[06] := Val(SubStr(SRX->RX_TXT,44,07))       // Perc Desconto 2
       aINSSTab[07] := Val(SubStr(SRX->RX_TXT,51,07))       // Perc Desconto 3
       cChave := xFilial( "SRX" ) + "08" + Space( 06 ) + "2"
       If dbSeek( cChave )
          aINSSTab[09] := Val(SubStr(SRX->RX_TXT,01,07))    // Perc Deducao IR 1
          aINSSTab[10] := Val(SubStr(SRX->RX_TXT,08,07))    // Perc Deducao IR 2
          aINSSTab[11] := Val(SubStr(SRX->RX_TXT,15,07))    // Perc Deducao IR 3
          aINSSTab[04] := Val(SubStr(SRX->RX_TXT,22,12))    // Limite 4
          aINSSTab[08] := Val(SubStr(SRX->RX_TXT,34,07))    // Perc Desconto 4
          aINSSTab[12] := Val(SubStr(SRX->RX_TXT,41,07))    // Perc Deducao IR 4
       EndIf
    Else
       Return( .F. )
    EndIf
 EndIf

 RESTAREA( aOldSrx )
 RESTAREA( aOldAtu )

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fMtaInss บAutor  ณ Adilson Silva      บ Data ณ 15/01/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta a Tabela do INSS - SRX                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fMtaIrrf( aIRTab, dDtRef, cTipo )

 Local aOldAtu := GETAREA()
 Local aOldSrx := SRX->(GETAREA())
 Local cChave  := ""
 Local aTemp   := {}
 
 DEFAULT aIRTab := {}
 DEFAULT dDtRef := dDataBase
 DEFAULT cTipo  := "FOL"
 
 dbSelectArea( "SRX" )
 dbSetOrder( 1 )
 
 aIRTab := {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}

 If cTipo == "FOL"
    cChave := xFilial( "SRX" ) + "09" + MesAno( dDtRef ) + "1"
    If dbSeek( cChave )
       aIRTab[01] := Val(SubStr(SRX->RX_TXT,01,12))         // Isento
       aIRTab[02] := Val(SubStr(SRX->RX_TXT,13,12))         // Rendimento 1
       aIRTab[03] := Val(SubStr(SRX->RX_TXT,25,06))         // Aliquota 1
       aIRTab[04] := Val(SubStr(SRX->RX_TXT,31,12))         // Deduzir 1
       aIRTab[05] := Val(SubStr(SRX->RX_TXT,43,12))         // Rendimento 2
       cChave := xFilial( "SRX" ) + "09" + MesAno( dDtRef ) + "2"
       If dbSeek( cChave )
          aIRTab[06] := Val(SubStr(SRX->RX_TXT,01,06))      // Aliquota 2
          aIRTab[07] := Val(SubStr(SRX->RX_TXT,07,12))      // Deduzir 2
          aIRTab[08] := Val(SubStr(SRX->RX_TXT,19,12))      // Rendimento 3
          aIRTab[09] := Val(SubStr(SRX->RX_TXT,31,06))      // Aliquota 3
          aIRTab[10] := Val(SubStr(SRX->RX_TXT,37,12))      // Deduzir 3
          cChave := xFilial( "SRX" ) + "09" + MesAno( dDtRef ) + "3"
          If dbSeek( cChave )
             aIRTab[11] := Val(SubStr(SRX->RX_TXT,01,12))      // Deducao p/ Dependente
             aIRTab[12] := Val(SubStr(SRX->RX_TXT,13,02))      // Limite Dependentes
             aIRTab[13] := Val(SubStr(SRX->RX_TXT,15,11))      // Retencao Minima
             aIRTab[14] := Val(SubStr(SRX->RX_TXT,26,12))      // Rendimento 4
             aIRTab[15] := Val(SubStr(SRX->RX_TXT,38,06))      // Aliquota 4
             aIRTab[16] := Val(SubStr(SRX->RX_TXT,44,12))      // Deduzir 4
          EndIf
       EndIf
    Else
       cChave := xFilial( "SRX" ) + "09" + Space( 06 ) + "1"
       If dbSeek( cChave )
          aIRTab[01] := Val(SubStr(SRX->RX_TXT,01,12))      // Isento
          aIRTab[02] := Val(SubStr(SRX->RX_TXT,13,12))      // Rendimento 1
          aIRTab[03] := Val(SubStr(SRX->RX_TXT,25,06))      // Aliquota 1
          aIRTab[04] := Val(SubStr(SRX->RX_TXT,31,12))      // Deduzir 1
          aIRTab[05] := Val(SubStr(SRX->RX_TXT,43,12))      // Rendimento 2
          cChave := xFilial( "SRX" ) + "09" + Space( 06 ) + "2"
          If dbSeek( cChave )
             aIRTab[06] := Val(SubStr(SRX->RX_TXT,01,06))      // Aliquota 2
             aIRTab[07] := Val(SubStr(SRX->RX_TXT,07,12))      // Deduzir 2
             aIRTab[08] := Val(SubStr(SRX->RX_TXT,19,12))      // Rendimento 3
             aIRTab[09] := Val(SubStr(SRX->RX_TXT,31,06))      // Aliquota 3
             aIRTab[10] := Val(SubStr(SRX->RX_TXT,37,12))      // Deduzir 3
             cChave := xFilial( "SRX" ) + "09" + Space( 06 ) + "3"
             If dbSeek( cChave )
                aIRTab[11] := Val(SubStr(SRX->RX_TXT,01,12))   // Deducao p/ Dependente
                aIRTab[12] := Val(SubStr(SRX->RX_TXT,13,02))   // Limite Dependentes
                aIRTab[13] := Val(SubStr(SRX->RX_TXT,15,11))   // Retencao Minima
                aIRTab[14] := Val(SubStr(SRX->RX_TXT,26,12))   // Rendimento 4
                aIRTab[15] := Val(SubStr(SRX->RX_TXT,38,06))   // Aliquota 4
                aIRTab[16] := Val(SubStr(SRX->RX_TXT,44,12))   // Deduzir 4
             EndIf
          EndIf
       Else
          Return( .F. )
       EndIf
    EndIf
 ElseIf cTipo == "RRA"
    fCarrTab( aTemp, "S034", dDataBase )
    If Len( aTemp ) > 0
       aIRTab[01] := aTemp[1,06+1]     // Isento
       aIRTab[02] := aTemp[1,07+1]     // Rendimento 1
       aIRTab[03] := aTemp[1,08+1]     // Aliquota 1
       aIRTab[04] := aTemp[1,09+1]     // Deduzir 1
       aIRTab[05] := aTemp[1,10+1]     // Rendimento 2
       aIRTab[06] := aTemp[1,11+1]     // Aliquota 2
       aIRTab[07] := aTemp[1,12+1]     // Deduzir 2
       aIRTab[08] := aTemp[1,13+1]     // Rendimento 3
       aIRTab[09] := aTemp[1,14+1]     // Aliquota 3
       aIRTab[10] := aTemp[1,15+1]     // Deduzir 3
       aIRTab[11] := aTemp[1,19+1]     // Deducao p/ Dependente
       aIRTab[12] := aTemp[1,20+1]     // Limite Dependentes
       aIRTab[13] := aTemp[1,21+1]     // Retencao Minima
       aIRTab[14] := aTemp[1,16+1]     // Rendimento 4
       aIRTab[15] := aTemp[1,17+1]     // Aliquota 4
       aIRTab[16] := aTemp[1,18+1]     // Deduzir 4
    Else
       Return( .F. )
    EndIf
 ElseIf cTipo == "PLR"
    fCarrTab( aTemp, "S044", dDataBase )
    If Len( aTemp ) > 0
       aIRTab[01] := aTemp[1,06+1]     // Isento
       aIRTab[02] := aTemp[1,07+1]     // Rendimento 1
       aIRTab[03] := aTemp[1,08+1]     // Aliquota 1
       aIRTab[04] := aTemp[1,09+1]     // Deduzir 1
       aIRTab[05] := aTemp[1,10+1]     // Rendimento 2
       aIRTab[06] := aTemp[1,11+1]     // Aliquota 2
       aIRTab[07] := aTemp[1,12+1]     // Deduzir 2
       aIRTab[08] := aTemp[1,13+1]     // Rendimento 3
       aIRTab[09] := aTemp[1,14+1]     // Aliquota 3
       aIRTab[10] := aTemp[1,15+1]     // Deduzir 3
       aIRTab[11] := aTemp[1,19+1]     // Deducao p/ Dependente
       aIRTab[12] := aTemp[1,20+1]     // Limite Dependentes
       aIRTab[13] := aTemp[1,21+1]     // Retencao Minima
       aIRTab[14] := aTemp[1,16+1]     // Rendimento 4
       aIRTab[15] := aTemp[1,17+1]     // Aliquota 4
       aIRTab[16] := aTemp[1,18+1]     // Deduzir 4
    Else
       Return( .F. )
    EndIf
 EndIf
 
 RESTAREA( aOldSrx )
 RESTAREA( aOldAtu )

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fIRCalc  บAutor  ณMicrosiga           บ Data ณ  01/22/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fIRCalc( nBaseCalc, nDepend, aIRTab, nValIrrf, nValDepen )

 DEFAULT nBaseCalc := 0
 DEFAULT nDepend   := 0
 DEFAULT aIRTab    := {}
 DEFAULT nValIrrf  := 0
 DEFAULT nValDepen := 0

 // Reinicializa as Variaveis do Calculo
 nValIrrf  := 0
 nValDepen := 0

 // Deduz Dependentes
 If nDepend > 0
    nValDepen := Round( nDepend * aIRTab[11],2 )
    nBaseCalc := nBaseCalc - nValDepen
 EndIf
      
 // Calculo do Imposto de Renda
 If nBaseCalc <= aIRTab[01]
    nValIrrf := 0
 ElseIf nBaseCalc > aIRTab[01] .And. nBaseCalc <= aIRTab[02]
    nValIrrf := Round( nBaseCalc * (aIRTab[03]/100),2 )
    nValIrrf := nValIrrf - aIRTab[04]
 ElseIf nBaseCalc > aIRTab[02] .And. nBaseCalc <= aIRTab[05]
    nValIrrf := Round( nBaseCalc * (aIRTab[06]/100),2 )
    nValIrrf := nValIrrf - aIRTab[07]
 ElseIf nBaseCalc > aIRTab[05] .And. nBaseCalc <= aIRTab[08]
    nValIrrf := Round( nBaseCalc * (aIRTab[09]/100),2 )
    nValIrrf := nValIrrf - aIRTab[10]
 ElseIf nBaseCalc > aIRTab[08] .And. nBaseCalc <= aIRTab[14]
    nValIrrf := Round( nBaseCalc * (aIRTab[15]/100),2 )
    nValIrrf := nValIrrf - aIRTab[16]
 EndIf
 // Verifica Valor Minimo do IR
 nValIrrf := If( nValIrrf < aIRTab[13],0,nValIrrf )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfX2CompartบAutor  ณ Adilson Silva      บ Data ณ 13/02/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o Tipo do Acesso das Tabelas do Sistema.           บฑฑ
ฑฑบ          ณ Exclusivo ou Compartilhado.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fX2Compart( cTab )
DEFAULT cTab := "ZZZ"
Return( FWModeAccess(cTab,3) == "C" )

// FWModeAccess(cTab,3) == "C" 
// 1=X2_MODOEMP
// 2=X2_MODOUN
// 3=X2_MODO

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfX2CompartบAutor  ณ Adilson Silva      บ Data ณ 13/02/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o Tipo do Acesso das Tabelas do Sistema.           บฑฑ
ฑฑบ          ณ Exclusivo ou Compartilhado.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fX2Access( cTab )

 Local cRet    := ""
 Local aOldAtu := GETAREA()
 Local aOldSx2 := SX2->(GETAREA())
 
 DEFAULT cTab  := "ZZZ"
 
 SX2->(dbSetOrder( 1 ))
 If SX2->(dbSeek( cTab ))
    cRet := SX2->(X2_MODO + X2_MODOUN + X2_MODOEMP)
 EndIf

 RESTAREA( aOldSx2 )
 RESTAREA( aOldAtu )

Return( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fIdCalc  บAutor  ณMicrosiga           บ Data ณ  02/15/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fIdCalc( xId, xFilial )

Local aOldAtu    := GETAREA()
Local aOldSrv    := SRV->(GETAREA())
Local lRvCompart := U_fX2Compart( "SRV" ) 
Local cRet       := ""

DEFAULT xFilial  := Space( FWSizeFilial() )
DEFAULT xId      := Space( 04 )

xFilial := If(lRvCompart,Space( FWSizeFilial() ),xFilial)

SRV->(dbSetOrder( 2 ))
If SRV->(dbSeek( xFilial + xId ))
   cRet := SRV->RV_COD
EndIf

RESTAREA( aOldSrv )
RESTAREA( aOldAtu )

Return( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfVerFeriasบAutor  ณMicrosiga           บ Data ณ  05/15/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna se o funcionario esta em ferias em um determinado  บฑฑ
ฑฑบ          ณ periodo e qual este periodo.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cFil   -> Filial do Funcionario.                           บฑฑ
ฑฑบ          ณ cMat   -> Matricula do Funcionario.                        บฑฑ
ฑฑบ          ณ cPer   -> Periodo AAAAMM/Data a Ser Pesquisado.            บฑฑ
ฑฑบ          ณ dDtIni -> Variavel Passada por Referencia para Retorno     บฑฑ
ฑฑบ          ณ           do Inicio das Ferias - @dDtIni.                  บฑฑ
ฑฑบ          ณ dDtFim -> Variavel Passada por Referencia para Retorno     บฑฑ
ฑฑบ          ณ           do Termino das Ferias - @dDtFim.                 บฑฑ
ฑฑบ          ณ dDtBas -> Variavel Passada por Referencia para Retorno     บฑฑ
ฑฑบ          ณ           da Data Base das Ferias Calculadas no Periodo.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ U_fVerFerias( cFil, cMat, cPer, @dDtIni, @dDtFim, @dDtBas )บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Verdadeiro ou Falso.                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fVerFerias( cFil, cMat, uPer, dDtIni, dDtFim, dDtBas )

 Local lRet    := .F.
 Local aOldAtu := GETAREA()
 Local aOldSrh := SRH->(GETAREA())

 DEFAULT cFil   := SRA->RA_FILIAL
 DEFAULT cMat   := SRA->RA_MAT
 DEFAULT uPer   := MesAno( dDataBase )
 DEFAULT dDtIni := Ctod("")
 DEFAULT dDtFim := Ctod("")
 DEFAULT dDtBas := Ctod("")
 
 If ValType( uPer ) == "D"
    uPer := MesAno( uPer )
 EndIf
 
 dbSelectArea( "SRH" )
 dbSetOrder( 1 )
 dbSeek( cFil + cMat )
 Do While !Eof() .And. SRH->(RH_FILIAL + RH_MAT) == cFil + cMat
    If MesAno( SRH->RH_DATAINI ) == uPer .Or. ;
       MesAno( SRH->RH_DATAFIM ) == uPer
       
       dDtIni := SRH->RH_DATAINI
       dDtFim := SRH->RH_DATAFIM
       dDtBas := SRH->RH_DATABAS
       
       lRet := .T.
       Exit
    EndIf
    
    dbSkip()
 EndDo

 RESTAREA( aOldSrh )
 RESTAREA( aOldAtu )

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfChkGrava บAutor  ณ Adilson Silva      บ Data ณ 17/07/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se o fGeraVerba Devera' Efetivar o Lancamento no  บฑฑ
ฑฑบ          ณ aPd ( Para Aceitar Lancamento Manual ).                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fChkGrava( xPd, xTipo )

Local lRet := .T.

DEFAULT xPd   := "@@@"
DEFAULT xTipo := ""

// Verifica se o Lancamento Foi Realizado Manualmente
If Abs(fBuscaPd( xPd, "V" )) > 0
   If aPd[fLocaliaPd(xPd),6] == "V"
      If !Empty(xTipo) .And. aPd[fLocaliaPd(xPd),7] $ xTipo
         lRet := .F.
      ElseIf aPd[fLocaliaPd(xPd),7] $ "IFAGE"
         lRet := .F.
      EndIf
   EndIf
EndIf

// 03/04/2025 - Controle S๓ Pode Ser Executado Para Verbas em Valor
//ElseIf Abs(fBuscaPd( xPd, "H" )) > 0
//   If !Empty(xTipo) .And. aPd[fLocaliaPd(xPd),7] $ xTipo
//     lRet := .F.
//   ElseIf aPd[fLocaliaPd(xPd),7] $ "IAGE"
//      lRet := .F.
//   EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfSqlFiltroบAutor  ณ Adilson Silva      บ Data ณ 29/07/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Converte o Filtro de Usuario para Expressao em SQL para    บฑฑ
ฑฑบ          ณ uso na SELECT.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fSqlFiltro( cVar )

cVar := StrTran(Upper(cVar),".AND."," AND ")
cVar := StrTran(cVar,".OR."," OR ")
cVar := StrTran(cVar,"=="," = ")
cVar := StrTran(cVar,'"',"'")
cVar := StrTran(cVar,'$'," IN ")
cVar := StrTran(cVar,'ALLTRIM(',"LTRIM(")

Return( cVar )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fX3Box   บAutor  ณ Adilson Silva      บ Data ณ 29/07/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Converte o Filtro de Usuario para Expressao em SQL para    บฑฑ
ฑฑบ          ณ uso na SELECT.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fX3Box( cVar, cConteudo, aLista, lUpper, lWithCod )

 Local nAt     := 0
 Local cRet    := Space(Len( cConteudo ))
 Local nLen    := Len( (cConteudo += "=") )
 Local nSx3Rec := SX3->(Recno())
 Local nX
 
 DEFAULT aLista   := {}
 DEFAULT lUpper   := .T.
 DEFAULT lWithCod := .F.

 If Left( cVar, 1 ) == "#"
    cVar := SubStr(cVar,2,Len(cVar)-1)
    cVar := &(cVar)
 EndIf
 SX3->(dbGoTo( nSx3Rec ))
 
 cVar := Alltrim( cVar )
 Do While .T.
    If ( nAt := At(";",cVar) ) > 0
       Aadd(aLista,SubStr(cVar,1,nAt-1))
       cVar := SubStr(cVar,nAt+1,Len(cVar)-nAt+1)
       cVar := Alltrim(cVar)
    Else
       Aadd(aLista,cVar)
       Exit
    EndIf
 EndDo
 
 For nX := 1 To Len( aLista )
     If Left(aLista[nX],nLen) == cConteudo
        cRet := aLista[nX]
        If !lWithCod
           cRet := SubStr(aLista[nX],nLen+1,Len(aLista[nX])-nLen+1)
        EndIf
        cRet := Alltrim( cRet )
        cRet := If( lUpper, Upper( cRet ), cRet )
        Exit
     EndIf
 Next nX

Return( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fRetAvos บAutor  ณ Adilson Silva      บ Data ณ 30/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os Avos Conforme o Periodo Informado.              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fRetAvos( dDtDe, dDtAte, cStrAfas, nAvos, nTotAvos )

 Local aAfast     := {}
 Local nMes, nAno

 Local cPerIni
 Local cPerFim
 Local dPerIni
 Local dPerFim
 Local cTemp
 Local lProcess
 
 DEFAULT dDtDe    := dDataBase
 DEFAULT dDtAte   := dDataBase
 DEFAULT cStrAfas := "OP"

 // Reinicializa as Variaveis de Retorno
 nAvos    := 0
 nTotAvos := 0

 // Determina a Data de Inicio Conforme a Admissao do Funcionario e Valida as Datas Informadas
 dDtDe := If( dDtDe < SRA->RA_ADMISSA, SRA->RA_ADMISSA, dDtDe )
 If MesAno( dDtDe ) > MesAno( dDtAte )
    Return
 EndIf

 cPerIni := MesAno( dDtDe )
 cPerFim := MesAno( dDtAte )
 dPerIni := Stod( cPerIni + "01" )
 dPerFim := Stod( cPerFim + StrZero(f_UltDia(Stod( cPerFim + "01" )),2) )
 
 // Apura Afastamentos
 //fRetAfas( dPerIni, dPerFim, Nil, Nil, Nil, "1/2", @aAfast, .F. )
   fRetAfas(dPerIni,  dPerFim, Nil, Nil, Nil, "1/2", @aAfast, Nil, .F., .T., .T., Nil, Nil, .F.)
 If Len( aAfast ) > 0
    // Define uma Data de Retorno Caso Nao Haja Previsao
    Aeval(aAfast,{|x| x[4]:=If(Empty(x[4]),dDtAte+60,x[4])})
    // Verifica Afastamentos Pagos pela Empresa para Considerar os Avos de Direito no Mes
    // Afastamentos Definidos Pela Variavel cStrAfas
    Aeval(aAfast,{|x| x[3]:=If(x[5]$"OP",x[3]+15,x[3])})
 EndIf

 // Calcula Avos de Direito
 cTemp    := cPerIni
 Do While cTemp <= cPerFim
    lProcess := .T.

    // Verifica Admissao
    If MesAno( SRA->RA_ADMISSA ) > cTemp
       lProcess := .F.
    ElseIf MesAno( SRA->RA_ADMISSA ) == cTemp
       If f_UltDia(Stod( cTemp + "01" )) - Day( SRA->RA_ADMISSA ) + 1 < 15
          lProcess := .F.
       EndIf
    EndIf
      
    // Verifica Demissao
    If lProcess .And. !Empty( SRA->RA_DEMISSA )
       If MesAno( SRA->RA_DEMISSA ) < cTemp
          lProcess := .F.
       ElseIf MesAno( SRA->RA_DEMISSA ) == cTemp
          If Day( SRA->RA_DEMISSA ) < 15
             lProcess := .F.
          EndIf
       EndIf
    EndIf
             
    If lProcess
       If ( nPos := Ascan(aAfast,{|x| cTemp >= MesAno( x[3] ) .And. cTemp <= MesAno( x[4] )}) ) > 0
          If MesAno( aAfast[nPos,3] ) == cTemp
             If Day( aAfast[nPos,3] ) -1 < 15
                lProcess := .F.
             EndIf
          ElseIf MesAno( aAfast[nPos,4] ) == cTemp
             If f_UltDia( aAfast[nPos,4] ) - Day( aAfast[nPos,4] ) < 15
                lProcess := .F.
             EndIf
          Else
             lProcess := .F.
          EndIf
       EndIf
    EndIf
       
    // Incrementa Avos
    nAvos    += If(lProcess,1,0)
    nTotAvos ++
    
    // Cancela o Processamento ao Atingir 12 Avos
    If nTotAvos >= 12
       Exit
    EndIf
      
    // Incrementa Mes e Ano
    nMes := Val(Right(cTemp,2))
    nAno := Val(Left(cTemp,4))
    nMes++
    nAno += If( nMes == 13,1,0 )
    nMes := If( nMes == 13,1,nMes )
    cTemp := StrZero(nAno,4) + StrZero(nMes,2)

 EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fAcNome  บAutor  ณ Adilson Silva      บ Data ณ 05/10/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ajusta o Nome dos Funcionarios para 30 Digitos.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fAcNome( cNome, nTamanho )

Local aAuxiliar  := {}
Local cSvNome    := ""
Local cPrimNome  := ""
Local cUltNome   := ""
Local nPos
Local nX
              
DEFAULT cNome    := ""
DEFAULT nTamanho := 30

cNome   := Upper(Alltrim( cNome ))
cSvNome := cNome

If Len( cNome ) > nTamanho
   If ( nPos := At(" ",cNome) ) > 0
      cPrimNome := SubStr(cNome,1,nPos-1)
      cNome     := SubStr(cNome,nPos+1,Len(cNome)-nPos)
   EndIf
   
   If ( nPos := Rat(" ",cNome) ) > 0
      cUltNome := SubStr(cNome,nPos+1,Len(cNome)-nPos)
      cNome    := SubStr(cNome,1,nPos-1)
   EndIf

   If !Empty( cPrimNome ) .And. !Empty( cUltNome )
      Do While Len(Alltrim( cNome )) > 0
         nPos := At(" ",cNome)
         If nPos == 0
            If Len( cNome ) > 2 .And. !( cNome $ "DAS/DOS" )
               Aadd(aAuxiliar,cNome)
            EndIf
            cNome := ""
         Else
            If Len( SubStr(cNome,1,nPos-1) ) > 2 .And. !( SubStr(cNome,1,nPos-1) $ "DAS/DOS" )
               Aadd(aAuxiliar,SubStr(cNome,1,nPos-1))
            EndIf
            cNome := SubStr(cNome,nPos+1,Len(cNome)-nPos)
         EndIf
      EndDo

      // Redefine o Nome
      cNome := cPrimNome + " "
      Aeval(aAuxiliar,{|x| cNome += x + " "})
      cNome += cUltNome

      // Acerta Abreviaturas do Nome
      If Len(Alltrim(cNome)) > nTamanho
         For nX := 1 To Len( aAuxiliar )
             aAuxiliar[nX] := SubStr(aAuxiliar[nX],1,1)
    
             cNome := cPrimNome + " "
             Aeval(aAuxiliar,{|x| cNome += x + " "})
             cNome += cUltNome

             If Len(Alltrim( cNome )) <= nTamanho
                Exit
             EndIf 
         Next nX
      EndIf
   Else
      cNome := cSvNome
   EndIf
EndIf

Return( cNome )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfDePara   บAutor  ณMicrosiga           บ Data ณ  10/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
/*
User Function fDePara( uVar, nTipo, lRet )

 Local aTemp    := {}
 Local cTexto   := ""
 Local nPos     := 0
 Local cArqOpen := ""
 
 Local nX, nAt
 Local cTemp
 Local lCont
 
 DEFAULT nTipo := 999
 DEFAULT uVar  := ""
 DEFAULT lRet  := .T.
 
 uVar := Alltrim( uVar )
 
 If nTipo <> 999 .And. nTipo <= Len( aDePara )
    lCont   := .T.
    If aDePara[nTipo,3]
       cArqOpen := cPath + aDePara[nTipo,1]
       If File( cArqOpen )
          cTexto := MemoRead( cArqOpen )
          aTemp  := StrToArray( cTexto, cEol )
          For nX := 1 To Len( aTemp )
              // Correcao do De-Para do Uniorg_Cgc
              If "UNIORG_CGC" $ Upper( cArqOpen )
                 If SubStr(aTemp[nX],11,2) == "CC"
                    aTemp[nX] := Stuff(aTemp[nX],11,2,"Z2")
                 EndIf
              EndIf
              // Correcao do De-Para do Uniorg_Depto
              If "UNIORG_DEPTO" $ Upper( cArqOpen )
                 If SubStr(aTemp[nX],12,2) == "CC"
                    aTemp[nX] := Stuff(aTemp[nX],12,2,"Z2")
                 EndIf
              EndIf
              
              If ( nAt := At("=",aTemp[nX]) ) > 0
                 Aadd(aDePara[nTipo,2],{ SubStr(aTemp[nX],1,nAt-1), SubStr(aTemp[nX],nAt+1,Len(aTemp[nX])-nAt) })
              EndIf
          Next nX
          aDePara[nTipo,3] := .F.
       Else
          lCont := .F.          
       EndIf
    EndIf
 
    If lCont 
       If ( nPos := Ascan(aDePara[nTipo,2],{|x| x[1]==uVar}) ) > 0
          uVar := aDePara[nTipo,2][nPos,2]
       Else
          If nTipo == 15 .Or. nTipo == 16
             uVar := ""
          EndIf
          lRet := .F.
       EndIf
    EndIf
 EndIf

Return( uVar )
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfTimeToEndบAutor  ณ Adilson Silva      บ Data ณ 23/06/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Projeta Tempo Restante no Processamento.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fTimeToEnd( cTipo, nTotal )

// Declara as Variaveis Publicas
If Type( "__nTempoIni" ) == "U"
   Public __nTempoIni  := Seconds()
   Public __nTempoFim  := Seconds()
   Public __nReg2Proc  := 0
   Public __nTempoProc := 0 
   Public __nContador  := 0
   Public __cTextRet   := ""
EndIf

DEFAULT cTipo  := ""
DEFAULT nTotal := 0

// Verifica se eh Para Reiniciar as Variaveis
If cTipo == "INI"
   __nTempoIni  := Seconds()
   __nReg2Proc  := 0
   __nTempoProc := 0 
   __nContador  := 0
   __cTextRet   := ""
Else
   // Incrementa o Contador
   __nContador++
   
   __nTempoFim  := Seconds()
   __nReg2Proc  := (nTotal - __nContador)
   __nTempoProc := __nTempoFim - __nTempoIni
   __nTempoProc := __nTempoProc * __nReg2Proc
   If ( ( __nReg2Proc % 150 ) == 0 .And. __nTempoProc > 0 ) .Or. __nContador == nTotal
      __cTextRet   := "Final em " + SecsToTime( __nTempoProc )
   EndIf
   __nTempoIni  := Seconds()
EndIf   

Return( __cTextRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfTimeToEndบAutor  ณ Adilson Silva      บ Data ณ 23/06/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Projeta Tempo Restante no Processamento.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fAsrDelSx1( __cPerg, __cOrdem )

Local aOldAtu := GETAREA()
Local aOldSx1 := SX1->( GETAREA() )
//Local oSx1    := FwSX1Util():New()
//oSx1:AddGroup(__cPerg)
//oSx1:SearchGroup()
//aPergunte := oSx1:GetGroup(__cPerg)[2] // Retorna o con teudo de cada um dos parametros do pergunte

__cPerg := PadR( __cPerg,10 )

// 16/03/2023 - REVISAR ESTA FUNCAO. NAO ESTม PERMITINDO ALTERAR DICIONARIOS
__cPerg := PadR( __cPerg,Len( SX1->X1_GRUPO ) )

dbSelectArea( "SX1" )
dbSetOrder( 1 )
dbSeek( __cPerg + __cOrdem )
Do While !Eof() .And. SX1->X1_GRUPO == __cPerg
   RecLock("SX1",.F.)
   dbDelete()
   MsUnlock()
   
   dbSkip()
EndDo
// 16/03/2023 - REVISAR ESTA FUNCAO. NAO ESTม PERMITINDO ALTERAR DICIONARIOS

RESTAREA( aOldSx1 )
RESTAREA( aOldAtu )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fGrvSrc  บAutor  ณ Adilson Silva      บ Data ณ 22/11/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava Lancamentos no SRC.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fGrvSrc( cVarFil, cVarMat, cVarPd, nVarValor, nVarHora, cVarCC, cVarSem, cTipo2, dDtPagto )

 Local aOldAtu := GETAREA()
 Local aOldSrc := SRC->(GETAREA())

 DEFAULT cVarFil   := "@@@"
 DEFAULT cVarMat   := "@@@"
 DEFAULT cVarPd    := "@@@"
 DEFAULT nVarValor := 0
 DEFAULT nVarHora  := 0
 DEFAULT cVarCC    := SRA->RA_CC
 DEFAULT cVarSem   := Space( 02 )
 DEFAULT cTipo2    := "C"
 DEFAULT dDtPagto  := Ctod( "" )

 SRV->(dbSetOrder( 1 ))
 SRV->(dbSeek( xFilial( "SRV" ) + cVarPd ))

 dbSelectArea( "SRC" )
 dbSetOrder( 1 )  // RC_FILIAL+RC_MAT+RC_PD+RC_CC+RC_SEMANA+RC_SEQ

 If !dbSeek( cVarFil + cVarMat + cVarPd + cVarCc + cVarSem )
    RecLock("SRC",.T.)
    SRC->RC_FILIAL := cVarFil
    SRC->RC_MAT    := cVarMat
    SRC->RC_PD     := cVarPd
    SRC->RC_CC     := cVarCc
    SRC->RC_SEMANA := cVarSem
 Else
    RecLock("SRC",.F.)
 EndIf
  SRC->RC_TIPO1 := SRV->RV_TIPO
  SRC->RC_HORAS := nVarHora
  SRC->RC_VALOR := nVarValor
  SRC->RC_TIPO2 := cTipo2
  SRC->RC_DATA  := dDtPagto
 MsUnlock() 
 
 RESTAREA( aOldSrc )
 RESTAREA( aOldAtu )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfGravaRgb บAutor  ณ Adilson Silva      บ Data ณ 22/11/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava Lancamentos na RGB.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fGravaRgb( cVarFil, cVarMat, cVarPd, nVarValor, nVarHora, cVarCC, cTipo2, __Periodo, __Semana, __Processo, __Roteiro, lRatCC, cVarItem, cVarClass, lForcaInc )

Local aOldAtu := GETAREA()
Local aOldRgb := RGB->(GETAREA())
Local aOldSra := SRA->(GETAREA())
Local dDtTemp := dDataBase
Local cChave  := ""
Local cTipoPd := "V"
Local nRgbOrd := 1
Local cSequen := Space(01)
Local lAdd    := .T.

DEFAULT cVarFil    := "@@@"
DEFAULT cVarMat    := "@@@"
DEFAULT cVarPd     := "@@@"
DEFAULT nVarValor  := 0
DEFAULT nVarHora   := 0
DEFAULT cVarCC     := ""
DEFAULT cTipo2     := "C"
DEFAULT __Periodo  := ""
DEFAULT __Semana   := ""
DEFAULT __Processo := ""
DEFAULT __Roteiro  := ""
DEFAULT lRatCC     := .F.
DEFAULT lForcaInc  := .F.

If Type( "dDataDe" ) <> "U" .And. !Empty( dDataDe )
   dDtTemp := dDataDe
EndIf
 
// Posiciona o Funcionario Se Necessario
If cVarFil + cVarMat <> SRA->(RA_FILIAL + RA_MAT)
   SRA->(dbSetOrder( 1 ))
   SRA->(dbSeek( cVarFil + cVarMat ))
EndIf
cVarCC    := If( Empty(cVarCC)    , SRA->RA_CC    , cVarCC    )
cVarItem  := If( Empty(cVarItem)  , SRA->RA_ITEM  , cVarItem  )
cVarClass := If( Empty(cVarClass) , SRA->RA_CLVL  , cVarClass )

// Garante Conteudo nos Campos Chaves do Periodo
__Periodo  := If( Empty(__Periodo)  , MesAno(dDtTemp) , __Periodo  )
__Semana   := If( Empty(__Semana)   , "01"            , __Semana   )
__Processo := If( Empty(__Processo) , SRA->RA_PROCES  , __Processo )
__Roteiro  := If( Empty(__Roteiro)  , "FOL"           , __Roteiro  )

SRV->(dbSetOrder( 1 ))
SRV->(dbSeek( xFilial( "SRV" ) + cVarPd ))
cTipoPd := SRV->RV_TIPO
// Valida Lancamentos Em Horas e com Tipo Valor
If nVarValor = 0 .And. nVarHora > 0 .And. cTipoPd == "V"
   cTipoPd := "H"
EndIf

dbSelectArea( "RGB" )
If lRatCC
   nRgbOrd := RetOrder("RGB","RGB_FILIAL+RGB_PROCES+RGB_MAT+RGB_PERIOD+RGB_SEMANA+RGB_ROTEIR+RGB_PD+RGB_CC+RGB_ITEM+RGB_CLVL+RGB_SEQ+DTOS(RGB_DTREF)")
   dbSetOrder( nRgbOrd )   // RGB_FILIAL+RGB_PROCES+RGB_MAT+RGB_PERIOD+RGB_SEMANA+RGB_ROTEIR+RGB_PD+RGB_CC+RGB_ITEM+RGB_CLVL+RGB_SEQ+DTOS(RGB_DTREF)
   cChave := cVarFil + __Processo + cVarMat + __Periodo + __Semana + __Roteiro + cVarPd + cVarCC + cVarItem + cVarClass
Else
   dbSetOrder( 1 )   // RGB_FILIAL+RGB_MAT+RGB_PD+RGB_PERIOD+RGB_SEMANA+RGB_SEQ
   cChave := cVarFil + cVarMat + cVarPd + __Periodo + __Semana
EndIF

// Verifica se For็a Inclusao na Proxima Sequencia Disponivel
If lForcaInc
   Do While .T.
      If !dbSeek( cChave + cSequen )
         lAdd := .T.
         Exit
      EndIf
      cSequen := Soma1(cSequen)
   EndDo
Else
   lAdd := !dbSeek( cChave )
EndIf

RecLock("RGB",lAdd)
 RGB->RGB_FILIAL := cVarFil
 RGB->RGB_PROCES := __Processo
 RGB->RGB_PERIOD := __Periodo
 RGB->RGB_SEMANA := __Semana
 RGB->RGB_ROTEIR := __Roteiro
 RGB->RGB_MAT    := cVarMat
 RGB->RGB_PD     := cVarPd
 RGB->RGB_TIPO1  := cTipoPd
 RGB->RGB_HORAS  := nVarHora
 RGB->RGB_VALOR  := nVarValor
 RGB->RGB_CC     := cVarCC
 RGB->RGB_TIPO2  := cTipo2
 RGB->RGB_ITEM   := cVarItem
 RGB->RGB_CLVL   := cVarClass
 RGB->RGB_SEQ    := cSequen
MsUnlock() 
 
RESTAREA( aOldSra )
RESTAREA( aOldRgb )
RESTAREA( aOldAtu )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fDelRgb  บAutor  ณ Adilson Silva      บ Data ณ 20/02/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exclui Registros da Tabela RGB.                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fDelRgb( cVarFil, cVarMat, cVarPd, __Periodo, __Semana, __Processo, __Roteiro )

 Local aOldAtu := GETAREA()
 Local aOldRgb := RGB->(GETAREA())
 Local aOldSra := SRA->(GETAREA())
 Local dDtTemp := dDataBase
 Local cChave  := ""

 DEFAULT cVarFil    := "@@@"
 DEFAULT cVarMat    := "@@@"
 DEFAULT cVarPd     := "@@@"
 DEFAULT __Periodo  := ""
 DEFAULT __Semana   := ""
 DEFAULT __Processo := ""
 DEFAULT __Roteiro  := ""

 If Type( "dDataDe" ) <> "U" .And. !Empty( dDataDe )
    dDtTemp := dDataDe
 EndIf
 
 // Posiciona o Funcionario Se Necessario
 If cVarFil + cVarMat <> SRA->(RA_FILIAL + RA_MAT)
    SRA->(dbSetOrder( 1 ))
    dbSeek( cVarFil + cVarMat )
 EndIf

 // Garante Conteudo nos Campos Chaves do Periodo
 __Periodo  := If( Empty(__Periodo)  , MesAno(dDtTemp) , __Periodo  )
 __Semana   := If( Empty(__Semana)   , "01"            , __Semana   )
 __Processo := If( Empty(__Processo) , SRA->RA_PROCES  , __Processo )
 __Roteiro  := If( Empty(__Roteiro)  , "FOL"           , __Roteiro  )

 dbSelectArea( "RGB" )
 dbSetOrder( 1 )  // RGB_FILIAL+RGB_MAT+RGB_PD+RGB_PERIOD+RGB_SEMANA+RGB_SEQ
 cChave := cVarFil + cVarMat + cVarPd + __Periodo + __Semana

 If dbSeek( cChave )
    If RGB->RGB_TIPO2 <> "I"
       RecLock("RGB",.F.)
        dbDelete()
       MsUnlock() 
    EndIf
 EndIf
    
 RESTAREA( aOldSra )
 RESTAREA( aOldRgb )
 RESTAREA( aOldAtu )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ PrintJust  ณ Autor ณ Marcelo Iuspa       ณ Data ณ 01/12/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Imprime string alinhada a direita ou no centro             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณCliente   ณ PRIMOR / Atibaia Alimentos                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProjeto   ณ PCP024                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function PrintJust(oPrint, oFont, cTexto, nLinha, nColIni, nColFim, nTipo, nCor)

Local nLoop
Local aFontWidth := {}
Local nSizeLabel := 0
Local nColuna    := Nil

Default nColIni  := 0
Default nColFim  := 2100
Default nTipo    := 0
Default nCor     := 0

oPrint:GetFontWidths( oFont, aFontWidth)

For nLoop := 1 to Len(cTexto)
    nSizeLabel += aFontWidth[Asc(Substr(cTexto, nLoop, 1))]
Next    

If nTipo == 0
   nColuna := nColIni + ((nColFim - nColIni) / 2) - (nSizeLabel / 2)
ElseIf nTipo == 1       
   nColuna := nColFim - nSizeLabel
Else
   nColuna := nColIni
Endif   

PosPrint(oPrint, nLinha, nColuna, cTexto, oFont, nCor)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ  PosPrint  ณ Autor ณ Marcelo Iuspa       ณ Data ณ 11/11/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Fun็ใo encapsulada para metodo Say da classe TmsPrinter    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณCliente   ณ PRIMOR / Atibaia Alimentos                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Tratamento para margem esquerda e superior no uso dos      ณฑฑ
ฑฑณ          ณ m้todos Say, Line e Box da classe TmsPrinter               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PosPrint(oPrint, nLinha, nColuna, cTexto, oFont, nCor, lBox, lMargin, lColunaFinal)
Local nMargemEsquerda  :=  10
Local nMargemSuperior  :=   0
Local nRowMultiplic    :=   1
Local nColMultiplic    :=   1

// Local oFontDef         := TFont():New("Arial"      , 9,  8,.T.,.F.,5,.T.,5,.T.,.F.)

Default lBox         := .F.
Default lMargin      := .T.
Default lColunaFinal := .F.

If !lMargin
   nMargemEsquerda  :=   0
   nMargemSuperior  :=   0
   nRowMultiplic    :=   1
   nColMultiplic    :=   1
Endif

If ValType(cTexto) + ValType(oFont) == "NN"
   If lBox
      oPrint:Box((nLinha + nMargemSuperior) * nRowMultiplic, (nColuna + nMargemEsquerda) * nColMultiplic , ;
                 (cTexto + nMargemSuperior) * nRowMultiplic, (oFont   + nMargemEsquerda) * nColMultiplic)
   Else
      oPrint:Line((nLinha + nMargemSuperior) * nRowMultiplic, (nColuna + nMargemEsquerda) * nColMultiplic, (cTexto + nMargemSuperior) * nRowMultiplic, (oFont + nMargemEsquerda) * nColMultiplic)     
      //oPrint:Say((nLinha + nMargemSuperior) * nRowMultiplic, (nColuna + nMargemEsquerda) * nColMultiplic, AllTrim(Str(nLinha)) + " / " + Alltrim(Str(nColuna)), oFontDef)
   Endif
Else
   If nColuna < 0  // Em relacao ao Centro
      nColuna := (nPageWidth / 2) + nColuna
   Endif

   If lColunaFinal
      PrintJust(oPrint, oFont, cTexto, nLinha, 0, nColuna, 1, nCor)
   Else            
      oPrint:Say((nLinha + nMargemSuperior) * nRowMultiplic, (nColuna + nMargemEsquerda) * nColMultiplic, cTexto, oFont,, nCor)
   Endif
Endif

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfSepTexto บAutor  ณ Adilson Silva      บ Data ณ 24/11/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fracionar Textos em Varias Linhas.                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fSepTexto( cTexto, nLimite, aDetalhe )

 Local cDetalhe := ""
 Local aRet     := {}
 Local aTemp    := StrToArray( cTexto, cEol )
 Local nAt, nX
 
 aDetalhe := {}
 For nX := 1 To Len( aTemp )
     cTexto := aTemp[nX]
     Do While Len( cTexto ) > 0
        If ( nAt := At(" ",cTexto) ) > 0
           cDetalhe += SubStr(cTexto,1,nAt-1) + " "
           cTexto := SubStr(cTexto,nAt+1,Len(cTexto)-nAt)
        Else
           If Len( cTexto ) > nLimite
              cDetalhe += Left( cTexto, nLimite )
              cTexto := SubStr( cTexto, nLimite+1, Len(cTexto)-nLimite )
           Else
              cDetalhe += cTexto
              cTexto := ""
           EndIf
        EndIf
         
        If Len( cDetalhe ) >= nLimite .Or. Len(  cTexto ) == 0
           Aadd(aDetalhe,cDetalhe)
           cDetalhe := ""
        EndIf
     EndDo
 Next nX
 
 aRet := Aclone( aDetalhe )

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTLGPER10  บAutor  ณMicrosiga           บ Data ณ  11/30/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fExistTab( cTabela )

 Local aOldSx2 := SX2->(GETAREA())
 Local lRet    := .F.

 If SX2->(dbSeek( cTabela ))
    lRet := .T.
 EndIf

 RESTAREA( aOldSx2 )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfAsrGETMV บAutor  ณ Adilson Silva      บ Data ณ 27/12/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca os Parametros do SX6                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fAsrGETMV( cParam, c_Fil, cPadrao )

Local uRet      := ""
DEFAULT c_Fil   := Space( FWSizeFilial() )
DEFAULT cPadrao := ""

uRet := SuperGETMV(cParam,Nil,cPadrao,c_Fil)


// 16/03/2023 - DESABILITADO POR MUDANCA NO ACESSO AOS DICIONARIOS
//              PROVAVELMENTE NAO VAI MAIS PRECISAR
//              VERIFICAR GETMV
/*
Local aOldAtu := GETAREA()
Local aOldSx6 := SX6->(GETAREA())
Local cCmpFil := PadR(FWCompany() + FWUnitBusiness(),FWSizeFilial())
Local lFound  := .F.
Local uRet    := ""

DEFAULT c_Fil   := Space( FWSizeFilial() )
DEFAULT cPadrao := ""

// Conteudo Padrao - Somente se o Parametro nao Existir
uRet := cPadrao

SX6->(dbSetOrder( 1 ))
If SX6->(dbSeek( c_Fil + cParam ))
   lFound  := .T.
ElseIf SX6->(dbSeek( cCmpFil + cParam ))
   lFound  := .T.
ElseIf SX6->(dbSeek( Space(FWSizeFilial()) + cParam ))
   lFound  := .T.
EndIf

If lFound
   If SX6->X6_TIPO == "N"
      uRet := Val(Alltrim(SX6->X6_CONTEUD))
   ElseIf SX6->X6_TIPO == "D"
      uRet := Ctod(Alltrim(SX6->X6_CONTEUD))
   ElseIf SX6->X6_TIPO == "L"
      uRet := ".F."
      If "T" $ SX6->X6_CONTEUD
         uRet := ".T."
      EndIf
   ElseIf SX6->X6_TIPO == "A"
      uRet := &( SX6->X6_CONTEUD )
   Else
      uRet := Alltrim(SX6->X6_CONTEUD)
   EndIf
EndIf

RESTAREA( aOldSx6 )
RESTAREA( aOldAtu )
*/

Return( uRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfLocEntregaบAutor  ณ Adilson Silva     บ Data ณ 24/05/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Compoe os Campos que Determinam os Locais de Entrega dos   บฑฑ
ฑฑบ          ณ Beneficios.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fLocEntrega( cEntrSra, cEntrCtt, cTipoPed )

Local aVtLocEnt := ""
Local aVrLocEnt := ""
Local aVaLocEnt := ""
Local aLocEntr  := {}
Local lNewFunc  := Type("NG_LOCENTR") <> "U"
Local nPos      := 0
Local lRet      := .T.

DEFAULT cTipoPed := ""

cEntrSra := "@@"
cEntrCtt := "@@"

If lNewFunc
   aLocEntr  := NG_LOCENTR
   If ValType( aLocEntr ) <> "A"
      aLocEntr := &( aLocEntr )
   EndIf

   // Determina o Nome dos Campos dos Locais de Entrega
   If ( nPos := Ascan(aLocEntr,{|x| "RA_"$x}) ) > 0
      cEntrSra := aLocEntr[nPos]
   EndIf
   If ( nPos := Ascan(aLocEntr,{|x| "CTT_"$x}) ) > 0
      cEntrCtt := aLocEntr[nPos]
   EndIf

   // Valida o Campo do Cadastro de Funcionarios
   If lRet .And. ( cEntrSra == "@@" .Or. !U_fExistSx3( cEntrSra ) )
      lRet := .F.
   EndIf
   // Valida o Campo do Cadastro de Centros de Custo
   If lRet .And. ( cEntrCtt == "@@" .Or. !U_fExistSx3( cEntrCtt ) )
      lRet := .F.
   EndIf
Else
   aVtLocEnt := U_fAsrGETMV( "GP_VTLOCEN", "" )
   aVrLocEnt := U_fAsrGETMV( "GP_VRLOCEN", "" )
   aVaLocEnt := U_fAsrGETMV( "GP_VALOCEN", "" )

   If ValType( aVtLocEnt ) <> "A"
      aVtLocEnt := &( aVtLocEnt )
   EndIf
   If ValType( aVrLocEnt ) <> "A"
      aVrLocEnt := &( aVrLocEnt )
   EndIf
   If ValType( aVaLocEnt ) <> "A"
      aVaLocEnt := &( aVaLocEnt )
   EndIf

   // Determina o Beneficio
   If cTipoPed == "VT" .And. !Empty( aVtLocEnt )
      aLocEntr := Aclone( aVtLocEnt )      // &aVtLocEnt
   ElseIf cTipoPed == "VR" .And. !Empty( aVrLocEnt )
      aLocEntr := Aclone( aVrLocEnt )      // &aVrLocEnt
   ElseIf cTipoPed == "VA" .And. !Empty( aVaLocEnt )
      aLocEntr := Aclone( aVaLocEnt )      // &aVaLocEnt
   EndIf

   // Determina o Nome dos Campos dos Locais de Entrega
   If ( nPos := Ascan(aLocEntr,{|x| "RA_"$x}) ) > 0
      cEntrSra := aLocEntr[nPos]
   EndIf
   If ( nPos := Ascan(aLocEntr,{|x| "CTT_"$x}) ) > 0
      cEntrCtt := aLocEntr[nPos]
   EndIf

   // Valida o Campo do Cadastro de Funcionarios
   If lRet .And. ( cEntrSra == "@@" .Or. !U_fExistSx3( cEntrSra ) )
      lRet := .F.
   EndIf
   // Valida o Campo do Cadastro de Centros de Custo
   If lRet .And. ( cEntrCtt == "@@" .Or. !U_fExistSx3( cEntrCtt ) )
      lRet := .F.
   EndIf
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fExistSx3  บAutor  ณ Adilson Silva    บ Data ณ 24/05/2012  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validar a Existencia de Campos nas Tabelas a Partir do SX3 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fExistSx3( cVar )

 Local aOldAtu := GETAREA()
 Local aOldSx3 := SX3->(GETAREA())
 Local lRet    := .T.

 DEFAULT cVar := ""
 
 dbSelectArea( "SX3" )
 dbSetOrder( 2 )
 
 If Empty( cVar ) .Or. !dbSeek( cVar )
    lRet := .F.
 EndIf
 
 RESTAREA( aOldSx3 )
 RESTAREA( aOldAtu )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVLDPISA2  บAutor  ณMicrosiga           บ Data ณ  03/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function GPETcLk( nCon, lRotAuto, cBanco, cServer, cPorta )

DEFAULT lRotAuto := .F.
DEFAULT cBanco   := ""
DEFAULT cServer  := ""
DEFAULT cPorta   := ""

If ValType(nCon) == 'U'
   nCon := TCLink(cBanco,cServer,Val(cPorta))
   If (nCon < 0) .And. !lRotAuto //--So mostra a tela se nao for chamada automaticamente
      MsgAlert('Falha Conexao TOPCONN 1 - Erro: '+Str(nCon,10,0)) //
   EndIf
Else
   If !Empty(cTMSTCLK) .And. (nCon > 0)
      TCUnLink(nCon)
   EndIf
EndIf

Return( nCon )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fTabelas บAutor  ณ Adilson Silva      บ Data ณ 28/11/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carga de Array com as Tabelas Multi Empresas.              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fTabelas( aEmpresas, aLista )

Aviso("ATENCAO","Funcao em Lib_Diversos Desabilitada! Se For Necessแrio Deve Ser Revisada!",{"Ok"})

// 16/03/2023 - DESABILITADA POR CONTA DA MUDANวA DE ACESSO AOS DICIONARIOS
/*
Local aOldAtu := GETAREA()

Local cArqSx2, cIndSx2
Local nX, nY

For nX := 1 To Len( aEmpresas )
   If aEmpresas[nX,1] == cEmpAnt
      For nY := 1 To Len( aLista )
         Aadd(aEmpresas[nX,2],RetSqlName(aLista[nY]))
      Next nY
   Else
      cArqSx2 := "SX2" + aEmpresas[nX,1] + "0"
      cIndSx2 := cArqSx2
      
      // Pesquisa o Nome das Tabelas das Outras Empresas
      SX2->(DbCloseArea())
      dbUseArea( .T.,, cArqSx2, "SX2", If(.F. .OR. .T., !.F., NIL), .F. )
      If RetIndExt()!=".CDX"
         SX2->(dbSetIndex( cIndSx2 ))
      Else
         SX2->(DbSetOrder(1))
      EndIf
      For nY := 1 To Len( aLista )
         SX2->(dbSeek( aLista[nY] ))
         If MsFile( Alltrim(SX2->X2_ARQUIVO) )
            Aadd(aEmpresas[nX,2],Alltrim(SX2->X2_ARQUIVO))
         EndIf
      Next nY
      SX2->(DbCloseArea())
      dbSelectArea( "SX2" )
   EndIf
Next nX

RESTAREA( aOldAtu )
*/

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fGetPath บAutor  ณMicrosiga           บ Data ณ 01/12/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fUPath( cCodSxb, uCv01, uTipo, uCv02, lRecria )

Local aOldAtu := GETAREA()
Local aDados  := {}
Local aEstrut := {}
Local nX

DEFAULT uCv01   := 0
DEFAULT uCv02   := 0
DEFAULT uTipo   := 1
DEFAULT lRecria := .F.

uCv01 := If(ValType(uCv01)=="N", StrZero(uCv01,2), uCv01)
uCv02 := If(ValType(uCv02)=="N", StrZero(uCv02,2), uCv02)
uTipo := If(ValType(uTipo)=="N", StrZero(uTipo,1), uTipo)

aEstrut :=  { "XB_ALIAS" , "XB_TIPO" , "XB_SEQ" , "XB_COLUNA" , "XB_DESCRI"           , "XB_DESCSPA"          , "XB_DESCENG"          , "XB_CONTEM"                                      }
Aadd(aDados,{ cCodSxb    , "1"       , "01"     , "RE"        , "Selecione o arquivo" , "Selecione o arquivo" , "Selecione o arquivo" , "SX5"                                           })
Aadd(aDados,{ cCodSxb    , "2"       , "01"     , "01"        , "                   " , "                   " , "                   " , "U_fGetPath('"+uCv01+"',"+uTipo+",'"+uCv02+"')" })
Aadd(aDados,{ cCodSxb    , "5"       , "01"     , "  "        , "                   " , "                   " , "                   " , "U_fGetArq()"                                   })

// 16/03/2023 - DESABILITADO TEMPORARIAMENTE 
dbSelectArea( "SXB" )
For nX := 1 To Len( aDados )
    If dbSeek( aDados[nX,1] + aDados[nX,2] + aDados[nX,3] + aDados[nX,4] )
       If lRecria .Or. SXB->XB_CONTEM <> aDados[nX,8]
          RecLock("SXB",.F.)
           dbDelete()
          MsUnlock()
       EndIf
    EndIf
    If !( dbSeek(aDados[nX,1] + aDados[nX,2] + aDados[nX,3] + aDados[nX,4]) )
       RecLock("SXB",.T.)
        SXB->XB_ALIAS   := aDados[nX,1]
        SXB->XB_TIPO    := aDados[nX,2]
        SXB->XB_SEQ     := aDados[nX,3]
        SXB->XB_COLUNA  := aDados[nX,4]
        SXB->XB_DESCRI  := aDados[nX,5]
        SXB->XB_DESCSPA := aDados[nX,6]
        SXB->XB_DESCENG := aDados[nX,7]
        SXB->XB_CONTEM  := aDados[nX,8]
       MsUnLock()
    EndIf
Next nX
// 16/03/2023 - DESABILITADO TEMPORARIAMENTE 

RESTAREA( aOldAtu )
 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fGetPath บAutor  ณMicrosiga           บ Data ณ 01/12/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fGetPath( cChave, nTipo, cChave2 )

Local cArq  := "NGSiGetFile.ini"
Local cPath := ""
Local nPos  := 0
Local cVar  := ""
Local cVar2 := '"
Local cTemp := '"
Local cType := "Arquivos TXT (*.txt) |*.txt | "
      cType += "Arquivos CSV (*.csv) |*.csv | "
      cType += "Todos os Arquivos (*.*) |*.* | "
      
If Type( "c_PathRet" ) == "U"
   Public c_PathRet := ""
   Public c_ArqRet  := ""
EndIf

If File(cArq)
   cPath := StrTran(MemoRead(cArq),cEol,"")
EndIf

// nTipo = 1 --> Retorna o Arquivo
// nTipo = 2 --> Retorna a Pasta
DEFAULT nTipo   := 1
DEFAULT cChave2 := ""

cVar  := "mv_par" + cChave
cVar2 := "mv_par" + cChave2

If nTipo == 1
   c_PathRet := cGetFile( cType, "Sele็ใo de Pasta", 0, cPath ,.T., GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_LOCALFLOPPY )  // GETF_MULTISELECT
ElseIf nTipo == 2
   c_PathRet := cGetFile( cType, "Sele็ใo de Pasta", 0, cPath ,.F., GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_LOCALFLOPPY + GETF_RETDIRECTORY )   // GETF_MULTISELECT
EndIf
cTemp := c_PathRet

If nTipo == 1
   If ( nPos := Rat("\",c_PathRet) ) > 0
      If cChave2 <> "00"
         c_ArqRet  := SubStr(c_PathRet,nPos+1,Len(c_PathRet)-nPos)
         c_PathRet := Left(c_PathRet,nPos)
         cTemp  := c_PathRet
         &cVar  := c_PathRet
         &cVar2 := c_ArqRet
      Else
         &cVar := c_PathRet
         cTemp := Left(c_PathRet,nPos)
      EndIf
   EndIf
EndIf

MemoWrite(cArq,cTemp)

Return( !Empty( c_PathRet ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fGetArq  บAutor  ณMicrosiga           บ Data ณ 01/12/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function fGetArq()
Return( c_PathRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfAsrTabRccบAutor  ณ Adilson Silva      บ Data ณ 29/01/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carga das Tabelas do RCC Filtrando a Filial de Referencia. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fAsrTabRcc( aTab, cTab, dDtRef, cFilRef )

Local aTmpTab := {}

DEFAULT cTab    := ""
DEFAULT dDtRef  := dDataBase
DEFAULT cFilRef := xFilial()

aTab := {}

// Carrega a Tabela Selecionada
fCarrTab( aTmpTab, cTab, dDtRef )
If Len( aTmpTab ) > 0
   Aeval(aTmpTab,{|x| If(x[2]==cFilRef,Aadd(aTab,x),Nil)})
   If Len( aTab ) == 0
      cFilRef := Space( FWSizeFilial() )
      Aeval(aTmpTab,{|x| If(x[2]==cFilRef,Aadd(aTab,x),Nil)})
   EndIf
EndIf

Return( aTab )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IncMeter บAutor  ณMicrosiga           บ Data ณ 15/02/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Incrementa Objeto oMeter                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function IncMeter( oMeter, oText, nCount, cText )
 
 DEFAULT cText := ""
 
 If !Empty( cText )
    oText:SetText( cText )
 EndIf
 Eval( {|| oMeter:Set(nCount), SysRefresh() } )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณfRetPerPontoบAutor  ณ Adilson Silva    บ Data ณ  20/06/2013  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯออออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o Periodo de Apontamento Conforme Data de Referenciaบฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                        บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fRetPerPonto( dDtRef, dIni, dFim )

Local cPaponta := GETMV( "MV_PAPONTA" )
Local cMesAtu  := MesAno( dDtRef )
Local cMesAnt  := MesAno( U_fSubMes(dDtRef) )
Local nDiaDe   := 0
Local nDiaAte  := 0
Local lMesAnt  := .T.

If Len( cPaponta ) == 16 .Or. Len( cPaponta ) == 17
   nDiaDe  := Val(SubStr(cPaponta,7,2))
   nDiaAte := Val(Right(cPaponta,2))
Else
   nDiaDe  := Val(Left(cPaponta,2))
   nDiaAte := Val(Right(cPaponta,2))
EndIf

If nDiaDe == 1
   nDiaAte := f_UltDia( dDtRef )
   cMesAnt := cMesAtu
   lMesAnt := .F.
EndIf

dIni := Stod( cMesAnt + StrZero(nDiaDe,2) )
dFim := Stod( cMesAtu + StrZero(nDiaAte,2) )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณ fPerPtoAtu บAutor  ณ Adilson Silva    บ Data ณ  20/06/2013  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯออออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o Periodo de Apontamento Aberto Atualmente          บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                        บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fPerPtoAtu( dDataIni, dDataFim, nDiaIni, nDiaFim, cFil, dUltFech )
 
Local aOldAtu  := GETAREA()
Local aOldSpo  := SPO->(GETAREA())
Local cPonMes  := GETMV( "MV_PONMES" )
Local cFilSpo  := ""
Local cQuery   := ""

DEFAULT dDataIni := Ctod("")
DEFAULT dDataFim := Ctod("")
DEFAULT nDiaIni  := 0
DEFAULT nDiaFim  := 0
DEFAULT cFil     := cFilAnt
DEFAULT dUltFech := Ctod("")

// Verifica Filial de Pesquisa da Tabela SPO
cFilSpo  := If("SPOC" $ cArqTab, Space(fwGetTamFilial), cFil)

SPO->(dbSetOrder( 2 ))   // PO_FILIAL+DTOS(PO_DATAINI)

// Busca o Ultimo Periodo Fechado (Tabela SPO)
cQuery := " SELECT MAX(SPO.PO_DATAINI) AS PO_DATAINI"
cQuery += " FROM " + RetSqlName("SPO") + " SPO"
cQuery += " WHERE SPO.D_E_L_E_T_ <> '*'"
cQuery += "   AND SPO.PO_FILIAL = '" + cFilSpo + "'"
TCQuery cQuery New Alias "WSPO"
TcSetField( "WSPO" , "PO_DATAINI"  , "D", 08, 0 )
If !Empty(WSPO->PO_DATAINI)
   dUltFech := WSPO->PO_DATAINI
EndIf
WSPO->(dbCloseArea())

If SPO->(dbSeek( cFilSpo + Dtos(dUltFech) ))
   dDataIni := U_fSomaMes(SPO->PO_DATAINI)
   dDataFim := U_fSomaMes(SPO->PO_DATAFIM)
Else
   If Len( cPonMes ) == 16 .Or. Len( cPonMes ) == 17
      dDataIni := Stod(Left(cPonMes,8))
      dDataFim := Stod(Right(cPonMes,8))
   EndIf
EndIf

RESTAREA( aOldSpo )
RESTAREA( aOldAtu )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fMakeXls บAutor  ณ Adilson Silva      บ Data ณ 18/07/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao de Planilha para Integracao com Excel no Formato   บฑฑ
ฑฑบ          ณ CSV.                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fMakeXls( aXlsCabec, aXlsDetail, lAlltrim, cNomeArq, lJob )

 Local cPath    := AllTrim( GetTempPath() )
 Local cSep     := ";"
 Local nOpcao   := 0
 Local nContad  := 0
 Local nX, nY
 Local cLin, cTemp
 Local nHdl

 DEFAULT lJob     := .F.
 DEFAULT lAlltrim := .T.
 DEFAULT cNomeArq := CriaTrab(,.F.) + ".csv"

 //If !lJob .And. !ApOleClient( 'MsExcel' )
 //   MsgAlert( 'MsExcel nao instalado' )
 //   Return
 //EndIf
 
 cPath    := cPath + If(Right(cPath,1) <> "\","\","")
 cNomeArq := cPath + cNomeArq
 nHdl     := fCreate( cNomeArq )
 If nHdl == -1
    If !lJob
       Aviso("ATENCAO","Nใo foi possํvel criar o arquivo temporแrio para integrar com o Excel",{"Sair"})
    EndIf
    Return
 EndIf
 
 // Monta o Cabecalho
 cLin := ""
 For nX := 1 To Len( aXlsCabec )
     cLin += aXlsCabec[nX] + cSep
 Next nX
 cLin += cEol
 fWrite(nHdl,cLin,Len(cLin))

 // Monta os Itens
 For nX := 1 To Len( aXlsDetail )
     cLin := ""
     For nY := 1 To Len( aXlsDetail[nX] )
         cTemp := ""
         If ValType( aXlsDetail[nX,nY] ) == "D"
            cTemp := If(!Empty(aXlsDetail[nX,nY]),Dtoc( aXlsDetail[nX,nY] ),"")
         ElseIf ValType( aXlsDetail[nX,nY] ) == "N"
            cTemp := Transform( aXlsDetail[nX,nY],'@E 999,999,999.99' )
         ElseIf ValType( aXlsDetail[nX,nY] ) == "C"
            If U_fNumeros( Alltrim(aXlsDetail[nX,nY]) )
               If lAlltrim
                  cTemp := '="' + Alltrim(aXlsDetail[nX,nY]) + '"'
               Else
                  cTemp := '="' + aXlsDetail[nX,nY] + '"'
               EndIf
            Else
               If lAlltrim
                  cTemp := Alltrim(aXlsDetail[nX,nY])
               Else
                  cTemp := aXlsDetail[nX,nY]
               EndIf
            EndIf
         EndIf
         // Retira Caracteres <Control> e <Enter> da Variavel Temporaria
         cTemp := StrTran(cTemp,Chr(10),"")
         cTemp := StrTran(cTemp,Chr(13),"")
         cLin += cTemp + cSep
     Next nY
     cLin += cEol
     fWrite(nHdl,cLin,Len(cLin))
 Next nX
 fClose( nHdl )
  
 If !lJob .And. !ApOleClient( 'MsExcel' )
    Do While !ApOleClient( 'MsExcel' )
       nOpcao := Aviso("ATENCAO","MsExcel Nใo Instalado! Abrir no Bloco de Notas?",{"Sim","Nao","Tentar Novamente"})
       nContad++
       If nOpcao == 1
          WinExec("notepad.exe "+cNomeArq)
          Return
       ElseIf nOpcao == 2
          Return
       EndIf
       If nContad < 2
          Exit
       EndIf
    EndDo
 EndIf

 // Abre o Excel com o Arquivo Gerado
 If !lJob
    oExcelApp := MsExcel():New()
    oExcelApp:WorkBooks:Open( cNomeArq ) // Abre uma planilha
    oExcelApp:SetVisible(.T.)
    oExcelApp:Destroy()
 ElseIf !Empty( cEMail )
    Aadd( aAnexos, cPath + "bkp_dados.rar" )
 
    If U_fEnvMail( cSubject, cMensagem, cEMail, aAnexos, lText )
       Conout( "["+Dtoc(dDataBase)+" "+Time()+"] " + "Enviado Email para " + cEMail )
    Else
       Conout( "["+Dtoc(dDataBase)+" "+Time()+"] " + "Email Nao Enviado. " + cEMail)
    EndIf
 EndIf
 
Return

User Function fNumeros( cTexto )

 Local lRet := .T.
 Local nX
 
 For nX := 1 To Len( cTexto )
     If Asc(SubStr(cTexto,nX,1)) < 48 .Or. Asc(SubStr(cTexto,nX,1)) > 57
        lRet := .F.
        Exit
     EndIf
 Next nX

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fMakeXml บAutor  ณ Adilson Silva      บ Data ณ 18/07/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao de Planilha para Integracao com Excel no Formato   บฑฑ
ฑฑบ          ณ XML.                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fMakeXml( aXmlCabec,     ;  // 01
                        aXmlDetail,    ;  // 02
                        lAlltrim,      ;  // 03
                        cNomeArq,      ;  // 04
                        aXmlCab2,      ;  // 05
                        oMeter,        ;  // 06
                        oText,         ;  // 07
                        oDlg,          ;  // 08
                        lEnd,          ;  // 09
                        lJob,          ;  // 10
                        aEmail,        ;  // 11
                        cPath,         ;  // 12
                        aXml2Cab,      ;  // 13
                        aXml2Det       )  // 14

Local nMeter    := 0
Local lMeter    := !(oMeter == Nil)
Local aAnexos   := {}
Local cArqSrv   := ""
Local cCelCab   := GETMV("NG_CORCAB3",,"#FFFFC0")
Local cCelGet   := GETMV("NG_CORDADO",,"#FFFFFF")
Local cCelCab2  := ""
Local cMascara  := ""
Local nOpcao    := 0
Local nContad   := 0
Local nError    := 0
Local bBlock    := {|| oMeter:Set(nMeter), SysRefresh() }
Local cAlinha   := ""
Local cLib      := ""
Local lWebProc  := GetRemoteType(@cLib) == 5
Local nX, nY
Local cLin, cTemp
Local nHdl

Private cMailConta  := GETMV( "MV_EMCONTA" )
Private cMailServer := GETMV( "MV_RELSERV" )
Private cMailSenha  := GETMV( "MV_EMSENHA" )
Private cSubject    := ""
Private cMensagem   := ""
Private cEMail      := ""
Private lText       := .F.

DEFAULT aXmlCab2 := {}
DEFAULT lAlltrim := .T.
DEFAULT cPath    := GetTempPath()   // GetTempPath(.F.,.F.)
DEFAULT cNomeArq := CriaTrab(,.F.) + ".xml"
DEFAULT lJob     := .F.
DEFAULT aEmail   := {}
DEFAULT aXml2Cab := {}
DEFAULT aXml2Det := {}

If lWebProc    // nRmtType <> 5  // cReleaseRpo == "12.1.2410"
   cPath := MsDocPath()
EndIf

If Type( "nVerExcel" ) == "U"
   Public nVerExcel := 0
EndIf

If Len(aEmail) > 0
   cSubject  := aEmail[01]   // 1=Subject
   cMensagem := aEmail[02]   // 2=cHtml
   cEMail    := aEmail[03]   // 3=cMailTo
   lText     := .F.
EndIf    

// Valida a Estrutura dos Arrays de Dados
nError := fVldDados(aXmlCabec,aXmlDetail,aXmlCab2,aXml2Cab,aXml2Det)
If nError == 1 .Or. nError == 2 .Or. nError == 3
   If lJob
      Return
   Else
      Aviso("ATENCAO","Erro na Estrutura dos Arrays Principais de Integra็ใo com Excel",{"Sair"})
      Return
   EndIf
ElseIf nError == 4 .Or. nError == 5
   If lJob
      Return
   Else
      Aviso("ATENCAO","Erro na Estrutura dos Arrays dos Totalizadores na Integra็ใo com Excel",{"Sair"})
      Return
   EndIf
EndIf

cNomeArq := Upper(Alltrim(cNomeArq))
cNomeArq := If(Right(cNomeArq,4) <> ".XML", cNomeArq+".XML",cNomeArq)
cPath    := Upper(Alltrim(cPath))
cPath    := cPath + If(Right(cPath,1) <> "\","\","")
cArqSrv  := cNomeArq
cNomeArq := cPath + cNomeArq

// Cria o Arquivo Temporario
Do While .T.
   nHdl := MsfCreate(cNomeArq,0)  // fCreate( cNomeArq )
   If nHdl == -1
      If lJob
         Return
      Else
         If Aviso("ATENCAO","Nใo foi possํvel criar o arquivo temporแrio para integrar com o Excel",{"Tentar Novamente","Sair"}) == 2
            Return
         EndIf
      EndIf
   Else
      Exit
   EndIf
EndDo

// Pergunta para Versao do Excel
If !lJob .And. nVerExcel = 0
   fVerExcel(@nVerExcel)
EndIf
cMascara := If(nVerExcel==12 .Or. nVerExcel==22,'@E 999,999,999.99999','999999999.99999')

// Monta o Cabecalho
cLin := "<html>" + cEol
cLin += " <head>" + cEol
cLin += "  <title>Integracao Protheus X Excel</title>" + cEol
cLin += "  <meta name='Asr' content='NGSi,http://www.ngsi.com.br'>" + cEol
cLin += " </head>" + cEol
cLin += " <body bgcolor='#FFFFFF'>" + cEol
cLin += " <Table style='background: #FFFFFF; width: 100%;' border='1' cellpadding='2' cellspacing='2'>" + cEol
If Len( aXmlCab2 ) > 0
   cLin += "  <TR>" + cEol
   For nX := 1 To Len( aXmlCab2 )
       cCelCab2 := cCelCab
       cCelCab2 := If(Len(aXmlCabec[nX]) > 2 .And. !Empty(aXmlCabec[nX,3]), aXmlCabec[nX,3], cCelCab)
       cLin += "     <TD style='Background: " + cCelCab2 + "; font-style: Bold; Text-Align: Center; mso-number-format: " + '"\@"' + "'><b>" + aXmlCab2[nX] + "</b></TD>" + cEol
   Next nX
   cLin += "  </TR>" + cEol
EndIf
cLin += "  <TR>" + cEol
For nX := 1 To Len( aXmlCabec )
    cCelCab2 := If(Len(aXmlCabec[nX]) > 2 .And. !Empty(aXmlCabec[nX,3]), aXmlCabec[nX,3], cCelCab)
    cLin += "     <TD style='Background: " + cCelCab2 + "; font-style: Bold; Text-Align: Center'><b>" + aXmlCabec[nX,1] + "</b></TD>" + cEol
Next nX
cLin += "  </TR>" + cEol
fWrite(nHdl,cLin,Len(cLin))

// Monta os Itens
If lMeter
   oMeter:nTotal := Len( aXmlDetail )    //
EndIf
For nX := 1 To Len( aXmlDetail )
    If lMeter
       nMeter++
       Eval(bBlock)  // (Linha de Cima) // bBlock := {|| oMeter:Set(nMeter), SysRefresh() }
    EndIf
   
    cLin := "  <TR>" + cEol
    For nY := 1 To Len( aXmlDetail[nX] )
        cTemp   := ""
        cAlinha := "Left"
        If ValType( aXmlDetail[nX,nY] ) == "D"
           cTemp   := If(!Empty(aXmlDetail[nX,nY]),Dtoc( aXmlDetail[nX,nY] ),"")
           cAlinha := "Center"
        ElseIf ValType( aXmlDetail[nX,nY] ) == "N"
           cTemp := Transform( aXmlDetail[nX,nY],cMascara )
           cAlinha := "Right"
        Else
           cTemp := aXmlDetail[nX,nY]
        EndIf
        // Retira os Espacos em Branco
        If lAlltrim
           cTemp := Alltrim(cTemp)
        EndIf
        If Len(aXmlCabec[nY]) > 3 .And. aXmlCabec[nY,4]
           cLin += "     <TD style='Background: " + cCelGet + "; font-style: Bold; Text-Align: Left; mso-number-format: " + '"\@"' + "'>" + cTemp + "</TD>" + cEol
        Else
           If Empty(aXmlCabec[nY,2])
              cLin += "     <TD style='Background: " + cCelGet + "; font-style: Bold; Text-Align: " + cAlinha + ";'>" + cTemp + "</TD>" + cEol
           Else
              cLin += "     <TD style='Background: " + cCelGet + "; font-style: Bold;'>" + U_fXlsTexto(cTemp,aXmlCabec[nY,2]) + "</TD>" + cEol
           EndIf
        EndIf
    Next nY
    cLin += "  </TR>" + cEol
    fWrite(nHdl,cLin,Len(cLin))
Next nX

// Processa Segundo Array de Dados
If Len(aXml2Cab) > 0 .And. Len(aXml2Det) > 0
   // Pula Duas Linhas
   cLin := "  <TR></TR>" + cEol
   cLin += "  <TR></TR>" + cEol
   fWrite(nHdl,cLin,Len(cLin))

   // Imprime o Cabecalho
   cLin := "  <TR>" + cEol
   For nX := 1 To Len( aXml2Cab )
       cCelCab2 := If(Len(aXml2Cab[nX]) > 2 .And. !Empty(aXml2Cab[nX,3]), aXml2Cab[nX,3], cCelCab)
       cLin += "     <TD style='Background: " + cCelCab2 + "; font-style: Bold; Text-Align: Center'><b>" + aXml2Cab[nX,1] + "</b></TD>" + cEol
   Next nX
   cLin += "  </TR>" + cEol
   fWrite(nHdl,cLin,Len(cLin))

   // Imprime os Detalhes
   For nX := 1 To Len( aXml2Det )
       cLin := "  <TR>" + cEol
       For nY := 1 To Len( aXml2Det[nX] )
           cTemp := ""
           If ValType( aXml2Det[nX,nY] ) == "D"
              cTemp := If(!Empty(aXml2Det[nX,nY]),Dtoc( aXml2Det[nX,nY] ),"")
           ElseIf ValType( aXml2Det[nX,nY] ) == "N"
              cTemp := Transform( aXml2Det[nX,nY],cMascara )
           Else
              cTemp := aXml2Det[nX,nY]
           EndIf
           // Retira os Espacos em Branco
           If lAlltrim
              cTemp := Alltrim(cTemp)
           EndIf
           If Len(aXmlCabec[nY]) > 3 .And. aXmlCabec[nY,4]
              cLin += "     <TD style='Background: " + cCelGet + "; font-style: Bold; Text-Align: Left; mso-number-format: " + '"\@"' + "'>" + cTemp + "</TD>" + cEol
           Else
              If Empty(aXmlCabec[nY,2])
                 cLin += "     <TD style='Background: " + cCelGet + "; font-style: Bold;'>" + cTemp + "</TD>" + cEol
              Else
                 cLin += "     <TD style='Background: " + cCelGet + "; font-style: Bold;'>" + U_fXlsTexto(cTemp,aXmlCabec[nY,2]) + "</TD>" + cEol
              EndIf
           EndIf
       Next nY
       cLin += "  </TR>" + cEol
       fWrite(nHdl,cLin,Len(cLin))
   Next nX
EndIf

// Grava Rodape do Arquivo
cLin := "</body>" + cEol
cLin += "</html>" + cEol
fWrite(nHdl,cLin,Len(cLin))
// Fecha o Arquivo Texto
fClose( nHdl )

// Envia Planilha por Email
If !Empty( cEMail )
   CpyT2S( cNomeArq, "\DATA\", .T. )
   If File( "\DATA\"+cArqSrv )
      Aadd( aAnexos, "\DATA\"+cArqSrv )
   EndIf
   
   If U_fEnvMail( cSubject, cMensagem, cEMail, aAnexos, lText )
      Conout( "["+Dtoc(dDataBase)+" "+Time()+"] " + "Enviado Email para " + cEMail )
   Else
      Conout( "["+Dtoc(dDataBase)+" "+Time()+"] " + "Email Nao Enviado. " + cEMail)
   EndIf
   fErase( "\DATA\"+cArqSrv )
EndIf

If !lWebProc    // nRmtType <> 5  // cReleaseRpo <> "12.1.2410" //.Or. !Empty(cLib)
   If !lJob .And. !ApOleClient( 'MsExcel' )
      Do While !ApOleClient( 'MsExcel' )
         nOpcao := Aviso("ATENCAO","MsExcel Nใo Instalado! Abrir no Bloco de Notas?",{"Sim","Nao","Tentar Novamente"})
         nContad++
         If nOpcao == 1
            WinExec("notepad.exe "+cNomeArq)
            Return
         ElseIf nOpcao == 2
            Return
         EndIf
         If nContad < 2
            Exit
         EndIf
      EndDo
   EndIf

   // Abre o Excel com o Arquivo Gerado
   If !lJob
      CursorWait()
      oExcelApp := MsExcel():New()
      oExcelApp:WorkBooks:Open( cNomeArq ) // Abre uma planilha
      oExcelApp:SetVisible(.T.)
      oExcelApp:Destroy()
      CursorArrow()
   EndIf
Else
   CpyS2T( cNomeArq, "C:\TEMP\", .F. )    //CpyS2TW( cNomeArq, .T. )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEDGPEM01  บAutor  ณMicrosiga           บ Data ณ  03/11/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fXlsTexto( cVar, cMasc )

Local cRet    := ""
Local lNumero := .T.
Local cCmdTxt := "TEXTO"
Local nX

DEFAULT cMasc := ""

// Verifica Existencia da Variavel nVerExcel
If Type("nVerExcel") <> "U" .And. ValType(nVerExcel) == "N"
   cCmdTxt := If(nVerExcel==11 .Or. nVerExcel==12,"TEXTO","TEXT")
EndIf

cRet := Alltrim( cVar )
cRet := StrTran(cRet,cEol,"<br>")
cRet := If(Len(cRet)==1 .And. cRet == "/","",cRet)

If !Empty( cMasc ) .And. !Empty( cRet )

   For nX := 1 To Len( cRet )
       If !( SubStr(cRet,nX,1) >= "0" .And. SubStr(cRet,nX,1) <= "9" )
          If !( SubStr(cRet,nX,1) == "/" )
             lNumero := .F.
             Exit
          EndIf
       EndIf
   Next nX

   If lNumero
      If Len(cRet) == 7 .And. "/" $ cRet // Data no Formato MM/AAAA
         cRet := '='+cCmdTxt+'(' + Left(cRet,2) + ';"00")&"/"&'+cCmdTxt+'(' + Right(cRet,4) + ';"0000")'   // cRet := "'" + cRet
      Else
         cRet := '='+cCmdTxt+'(' + cRet  + ';"' + cMasc + '")'
      EndIf
   EndIf

EndIf

Return( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLIB_DIVERSบAutor  ณMicrosiga           บ Data ณ  02/04/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se Apresenta Pergunta Sobre a Versao do Excel.    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function fVerExcel( nVerExcel )

Local cLocalTemp  := AllTrim(GetTempPath())
Local cServTemp   := "\profile\ngsi\"
Local cNomeArq    := GetComputerName() + "_ExcelVersion.ngsi"
Local cTxtArq     := ""
Local nHdl        := 0
Local nOpcAux1    := 1
Local nOpcAux2    := 2

Local oFont
Local oDlgRad
Local oGroup1
Local oGroup2

DEFAULT nVerExcel := 12

cLocalTemp := If(Empty(cLocalTemp),cServTemp,cLocalTemp)
cLocalTemp += If(Right(cLocalTemp,1)<>"\","\","")
If cLocalTemp == cServTemp
   If !U_fValidPath( cLocalTemp, .F. )
      Return()
   EndIf
EndIf
cNomeArq := cLocalTemp + cNomeArq

If !File(cNomeArq)
   nHdl := fCreate( cNomeArq )
   fClose(nHdl)
   fRenameEx(cNomeArq,cNomeArq)
EndIf

// Carrega o Arquivo com a Configura็ใo Atual
cTxtArq := MemoRead(cNomeArq)

// BEGIN - 05/05/2023 - Bloco Para Exclusใo do Arquivo de Comfigura็ใo por Conta da Mudan็a na L๓gica de Parametriza็ใo do Excel
If Len(cTxtArq) > 2
   fErase(cNomeArq)
   nHdl := fCreate( cNomeArq )
   fClose(nHdl)
   fRenameEx(cNomeArq,cNomeArq)
   cTxtArq := ""
EndIf
// END - Bloco Para Exclusใo do Arquivo de Comfigura็ใo por Conta da Mudan็a na L๓gica de Parametriza็ใo do Excel

If !Empty(cTxtArq)
   nVerExcel := Val(cTxtArq)
   nVerExcel := If(nVerExcel <= 0, 12, nVerExcel)
Else
   DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
   DEFINE MSDIALOG oDlgRad FROM 074,001 TO 240,350 TITLE OemToAnsi("Configura็๕es do Excel") PIXEL

   @ 005,005 GROUP oGroup1 TO 050,080 LABEL OemToAnsi("Escolha o Delimitador") OF oDlgRad PIXEL
   @ 005,090 GROUP oGroup2 TO 050,165 LABEL OemToAnsi("Separador Decimal")     OF oDlgRad PIXEL
   oGroup1:oFont:=oFont
   oGroup2:oFont:=oFont

   @ 020,010 RADIO oRadio VAR nOpcAux1 ITEMS OemToAnsi("Ponto e Vํrgula"), OemToAnsi("Vํrgula") SIZE 115,010 OF oDlgRad PIXEL
   @ 020,110 RADIO oRadio VAR nOpcAux2 ITEMS OemToAnsi("Ponto"),           OemToAnsi("Vํrgula") SIZE 115,010 OF oDlgRad PIXEL
   
   DEFINE SBUTTON FROM 060, 010 TYPE 1 ENABLE OF oDlgRad ACTION ( nVerExcel := Val(Str(nOpcAux1,1)+Str(nOpcAux2,1)), oDlgRad:End() )

   ACTIVATE MSDIALOG oDlgRad CENTERED

   MemoWrite(cNomeArq,Str(nVerExcel,2))
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLIB_DIVERSOSบAutor  ณMicrosiga         บ Data ณ  03/09/20   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function fVldDados(aXmlCabec,aXmlDetail,aXmlCab2,aXml2Cab,aXml2Det)

Local nLenCab := 0
Local nX

If Len(aXmlCabec) = 0 .Or. Len(aXmlDetail) = 0
   Return( 1 )
EndIf

nLenCab := Len(aXmlCabec)
// Valida Cabecalho Principal
For nX := 1 To Len(aXmlDetail)
    If nLenCab < Len(aXmlDetail[nX])  // If nLenCab <> Len(aXmlDetail[nX])
       Return(2)
    EndIf
Next nX
// Valida Cabecalho Secundario
//If Len(aXmlCab2) > 0 .And. nLenCab <> Len(aXmlCab2)
//   Return(3)
//EndIf

// Valida Dados dos Totalizadores (2o Grupo de Dados)
If (Len(aXml2Cab) > 0 .And. Len(aXml2Det) = 0) .Or. (Len(aXml2Cab) = 0 .And. Len(aXml2Det) > 0)
   Return(4)
EndIf
If Len(aXml2Cab) > 0 .And. Len(aXml2Det) > 0
   nLenCab := Len(aXml2Cab)
   // Valida Cabecalho Secundario
   For nX := 1 To Len(aXml2Det)
       If nLenCab < Len(aXml2Det[nX])  // If nLenCab <> Len(aXml2Det[nX])
          Return(5)
       EndIf
   Next nX
EndIf   

Return(0)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfTamCusto บAutor  ณ Adilson Silva      บ Data ณ 06/03/2014  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o Tamanho do Campo Centro de Custo.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fTamCusto()
Return( GetSx3Cache("RA_CC","X3_TAMANHO") )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfMontaSal บAutor  ณMicrosiga           บ Data ณ  03/24/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta Array com o Historico Salarial do Funcionario.       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fMontaSal( cCodFil, cCodMat, cPeriodo, aSalarios, lMesAtu )

Local aOldAtu := GETAREA()
Local nRet    := 0
Local nX

DEFAULT aSalarios := {}
aSalarios := {}

dbSelectArea( "SR3" )
dbSetOrder( 1 )
dbSeek( cCodFil + cCodMat )
Do While !Eof() .And. SR3->(R3_FILIAL + R3_MAT) == cCodFil + cCodMat
   If SR3->R3_PD == "000"
      Aadd(aSalarios,{MesAno(SR3->R3_DATA), SR3->R3_VALOR})
   EndIf
   dbSkip()
EndDo

If lMesAtu
   For nX := 1 To Len( aSalarios )
      If aSalarios[nX,1] <= cPeriodo
         nRet := aSalarios[nX,2]
      EndIf
   Next nX
EndIf

nRet := If(nRet <= 0, SRA->RA_SALARIO, nRet)

RESTAREA( aOldAtu )

Return( nRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfValidPathบAutor  ณ Adilson Silva      บ Data ณ 24/05/2015  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida e Cria Pastas na Unidade Informada                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fValidPath( cPath, lAviso, lCriar )

Local lRet     := .T.
Local cUnidade := ""
Local aPath    := {}
Local cNewPath := ""
Local nX       := 0

DEFAULT cPath  := ""
DEFAULT lAviso := .T.
DEFAULT lCriar := .T.

If Empty( cPath )
   If lAviso
      Aviso("ATENCAO","Pasta Invalida! Verificar Parโmetros!",{"Sair"})
   EndIf
   lRet := .F.
EndIf

cPath := Upper(Alltrim( cPath ))
cPath := If(Right(cPath,1) == "\",Left(cPath,Len(cPath)-1),cPath)

If lRet .And. SubStr(cPath,2,1) == ":"
   cUnidade := Left(cPath,2)
   cPath := SubStr(cPath,4,Len(cPath)-3)
EndIf
cPath := If(Left(cPath,1) == "\",Right(cPath,Len(cPath)-1),cPath)

aPath := Str2Arr( cPath, '\' )
If Len( aPath ) == 0 .And. Len(cUnidade) <> 2
   If lAviso
      Aviso("ATENCAO","Pasta Invalida! Verificar Parโmetros!",{"Sair"})
   EndIf
   lRet := .F.
EndIf

If lRet
   If !Empty( cUnidade )
      cNewPath := cUnidade + "\"
      If !("C:" $ cNewPath)
         If !lIsDir( cNewPath )
            lRet := .F.
         EndIf
      EndIf
      cNewPath := If(Empty(cNewPath),"\",cNewPath)
   Else
      cNewPath := If(Empty(cNewPath),"\","")
   EndIf
   If lRet
      For nX := 1 To Len( aPath )
          cNewPath += aPath[nX] + "\"
          If !( lIsDir( cNewPath ) )
             If lCriar
                If MakeDir( cNewPath ) <> 0
                   If lAviso
                      Aviso("ATENCAO","Nใo foi Possํvel Criar a Pasta " + cNewPath,{"Sair"})
                   EndIf
                   lRet := .F.
                   Exit
                EndIf
             Else
                If lAviso
                   Aviso("ATENCAO","Pasta " + cNewPath + " nใo existe!",{"Sair"})
                EndIf     
                lRet := .F.
                Exit
             EndIf
          EndIf
      Next nX
   Else
      If lAviso
         Aviso("ATENCAO","Nใo foi Possํvel Criar a Pasta " + cNewPath,{"Sair"})
      EndIf     
   EndIf     
EndIf     

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fFreePrint บAutor  ณ Adilson Silva    บ Data ณ 18/05/2016  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Libera o Nome do Arquivo de Relatorio Quando Finalizado    บฑฑ
ฑฑบ          ณ Antes do Inicio da Impressao                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fFreePrint()

 SET DEVICE TO SCREEN

 dbCommitAll()
 SET PRINTER TO

 MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfDetTabelaบAutor  ณ Adilson Silva      บ Data ณ 15/07/2016  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Determina a Tabela a Partir do Nome do Campo               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fDetTabela( cCampo )

 Local cRet := ""
 Local nAt  := 0
 
 DEFAULT cCampo := ""

 If !Empty( cCampo )
    nAt := At("_",cCampo)
    If nAt == 3
       cRet := "S" + Left(cCampo,2)
    ElseIf nAt == 4
       cRet := Left(cCampo,3)
    EndIf
 EndIf

Return( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfAsrHist  บAutor  ณ Adilson Silva      บ Data ณ 09/09/2016  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para Gravar Historicos de Alteracoes de Tabelas     บฑฑ
ฑฑบ          ณ com Movimentos de Funcionarios.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fAsrHist()

 Local aOldAtu  := GETAREA()
 Local cCpoCont := StrTran( ReadVar(), "M->", "" )
 Local cAlias   := U_fDetTabela( cCpoCont )
 Local cCpoFil  := PrefixoCpo(cAlias) + "_FILIAL"
 Local cCpoMat  := PrefixoCpo(cAlias) + "_MAT"
 Local cCpoRec  := PrefixoCpo(cAlias) + "_REC_WT"
 Local cCpoDep  := ""
 Local cConteu  := cAlias + "->" + cCpoCont
 Local uData    := ""
 Local lProces  := .T.
 Local nPosRec  := 0
 Local nPosDep  := 0
 
 // Determina a Sequencia do Dependente
 If     cAlias == "SRB"    ; cCpoDep := "RB_COD"
 ElseIf cAlias == "RHL"    ; cCpoDep := "RHL_CODIGO"
 ElseIf cAlias == "RHM"    ; cCpoDep := "RHM_CODIGO"
 EndIf

 If (cAlias)->(FieldPos( cCpoFil )) > 0 .And. (cAlias)->(FieldPos( cCpoMat )) > 0
    If Type( "aHeader" ) <> "U" .And. ValType( aHeader ) == "A"
       lProces := .F.
       nPosDep := GdFieldPos( cCpoDep , aHeader )
       If ( nPosRec := GdFieldPos( cCpoRec , aHeader ) ) > 0
          (cAlias)->(dbGoTo( aCols[n,nPosRec] ))
          lProces := .T.
       EndIf
    EndIf
    
    uData := &( cConteu )
    If lProces .And. uData <> &( ReadVar() )
       If ValType( uData ) == "N"
          uData := Str(uData,18,2)
       ElseIf ValType( uData ) == "D"
          uData := Dtoc(uData)
       EndIf
       dbSelectArea( "ZXB" )
       dbSetOrder( 1 )
       RecLock("ZXB",.T.)
        ZXB->ZXB_FILIAL := SRA->RA_FILIAL
        ZXB->ZXB_MAT    := SRA->RA_MAT
        ZXB->ZXB_CODIGO := If(nPosDep>0,aCols[n,nPosDep],"")
        ZXB->ZXB_DATA   := dDataBase
        ZXB->ZXB_CAMPO  := cCpoCont
        ZXB->ZXB_CONTEU := uData
       MsUnlock()
    EndIf
 EndIf

 RESTAREA( aOldAtu )

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fLower   บAutor  ณ Adilson Silva      บ Data ณ 06/10/2016  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Converte um Texto para Caixa Baixa com 1o Caracter         บฑฑ
ฑฑบ          ณ Maiusculo.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fLower( cTexto )

Local cTxtLw := "da/do/de/dos/das/"
Local cTemp  := ""
Local cRet   := ""
Local nAt    := 0
 
cTexto := Lower( cTexto )
    
Do While Len(cTexto) > 0
   nAt := At(" ",cTexto)
   If nAt > 0
      cTemp  := SubStr(cTexto,1,nAt-1)
      If Len(cTemp) == 1 .Or. !( cTemp $ cTxtLw )
         cTemp  := Upper(SubStr(cTemp,1,1)) + SubStr(cTemp,2,Len(cTemp)-1)
      EndIf
      cRet   += cTemp + " "
      cTexto := SubStr(cTexto,nAt+1,Len(cTexto)-nAt)
   Else
      cTemp  := Upper(SubStr(cTexto,1,1)) + SubStr(cTexto,2,Len(cTexto)-1)
      cRet += cTemp
      Exit
   EndIf
EndDo

Return( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfValidPergบAutor  ณMicrosiga           บ Data ณ  02/07/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fValidPerg(aRegs,cPerg,lAltera,aCpoComp)
//-- Transferimos o Conteudo do Array para variaveis
//-- Alguns Elementos (Cnt02..Cnt05,...) estao mantindos para compatibilizacao
//-- Embora nao sejam utilizados 
Local cGrupo   :=cPerg
Local cOrdem   ,cPergunt   ,cPerSpa ,cPerEng , cVar      ,cTipo      
Local nTamanho ,nDecimal   ,nPresel ,cGSC    , cValid ,cF3
Local cGrpSxg  ,cVar01      ,cDef01    ,cDefSpa1   , cDefEng1  ,cCnt01  
Local cVar02   ,cDef02     ,cDefSpa2   ,cDefEng2   , cCnt02 ,cVar03  
Local cDef03   ,cDefSpa3   ,cDefEng3   ,cCnt03     , cVar04 , cDef04
Local cDefSpa4 ,cDefEng4   ,cCnt04     ,cVar05     , cDef05 , cDefSpa5
Local cDefEng5 ,cCnt05     ,cPyme      ,aHelpPor   ,aHelpEng   ,aHelpSpa
Local cHelp    
Local nY, cCpoComp, nPosComp
Local nTamX1GRUPO := 10  //Len(SX1->X1_GRUPO)

Local nSX1Order := 0
Local nX := 0
Local lCriarNovo:=lIncluiAltera:=.F.
                      
Local nLenaRegs

DEFAULT aCpoComp := {}
                          
nSX1Order := SX1->(IndexOrd())
SX1->(dbSetOrder(1))
cPerg := Left(cPerg+Spac(nTamX1GRUPO), nTamX1GRUPO)
cGrupo:=cPerg
//-- Corre Todas as Perguntas
For nX:=1 to Len(aRegs)      
    //-- Obtem o tamanho do array da pergunta lida para posterior comparacao
    nLenaRegs:=Len(aRegs[nX])
   //-- Carrega os Elementos do Array para Variaveis afim de facilitar a leitura
   //-- do fonte
   cOrdem   := aRegs[nX,02]
   cPergunt:= aRegs[nX,03];cPerSpa     := aRegs[nX,04]
   cPerEng  := aRegs[nX,05];cVar    := aRegs[nX,06]; cTipo     := aRegs[nX,07]
   nTamanho:= aRegs[nX,08];nDecimal := aRegs[nX,09]; nPresel   := aRegs[nX,10]
   cGSC  := aRegs[nX,11];cValid     := aRegs[nX,12]
   cVar01   := aRegs[nX,13]
      
   cCnt01   := If(17 > nLenaRegs,"",aRegs[nX,17])     
      
   If cGSC == "C"       // Mult Escolha
      cDef01   := If(14 > nLenaRegs,"",aRegs[nX,14])
       cDefSpa1:= If(15 > nLenaRegs,"",aRegs[nX,15])
       cDefEng1:= If(16 > nLenaRegs,"",aRegs[nX,16])
      
      cVar02   := If(18 > nLenaRegs,"",aRegs[nX,18])
      cDef02   := If(19 > nLenaRegs,"",aRegs[nX,19])
      cDefSpa2:= If(20 > nLenaRegs,"",aRegs[nX,20])
      cDefEng2:= If(21 > nLenaRegs,"",aRegs[nX,21])
      cCnt02   := If(22 > nLenaRegs,"",aRegs[nX,22])
      
      cVar03   := If(23 > nLenaRegs,"",aRegs[nX,23])
      cDef03   := If(24 > nLenaRegs,"",aRegs[nX,24])
      cDefSpa3:= If(25 > nLenaRegs,"",aRegs[nX,25])
      cDefEng3:= If(26 > nLenaRegs,"",aRegs[nX,26])
      cCnt03   := If(27 > nLenaRegs,"",aRegs[nX,27])
      
      cVar04   := If(28 > nLenaRegs,"",aRegs[nX,28])
      cDef04   := If(29 > nLenaRegs,"",aRegs[nX,29])
      cDefSpa4:= If(30 > nLenaRegs,"",aRegs[nX,30])
      cDefEng4:= If(31 > nLenaRegs,"",aRegs[nX,31])
      cCnt04   := If(32 > nLenaRegs,"",aRegs[nX,32])
      
      cVar05   := If(33 > nLenaRegs,"",aRegs[nX,33])
      cDef05   := If(34 > nLenaRegs,"",aRegs[nX,34])
      cDefSpa5:= If(35 > nLenaRegs,"",aRegs[nX,35])
      cDefEng5:= If(36 > nLenaRegs,"",aRegs[nX,36])
      cCnt05   := If(37 > nLenaRegs,"",aRegs[nX,37])
    
    EndIf
    
    //-- Trata Campos Especiais que podem nao ser fornecidos
    cF3     := If(38 > nLenaRegs,"",aRegs[nX,38])  
   cGrpSxg  := If(39 > nLenaRegs,"",aRegs[nX,39])
   cPyme := If(40 > nLenaRegs,"",aRegs[nX,40])
   aHelpPor:= If(41 > nLenaRegs,{},aRegs[nX,41])
   aHelpEng:= If(42 > nLenaRegs,{},aRegs[nX,42]) 
   aHelpSpa:= If(43 > nLenaRegs,{},aRegs[nX,43])
   cHelp   := If(44 > nLenaRegs,"",aRegs[nX,44])
      
   lIncluiAltera:=.F.
    lCriarNovo:=.F.
    
    //-- Procura pelo Grupo de Perguntas e Item 
    If SX1->(dbSeek(cPerg+aRegs[nX,2]))
    
       //-- Se Houver Divergencia nos Textos das Perguntas em qualquer Idioma
       //-- Forca a OPERACAO: regravacao das informacoes
       // 16/03/2023 - DICIONARIO DE DADOS
       lIncluiAltera := (  (SX1->X1_PERGUNT # aRegs[nX,3])    .OR. ;
                         (!Empty(aRegs[nX,4])  .AND. SX1->X1_PERSPA  # aRegs[nX,4])    .OR. ;
                         (!Empty(aRegs[nX,5])  .AND. SX1->X1_PERENG  # aRegs[nX,5]) ;
                       )
       // 16/03/2023 - DICIONARIO DE DADOS
      If !lIncluiAltera
         If ValType( aCpoComp ) == "A" .And. Len( aCpoComp ) > 0
            For nY := 1 To Len( aCpoComp )
                If ( nPosComp := SX1->(FieldPos( aCpoComp[nY] )) ) > 0 .And. nPosComp <= nLenaRegs
                   cCpoComp := If(">" $ aCpoComp[nY], aCpoComp[nY], "SX1->"+aCpoComp[nY] )
                   If ( lIncluiAltera := &( cCpoComp ) <> aRegs[nX,nPosComp] )
                      Exit
                   EndIf
                EndIf
             Next nY
          EndIf
       EndIf
      
       //-- OPERACAO: ALTERAR registro
       lCriarNovo:=.F. //-- Nao Cria Novo Registro
    
    Else   
       //-- Se for uma nova pergunta forca a OPERACAO: inclusao das informacoes        
       lIncluiAltera:=.T.
       //-- OPERACAO: INCLUIR novo registro
       lCriarNovo:=.T.
    EndIf                  
    
    //--Se deve realizar a OPERACAO: 
    If lIncluiAltera
      //-- Para Alteracao Eliminamos a Pergunta Atual
      // 16/03/2023 - DICIONARIO DE DADOS
      If !lCriarNovo                                              
         FDelSX1(cGrupo,cPergunt,SX1->X1_Ordem,SX1->X1_Ordem,.T.)       
      EndIf
      // 16/03/2023 - DICIONARIO DE DADOS
      //-- Inclui Nova Pegunta
      U_fPutSx1(cGrupo,cOrdem ,cPergunt   ,cPerSpa ,cPerEng ,cVar ,;
                  cTipo    ,nTamanho   ,nDecimal   ,nPresel ,cGSC ,cValid,;
                 cF3    , cGrpSxg   ,cPyme      ,;
                 cVar01 ,cDef01     ,cDefSpa1   ,cDefEng1   ,cCnt01  ,;
                 cDef02 ,cDefSpa2   ,cDefEng2   ,;
                 cDef03 ,cDefSpa3   ,cDefEng3   ,;
                 cDef04 ,cDefSpa4   ,cDefEng4   ,;
                 cDef05 ,cDefSpa5   ,cDefEng5   ,;
                 aHelpPor  ,aHelpEng   ,aHelpSpa   ,cHelp )          
                 
    EndIf
Next nX

SX1->(dbSetOrder(nSX1Order))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fPutSx1  บAutor  ณMicrosiga           บ Data ณ  02/07/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fPutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,;
   cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,;
   cF3, cGrpSxg,cPyme,;
   cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,;
   cDef02,cDefSpa2,cDefEng2,;
   cDef03,cDefSpa3,cDefEng3,;
   cDef04,cDefSpa4,cDefEng4,;
   cDef05,cDefSpa5,cDefEng5,;
   aHelpPor,aHelpEng,aHelpSpa,cHelp)

LOCAL aArea := GetArea()
Local cKey
// 16/03/2023 - DICIONARIO DE DADOS
Local lPort := .f.
Local lSpa  := .f.
Local lIngl := .f. 
// 16/03/2023 - DICIONARIO DE DADOS

cKey  := "P." + AllTrim( cGrupo ) + AllTrim( cOrdem ) + "."

cPyme    := Iif( cPyme     == Nil, " ", cPyme      )
cF3      := Iif( cF3       == NIl, " ", cF3     )
cGrpSxg  := Iif( cGrpSxg   == Nil, " ", cGrpSxg )
cCnt01   := Iif( cCnt01    == Nil, "" , cCnt01  )
cHelp  := Iif( cHelp    == Nil, "" , cHelp      )

dbSelectArea( "SX1" )
dbSetOrder( 1 )

// Ajusta o tamanho do grupo. Ajuste emergencial para valida็ใo dos fontes.
// RFC - 15/03/2007
cGrupo := PadR( cGrupo , 10 , " " )

// 16/03/2023 - DICIONARIO DE DADOS
If !( DbSeek( cGrupo + cOrdem ))

   cPergunt := If(! "?" $ cPergunt .And. ! Empty(cPergunt),Alltrim(cPergunt)+" ?",cPergunt)
   cPerSpa  := If(! "?" $ cPerSpa  .And. ! Empty(cPerSpa) ,Alltrim(cPerSpa) +" ?",cPerSpa)
   cPerEng  := If(! "?" $ cPerEng  .And. ! Empty(cPerEng) ,Alltrim(cPerEng) +" ?",cPerEng)

   Reclock( "SX1" , .T. )

   Replace X1_GRUPO   With cGrupo
   Replace X1_ORDEM   With cOrdem
   Replace X1_PERGUNT With cPergunt
   Replace X1_PERSPA  With cPerSpa
   Replace X1_PERENG  With cPerEng
   Replace X1_VARIAVL With cVar
   Replace X1_TIPO    With cTipo
   Replace X1_TAMANHO With nTamanho
   Replace X1_DECIMAL With nDecimal
   Replace X1_PRESEL  With nPresel
   Replace X1_GSC     With cGSC
   Replace X1_VALID   With cValid

   Replace X1_VAR01   With cVar01

   Replace X1_F3      With cF3
   Replace X1_GRPSXG  With cGrpSxg

   If Fieldpos("X1_PYME") > 0
      If cPyme != Nil
         Replace X1_PYME With cPyme
      Endif
   Endif

   Replace X1_CNT01   With cCnt01
   If cGSC == "C"       // Mult Escolha
      Replace X1_DEF01   With cDef01
      Replace X1_DEFSPA1 With cDefSpa1
      Replace X1_DEFENG1 With cDefEng1

      Replace X1_DEF02   With cDef02
      Replace X1_DEFSPA2 With cDefSpa2
      Replace X1_DEFENG2 With cDefEng2

      Replace X1_DEF03   With cDef03
      Replace X1_DEFSPA3 With cDefSpa3
      Replace X1_DEFENG3 With cDefEng3

      Replace X1_DEF04   With cDef04
      Replace X1_DEFSPA4 With cDefSpa4
      Replace X1_DEFENG4 With cDefEng4

      Replace X1_DEF05   With cDef05
      Replace X1_DEFSPA5 With cDefSpa5
      Replace X1_DEFENG5 With cDefEng5
   Endif

   Replace X1_HELP  With cHelp

   PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

   MsUnlock()
Else

   lPort := ! "?" $ X1_PERGUNT .And. ! Empty(SX1->X1_PERGUNT)
   lSpa  := ! "?" $ X1_PERSPA  .And. ! Empty(SX1->X1_PERSPA)
   lIngl := ! "?" $ X1_PERENG  .And. ! Empty(SX1->X1_PERENG)

   If lPort .Or. lSpa .Or. lIngl
      RecLock("SX1",.F.)
      If lPort 
         SX1->X1_PERGUNT:= Alltrim(SX1->X1_PERGUNT)+" ?"
      EndIf
      If lSpa 
         SX1->X1_PERSPA := Alltrim(SX1->X1_PERSPA) +" ?"
      EndIf
      If lIngl
         SX1->X1_PERENG := Alltrim(SX1->X1_PERENG) +" ?"
      EndIf
      SX1->(MsUnLock())
   EndIf
Endif
// 16/03/2023 - DICIONARIO DE DADOS

RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLIB_DIVERSOSบAutor  ณMicrosiga         บ Data ณ  07/29/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fFolMes( aPerAtu, __Filial, __Processo, __Roteiro, __lShow )

Local aOldAtu := GETAREA()
Local cRet    := ""

DEFAULT aPerAtu    := {}
DEFAULT __Filial   := xFilial("RCH",cFilAnt)
DEFAULT __Processo := "00001"
DEFAULT __Roteiro  := "FOL"
DEFAULT __lShow    := .F.

__Filial := Alltrim(__Filial)
__Filial := If("RCHC" $ cArqTab, xFilial("RCH"), __Filial)

// Valida o Periodo Atual em Aberto
dbSelectArea( "RCH" )
fGetPerAtual( @aPerAtu, __Filial, __Processo, __Roteiro ) // Busca o periodo aberto para trabalho
If Len( aPerAtu ) = 0
   If __lShow
      Aviso("ATENCAO","Nใo Existem Perํodos em Aberto para Este Cแlculo!",{"Sair"})
   EndIf
Else
   cRet := aPerAtu[1,1]
EndIf

RESTAREA( aOldAtu )

Return( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLIB_DIVERSOSบAutor  ณMicrosiga         บ Data ณ  08/05/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fPosSrf( __Filial, __Matricula )

 Local aOldAtu := GETAREA()
 Local aOldSrf := SRF->(GETAREA())
 Local lRet    := .F.
 
 DEFAULT __Filial    := Space(FwGetTamFilial)
 DEFAULT __Matricula := Space(06)

 dbSelectArea( "SRF" )
 dbSetOrder( 1 )
 dbSeek( __Filial + __Matricula )
 Do While !Eof() .And. SRF->(RF_FILIAL + RF_MAT) == __Filial + __Matricula
    If SRF->RF_STATUS == "1"
       lRet := .T.
       Exit
    EndIf
    dbSkip()
 EndDo
 
 RESTAREA( aOldSrf )
 RESTAREA( aOldAtu )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfSelRadio บAutor  ณ Adilson Silva      บ Data ณ 06/09/2017  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Selecao de Opcoes por Radio                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fSelRadio(nRet, cTitJan, cTitBox, cTitRad1, cTitRad2, cTitRad3)

 Local nOpcAux
 Local oRadio
 Local oDlg
 Local oGroup
 Local oFont
 
 DEFAULT cTitRad1 := ""
 DEFAULT cTitRad2 := ""
 DEFAULT cTitRad3 := ""

 nOpcAux := nRet
 nRet    := 0

 DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
 DEFINE MSDIALOG oDlg FROM  094,001 TO 245,280 TITLE OemToAnsi(cTitJan) PIXEL

 @ 005,005 GROUP oGroup TO 055,135 LABEL OemToAnsi(cTitBox) OF oDlg PIXEL
 oGroup:oFont:=oFont

 If !Empty( cTitRad3 )
    @ 020,010 RADIO oRadio VAR nOpcAux ITEMS OemToAnsi(cTitRad1), OemToAnsi(cTitRad2), OemToAnsi(cTitRad3) SIZE 115,010 OF oDlg PIXEL
 Else
    @ 020,010 RADIO oRadio VAR nOpcAux ITEMS OemToAnsi(cTitRad1), OemToAnsi(cTitRad2) SIZE 115,010 OF oDlg PIXEL
 EndIf
 
 DEFINE SBUTTON FROM 60, 070 TYPE 1 ENABLE OF oDlg ACTION ( nRet := nOpcAux, oDlg:End() )
 DEFINE SBUTTON FROM 60, 105 TYPE 2 ENABLE OF oDlg ACTION ( nRet := 0,       oDlg:End() )

 ACTIVATE MSDIALOG oDlg CENTERED

Return( nRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLIB_DIVERSบAutor  ณMicrosiga           บ Data ณ  11/28/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fPosPd( cCodigo, cCusto, cClasse, cItem, cRoteiro )

Local nRet  := 0

DEFAULT cCodigo  := Space( 03 )
DEFAULT cCusto   := Space( 14 )
DEFAULT cClasse  := Space( 09 )
DEFAULT cItem    := Space( 09 )
DEFAULT cRoteiro := "FOL"

If Type( "aPd" ) <> "U" .And. ValType( aPd ) == "A"
   If !Empty( cCodigo ) .And. !Empty( cCusto ) .And. !Empty( cClasse ) .And. !Empty( cItem ) .And. !Empty( cRoteiro )
      nRet := Ascan(aPd,{|x| x[9]<>"D" .And. x[1]==cCodigo})
   EndIf
EndIf

Return( nRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fGeraBkp บ       | Adilson Silva      บ Data ณ 27/03/2018  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realizar Backup de Tabelas (Destino na Pasta \DATA\.       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fGeraBkp( cTabela, lBkp )

Local cPath    := GETMV("NG_PASTBKP",,"\DATA\NGSI\")
Local cNomeArq := ""
Local aCampos  := {}
Local cCpoOrig := ""
Local cCpoDest := ""
Local lProcBkp := .T.
Local nY

// Valida a Pasta dos Backups
U_fValidPath( cPath )

// Cria o Arquivo do Backup
cNomeArq := RetSqlName( cTabela )
lBkp := .F.
If !fCriaTab( cNomeArq, cPath, cTabela, @aCampos )
   Aviso("ATENCAO","Nao foi Possivel Executar o Backup da Tabela " + cTabela + "!",{"Ok"})
   lProcBkp := .F.
EndIf

// Gera o Arquivo de Backup
If lProcBkp
   dbSelectArea( cTabela )
   dbSetOrder( 1 )
   dbGoTop()
   
   Do While !Eof()
        
      dbSelectArea( "ASR" )
      RecLock("ASR",.T.)
       For nY := 1 To Len( aCampos )
           cCpoOrig := cTabela + "->" + aCampos[nY,1]
           cCpoDest := "ASR->" + aCampos[nY,1]
           // Grava o Campo
           &cCpoDest := &cCpoOrig
       Next nY      
      MsUnlock()
       
      dbSelectArea( cTabela )
      dbSkip()
   EndDo
   lBkp := .T.
   Aviso("ATENCAO","Backup da Tabela " + cTabela + " Realizado em " + cPath + " no Servidor!",{"Ok"})
EndIf
// Fecha o Alias Temporario
If Select( "ASR" ) > 0
   ASR->(dbCloseArea())
EndIf

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBKGPEM01  บAutor  ณMicrosiga           บ Data ณ  10/04/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function fCriaTab( cNomeArq, cPath, cAlias, aCampos )

// 16/03/2023 - DICIONARIO DE DADOS
Local cExtens  := If(RealRdd()=="CTREESERVER",".DTC",".DBF")
Local cArquivo := cPath + cAlias + cEmpAnt + "0" + "_" + Alltrim(cUserName) + "_" + Dtos(dDataBase) + StrTran(Time(),":","") + cExtens
Local lRet     := .F.

aCampos := {}

If File( cArquivo )
   If Aviso("ATENCAO","Arquivo de Backup Jแ Existe! Sobrepor?",{"Nao","Sim"}) == 2
      fErase( cArquivo )
   Else
      Return( .F. )
   EndIf
EndIf

dbSelectArea( "SX3" )
dbSetOrder( 1 )
dbSeek( cAlias )
Do While !Eof() .And. SX3->X3_ARQUIVO == cAlias
   If SX3->X3_CONTEXT <> "V"
      Aadd(aCampos,{SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL})
   EndIf   
   
   dbSkip()
EndDo

// Fecha o Alias Temporario
If Select( "ASR" ) > 0
   ASR->(dbCloseArea())
EndIf

If Len(aCampos) > 0
   dbCreate(cArquivo ,aCampos)
   dbUseArea(.T.,,cArquivo ,"ASR" ,.F.)
   lRet := ASR->(Used())
EndIf
// 16/03/2023 - DICIONARIO DE DADOS

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณfTrocaCar      ณ Autor ณ Alceu Pereira    ณ Data ณ10/12/2010ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Troca carecter da string passada como parametro            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ RECIBO                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function fTrocaAcento( cTexto )

 Local aAcento  := {}
 Local aTroca   := {}
 Local cOrig    := ""
 Local cMuda    := ""
 Local cTemp    := ""
 Local nTamTxt  := 0
 Local nLenMuda := 0
 Local nPos
 Local nX
 
 DEFAULT cTexto := ""

 cMuda   := cTexto
 nTamTxt := Len( cTexto )  
 
 If nTamTxt > 0 .And. ValType( cTexto ) == "C"
    // POSICAO   01  02  03  04  05  06  07  08  09  10  11  12  13  14  15  16  17  18  19  20  21
    //aAcento := {"€","ว","","็","","ฤ","ภ","ม","ย","ร","ล","…",""," ","","ฆ","เ","แ","ใ","ไ","ๅ","ษ","ศ","ส","ห","","","่","้","๊","๋","ฬ","อ","ฮ","ฯ","ก","ํ","า","ำ","ิ","ี","ึ","๓","๕","“","”","•","ข","ง","๐","๖","ู","ฺ","Û","Ü","ฃ","๙","๚","๛","ü","ั","๑"}
    //aTroca  := {"C","C","c","c","A","A","A","A","A","A","A","A","a","a","a","a","a","a","a","a","a","E","E","E","E","E","e","e","e","e","e","I","I","I","I","i","i","O","O","O","O","O","o","o","o","o","o","o","o","o","U","U","U","U","u","u","u","u","u","u","N","n"}
    aAcento := {;
                 Chr(199),Chr(231),Chr(196),Chr(197),Chr(224),Chr(229),Chr(225),Chr(228),Chr(170),;
                 Chr(201),Chr(234),Chr(233),Chr(237),Chr(244),Chr(246),Chr(242),Chr(243),Chr(186),;
                 Chr(250),Chr(097),Chr(098),Chr(099),Chr(100),Chr(101),Chr(102),Chr(103),Chr(104),;
                 Chr(105),Chr(106),Chr(107),Chr(108),Chr(109),Chr(110),Chr(111),Chr(112),Chr(113),;
                 Chr(114),Chr(115),Chr(116),Chr(117),Chr(118),Chr(120),Chr(122),Chr(119),Chr(121),;
                 Chr(065),Chr(066),Chr(067),Chr(068),Chr(069),Chr(070),Chr(071),Chr(072),Chr(073),;
                 Chr(074),Chr(075),Chr(076),Chr(077),Chr(078),Chr(079),Chr(080),Chr(081),Chr(082),;
                 Chr(083),Chr(084),Chr(085),Chr(086),Chr(088),Chr(090),Chr(087),Chr(089),Chr(048),;
                 Chr(049),Chr(050),Chr(051),Chr(052),Chr(053),Chr(054),Chr(055),Chr(056),Chr(057),;
                 Chr(038),Chr(195),Chr(212),Chr(211),Chr(205),Chr(193),Chr(192),Chr(218),Chr(220),;
                 Chr(213),Chr(245),Chr(227),Chr(252),Chr(194),Chr(226),Chr(135),Chr(131),Chr(129),;
                 Chr(137);
               }

   aTroca   := {;
                 "C","c","A","A","a","a","a","a","a",;
                 "E","e","e","i","o","o","o","o","o",;
                 "u","a","b","c","d","e","f","g","h",;
                 "i","j","k","l","m","n","o","p","q",;
                 "r","s","t","u","v","x","z","w","y",;
                 "A","B","C","D","E","F","G","H","I",;
                 "J","K","L","M","N","O","P","Q","R",;
                 "S","T","U","V","X","Z","W","Y","0",;
                 "1","2","3","4","5","6","7","8","9",;
                 "E","A","O","O","I","A","A","U","U",;
                 "O","o","a","u","A","a","C","" ,"" ,;
                 "E";
               }

    cTexto := AllTrim( cTexto )
    cTexto := StrTran(StrTran(cTexto,Chr(10),""),Chr(13),"")
    cMuda  := ""
    For nX := 1 To nTamTxt
        cOrig := SubStr( cTexto, nX, 1 )
        cTemp := cOrig
        nLenMuda := Len(cMuda)
        If ( nPos := Ascan(aAcento,{|x| x=cOrig}) ) > 0
           cTemp := aTroca[nPos]
        Else
           If nLenMuda <= 1 .And. cTemp == Space( 01 )
              cTemp := ""
           ElseIf nLenMuda > 1 .And. cTemp == Space( 01 ) .And. SubStr(cMuda,nLenMuda,1) == Space( 01 )
              cTemp := ""
           EndIf     
        EndIf     
        cMuda := cMuda+cTemp
    Next nX
 EndIf
 
 cMuda := PadR(cMuda,nTamTxt)

Return( cMuda )       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfFiltro131บAutor  ณ Adilson Silva      บ Data ณ 26/06/2018  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executar Filtro para Calculo da 1a Parcela do 13o Salario  บฑฑ
ฑฑบ          ณ Necessario Pois a 1a Parcela eh Paga Aleatoriamente.       บฑฑ
ฑฑบ          ณ Utiliza Mnemonicos para Identificar o Arquivo Texto com as บฑฑ
ฑฑบ          ณ Matriculas que Serao Processadas.                          บฑฑ
ฑฑบ          ณ M_FILTCAL -> Executa Filtro nos Calculos da Folha (S/N).   บฑฑ
ฑฑบ          ณ M_FILTARQ -> Pasta e Arquivo do Filtro de Calculo.         บฑฑ
ฑฑบ          ณ Necessario Inicializar Variaveis aFiltroCalc e lAvisaCalc  บฑฑ
ฑฑบ          ณ Utilizando Ponto de Entrada CHKEXEC                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fFiltraCalc()

 Local lUsaFiltro := .F.
 Local cArqFiltro := ""
 Local lExistArq  := .F.
 Local nOpcao     := 0

 If Type( "aFiltroCalc" ) == "U"
    Public aFiltroCalc := {}
    Public lAvisaCalc  := .T.
 EndIf

 lUsaFiltro := Type("M_FILTCAL") <> "U" .And. M_FILTCAL == "S"
 cArqFiltro := If(lUsaFiltro .And. Type("M_FILTARQ") <> "U", Alltrim(M_FILTARQ), "")
 lExistArq  := lUsaFiltro .And. !Empty(cArqFiltro) .And. File( cArqFiltro )
 
 If lUsaFiltro
    If !lExistArq
       If lAvisaCalc
          nOpcao := Aviso("ATENCAO","Arquivo de Filtros do Cแlculo da Folha de Pagamento Nใo Encontrado! Serแ Realizado Cแlculo Integral!",{"Continuar","Sair"})
       EndIf
       lAvisaCalc := .F.
       If nOpcao == 2
          EndCalc()
       EndIf
    Else
       If lAvisaCalc
          nOpcao := Aviso("ATENCAO","Cแlculo Serแ Processado Conforme Filtros do Arquivo " + cArqFiltro + "!",{"Continuar","Sair"})
       EndIf
       lAvisaCalc := .F.
    EndIf
    
    If lExistArq .And. Len( aFiltroCalc ) == 0
       aFiltroCalc := StrToArray( MemoRead(cArqFiltro), cEol )
    EndIf
    
    If lExistArq .And. Ascan(aFiltroCalc,{|x| x==SRA->RA_MAT}) == 0
       NoPrcReg()
    EndIf
 EndIf
 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fHistSr9 บAutor  ณ Adilson Silva      บ Data ณ 30/07/2018  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gravar Historicos de Campos do SRA em Processamentos do    บฑฑ
ฑฑบ          ณ Sistema.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fHistSr9( cCampo , uConteudo , uContAnt, dData, lSobrepor )

 Local aOldAtu := GETAREA()
 Local lExist  := .F.
 
 DEFAULT cCampo    := ""
 DEFAULT uConteudo := ""
 DEFAULT uContAnt  := ""
 DEFAULT dData     := dDataBase
 DEFAULT lSobrepor := .F.
 
 If Empty( cCampo ) .Or. Empty( uConteudo )
    Return
 EndIf
 
 // Garante Que a Data da Alteracao NAO Seja Anterior a Admissao
 dData  := If(SRA->RA_ADMISSA > dData, SRA->RA_ADMISSA, dData)
 cCampo := PadR(cCampo,10)
 
 // Converte Dados da Variavel uConteudo para Caracter
 If ValType( uConteudo ) == "N"        ; uConteudo := Alltrim(Str(uConteudo,12,2))
 ElseIf ValType( uConteudo ) == "D"    ; uConteudo := Dtoc(uConteudo)
 EndIf
 // Converte Dados da Variavel uContAnt para Caracter
 If ValType( uContAnt ) == "N"         ; uContAnt := Alltrim(Str(uContAnt,12,2))
 ElseIf ValType( uContAnt ) == "D"     ; uContAnt := Dtoc(uContAnt)
 EndIf

 dbSelectArea( "SR9" )
 dbSetOrder( 1 )  // R9_FILIAL+R9_MAT+R9_CAMPO+DTOS(R9_DATA)
 
 // Verifica a Existencia de Alteracoes Anteriores
 lExist := dbSeek( SRA->(RA_FILIAL + RA_MAT) + cCampo )
 
 // Grava Conteudo Anterior Caso Nao Exista
 If !lExist
    RecLock("SR9",.T.)
     SR9->R9_FILIAL := SRA->RA_FILIAL
     SR9->R9_MAT    := SRA->RA_MAT
     SR9->R9_DATA   := SRA->RA_ADMISSA
     SR9->R9_CAMPO  := cCampo
     SR9->R9_DESC   := uContAnt
    MsUnlock()
 EndIf
 
 // Grava Conteudo Atual
 lExist := dbSeek( SRA->(RA_FILIAL + RA_MAT) + cCampo +Dtos(dData) )
 If ( lExist .And. !lSobrepor ) .Or. !lExist
    RecLock("SR9",.T.)
 Else
    RecLock("SR9",.F.)
 EndIf
  SR9->R9_FILIAL := SRA->RA_FILIAL
  SR9->R9_MAT    := SRA->RA_MAT
  SR9->R9_DATA   := dData
  SR9->R9_CAMPO  := cCampo
  SR9->R9_DESC   := uConteudo
 MsUnlock()

 RESTAREA( aOldAtu )
 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณfAcProfileบAutor  ณ Adilson Silva      บ Data ณ 12/08/2018   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออออนฑฑ
ฑฑบDesc.     ณ Controle para Excluir Registros do Profile do Protheus.     บฑฑ
ฑฑบ          ณ Alguns Registros tipo GETDADOS Estao Gerando Erros de       บฑฑ
ฑฑบ          ณ Processamento (P_TYPE com Instrucoes Invalidas-"{|x| U_VT0" บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                        บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fAcProfile()

 Local cNome := PadR(__cUserId,15)
 Local cProg := PadR(FunName(),10)
 Local cTask := PadR("GETDADOS",10)

 If Select( "ProfAlias" ) > 0
    dbSelectArea( "ProfAlias" )
    dbSetOrder( 1 )
    dbSeek( cNome + cProg + cTask )
    Do While !Eof() .And. ProfAlias->(P_NAME + P_PROG + P_TASK) == cNome + cProg + cTask
       RecLock("ProfAlias",.F.)
        dbDelete()
       MsUnlock()
       dbSkip()
    EndDo
 EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfTamCusto บAutor  ณ Adilson Silva      บ Data ณ 06/03/2014  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o Tamanho dos Campos Conforme Parametro.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fTamCampo( cCampo )
DEFAULT cCampo := "@@@@"
Return( GetSx3Cache(cCampo,"X3_TAMANHO") )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fLoadIni บAutor  ณ Adilson Silva      บ Data ณ 01/04/2019  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carga do Conteudo de Arquivos de Configuracao INI.         บฑฑ
ฑฑบ          ณ (Apenas Para Conteudo X=Y).                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fLoadIni( cArquivo, nTipo, cTxt )

 Local cTexto  := ""
 Local aTemp1  := []
 Local aTemp2  := {}
 Local cTemp1  := ""
 Local cTemp2  := ""
 Local nPos, nX
 
 DEFAULT cArquivo := ""
 DEFAULT nTipo    := 0
 DEFAULT cTxt     := ""

 If File(cArquivo)
    If nTipo == 1
       cTexto := MemoRead( cArquivo )
       aTemp1 := StrToArray( cTexto, cEol )
       For nX := 1 To Len( aTemp1 )
           If ( nPos := At("=",aTemp1[nX]) ) == 0
              aTemp1[nX] += "="
              nPos := At("=",aTemp1[nX])
           EndIf
           cTemp1 := SubStr(aTemp1[nX],1,nPos-1)
           cTemp2 := SubStr(aTemp1[nX],nPos+1,Len(aTemp1[nX])-nPos)
           Aadd(aTemp2,{cTemp1,cTemp2})
       Next nX
    ElseIf nTipo == 2
       MemoWrite(cArquivo,cTxt)
    EndIf
 EndIf

Return( Aclone(aTemp2) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPDERSRD  บAutor  ณMicrosiga           บ Data ณ  07/08/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
/*
User Function fMed2Excel()()

Local aOldAtu    := GETAREA()
Local cTitulo    := "Integrando Arquivo de Medias"
Local bIntegra   := { || MsgMeter( {|oMeter,oText,oDlg,lEnd| U_fMakeXml(aXmlCabec, aXmlDetail, .T., , , oMeter, oText, oDlg, @lEnd) },"Integrando Planilha ao Excel...",cTitulo,.T.)}
Local nCampos    := 0
Local aCampos    := {}
Local aXmlCabec  := {}
Local aXmlDetail := {}
Local nLen       := 0
Local cMask      := ""
Local nPos1      := 0
Local nPos2      := 0
Local nX

If Select( cTBLXMED ) > 0
   dbSelectArea( cTBLXMED )
   dbSetOrder( 1 )
   nCampos := fCount()

   // Carrega o Cabecalho do Excel
   For nX := 1 To nCampos
       Aadd(aCampos,Field(nX))
   Next nX

   dbGoTop()
   Do While !Eof()
      nPos1 := Ascan(aXmlCabec,{|x| x[1]
      
      Aadd(aXmlDetail,{})
      nLen := Len(aXmlDetail)
      For nX := 1 To nCampos
          Aadd(aXmlDetail[nLen],&(Field(nX)))
      Next nX
      dbSkip()
   EndDo
   If Len(aXmlDetail) > 0
      Eval( bIntegra )
   EndIf
EndIf

RESTAREA( aOldAtu )

Return
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfLinhasHdlบAutor  ณ Adilson Silva      บ Data ณ 25/09/2019  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Determina a Quantidade de Linhas Existentes em Um Arquivo  บฑฑ
ฑฑบ          ณ Texto.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ 
*/

User Function fLinhasHdl(nHdl,nTamRegs,cFLinha)

Local nTamFile   := fSeek( nHdl, 0, 2 )
Local nPasso     := 1
Local cBuffer    := ""
Local nTamBuffer := 65000
Local nTamLinha  := 0
Local lChkContr  := .T.
Local nRet       := 0

DEFAULT cFLinha := cEol

fSeek( nHdl, 0, 0 )
Do While nPasso < nTamFile
   cBuffer := Space( nTamBuffer )
   fRead( nHdl, @cBuffer, nTamBuffer )
   cBuffer := Alltrim(cBuffer)

   // Verifica o Delimitador da Linha
   If lChkContr
      If At(cFLinha,cBuffer) <= 0
         cFLinha := Chr(13)
         If At(cFLinha,cBuffer) <= 0
            cFLinha := Chr(10)
         EndIf
      EndIf
      lChkContr := .F.
   EndIf

   Do While .T.
      If ( nPos := At(cFLinha,cBuffer) ) > 0
         cBuffer   := SubStr(cBuffer,nPos+Len(cFLinha),Len(cBuffer)-nPos)
         nTamLinha := If(nPos+Len(cEol)-1 > nTamLinha, nPos+Len(cEol)-1, nTamLinha)
         nRet++
      Else
         Exit
      EndIf
   EndDo
   nPasso += nTamBuffer
EndDo
nTamRegs := nTamLinha   // + Len(cFLinha)

Return( nRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAvisoTimerบAutor  ณPaulo Carnelossi    บ Data ณ  18/12/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCopia da funcao aviso() (matxfuna.prx) acrescentando timer  บฑฑ
ฑฑบ          ณpara nao ficar parado na tela de bloqueio do PCO            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function fAviso(cCaption,cMensagem,aBotoes,nSize,cCaption2,nRotAutDefault,cBitmap,nTime,nOpcTimer)
 
Local cMsgButton := ""
Local nLinha     := 0
Local nY         := 0
Local nX         := 0
Local aSize      := { {134,304,35,155,35,113,51}, ; // Tamanho 1
                      {134,450,35,155,35,185,51}, ; // Tamanho 2
                      {227,450,35,210,65,185,99}  } // Tamanho 3
Local oGet
Local oTimer

Private oDlgAviso
Private nOpcAviso := 0

DEFAULT nTime     := 0
DEFAULT nOpcTimer    := 1
 
cCaption2 := Iif(cCaption2 == Nil, cCaption, cCaption2)
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Quando for rotina automatica, envia o aviso ao Log.          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Type('lMsHelpAuto') == 'U'
   lMsHelpAuto := .F.
EndIf
 
If !lMsHelpAuto
   If nSize == Nil
      // Verifica o numero de botoes Max. 5 e o tamanho da Msg
      If  Len(aBotoes) > 3
          If Len(cMensagem) > 286
             nSize := 3
          Else
             nSize := 2
          EndIf
      Else
         If Len(cMensagem) > 170 .And. Len(cMensagem) < 250
            nSize := 2
         ElseIf Len(cMensagem) >= 250
            nSize := 3
         Else
            nSize := 1
         EndIf
      EndIf
   EndIf

   If nSize <= 3
      nLinha := nSize
   Else
      nLinha := 3
   EndIf

   DEFINE MSDIALOG oDlgAviso FROM 0,0 TO aSize[nLinha][1],aSize[nLinha][2] TITLE cCaption Of oMainWnd PIXEL
   DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
   @ 00,00 BITMAP RESNAME "LOGIN" oF oDlgAviso SIZE aSize[nSize][3],aSize[nSize][4] NOBORDER WHEN .F. PIXEL
   @ 11,35 TO 13,400 LABEL '' OF oDlgAviso PIXEL
   If cBitmap <> Nil
      @ 02,37 BITMAP RESNAME cBitmap oF oDlgAviso SIZE 18,18 NOBORDER WHEN .F. PIXEL
      @ 03,50 SAY cCaption2 Of oDlgAviso PIXEL SIZE 130 ,09 FONT oBold 
   Else
      @ 03,37 SAY cCaption2 Of oDlgAviso PIXEL SIZE 130 ,09 FONT oBold 
   EndIf
   If nSize <= 3
      @ 16,38 SAY cMensagem Of oDlgAviso PIXEL SIZE aSize[nLinha][6],aSize[nLinha][5]
   Else
      @ 16,38 GET oGet VAR cMensagem Of oDlgAviso PIXEL SIZE aSize[nLinha][6],aSize[nLinha][5] READONLY MEMO
   EndIf
   If Len(aBotoes) > 1
      TButton():New(1000,1000," ",oDlgAviso,{||Nil},32,10,,oDlgAviso:oFont,.F.,.T.,.F.,,.F.,,,.F.)
   EndIf

   nY := (aSize[nLinha][2]/2)-36
   For nX:=1 to Len(aBotoes)
       cAction:="{||nOpcAviso:="+Str(Len(aBotoes)-nX+1)+",oDlgAviso:End()}"
       bAction:=&(cAction)
       cMsgButton:= OemToAnsi(AllTrim(aBotoes[Len(aBotoes)-nX+1]))
       cMsgButton:= IF( ( "&" $ SubStr( cMsgButton , 1 , 1 ) ) , cMsgButton , ( "&"+cMsgButton ) )
       TButton():New(aSize[nLinha][7],nY,cMsgButton, oDlgAviso,bAction,32,10,,oDlgAviso:oFont,.F.,.T.,.F.,,.F.,,,.F.)
       nY -= 35
   Next nX

   //Timer para fechar tela aviso na tela de bloqueio do PCO
   If nTime > 0
      oTimer:= TTimer():New(nTime,{|| (nOpcAviso := nOpcTimer, oDlgAviso:End()) },oDlgAviso)
      oTimer:Activate()
   EndIf
 
   ACTIVATE MSDIALOG oDlgAviso CENTERED
Else
   If ValType(nRotAutDefault) == "N" .And. nRotAutDefault <= Len(aBotoes)
      cMensagem += " " + aBotoes[nRotAutDefault]
      nOpcAviso := nRotAutDefault
   EndIf 
   ConOut(Repl("*",40))
   ConOut(cCaption)
   ConOut(cMensagem)
   ConOut(Repl("*",40))
   AutoGrLog(cCaption)
   AutoGrLog(cMensagem)
EndIf
 
Return(nOpcAviso)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fIsDir   บAutor  ณ Adilson Silva      บ Data ณ 25/09/2019  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Determina a Quantidade de Linhas Existentes em Um Arquivo  บฑฑ
ฑฑบ          ณ Texto.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ 
*/

User Function fIsDir(cCaminho)

Local lIsDir := .F.
Local aOpc   := {0,2,3}  //{0,1,2}
Local nX

//If cReleaseRpo == "12.1.025" .And. Ctod(cRhLibExp) >= Ctod("27/04/2020")
//   aOpc := {0,2,3}
//EndIf

If !Empty(cCaminho) .And. !("\\"$cCaminho)
   For nX := 1 To Len(aOpc)
       cCaminho := Alltrim(cCaminho)
       If Right(cCaminho,1) == "\"
          cCaminho := SubStr(cCaminho,1,len(cCaminho)-1)
       EndIf
       lIsDir := Ascan(Directory(cCaminho,"D",aOpc[nX]),{ |Vetor| "D" $ Vetor[5] }) > 0
       If !lIsDir
          cCaminho += "\"
          lIsDir := Len( Directory(cCaminho+"*.*","D",aOpc[nX]) ) > 0
       EndIf
       If lIsDir
          Exit
       EndIf
   Next nX
EndIf

Return( lIsDir )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfSizeMatricบAutor  ณ Adilson Silva     บ Data ณ 10/01/2020  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o Tamanho dos Campos da Matricula dos Funcionarios บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ 
*/

User Function fSizeMatric()
Return( TamSX3("RA_MAT")[1] )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfParseSQL บAutor  ณ Adilson Silva      บ Data ณ 14/01/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Converte Filtro ADVPL em String SQL.                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fParseSQL(cFilAdv) 

Local cTemp := ""
Local nPos  := 0
Local lAbre := .F.
Local nX

cFilAdv := Upper(Alltrim(cFilAdv))

cFilAdv := StrTran(cFilAdv, ".AND."   , " AND "   )
cFilAdv := StrTran(cFilAdv, ".OR."    , " OR "    )
cFilAdv := StrTran(cFilAdv, "=="      , " = "     )
cFilAdv := StrTran(cFilAdv, "!="      , "<>"      )
cFilAdv := StrTran(cFilAdv, '"'       , "'"       )
cFilAdv := StrTran(cFilAdv, "ALLTRIM" , " "       )
cFilAdv := StrTran(cFilAdv, '!$'      , " NOT IN ")
cFilAdv := StrTran(cFilAdv, '$'       , " IN "    )
cFilAdv := StrTran(cFilAdv, "DTOS"    , ""        )
cFilAdv := StrTran(cFilAdv, "->"      , "."       )
cFilAdv := StrTran(cFilAdv, "TRIM"    , " "       )
cFilAdv := StrTran(cFilAdv, '!'       , " NOT "   )

// Tratamento Para Quando Houver a Clausula IN
If " IN " $ cFilAdv
   cFilAdv := StrTran(StrTran(StrTran(cFilAdv,",", "','"),"/", "','"),"-", "','")
   For nX := 1 To Len(cFilAdv)
       cTemp += SubStr(cFilAdv,nX,1)
       If SubStr(cFilAdv,nX,4) == " IN "
          nPos := nX+3
       EndIf
       If nPos > 0 .And. nX == nPos
          cTemp += "("
          lAbre := .T.
       EndIf
       If lAbre .And. SubStr(cFilAdv,nX,2) $ "')#' "   // SubStr(cFilAdv,nX,1) == ")"
          cTemp += ")"
          lAbre := .F.
          nPos  := 0
       EndIf
   Next nX
   If lAbre
      cTemp += ")"
   EndIf
   cFilAdv := cTemp
EndIf
cFilAdv := "(" + cFilAdv + ")"

Return(cFilAdv) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfQueryVldFilบAutor  ณ Adilson Silva    บ Data ณ 05/03/2020  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Expressao IN para SQL das Filiais Liberadas para   บฑฑ
ฑฑบ          ณ Processamento Conforme Permissao dos Usuarios (fValidFil). บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fQueryVldFil()

Local cVldFil := fValidFil()
Local cRet    := "'" + cFilAnt + "'"
Local nTamFil := FWSizeFilial()

cVldFil := StrTran(StrTran(cVldFil," ",""),"/","")

If !Empty( cVldFil)
   cRet := U_fSqlIN(cVldFil,nTamFil)
EndIf

Return( cRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLIB_DIVERSOSบAutor  ณMicrosiga         บ Data ณ 11/03/2020  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se o Caracter eh Numero.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function IsNumber(cDigito)

Local lRet := .T.
Local nLen := Len(cDigito)
Local nX

If nLen = 0
   lRet := .F.
Else
   For nX := 1 To nLen
       If !(SubStr(cDigito,nX,1) $ "1234567890")
          lRet := .F.
          Exit
       EndIf
   Next nX
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfVldEmpresa บAutor  ณ Adilson Silva    บ Data ณ 03/04/2020  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica o Acesso as Rotinas Customizadas Conforme a       บฑฑ
ฑฑบ          ณ Empresa.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fVldEmpresa( cCodigo )

 Local lRet := .T.

 DEFAULT cCodigo := ""

 If !(Left(cFilAnt,3) $ cCodigo)
    Aviso("ATENCAO","Rotina Nใo Configurada para Esta Empresa!",{"Sair"})
    lRet := .F.
 EndIf
 
Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfMakeXml97บAutor  ณ Adilson Silva      บ Data ณ 10/03/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao de Planilha para Integracao com Excel no Formato   บฑฑ
ฑฑบ          ณ XML (Permite Gerar Abas Diversas).                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fMkXml97( aXmlCab,       ;
                        aXmlDet,       ;
                        lAlltrim,      ;
                        cNomeArq,      ;
                        aXmlCab2,      ;
                        oMeter,        ;
                        oText,         ;
                        oDlg,          ;
                        lEnd,          ;
                        lJob,          ;
                        aEmail,        ;
                        cPath          )  

 Local nMeter    := 0
 Local lMeter    := !(oMeter == Nil)
 Local aAnexos   := {}
 Local cArqSrv   := ""
 Local cCelCab   := GETMV("NG_CORCAB3",,"#FFFFC0")
 Local cCelGet   := GETMV("NG_CORDADO",,"#FFFFFF")
 Local cCelCab2  := ""
 Local nOpcao    := 0
 Local nContad   := 0
 Local aEstCab   := {}
 Local aEstDad   := {}
 Local nStyles   := 0
 Local cStyles   := ""
 Local nX, nY, nZ
 Local cLin, cTemp
 Local nHdl

 Private cMailConta  := GETMV( "MV_EMCONTA" )
 Private cMailServer := GETMV( "MV_RELSERV" )
 Private cMailSenha  := GETMV( "MV_EMSENHA" )
 Private cSubject    := ""
 Private cMensagem   := ""
 Private cEMail      := ""
 Private lText       := .F.

 DEFAULT aXmlCab2 := {}
 DEFAULT lAlltrim := .T.
 DEFAULT cPath    := GetTempPath()
 DEFAULT cNomeArq := CriaTrab(,.F.) + ".xml"
 DEFAULT lJob     := .F.
 DEFAULT aEmail   := {}

 If Len(aXmlCab) = 0 .Or. Len(aXmlDet) = 0
    Return
 EndIf

 If Type( "nVerExcel" ) == "U"
     Public nVerExcel := 0
 EndIf

 If Len(aEmail) > 0
    cSubject  := aEmail[01]   // 1=Subject
    cMensagem := aEmail[02] // 2=cHtml
    cEMail    := aEmail[03]   // 3=cMailTo
    lText     := .F.
 EndIf    

 cNomeArq := Upper(Alltrim(cNomeArq))
 cNomeArq := If(Right(cNomeArq,4) <> ".XML", cNomeArq+".XML",cNomeArq)
 cPath    := Upper(Alltrim(cPath))
 cPath    := cPath + If(Right(cPath,1) <> "\","\","")
 cArqSrv  := cNomeArq
 cNomeArq := cPath + cNomeArq
 
 // Cria o Arquivo Temporario
 Do While .T.
    nHdl := fCreate( cNomeArq )
    If nHdl == -1
       If lJob
          Return
       Else
          If Aviso("ATENCAO","Nใo foi possํvel criar o arquivo temporแrio para integrar com o Excel",{"Tentar Novamente","Sair"}) == 2
             Return
          EndIf
       EndIf
    Else
       Exit
    EndIf
 EndDo
 
 // Monta as Instrucoes Basicas do XML
 cLin := '<?xml version="1.0"?>' + cEol
 cLin += '<?mso-application progid="Excel.Sheet"?>' + cEol
 cLin += '<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet"' + cEol
 cLin += ' xmlns:o="urn:schemas-microsoft-com:office:office"' + cEol
 cLin += ' xmlns:x="urn:schemas-microsoft-com:office:excel"' + cEol
 cLin += ' xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet"' + cEol
 cLin += ' xmlns:html="http://www.w3.org/TR/REC-html40">' + cEol
 cLin += ' <DocumentProperties xmlns="urn:schemas-microsoft-com:office:office">' + cEol
 cLin += '  <Author>NGSi</Author>' + cEol
 cLin += '  <LastAuthor>NGSi</LastAuthor>' + cEol
 cLin += '  <Created>2020-03-09</Created>' + cEol
 cLin += '  <LastSaved>2020-03-09</LastSaved>' + cEol
 cLin += '  <Version>16.00</Version>' + cEol
 cLin += ' </DocumentProperties>' + cEol
 // Monta os Estilos das Celulas
 cLin += ' <Styles>' + cEol
 cLin += '  <Style ss:ID="Default" ss:Name="Normal">' + cEol
 cLin += '   <Alignment ss:Vertical="Bottom"/>' + cEol
 cLin += '   <Borders/>' + cEol
 cLin += '   <Font ss:FontName="Calibri" x:Family="Swiss" ss:Size="11" ss:Color="#000000"/>' + cEol
 cLin += '   <Interior/>' + cEol
 cLin += '   <NumberFormat/>' + cEol
 cLin += '   <Protection/>' + cEol
 cLin += '  </Style>' + cEol
 For nX := 1 To Len(aXmlCab)
     If nX > Len(aXmlDet)
        Loop
     EndIf
     Aadd(aEstCab,{})
     Aadd(aEstDad,{})
     For nY := 1 To Len(aXmlCab[nX,2])
         // Estilos do Cabecalho da Planilha
         cStyles := "s" + ((nStyles++),StrZero(nStyles,3))
         cCelCab2 := If(Len(aXmlCabec[nX,2][nY]) > 1 .And. !Empty(aXmlCabec[nX,2][nY,2]), aXmlCabec[nX,2][nY,2], cCelCab)
         cLin += '   <Style ss:ID="' + cStyles + '">' + cEol
         cLin += '    <Font ss:FontName="Calibri" x:Family="Swiss" ss:Size="11" ss:Color="#FF0000" ss:Bold="1"/>' + cEol
         cLin += '    <Interior ss:Color="' + cCelCab2 + '" ss:Pattern="Solid"/>' + cEol
         If ValType(aXmlDet[nX,2][1,nY]) == "D"
            cLin += '    <NumberFormat ss:Format="Short Date"/>' + cEol
         ElseIf ValType(aXmlDet[nX,2][1,nY]) == "N"
            cLin += '    <NumberFormat ss:Format="Standard"/>' + cEol
         EndIf
         cLin += '   </Style>' + cEol
         Aadd(aEstCab[nX],cStyles)
         // Estilos do Corpo da Planilha
         cStyles := StrTran(cStyles,"s","u")
         cLin += '   <Style ss:ID="' + cStyles + '">' + cEol
         cLin += '    <Font ss:FontName="Calibri" x:Family="Swiss" ss:Size="11" ss:Color="#000000"/>' + cEol
         cLin += '    <Interior ss:Color="' + cCelGet + '" ss:Pattern="Solid"/>' + cEol
         If ValType(aXmlDet[nX,2][1,nY]) == "D"
            cLin += '    <NumberFormat ss:Format="Short Date"/>' + cEol
         ElseIf ValType(aXmlDet[nX,2][1,nY]) == "N"
            cLin += '    <NumberFormat ss:Format="Standard"/>' + cEol
         EndIf
         cLin += '   </Style>' + cEol
         Aadd(aEstDad[nX],cStyles)
     Next nX
 Next nX
 cLin += ' </Styles>' + cEol
 // Monta os Dados da Planilha
 If lMeter
    oMeter:nTotal := Len( aXmlDet )    //
 EndIf
 For nX := 1 To Len(aXmlDet)
     If lMeter
        nMeter++
        bBlock := {|| oMeter:Set(nMeter), SysRefresh() }
       Eval(bBlock)
     EndIf
     
     cLin += ' <Worksheet ss:Name="' + aXmlCab[nX,1] + '">' + cEol
     cLin += '  <Table ss:ExpandedColumnCount="99999" ss:ExpandedRowCount="99999" x:FullColumns="1" x:FullRows="1" ss:DefaultRowHeight="15">' + cEol
     cLin += '   <Column ss:Width="58.5" ss:Span="4"/>' + cEol
     cLin += '   <Column ss:Index="6" ss:Width="56.25"/>' + cEol
     // Monta o Cabecalho
     cLin += '   <Row ss:AutoFitHeight="0">' + cEol
     For nY := 1 To Len(aXmlCab[nX,2])
         cLin += '    <Cell ss:StyleID="' + aEstCab[nX,nY] + '"><Data ss:Type="String">' + aXmlCab[nX,2][nY,1] + '</Data></Cell>' + cEol
     Next nY
     cLin += '   </Row>' + cEol
     For nY := 1 To Len(aXmlDet[nX,2])
         cLin += '   <Row ss:AutoFitHeight="0">' + cEol
         For nZ := 1 To Len(aXmlDet[nX,2][nY])
             cTemp := ""
             If ValType(aXmlDet[nX,2][nY,nZ]) == "D"
                cTemp := If(!Empty(aXmlDet[nX,2][nY,nZ]),Dtoc( aXmlDet[nX,2][nY,nZ] ),"")
             ElseIf ValType(aXmlDet[nX,2][nY,nZ]) == "N"
                //cTemp := Str( aXmlDet[nX,2][nY,nZ],12,4 )
                cTemp := Transform( aXmlDet[nX,2][nY,nZ],'@E 999999999.9999')
             Else
                cTemp := aXmlDet[nX,2][nY,nZ]
             EndIf
             // Retira os Espacos em Branco
             If lAlltrim
                cTemp := Alltrim(cTemp)
             EndIf
             cLin += '    <Cell ss:StyleID="' + aEstDad[nX,nZ] + '"><Data ss:Type="String">' + cTemp + '</Data></Cell>' + cEol
         Next nZ
         cLin += '   </Row>' + cEol
     Next nY
     cLin += ' </Table>' + cEol
     cLin += '  <WorksheetOptions xmlns="urn:schemas-microsoft-com:office:excel">' + cEol
     cLin += '   <PageSetup>' + cEol
     cLin += '    <Header x:Margin="0.31496062000000002"/>' + cEol
     cLin += '    <Footer x:Margin="0.31496062000000002"/>' + cEol
     cLin += '    <PageMargins x:Bottom="0.78740157499999996" x:Left="0.511811024" x:Right="0.511811024" x:Top="0.78740157499999996"/>' + cEol
     cLin += '   </PageSetup>' + cEol
     //cLin += '   <Unsynced/>' + cEol
     cLin += '   <Print>' + cEol
     cLin += '    <ValidPrinterInfo/>' + cEol
     cLin += '    <PaperSizeIndex>9</PaperSizeIndex>' + cEol
     cLin += '    <HorizontalResolution>600</HorizontalResolution>' + cEol
     cLin += '    <VerticalResolution>600</VerticalResolution>' + cEol
     cLin += '   </Print>' + cEol
     //cLin += '   <Panes>' + cEol
     //cLin += '    <Pane>' + cEol
     //cLin += '     <Number>0</Number>' + cEol
     //cLin += '     <ActiveRow>0</ActiveRow>' + cEol
     //cLin += '     <ActiveCol>0</ActiveCol>' + cEol
     //cLin += '    </Pane>' + cEol
     //cLin += '   </Panes>' + cEol
     cLin += '    <Selected/>' + cEol
     cLin += '   <ProtectObjects>False</ProtectObjects>' + cEol
     cLin += '   <ProtectScenarios>False</ProtectScenarios>' + cEol
     cLin += '  </WorksheetOptions>' + cEol
     cLin += ' </Worksheet>' + cEol
 Next nX
 cLin += ' </Workbook>' + cEol
 fWrite(nHdl,cLin,Len(cLin))
 fClose( nHdl )

 // Envia Planilha por Email
 If !Empty( cEMail )
    CpyT2S( cNomeArq, "\DATA\", .T. )
    If File( "\DATA\"+cArqSrv )
       Aadd( aAnexos, "\DATA\"+cArqSrv )
    EndIf
    
    If U_fEnvMail( cSubject, cMensagem, cEMail, aAnexos, lText )
       Conout( "["+Dtoc(dDataBase)+" "+Time()+"] " + "Enviado Email para " + cEMail )
    Else
       Conout( "["+Dtoc(dDataBase)+" "+Time()+"] " + "Email Nao Enviado. " + cEMail)
    EndIf
    fErase( "\DATA\"+cArqSrv )
 EndIf
 
 If !lJob .And. !ApOleClient( 'MsExcel' )
    Do While !ApOleClient( 'MsExcel' )
       nOpcao := Aviso("ATENCAO","MsExcel Nใo Instalado! Abrir no Bloco de Notas?",{"Sim","Nao","Tentar Novamente"})
       nContad++
       If nOpcao == 1
          WinExec("notepad.exe "+cNomeArq)
          Return
       ElseIf nOpcao == 2
          Return
       EndIf
       If nContad < 2
          Exit
       EndIf
    EndDo
 EndIf
  
 // Abre o Excel com o Arquivo Gerado
 If !lJob
    oExcelApp := MsExcel():New()
    oExcelApp:WorkBooks:Open( cNomeArq ) // Abre uma planilha
    oExcelApp:SetVisible(.T.)
    oExcelApp:Destroy()
 EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLCGPER11  บAutor  ณMicrosiga           บ Data ณ  07/06/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fHistSal(cFil,cMat,dIni,dFim,aHist,aTrf)

Local aOldAtu  := GETAREA()
Local aOldSr3  := SR3->(GETAREA())
Local aOldSr7  := SR7->(GETAREA())
Local aOldSra  := SRA->(GETAREA())
Local nRaRecno := SRA->(Recno())
Local aChave   := {}
Local nX

DEFAULT cFil  := SRA->RA_FILIAL
DEFAULT cMat  := SRA->RA_MAT
DEFAULT dIni  := dDataBase
DEFAULT dFim  := dDataBase
DEFAULT aHist := {}
DEFAULT aTrf  := {}

// Reinicia a Variavel de Retorno
aHist := {}

SR3->(dbSetOrder( 1 ))  // R3_FILIAL+R3_MAT+DTOS(R3_DATA)+R3_TIPO+R3_PD
SR7->(dbSetOrder( 1 ))  // R7_FILIAL+R7_MAT+DTOS(R7_DATA)+R7_TIPO

For nX := 1 To Len(aTrf)
    // Inclui a Filial e Matricula De
    If Ascan(aChave,{|x| x[1]==aTrf[nX,08] .And. x[2]==aTrf[nX,09]}) = 0
       Aadd(aChave,{aTrf[nX,08], aTrf[nX,09]})
    EndIf
    // Inclui a Filial e Matricula Para
    If Ascan(aChave,{|x| x[1]==aTrf[nX,10] .And. x[2]==aTrf[nX,11]}) = 0
       Aadd(aChave,{aTrf[nX,10], aTrf[nX,11]})
    EndIf
Next nX
If Len(aChave) = 0
   Aadd(aChave,{cFil, cMat})
EndIf

For nX := 1 To Len(aChave)
    cFil := aChave[nX,1]
    cMat := aChave[nX,2]
    // Posiciona o Funcionario
    SRA->(dbSeek( cFil + cMat ))
    dbSelectArea( "SR3" )
    dbSeek( cFil + cMat )
    Do While !Eof() .And. SR3->(R3_FILIAL + R3_MAT) == cFil + cMat
       If ( SR3->R3_DATA < dIni .Or. SR3->R3_DATA > dFim ) .Or. ;
          ( !(SR3->R3_PD $ "000/001") )
          dbSkip()
          Loop
       EndIf
   
       dbSelectArea( "SR7" )
       dbSeek( SR3->(R3_FILIAL + R3_MAT + Dtos(R3_DATA) + R3_TIPO) )
       Do While !Eof() .And. SR7->(R7_FILIAL + R7_MAT + Dtos(R7_DATA) + R7_TIPO) == SR3->(R3_FILIAL + R3_MAT + Dtos(R3_DATA) + R3_TIPO)
          Aadd(aHist,{SR3->R3_DATA,    ;  // 01 - Data da Ocorrencia
                      SR3->R3_VALOR,   ;  // 02 - Valor do Salario
                      SR7->R7_FUNCAO,  ;  // 03 - Codigo da Funcao
                      SR7->R7_TIPOPGT, ;  // 04 - Tipo do Pagamento
                      SR7->R7_CATFUNC, ;  // 05 - Categoria
                      Ctod("")}        )  // 06 - Data Ate (Ocorrencia)
          dbSkip()
       EndDo

       dbSelectArea( "SR3" )
       dbSkip()
    EndDo
Next nX

// Restaura Posicao do Funcionario
SRA->(dbGoTo( nRaRecno ))

// Utiliza os Dados do Cadastro Caso Nao Tenha Historico
If Empty(aHist)
   Aadd(aHist,{SRA->RA_ADMISSA, ;  // 01 - Data da Ocorrencia
               SRA->RA_SALARIO, ;  // 02 - Valor do Salario
               SRA->RA_CODFUNC, ;  // 03 - Codigo da Funcao
               SRA->RA_TIPOPGT, ;  // 04 - Tipo do Pagamento
               SRA->RA_CATFUNC, ;  // 05 - Categoria
               Ctod("")}        )  // 06 - Data Ate (Ocorrencia)
EndIf

// Preenche a Data Final do Periodo de Vigencia do Registro
For nX := 1 To Len(aHist)
    If nX == Len(aHist)
       aHist[nX,6] := U_fDtUltDia(dDataBase)
    Else
       aHist[nX,6] := aHist[nX+1,1]-1
    EndIf
Next nX

RESTAREA( aOldSra )
RESTAREA( aOldSr7 )
RESTAREA( aOldSr3 )
RESTAREA( aOldAtu )

Return( aHist )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRDGPEA01  บAutor  ณMicrosiga           บ Data ณ  04/10/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fShowCpo(cCampo)

Local aOldAtu := GETAREA()
Local aOldSx3 := SX3->(GETAREA())
Local cAlias  := ""
Local uRet    := Nil

DEFAULT cCampo := ""

If !Empty(cCampo)
   cAlias := U_fDetTabela( cCampo )
   If cNivel >= GetSx3Cache("RA_CC","X3_NIVEL")
      uRet := (cAlias)->&(cCampo)
   EndIf
EndIf

RESTAREA( aOldSx3 )
RESTAREA( aOldAtu )

Return( uRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLIB_DIVER บAutor  ณMicrosiga           บ Data ณ  09/09/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fRetAfast(dDtIni,dDtFim,cTpAfas,aAfast,nDiasAf,nAvos,nAvosAf,dDtLim,cCodAfa,cTpCalc,cAfaNao,lPrcSus)

Local aOldAtu  := GETAREA()
Local aDetAfa  := {}
Local dIniAfa  := Ctod("")
Local dFimAfa  := Ctod("")
Local cPerIni  := ""
Local cPerFim  := ""
Local dTmpIni  := Ctod("")
Local dTmpFim  := Ctod("")
Local dAuxIni  := Ctod("")
Local dAuxFim  := Ctod("")
Local nDiaIni  := ""
Local nDiaFim  := ""
Local nDTrab   := 0
Local nDAfas   := 0
Local nDAfAnt  := 0
Local nDAfEmp  := 0
Local lProcAf  := .T.
Local lCalc13o := .F.
Local lCalcFer := .F.
Local cContAfa := ""
Local lDedAvos := .F.
Local nDiasSus := 0
Local nAcumSus := 0
Local lCongFer := .F.
Local dFimTemp := Ctod("")
Local lCalProv := IsInCallStack("GPEA070")
Local dSvDtIni := dDtIni
Local dSvDtFim := dDtFim
Local nDPerAnt := 0
Local nDEmpAnt := 0
Local nDPerAcu := 0
Local nAcuTemp := 0
Local lCFolha  := .F.
Local nPos     := 0
Local nX, nY

DEFAULT dDtIni  := dDataBase
DEFAULT dDtFim  := dDataBase
DEFAULT cTpAfas := ""
DEFAULT aAfast  := {}
DEFAULT nDiasAf := 0
DEFAULT nAvos   := 0
DEFAULT nAvosAf := 0
DEFAULT dDtLim  := dDataBase
DEFAULT cCodAfa := ""
DEFAULT cTpCalc := ""
DEFAULT cAfaNao := ""
DEFAULT lPrcSus := .T.

// Limita a Data Fim a Um Ano. A Rotina Vai Redefinir Esta Data Conforme os Afastamentos
If lPrcSus
   If dDtFim - dDtIni > 365
      dDtFim   := U_fSomaAno(dDtIni) - 1
      dSvDtFim := dDtFim
   EndIf
EndIf

// Verifica se Esta Executando Roteiros do 13o Salario
lCalc13o := (Type("cRot") <> "U" .And. (cRot $ "131/132")) .Or. IsInCallStack("U_GP090DEC") .Or. Upper(cTpCalc) == "13"
lCalcFer := (Type("cRot") <> "U" .And. (cRot $ "FER"    )) .Or. IsInCallStack("U_GP070ANT") .Or. Upper(cTpCalc) == "FER"

// Verifica se a Rotina Esta Sendo Chamada no Calculo da Folha de Pagamento
If Type("lCalcFol") <> "U" .And. ValType(lCalcFol) == "L" .And. lCalcFol
   lCFolha := .T.
EndIf

RCM->(dbSetOrder( 1 ))   // RCM_FILIAL+RCM_TIPO

// Reinicia as Variaveis
aAfast  := {}
nDiasAf := 0
nAvos   := 0
nAvosAf := 0
cPerIni := MesAno(dDtIni)
cPerFim := MesAno(Min(dDtFim,dDtLim))
nDiaIni := If(lCalc13o,1,Day(dDtIni))
nDiaFim := Day(dDtFim)

dbSelectArea( "SR8" )
dbSetOrder( 1 )
dbSeek( SRA->(RA_FILIAL + RA_MAT) )
Do While !Eof() .And. SR8->(R8_FILIAL + R8_MAT) == SRA->(RA_FILIAL + RA_MAT)
   // Posiciona o Tipo da Ausencia
   RCM->(dbSeek( xFilial("RCM") + SR8->R8_TIPOAFA ))
   
   // Desconsidera Ausencias Informadas em cAfaNao
   If !Empty(cAfaNao) .And. SR8->R8_TIPOAFA $ cAfaNao
      dbSkip()
      Loop
   EndIf

   // Ignora Ausencias com Suspensao de Periodos
   If !lPrcSus .And. RCM->RCM_FERIAS == "2"
      dbSkip()
      Loop
   EndIf

   dIniAfa := SR8->R8_DATAINI
   dFimAfa := If(Empty(SR8->R8_DATAFIM), dDtLim, SR8->R8_DATAFIM)
   dFimAfa := If(dFimAfa < dIniAfa, dIniAfa, dFimAfa)
   
   lProcAf := .F.
   If ( dIniAfa <= dDtIni .And. dFimAfa >= dDtIni ) .Or. ;
      ( dIniAfa <= dDtFim .And. dFimAfa >= dDtFim ) .Or. ;
      ( dIniAfa >= dDtIni .And. dFimAfa <= dDtFim )
      lProcAf := .T.
   EndIf
   
   // Garante que o Afastamento Inicie Dentro do Periodo Aquisitivo
   // Acho Que Nao Deve Usar Este Limitador. Por Conta dos 15 Dias da Empresa
   //dIniAfa := Max(SR8->R8_DATAINI,dSvDtIni)

   If !lProcAf .Or. dIniAfa > dFimAfa
      dbSkip()
      Loop
   EndIf
   
   If ( Empty(cTpAfas) .Or. (!Empty(cTpAfas) .And. RCM->RCM_TIPOAF $ cTpAfas) ) .And. ;
      ( Empty(cCodAfa) .Or. (!Empty(cCodAfa) .And. RCM->RCM_TIPO   $ cCodAfa) )

      cContAfa := ""
      If !Empty(SR8->R8_CONTAFA) .And. !( RCM->RCM_TPEFD $ "17/18/19/20/33/35" )
         cContAfa := SR8->R8_CONTAFA
      EndIf
      
      Aadd(aDetAfa,{SR8->R8_TIPOAFA,   ;  // 01=Tipo do Afastamento (RCM)
                    dIniAfa,           ;  // 02=Inicio do Afastamento
                    SR8->R8_DATAFIM,   ;  // 03=Termino do Afastamento
                    SR8->R8_SEQ,       ;  // 04=Sequencia do Lancamento
                    cContAfa,          ;  // 05=Sequencia Quando Continuado
                    RCM->RCM_TIPOAF,   ;  // 06=Tipo Afastamento (1=Afastamento;2=Outras Ausencias;3=Informativo;4=Dias de Direito)
                    RCM->RCM_DIASEM,   ;  // 07=Dias a Pagar pela Empresa
                    RCM->RCM_CODSEF,   ;  // 08=Codigo SEFIP
                    RCM->RCM_FERIAS,   ;  // 09=Tipo Ausencia Ferias (1=Perda apos 180 dias;2=Suspensao do periodo;3=Perda apos 30 dias;4=Nao perde)
                    RCM->RCM_DECIMO,   ;  // 10=Abate Avos 13o Salario (1=Sim;2=Nao)
                    SR8->R8_DPAGAR,    ;  // 11=Dias a Pagar
                    SR8->R8_DPAGOS,    ;  // 12=Dias Pagos
                    SR8->R8_SDPAGAR,   ;  // 13=Saldo de Dias a Pagar
                    SR8->R8_DIASEMP,   ;  // 14=Dias da Empresa
                    RCM->RCM_DEPFGT}   )  // 15=Pagar FGTS (1=Cแlculo Integral - 2=Pelos Dias Pagos na Folha)
      
      // Complementa os Afastamentos Quando Forem Continuados
      If !Empty(cContAfa)
         fContAfast(@aDetAfa, cContAfa)
      EndIf

   EndIf
   
   dbSkip()
EndDo

If Len(aDetAfa) > 0
   For nX := 1 To Len(aDetAfa)
       nPos := 0
       If !Empty(aDetAfa[nX,5])
          nPos := Ascan(aAfast,{|x| aDetAfa[nX,5] $ x[11]})
       EndIf
       
       If nPos = 0
          Aadd(aAfast,{aDetAfa[nX,01],  ;  // 01=Tipo do Afastamento (RCM)
                       aDetAfa[nX,02],  ;  // 02=Inicio do Afastamento Com Sequencia
                       aDetAfa[nX,03],  ;  // 03=Termino do Afastamento Com Sequencia
                       {},              ;  // 04=Array com Afastamentos Originais da Sequencia
                       aDetAfa[nX,06],  ;  // 05=Tipo Afastamento (1=Afastamento;2=Outras Ausencias;3=Informativo;4=Dias de Direito)
                       aDetAfa[nX,07],  ;  // 06=Dias a Pagar pela Empresa
                       aDetAfa[nX,08],  ;  // 07=Codigo SEFIP
                       aDetAfa[nX,09],  ;  // 08=Tipo Ausencia Ferias (1=Perda apos 180 dias;2=Suspensao do periodo;3=Perda apos 30 dias;4=Nao perde)
                       aDetAfa[nX,10],  ;  // 09=Abate Avos 13o Salario (1=Sim;2=Nao)
                       0,               ;  // 10=Dias Afastado para Sequencia
                       aDetAfa[nX,04],  ;  // 11=String com Sequencia do Lancamento (Para Leitura das Continuacoes)
                       0,               ;  // 12=Dias da Empresa Descontados do Afastamento
                       aDetAfa[nX,15]}  )  // 13=Pagar FGTS (1=Cแlculo Integral - 2=Pelos Dias Pagos na Folha)
          nPos := Len(aAfast)
       EndIf   
       // Atualiza a Data de Termino para o Ultimo Dia Continuado
       aAfast[nPos,03] := aDetAfa[nX,03]
       // Inclui os Afastamentos Analiticos
       Aadd(aAfast[nPos,04],{aDetAfa[nX,02],  ;  // 01=Inicio do Afastamento
                             aDetAfa[nX,03],  ;  // 02=Termino do Afastamento
                             aDetAfa[nX,11],  ;  // 03=Dias a Pagar
                             aDetAfa[nX,12],  ;  // 04=Dias Pagos
                             aDetAfa[nX,13],  ;  // 05=Saldo Dias a Pagar
                             aDetAfa[nX,14]}  )  // 06=Dias da Empresa
       // Verifica os Dias Afastados
       If !Empty(aDetAfa[nX,03])
          aAfast[nPos,10] += (aDetAfa[nX,03] - aDetAfa[nX,02] + 1)
       Else
          aAfast[nPos,10] += (dDataBase - aDetAfa[nX,02] + 1)
       EndIf
       // Incrementa a String dos Continuados
       If !( aDetAfa[nX,04] $ aAfast[nPos,11] )
          aAfast[nPos,11] += "*" + aDetAfa[nX,04]
       EndIf
   Next nX
EndIf

// Verifica Admissao
If dDtIni < SRA->RA_ADMISSA
   dDtIni := SRA->RA_ADMISSA
EndIf
// Verifica Demissao
dDtFim := If(dDtFim > dDtLim, dDtLim, dDtFim)
If !Empty(SRA->RA_DEMISSA) .And. dDtFim > SRA->RA_DEMISSA
   dDtFim := SRA->RA_DEMISSA
EndIf

// Apura os Avos de Direito e de Afastamento
dFimTemp := Ctod("")
nAcuTemp := 0
Do While dDtIni <= dDtFim
   dTmpIni  := dDtIni  //fDefData(cPerIni,nDiaIni,dDtIni,lCalc13o)
   dTmpFim  := If(!Empty(dFimTemp), dFimTemp, U_fSomaMes(dTmpIni,1) - 1)
   dTmpFim  := Min(dTmpFim,dDtFim)
   // Controle Para 13o Salario no Mes da Admissao
   If cTpCalc == "13" .And. Day(dDtIni) > 1
      dTmpFim := U_fDtUltDia(dDtIni)
   EndIf
   dTmpFim  := Max(Min(dTmpFim,dDtLim),dTmpIni)
   dFimTemp := Ctod("")
   If dTmpIni >= dDtFim //dTmpFim ??
      Exit
   EndIf
   
   // Zera o Controle dos Dias Pagos Pela Empresa (Vai ser Reprocessado)
   Aeval(aAfast,{|x| x[12] := 0})

   // Reinicia as Variaveis dos Dias Trabalhados e Afastados
   nDTrab   := dTmpFim - dTmpIni + 1
   nDAfas   := 0
   nDAfAnt  := 0
   nDiasSus := 0
   nAcumSus := 0
   For nX := 1 To Len(aAfast)
       dIniAfa  := aAfast[nX,02]
       dFimAfa  := If(!Empty(aAfast[nX,03]), aAfast[nX,03], dDtLim)
       // Filtra o Periodo de Leitura
       If dTmpFim < dIniAfa .Or. dTmpIni > dFimAfa
          Loop
       EndIf

       lDedAvos := .F.
       lCongFer := .F.
       nDPerAnt := 0
       nDEmpAnt := aAfast[nX,6]
       nDPerAcu := 0
       If lCalcFer
          lDedAvos := aAfast[nX,08] == "2"
          If aAfast[nX,08] $ "13"
             lCongFer := .T.
             nDiasSus := If(aAfast[nX,08]=="1",180,If(aAfast[nX,08]=="3",30,nDiasSus))
          EndIf
       ElseIf lCalc13o
          lDedAvos := aAfast[nX,09] == "1"
       EndIf
       
       For nY := 1 To Len(aAfast[nX,04])
           dAuxIni := aAfast[nX,04][nY,1]
           dAuxFim := If(!Empty(aAfast[nX,04][nY,2]),aAfast[nX,04][nY,2],dDtLim)

           // Ignora Afastamentos Posteriores
           If dAuxIni > dTmpFim
              Loop
           EndIf
           
           If dAuxIni < dTmpIni
              // Atualiza os Dias Pagos Pela Empresa (Afastamentos Anteriores)
              dIniAfa := Min(dTmpIni-1,dAuxIni)
              dFimAfa := Min(dTmpIni-1,dAuxFim)
              
              // Considera o Afastamento a Partir do Inicio do Periodo Aquisitivo
              // ***  ERRO QUANDO APURA AFASTAMENTO APENAS DE UM MES *** 08/02/2021
              // ***  REVISAR ***
              If 1=2 .And. lCalProv .And. lCalcFer
                 dIniAfa := Max(dIniAfa,dSvDtIni)
              EndIf
              
              // 08/03/2021 - Para Provisao Considerar Apenas os Afastamentos Dentro do Periodo (Para Congelamento)
              //              O Afastamento Foi Iniciado no Periodo Anterior Mas Nao Houve Perda
              //              Entao Inicia uma Nova Contagem (Deduz os Dias do Periodo Anterior na Apuracao dos 180 Dias
              If lCalProv .And. lCongFer  // .And. nDPerAnt = 0
                 If dAuxIni < dSvDtIni .And. dAuxFim < dSvDtIni
                    nDPerAcu := dAuxFim - dAuxIni + 1
                    If nDPerAcu > nDEmpAnt
                       nDPerAcu := nDEmpAnt
                    EndIf
                    nDPerAnt += dAuxFim - dAuxIni - nDPerAcu
                    nDEmpAnt -= nDPerAcu
                 ElseIf dAuxIni < dSvDtIni .And. dAuxFim >= dSvDtIni
                    nDPerAcu := dSvDtIni - dAuxIni
                    If nDPerAcu > nDEmpAnt
                       nDPerAcu := nDEmpAnt
                    EndIf
                    nDPerAnt += dSvDtIni - dAuxIni - nDPerAcu
                    nDEmpAnt -= nDPerAcu
                 EndIf
              EndIf

              If aAfast[nX,6] > 0 .And. aAfast[nX,6] < 999
                 // Verifica os Dias Pagos Pela Empresa
                 nDAfEmp  := (dFimAfa - dIniAfa + 1) - (aAfast[nX,6] - aAfast[nX,12])
                 nAcumSus += If(lCongFer, nDAfEmp, 0)
                 If nDAfEmp < 0    // Ainda Tem Saldo a Descontar em Afastamentos Futuros
                    aAfast[nX,12] += Min((dFimAfa - dIniAfa + 1),aAfast[nX,6])
                 ElseIf nDAfEmp >= 0 .And. aAfast[nX,12] < aAfast[nX,6]   // Abateu Todos os Dias Pagos Pela Empresa
                    aAfast[nX,12] := aAfast[nX,6]
                 EndIf
              EndIf
              If dAuxFim < dTmpIni
                 Loop
              EndIf
           EndIf
           // Equipara as Datas Dentro do Periodo
           dIniAfa := Max(dTmpIni,dAuxIni)
           dFimAfa := Min(dTmpFim,dAuxFim)

           nDAfas   += (dFimAfa - dIniAfa + 1)
           nAcumSus += If(lCongFer, nDAfas, 0)
           
           If aAfast[nX,6] > 0 .And. aAfast[nX,6] < 999
              // Verifica os Dias Pagos Pela Empresa
              nDAfEmp := (dFimAfa - dIniAfa + 1) - (aAfast[nX,6] - aAfast[nX,12])
              If nDAfEmp < 0    // Ainda Tem Saldo a Descontar em Afastamentos Futuros
                 nDAfas -= (dFimAfa - dIniAfa + 1)
                 aAfast[nX,12] += Min((dFimAfa - dIniAfa + 1),aAfast[nX,6])
              ElseIf nDAfEmp >= 0 .And. aAfast[nX,12] < aAfast[nX,6]   // Abateu Todos os Dias Pagos Pela Empresa
                 nDAfas -= (aAfast[nX,6] - aAfast[nX,12])
                 aAfast[nX,12] := aAfast[nX,6]
                 //aAfast[nX,12] := Max((dFimAfa - dIniAfa + 1) - aAfast[nX,6],0) // nDAfas // aAfast[nX,6] - 03/01/2025 ** ESTม ERRADO
             EndIf
          ElseIf aAfast[nX,6] < 999
             aAfast[nX,12] := nDAfas
             If !lDedAvos
                nDAfAnt += nDAfas
             EndIf
          EndIf
       Next nY
       If lDedAvos .Or. (nDiasSus > 0 .And. lCongFer)
          nDAfAnt += nDAfas
          If lDedAvos .And. lCalcFer .And. !lCFolha .And. (dSvDtFim-dSvDtIni) > 31
             dFimTemp := dTmpFim + nDAfas - nAcuTemp
             dDtFim   := dDtFim  + nDAfas - nAcuTemp  // Atualiza o Fim do Periodo Aquisitivo
             nAcuTemp := nDAfas
          EndIf
       EndIf
       nDAfas  := 0
   Next nX
   
   If !Empty(dFimTemp) .And. dFimTemp > dTmpFim .And. dFimTemp <= dDtLim
      Loop
   EndIf
   dFimTemp := Ctod("")
   nAcuTemp := 0
      
   // Dias Totais do Afastamento
   nDAfas  := nDAfAnt
   nDiasAf += nDAfAnt
           
   // Apura o Avo (Devido ou Afastado)
   If nDTrab >= 15  // Apurar o Avo Somente se Tiver Mais de 15 Dias
      If nDTrab - nDAfas >= 15 .Or. ((lCalcFer .Or. cTpCalc == "FER") .And. nDiasSus > 0 .And. (nAcumSus-nDPerAnt-(nDAfas-15)) <= nDiasSus)
         nAvos++
      Else
         nAvosAf++
      EndIf
   EndIf

   dDtIni := dTmpFim + 1
EndDo

RESTAREA( aOldAtu )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfContAfastบAutor  ณMicrosiga           บ Data ณ  11/16/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function fContAfast(aDetAfa, cCodCont)

Local aOldAtu := GETAREA()
Local aOldSr8 := SR8->(GETAREA())
Local nContad := 0

dbSelectArea( "SR8" )
dbSetOrder( 2 )  // R8_FILIAL+R8_MAT+R8_SEQ+DTOS(R8_DATA)+R8_TIPOAFA
Do While .T.
   nContad++
   If dbSeek( SRA->(RA_FILIAL + RA_MAT) + cCodCont )
      If Ascan(aDetAfa,{|x| x[2]==SR8->R8_DATAINI}) = 0
         Aadd(aDetAfa,{SR8->R8_TIPOAFA,   ;  // 01=Tipo do Afastamento (RCM)
                       SR8->R8_DATAINI,   ;  // 02=Inicio do Afastamento
                       SR8->R8_DATAFIM,   ;  // 03=Termino do Afastamento
                       SR8->R8_SEQ,       ;  // 04=Sequencia do Lancamento
                       SR8->R8_CONTAFA,   ;  // 05=Sequencia Quando Continuado
                       RCM->RCM_TIPOAF,   ;  // 06=Tipo Afastamento (1=Afastamento;2=Outras Ausencias;3=Informativo;4=Dias de Direito)
                       RCM->RCM_DIASEM,   ;  // 07=Dias a Pagar pela Empresa
                       RCM->RCM_CODSEF,   ;  // 08=Codigo SEFIP
                       RCM->RCM_FERIAS,   ;  // 09=Tipo Ausencia Ferias (1=Perda apos 180 dias;2=Suspensao do periodo;3=Perda apos 30 dias;4=Nao perde)
                       RCM->RCM_DECIMO,   ;  // 10=Abate Avos 13o Salario (1=Sim;2=Nao)
                       SR8->R8_DPAGAR,    ;  // 11=Dias a Pagar
                       SR8->R8_DPAGOS,    ;  // 12=Dias Pagos
                       SR8->R8_SDPAGAR,   ;  // 13=Saldo de Dias a Pagar
                       SR8->R8_DIASEMP,   ;  // 14=Dias da Empresa
                       RCM->RCM_DEPFGT}   )  // 15=Pagar FGTS (1=Cแlculo Integral - 2=Pelos Dias Pagos na Folha)
      
      EndIf
      cCodCont := SR8->R8_CONTAFA
   Else
      cCodCont := ""
   EndIf
   
   If Empty(cCodCont) .Or. nContad >= 10
      Exit
   EndIf
EndDo
Asort(aDetAfa,,,{|x,y| x[2] < y[2] })

RESTAREA(aOldSr8)
RESTAREA(aOldAtu)

Return

/*
##################################################################################
##Programa    # LCGPER54        |Autor  | Adilson Silva      |Data | 08/04/2022 ##
##################################################################################
##Desc.       # Relatorio de Controle para Cแlculo das Rescis๕es                ##
##            # Irแ Gerar Relat๓rio Indicando Funcionแrios em Estabilidades     ##
##            # Tamb้m Irแ Gerar Ficha Com Informa็๕es Individuais Para Apoio   ##
##            # no Cแlculo das Rescis๕es                                        ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fSetMnemonicos(cFil,uVar)

Local aOldAtu := GETAREA()
Local aVar    := {}
Local cVar    := ""
Local uConteu := ""
Local nX

DEFAULT cFil := cFilAnt
DEFAULT uVar := {}

If ValType(uVar) == "C" .And. !Empty(uVar)
   Aadd(aVar,uVar)
ElseIf ValType(uVar) == "A" .And. Len(uVar) > 0
   aVar := Aclone(uVar)
EndIf

If Len(aVar) > 0
   dbSelectArea( "RCA" )
   dbSetOrder( 1 )       // RCA_FILIAL+RCA_MNEMON

   For nX := 1 To Len(aVar)
       cVar := aVar[nX]
       If dbSeek( xFilial("RCA",cFil) + cVar )
          uConteu := If( Empty(RCA->RCA_CONTEU), GetValType(RCA->RCA_TIPO), Alltrim(RCA->RCA_CONTEU) )
          If "U_" $ uConteu
             uConteu := &(uConteu)
             _SetOwnerPrvt( cVar , uConteu )
          Else
             uConteu := If(Left(uConteu,1)  == '"', Right(uConteu,Len(uConteu)-1), uConteu)
             uConteu := If(Left(uConteu,1)  == "'", Right(uConteu,Len(uConteu)-1), uConteu)
             uConteu := If(Right(uConteu,1) == '"', Left(uConteu,Len(uConteu)-1),  uConteu)
             uConteu := If(Right(uConteu,1) == "'", Left(uConteu,Len(uConteu)-1),  uConteu)
             If RCA->RCA_TIPO == "D"
                If "/" $ uConteu
                   &(cVar) := Ctod(uConteu)
                Else
                   &(cVar) := Stod(uConteu)
                EndIf
             ElseIf RCA->RCA_TIPO == "N"
                &(cVar) := Val(uConteu)
             ElseIf RCA->RCA_TIPO == "C"
                &(cVar) := Alltrim(uConteu)
             ElseIf RCA->RCA_TIPO == "A"
                &(cVar) := &(uConteu)
             EndIf
             _SetOwnerPrvt( cVar , &(cVar) )
          EndIf
       EndIf
   Next nX
EndIf

RESTAREA( aOldAtu )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fMakeExcel บAutor  ณ Adilson Silva    บ Data ณ 05/08/2022  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao de Planilha para Integracao com Excel no Formato   บฑฑ
ฑฑบ          ณ XML.                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP11                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fMakeExcel( aXmlCabec,     ;  // 01
                          aXmlDetail,    ;  // 02
                          lAlltrim,      ;  // 03
                          cNomeArq,      ;  // 04
                          oMeter,        ;  // 05
                          oText,         ;  // 06
                          oDlg,          ;  // 07
                          lEnd,          ;  // 08
                          lJob,          ;  // 09
                          aEmail,        ;  // 10
                          cPath          )  // 11

Local nMeter    := 0
Local lMeter    := !(oMeter == Nil)
Local aAnexos   := {}
Local cArqSrv   := ""
Local bBlock    := {|| oMeter:Set(nMeter), SysRefresh() }
Local oExcel    := Nil
Local nControl  := 0
Local nAlinha   := 0
Local nFormata  := 0
Local nOpcao    := 0
Local nContad   := 0
Local nX, nY

Private cMailConta  := GETMV( "MV_EMCONTA" )
Private cMailServer := GETMV( "MV_RELSERV" )
Private cMailSenha  := GETMV( "MV_EMSENHA" )
Private cSubject    := ""
Private cMensagem   := ""
Private cEMail      := ""
Private lText       := .F.

DEFAULT lAlltrim := .T.
DEFAULT cPath    := GetTempPath()
DEFAULT cNomeArq := CriaTrab(,.F.) + ".xml"
DEFAULT lJob     := .F.
DEFAULT aEmail   := {}

If Len(aEmail) > 0
   cSubject  := aEmail[01]   // 1=Subject
   cMensagem := aEmail[02]   // 2=cHtml
   cEMail    := aEmail[03]   // 3=cMailTo
   lText     := .F.
EndIf    

cNomeArq := Upper(Alltrim(cNomeArq))
cNomeArq := If(Right(cNomeArq,4) <> ".XML", cNomeArq+".XML",cNomeArq)
cPath    := Upper(Alltrim(cPath))
cPath    := cPath + If(Right(cPath,1) <> "\","\","")
cArqSrv  := cNomeArq
cNomeArq := cPath + cNomeArq

//Criando o objeto que irแ gerar o conte๚do do Excel
//oExcel := FWMSExcelXlsx():New() // Verificar versใo de Printer.exe
oExcel := FWMSExcel():New()

// Cria as Planilhas
For nX := 1 To Len(aXmlCabec)
    If !oExcel:IsWorkSheet(aXmlCabec[nX,1])
       oExcel:AddworkSheet(aXmlCabec[nX,1])
       oExcel:AddTable(aXmlCabec[nX,1],aXmlCabec[nX,1],.F.)
       nControl++
    EndIf
Next nX

If nControl <> Len(aXmlCabec)
   Aviso("ATENCAO","Existe erro na estrutura do cabe็alho da planilha!",{"Sair"})
   Return
EndIf

// Carrega os Dados na Planilha
   // 01=Worksheet
   // 02=Nome da Planilha
   // 03=Titulo da Coluna
   // 04=Alinhamento da Coluna (1=Esquerda - 2=Centro - 3=Direita)
   // 05=Formata็ใo da Coluna  (1=Geral    - 2=N๚mero - 3=Monetแrio - 4=Data)
   // 06=Totaliza Coluna (.T. - .F.)
   // 07=Picture ("999.99")
For nX := 1 To Len(aXmlCabec)
    For nY := 1 To Len(aXmlCabec[nX,2])
        nAlinha  := If(aXmlCabec[nX,2][nY,2]=="E",1,If(aXmlCabec[nX,2][nY,2]=="C",2,3))
        nFormata := If(aXmlCabec[nX,2][nY,3]=="N",2,If(aXmlCabec[nX,2][nY,3]=="D",4,1))
        oExcel:AddColumn(aXmlCabec[nX,1],aXmlCabec[nX,1],aXmlCabec[nX,2][nY,1],nAlinha,nFormata)
    Next nY
Next nX
// Cores do Corpo da Planilha
oExcel:CBGColorHeader := "#F6FA02"
oExcel:CBGColorLine   := GETMV("NG_CORLIN1",,"#FFFFFF") // "#F2E5B8" //"#E6CE63"
oExcel:CBGColor2Line  := GETMV("NG_CORLIN2",,"#FFFFFF") // "#F2E5B8" //"#E6CE57"
//oExcel:CBGColorTitle  := "#FA020A"

// Cores do Texto da Planilha
oExcel:CFRColorHeader := "#000000"
oExcel:CFRColorLine   := "#000000"
oExcel:CFRColor2Line  := "#000000"
//oExcel:CFRColorTitle  := "#000000"

// Monta os Itens
For nX := 1 To Len( aXmlDetail )
    If lMeter
       oMeter:nTotal := Len( aXmlDetail[nX,2] )
    EndIf

    For nY := 1 To Len( aXmlDetail[nX,2] )
        If lMeter
           nMeter++
           Eval(bBlock)
        EndIf
        // Adiciona os Dados para Planilha
        oExcel:AddRow(aXmlDetail[nX,1],aXmlDetail[nX,1],aXmlDetail[nX,2][nY])
    Next nY
Next nX

//Ativando o arquivo e gerando o xml
oExcel:Activate()
oExcel:GetXMLFile(cNomeArq)

// Envia Planilha por Email
If !Empty( cEMail )
   CpyT2S( cNomeArq, "\DATA\", .T. )
   If File( "\DATA\"+cArqSrv )
      Aadd( aAnexos, "\DATA\"+cArqSrv )
   EndIf
   
   If U_fEnvMail( cSubject, cMensagem, cEMail, aAnexos, lText )
      Conout( "["+Dtoc(dDataBase)+" "+Time()+"] " + "Enviado Email para " + cEMail )
   Else
      Conout( "["+Dtoc(dDataBase)+" "+Time()+"] " + "Email Nao Enviado. " + cEMail)
   EndIf
   fErase( "\DATA\"+cArqSrv )
EndIf

If !lJob .And. !ApOleClient( 'MsExcel' )
   Do While !ApOleClient( 'MsExcel' )
      nOpcao := Aviso("ATENCAO","MsExcel Nใo Instalado! Abrir no Bloco de Notas?",{"Sim","Nao","Tentar Novamente"})
      nContad++
      If nOpcao == 1
         WinExec("notepad.exe "+cNomeArq)
         Return
      ElseIf nOpcao == 2
         Return
      EndIf
      If nContad < 2
         Exit
      EndIf
   EndDo
EndIf

// Abre o Excel com o Arquivo Gerado
If !lJob .And. ApOleClient( 'MsExcel' )
   CursorWait()
   oExcelApp := MsExcel():New()
   oExcelApp:WorkBooks:Open( cNomeArq ) // Abre a Planilha
   oExcelApp:SetVisible(.T.)
   oExcelApp:Destroy()
   CursorArrow()
EndIf
 
Return

/*
##################################################################################
##Programa    # fRetSecond      |Autor  | Adilson Silva      |Data | 11/08/2022 ##
##################################################################################
##Desc.       # Retorna String Num้rica com o Resultado da Fun็ใo Seconds()     ##
##            # Uso Inicial para Compor Nomes de Arquivos a Serem Gerados       ##
##            # Sequancialmente                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fRetSecond()
Return( Alltrim(Str(Int(Seconds()))) )

/*
##################################################################################
##Programa    # fSelectBenef    |Autor  | Adilson Silva      |Data | 27/01/2023 ##
##################################################################################
##Desc.       # Carrega Janela de Sele็ใo dos Benefํcios Disponํveis aos        ##
##            # Funcionแrios                                                    ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fSelectBenef()

Local cTitulo    := "Sele็ใo de Benefํcios"
Local aTipFunc   := {}
Local cMvParFunc := ""  
Local cMvPar     := &(Alltrim(ReadVar()))
Local l1Elem     := .F.
Local lRet       := .T.

Aadd(aTipFunc,"01-Assist๊ncia M้dica")
Aadd(aTipFunc,"02-Assist๊ncia Odontol๓gica")
Aadd(aTipFunc,"03-Seguro de Vida")
Aadd(aTipFunc,"04-Vale Refei็ใo")
Aadd(aTipFunc,"05-Vale Alimenta็ใo")
Aadd(aTipFunc,"06-Vale Transporte")
Aadd(aTipFunc,"07-Vale Combustํvel")
Aadd(aTipFunc,"08-Fretado")
Aadd(aTipFunc,"09-Farmแcia")
Aadd(aTipFunc,"10-Academia")
cMvParFunc := "01-02-03-04-05-06-07-08-09-10-"  // 10 Itens (30 Posicoes)

If (f_Opcoes(@cMvPar,cTitulo,aTipFunc,cMvParFunc,12,49,l1Elem,3,999,.T.))
   VAR_IXB := cMvPar
   lRet    := .T.
Else
   lRet := .F.
EndIf

Return( lRet )   

/*
##################################################################################
##Programa    # fRetAsMed       |Autor  | Adilson Silva      |Data | 01/02/2023 ##
##################################################################################
##Desc.       # Carrega Configura็๕es dos Planos M้dicos                        ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fRetAsMed()

Local aOldAtu := GETAREA()
Local aTabela := {}
Local nX

Static aPlanoMed := {}
Static aPlanoOdo := {}
Static aPlanoFor := {}

If Len(aPlanoFor) <= 0
   fCarrTab( @aTabela, "S016", dDataBase ,.T.)
   For nX := 1 To Len(aTabela)
       Aadd(aPlanoFor,{"1", aTabela[nX,4+1], aTabela[nX,5+1], aTabela[nX,6+1], aTabela[nX,7+1]})
   Next nX
   fCarrTab( @aTabela, "S017", dDataBase ,.T.)
   For nX := 1 To Len(aTabela)
       Aadd(aPlanoFor,{"2", aTabela[nX,4+1], aTabela[nX,5+1], aTabela[nX,6+1], aTabela[nX,7+1]})
   Next nX
EndIf

RESTAREA( aOldAtu )

Return

/*
##################################################################################
##Programa    # fRetAsMed       |Autor  | Adilson Silva      |Data | 14/03/2023 ##
##################################################################################
##Desc.       # Criar Tabelas Temporแrias no Banco de Dados                     ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fCriaTab(cAlias,aCampos,aIndices,oTable)

Local lRet := .F.
Local nX

DEFAULT cAlias   := ""
DEFAULT aCampos  := {}
DEFAULT aIndices := {}

If !Empty(cAlias) .And. Len(aCampos) > 0
   oTable := FWTemporaryTable():New(cAlias)
   oTable:SetFields(aCampos)
   For nX := 1 To Len(aIndices)
       oTable:AddIndex(StrZero(nX,2),aIndices[nX])
   Next nX
   oTable:Create()
   lRet := .T.
EndIf

Return( lRet )

/*
##################################################################################
##Programa    # fRetAsMed       |Autor  | Adilson Silva      |Data | 14/03/2023 ##
##################################################################################
##Desc.       # Criar Tabelas Temporแrias no Banco de Dados                     ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fPrtCabec(oPrint,cNomeProg,cTitulo,cCabec1,cCabec2,nLin,lNegrito)

Local cFileLogo := ""
Local cTextFil  := ""

// Inicializa as Variaveis dos Objetos de Fontes
Local oFte01   := Nil
Local oFte01N  := Nil
Local oFonte   := Nil

DEFAULT nLin     := 50
DEFAULT lNegrito := .F.

oFte01  := TFont():New("Courier New",07,07,,.F.,,,,.T.,.F.)
oFte01N := TFont():New("Courier New",07,07,,.T.,,,,.T.,.F.)
oFonte  := If(lNegrito,oFte01N,oFte01)

cFileLogo := "LGRL"+SM0->M0_CODIGO+Alltrim(SM0->M0_CODFIL)+".BMP" // Empresa+Filial
If !File( cFileLogo )
   cFileLogo := "LGRL"+SM0->M0_CODIGO+".BMP" // Empresa
Endif
cTextFil := " - Grupo de Empresa: " + Alltrim(SM0->M0_NOME) + " / Filial: " + Alltrim(SM0->M0_FILIAL)

nLin := 50
If m_pag > 0
   oPrint:EndPage()
EndIf
m_pag++
oPrint:StartPage()

oPrint:Line( nLin, 0000, nLin, 2400 )    // Linha
oPrint:SayBitmap( nLin+0010,0010,cFileLogo,0100,0050 )    
oPrint:Say( nLin+0030, 2180, "Folha: " + Str(m_pag,5) , oFonte )
nLin+= 70

oPrint:Say( nLin+0000, 0010, "SIGA /"+cNomeProg+"/v."+cVersao + Space(20) + cTitulo , oFonte )
oPrint:Say( nLin+0000, 2080, "DT.Ref.: " + Dtoc(dDataBase) , oFonte )
nLin+= 40

oPrint:Say( nLin+0000, 0010, "Hora.: "+Time() + cTextFil , oFonte )
oPrint:Say( nLin+0000, 2067, "Emissใo.: " + Dtoc(Date()) , oFonte )
nLin+= 50
oPrint:Line( nLin, 0000, nLin, 2400 )    // Linha

nLin+= 20
If !Empty(cCabec1)
   oPrint:Say( nLin+0000, 0010, cCabec1 , oFonte )
   nLin += 40
EndIf
If !Empty(cCabec2)
   oPrint:Say( nLin+0000, 0010, cCabec2 , oFonte )
   nLin += 40
EndIf
oPrint:Line( nLin, 0000, nLin, 2400 )    // Linha

Return

/*
##################################################################################
##Programa    # fRetTipoDia     |Autor  | Adilson Silva      |Data | 26/10/2023 ##
##################################################################################
##Desc.       # Verifica o Tipo do Dia Conforme o Cadastro de Perํodos de       ##
##            # Cแlculo da Folha                                                ##
##            #                                                                 ##
##            # 1=Trabalhado;2=Nao Trabalhado;3=DSR;4=Feriado                   ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fRetTipoDia( dDataRef )   

Local aOldAtu := GETAREA()
Local cRet    := "1"

If Alltrim(Upper(Cdow(dDataRef))) == "SUNDAY"
   cRet := If(cPaisLoc == "ARG","2","3" )
ElseIf  Alltrim(Upper(Cdow(dDataRef))) == "SATURDAY" 
   cRet := "2"
EndIf 

// Verifica se e feriado
If U_fFeriado( xFilial("SP3"), dDataRef) 
   cRet := "4"
EndIf

RESTAREA(aOldAtu)

Return( cRet ) 

/*
##################################################################################
##Programa    # fRetTxtCpo      |Autor  | Adilson Silva      |Data | 26/10/2023 ##
##################################################################################
##Desc.       # Remove Caracteres Extras no Nome de Um Campo                    ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fRetTxtCpo(cAlias,cCampo)

Local cPrefixo := ""
Local cCpoRet  := ""
Local nPos     := 0

cPrefixo := cAlias + "_"
nPos := At(cPrefixo,cCampo)
If nPos == 0
   cPrefixo := Substr(cPrefixo,2)
   nPos := At(cPrefixo,cCampo)
EndIf
If nPos > 0
   cCpoRet := Substr(cCampo,nPos,10)
   nPos := (cAlias)->(FieldPos(cCpoRet))
   Do While nPos == 0 .And. !Empty(cCpoRet)
      cCpoRet := AllTrim(Substr(cCpoRet,1,Len(cCpoRet) - 1))
      nPos := (cAlias)->(FieldPos(cCpoRet))
   Enddo
EndIf

Return( cCpoRet )

/*
##################################################################################
##Programa    # fRecCount       |Autor  | Adilson Silva      |Data | 10/06/2024 ##
##################################################################################
##Desc.       # Retorna Quantidade de Registros Para Uso nas Barras de          ##
##            # Progressao                                                      ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fRecCount( cTabela, aFiltros )

Local cNomeTab := RetSqlName( cTabela )
Local cQuery   := ""
Local nRet     := 0
Local nX

DEFAULT cTabela  := ""
DEFAULT aFiltros := {}

If MsFile( cNomeTab )
   cQuery := " SELECT COUNT(*) AS TMP_TOTREG FROM " + cNomeTab
   cQuery += " WHERE D_E_L_E_T_ <> '*'"
   If Len(aFiltros) > 0
      For nX := 1 To Len(aFiltros)
          cQuery += " AND " + aFiltros[nX]
      Next nX
   EndIf

   If Select( "WTMP" ) > 0
      WTMP->(dbCloseArea())
   EndIf

   cQuery := ChangeQuery( cQuery )
   TCQuery cQuery New Alias "WTMP"
   TcSetField( "WTMP" , "TMP_TOTREG" , "N" , 10 , 0 )
   nRet := WTMP->TMP_TOTREG
   WTMP->(dbCloseArea())
EndIf

Return( nRet )

/*
##################################################################################
##Programa    # fCodBarra       |Autor  | Adilson Silva      |Data | 10/06/2024 ##
##################################################################################
##Desc.       # Retorna o Codigo de Barras Conforme Tipo Informado nos          ##
##            # Parโmetros                                                      ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fCodBarra( cTipoBar, oObjeto, cCodigo, nLinha, nColuna, nAltura, nLargura )

MSBAR(cTipoBar,nLinha,nColuna,cCodigo,oObjeto,.F.,Nil,Nil,nAltura,nLargura,.T.,Nil,"A",.F.)

// Tipos de C๓digos de Barras Identificados
// "EAN13"
// "EAN8"
// "UPCA"
// "SUP5"
// "CODE128"
// "INT25"
// "MAT25"
// "IND25"
// "CODABAR"
// "CODE3_9"
// "EAN128"

Return

/*
##################################################################################
##Programa    # fMakeLog        |Autor  | Adilson Silva      |Data | 26/06/2025 ##
##################################################################################
##Desc.       # Impressใo dos Logs de Processamentos                            ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fMakeLog( aLogFile    ,;   //01-Array que contem os Detalhes de Ocorrencia de Log
                        aLogTitle   ,;   //02-Array que contem os Titulos de Acordo com as Ocorrencias
                        cPerg       ,;   //03-Pergunte a Ser Listado
                        lShowLog    ,;   //04-Se Havera "Display" de Tela
                        cLogName    ,;   //05-Nome Alternativo do Log
                        cTitulo     ,;   //06-Titulo Alternativo do Log
                        cTamanho    ,;   //07-Tamanho Vertical do Relatorio de Log ("P","M","G")
                        cLandPort   ,;   //08-Orientacao do Relatorio ("P" Retrato ou "L" Paisagem )
                        aRet        ,;   //09-Array com a Mesma Estrutura do aReturn
                        lAddOldLog  ,;   //10-Se deve Manter ( Adicionar ) no Novo Log o Log Anterior
                        aPerg       ,;   //11-Array com as perguntas selecionadas
                        lPulaLinha   ;   //12-Salta Linha a Cada Tipo de Log
                      )

Local aArea       := GetArea()
Local aNewLog     := {}
Local aNewTitle   := {}
Local aNull       := {}
Local aAllString  := {}
Local aModName    := RetModName()
Local cFile       := ""
Local cPathFile   := "" 
Local cFatLine    := ""
Local cThinLine   := ""
Local cPathOldLog := ""
Local cTipoImp    := ""
Local cExtRel     := ".##R"
Local nX          := 0
Local nY          := 0
Local nLenLogFile := 0
Local nFornX      := 0
Local nFornY      := 0
Local nLenTitle   := 0
Local nSpace      := 0
Local nHandleOld  := 0
Local nOrienta    := 0
Local nSvLastKey  := 0
Local nModName    := IF( !Empty( aModName ) , aScan( aModName , { |x| x[ 1 ] == nModulo } ) , 0 )
Local nTamOld     := 0
Local lIncLog     := SuperGetMV("MV_LOGPROC",,.F.) .and. FunName() $ "GPEM020*GPEM030*GPEM040*GPEM060*GPEA070*GPEM110*GPEM120*GPEM630*GPEM690".and. Type("__aMVLog") <> "U"
Local lAbortProc  := .F.

Private Titulo    := ( "LOG DE OCORRENCIAS" + " - " + IF( nModName > 0 , aModName[ nModName , 3 ] , "" ) + " - " + "Versao: " + cVersao ) //###
Private wnRel     := ""
Private nTamanho  := ""
Private Tamanho   := ""
Private LI        := 0
Private ContFl    := 1
Private aReturn   := IF( !Empty( aRet ) .and. ValType( aRet ) == "A" , aRet , {"",1,"",2,1,"","",1} )

DEFAULT aLogFile  := {{}}
DEFAULT aLogTitle := {}
DEFAULT cPerg     := ""
DEFAULT lShowLog  := .T.
DEFAULT cLogName  := ""
DEFAULT cTamanho  := "G"
DEFAULT cTitulo   := ""
DEFAULT cLandPort := "L"
DEFAULT aRet      := {}
DEFAULT lAddOldLog:= .T.
DEFAULT aPerg     := {}
DEFAULT lPulaLinha:= .F.

IF ( ( Type("__cInternet") <> "U" ) .and. ( __cInternet == "AUTOMATICO" ) )
   lShowLog := .F.
EndIF

IF ( lShowLog )
   CursorWait()
EndIF

cTamanho  := Upper( AllTrim( cTamanho ) )
Titulo    := IF( !Empty( cTitulo ) , cTitulo , Titulo )
nTamanho  := ( Tamanho := cTamanho )
nSpace    := ( Limite := IF( nTamanho == "P" , 80 , IF( nTamanho == "G" , 220 , 132 ) ) )
cLandPort := Upper( AllTrim( cLandPort ) )
cTipoImp  := ( StrZero( nSpace , 03 ) + IF( cLandPort == "P" , IF( cTamanho == "G" , "L" , cLandPort ) , cLandPort ) )
cFatLine  := Replicate("*",nSpace)
cThinLine := Replicate("-",nSpace)

nLenLogFile := Len( aLogFile )
aEval( aLogFile , { |x,y| IF( !Empty( aLogFile[ y ] ) , aAdd(  aNewLog , aClone( aLogFile[ y ] ) ) , aAdd( aNull ,  y ) ) } )

If lIncLog 
    RetLogCalc(@aNewLog)
EndIf

aLogFile  := aClone( aNewLog )
aNewLog   := {}
nLenTitle := Len( aLogTitle )
For nX := 1 To nLenTitle
   IF ( aScan( aNull , { |x| x == nX } ) == 0 )
      aAdd( aNewTitle , aLogTitle[ nX ] )
   EndIF
Next nX

If lIncLog 
   If Len(__aMVLog) > 0
      aAdd( aNewTitle , "Parโmetros utilizados durante o cแlculo")
   EndIf
   aAdd( aNewTitle , "Fontes utilizados durante o cแlculo") //"Fontes utilizados durante o cแlculo"
   aAdd( aNewTitle , "Perguntes utilizados durante o cแlculo") //"Perguntes utilizados durante o cแlculo"
   aAdd( aNewTitle , "Mnemonicos utilizados durante o cแlculo") //"Mnemonicos utilizados durante o cแlculo"
   aAdd( aNewTitle , "Tabelas auxiliares utilizados durante o cแlculo") //"Tabelas auxiliares utilizados durante o cแlculo"
EndIf

aLogTitle := aClone( aNewTitle )
nLenTitle := Len( aLogTitle )
aNewTitle := {}

IF (;
      ( nLenLogFile > 0 );
      .and.;
      ( Len( aNull ) != nLenLogFile );
   )   

   aNull := {}   
   cFile := RetLogName( cLogName , @cPathFile , cExtRel )
   wNrel := cFile
   nLenLogFile := Len( aLogFile )
    
   aReturn[ 4 ] := IF( cTamanho == "G" , 2 , aReturn[4] )
   aReturn[ 6 ] := cFile

   IF ( Type( "nLastKey" ) == "U" )
      Public nLastKey := 0
   Else
      nSvLastKey := nLastKey
      nLastKey   := 0
   EndIF

   nTamOld  := nTamanho
   SetPrint(NIL,aReturn[6],NIL,@Titulo,"","","",.F.,{},.F.,cTamanho,NIL,.F.,NIL,NIL,!( lShowLog ),.T.)
   nTamanho := nTamOld

   cLogName := aReturn[ 6 ]
   cFile    := RetLogName( cLogName , @cPathFile , cExtRel ) 
   wNrel    := cFile

   IF (aReturn[5] == 1) .AND. File( cPathFile ) // Valida็ใo feita apenas para impress๕es em disco.
      IF ( lAddOldLog )
         cPathOldLog := StrTran( cPathFile , cExtRel , ".OLD"  )
         IF ( RenLastLog( cPathFile , cPathOldLog , lShowLog, @lAbortProc ) == -1 )
            cPathOldLog := cPathFile
            cFile       := CriaTrab( NIL , .F. )
            wNrel       := cFile
            cPathFile   := ( __RelDir + cFile + cExtRel )
         EndIF
      ElseIF ( fErase( cPathFile ) == -1 )
         cFile     := CriaTrab( NIL , .F. )
         wNrel     := cFile
         cPathFile := ( __RelDir + cFile + cExtRel )
      EndIF
   EndIF

   Begin Sequence

      If lAbortProc //Se nใo conseguiu abrir o arquivo e a gera็ใo foi cancelada, nใo abre o log.
         Break 
      EndIf
   
      //Apenas se usuario nao Cancelou a Geracao ( nLastKey eh PUBLIC em SetPrint )
      IF ( nLastKey == 27 )
         nLastKey := nSvLastKey
         IF ( lShowLog )
            //
            IF MsgNoYes( "Deseja cancelar a gera็ใo do LOG?" , "Aten็ใo"  )
               IF ( lAddOldLog )
                  //Verifica se foi criado arquivo Temporario e Retorna nome valido
                  IF ( "SC" $ Upper( cPathFile ) )
                     cPathOldLog := cPathFile
                     RetLogName( cLogName , @cPathFile , cExtRel )
                  EndIF
                  IF File( cPathOldLog )
                     //Retorna o Nome Original do Arquivo
                     RenLastLog( cPathOldLog , cPathFile , lShowLog )
                  EndIF
               EndIF
               Break
            EndIF
         EndIF   
      EndIF
      
      If lShowLog
         nOrienta := IF( SubStr(cLandPort, -1 ) == "L", 2, 1 )
         SetDefault( aReturn, "", NIL, .F., cTamanho, nOrienta )
         
         // Verifica se o usuแrio cancelou a gera็ใo
         If nLastKey == 27
            nLastKey := nSvLastKey
            BREAK
         EndIf
         
      EndIf 
   
      //-- Perguntas
      IF !Empty( cPerg )
         IF (;
               ( ( nFornX := Len( aPerg ) ) > 0 ) .Or.;
               (RetPergLog( @aPerg , cPerg );
               .and.;
               ( ( nFornX := Len( aPerg ) ) > 0 ));
            )
            cString := "PARAMETROS SELECIONADOS PELO USUARIO"
            Impr( cString )
            cString := cFatLine
            Impr( cString )
            Impr( "" )
            For nX := 1 To nFornX
               cString := aPerg[ nX ]
               Impr( cString )
            Next nX
            cString := cFatLine
            Impr( cString )
         EndIF
         Impr( "" )
         cString := cFatLine
         Impr( cString )
         Impr( "" )
      EndIF
      
      For nX := 1 To nLenLogFile
         If lPulaLinha
            Li := 0
         EndIf

         IF ( ( nFornY := Len( aLogFile[ nX ] ) ) > 0 )
            
            // Titulo
            IF (;
                  ( nLenTitle > 0 );
                  .and.;
                  ( nX <= nLenTitle );
                  .and.;
                  ( nFornY > 0 );
               )
               cString := cThinLine 
               Impr( cString )
               cString := aLogTitle[ nX ]
               Impr( cString )
               cString := cThinLine 
               Impr( cString )
               Impr( "" )
            EndIF
               
            // Detalhes         
            For nY := 1 To nFornY
               IF ( Li >= 57 )
                  // Titulo (Continuacao em outra pagina...)
                  IF (;
                        ( nLenTitle > 0 );
                        .and.;
                        ( nX <= nLenTitle );
                        .and.;
                        ( nFornY > 0 );
                     )
                     cString := cThinLine 
                     Impr( cString , "P" )
                     cString := aLogTitle[ nX ]
                     Impr( cString )
                     cString := cThinLine 
                     Impr( cString )
                     Impr( "" )
                  EndIF
               EndIF
               cString := aLogFile[ nX , nY ]
               Impr( cString )
            Next nY
               
            // Separador de Logs
            IF ( nFornY > 0 )
               Impr( "" )
            EndIF
               
         EndIF
            
      Next nX
          
      Impr( "" , "F" )
         
      IF ( ( lAddOldLog ) .and. File( cPathOldLog ) )
         IF !( ( nHandleOld := OpenFileLog( cPathOldLog , "READ" , lShowLog ) ) == -1 )
            RetBytes( cPathOldLog , nHandleOld )
            aAllString := GetAllTxtFile( nHandleOld )
            nX := 0
            nFornX := Len( aAllString )
            While ( ++nX <= nFornX )
               @ Li , 0 PSAY aAllString[ nX ]
            End While
            aAllString := {}
            fClose( nHandleOld )
            Ms_Flush()
            fErase( cPathOldLog )
            IF ( "SC" $ Upper( cPathFile ) )
               cPathOldLog := cPathFile
               RetLogName( cLogName , @cPathFile , cExtRel )
               IF !( RenLastLog( cPathOldLog , cPathFile , lShowLog ) == -1 )
                  cFile := RetLogName( cLogName )
               EndIF
            EndIF
         EndIF   
      EndIF
      
      If lShowLog
         If __cUserId == Nil .Or. Empty(__cUserId)
            __cUserId := "000000"
         EndIf
         If aReturn[5] == 1
            Set Printer To
            //Commit
            ourspool( cfile )
         EndIf
      EndIF
      
      Ms_Flush()
      
   End Sequence
   
EndIF

IF ( lShowLog )
   CursorArrow()
EndIF

RestArea( aArea )

Return( cPathFile )

/*
##################################################################################
##Programa    # RetLogName      |Autor  | Adilson Silva      |Data | 26/06/2025 ##
##################################################################################
##Desc.       # Cria o Arquivo de Log dos Processamentos                        ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function RetLogName( cLogName , cPathFile , cExtRel )

Local aModName

Local cLogFile
Local cBakName
Local cSpace01

Local nModName
Local nFornX
Local nX

DEFAULT cExtRel := ".##R" 

IF Empty( cLogName )
   aModName := RetModName()
   nModName := IF( !Empty( aModName ) , aScan( aModName , { |x| x[ 1 ] == nModulo } ) , 0 )
   cBakName := IF( nModName > 0 , SubStr( aModName[ nModName , 2 ] , 5 , 2 ) , "" ) 
   cBakName += StrZero( Day( MsDate() ) , 2 )
   cBakName += StrZero( Month( MsDate() ) , 2 )
   cBakName += Right( StrZero( Year( MsDate() ) , 4 ) , 2 )
   cSpace01 := Space( 01 )
   cLogFile := ""
   nFornX := Len( cBakName )
   For nX:= 1 To nFornX
      IF ( ( SubStr( cBakName , nX , 1 ) # "." ) .and. ( SubStr( cBakName , nX , 1 ) # cSpace01 ) )
         cLogFile += SubStr( cBakName , nX , 1 )
      EndIF
   Next nX
   cLogFile := AllTrim( SubStr( cLogFile , 1 , 8 ) )
   DEFAULT cLogName := cLogFile
Else
   cLogFile := cLogName
EndIF

cPathFile := ( __RelDir + cLogFile + cExtRel )

Return( cLogFile )

/*
###################################################################################
##Programa    # fRetDiaPto       |Autor  | Adilson Silva      |Data | 07/08/2025 ##
###################################################################################
##Desc.       # Retorna Quantidade de Eventos do Ponto Conforme C๓digo do Evento ##
##            # Informado nos Parโmetros                                         ##
##            #                                                                  ##
##            # cEvPesq  = Evento do Ponto Para Pesquisa                         ##
##            # cAbPesq  = Abono do Ponto Para Retorno (Se Informado)            ##
##            # nDiasRet = Variแvel de Retorno da Quantidade de Ocorr๊ncias      ##
##            # dDtIni   = Data de Inํcio da Pesquisa                            ##
##            # dDtFim   = Data de T้rmino da Pesquisa                           ##
##            #                                                                  ##
##            # Ex: 1 Falta de 7.33 + 1 Falta de 4.30 = 11.63 / 7.3333 = 1 Falta ##
##            #     Com Este Controle Vai Retornar 2 Faltas                      ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
###################################################################################
*/

User Function fRetDiaPto(cEvPesq,cAbPesq,nDiasRet,dDtIni,dDtFim)

Local aOldAtu  := GETAREA()
Local cEvFalta := "010A"
Local cQuery   := ""

DEFAULT cEvPesq  := ""
DEFAULT cAbPesq  := ""
DEFAULT nDiasRet := 0
DEFAULT dDtIni   := dDataBase
DEFAULT dDtFim   := dDataBase

SP9->(dbSetOrder( 2 ))  // P9_FILIAL+P9_IDPON+P9_CODIGO
SPC->(dbSetOrder( 1 ))  // PC_FILIAL+PC_MAT+PC_PD+DTOS(PC_DATA)+PC_TPMARCA+PC_CC+PC_DEPTO+PC_POSTO+PC_CODFUNC
SPH->(dbSetOrder( 1 ))  // PH_FILIAL+PH_MAT+PH_PD+DTOS(PH_DATA)+PH_TPMARCA+PH_CC+PH_DEPTO+PH_POSTO+PH_CODFUNC

If Empty(cEvPesq)
   If SP9->(dbSeek( xFilial("SP9",SRA->RA_FILIAL) + cEvFalta ))
      cEvPesq := SP9->P9_CODIGO
   EndIf
EndIf

// Identifica o Evento de Faltas
nDiasRet := 0
If !Empty(cEvPesq)
   cQuery := " SELECT COUNT(*) AS TOT_FALTA" + cEol
   cQuery += " FROM (" + cEol
   cQuery += "       SELECT SPC.PC_DATA" + cEol
   cQuery += "       FROM " + RetSqlName("SPC") + " SPC" + cEol
   cQuery += "       WHERE SPC.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "         AND SPC.PC_FILIAL = '" + SRA->RA_FILIAL + "'" + cEol
   cQuery += "         AND SPC.PC_MAT = '" + SRA->RA_MAT + "'" + cEol
   cQuery += "         AND SPC.PC_DATA BETWEEN '" + Dtos(dDtIni) + "' AND '" + Dtos(dDtFim) + "'" + cEol
   cQuery += "         AND (SPC.PC_PD = '" + cEvPesq + "' OR SPC.PC_PDI = '" + cEvPesq + "')" + cEol + cEol

   cQuery += "       UNION" + cEol + cEol

   cQuery += "       SELECT SPH.PH_DATA" + cEol
   cQuery += "       FROM " + RetSqlName("SPH") + " SPH" + cEol
   cQuery += "       WHERE SPH.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "         AND SPH.PH_FILIAL = '" + SRA->RA_FILIAL + "'" + cEol
   cQuery += "         AND SPH.PH_MAT = '" + SRA->RA_MAT + "'" + cEol
   cQuery += "         AND SPH.PH_DATA BETWEEN '" + Dtos(dDtIni) + "' AND '" + Dtos(dDtFim) + "'" + cEol
   cQuery += "         AND (SPH.PH_PD = '" + cEvPesq + "' OR SPH.PH_PDI = '" + cEvPesq + "')" + cEol + cEol
   cQuery += "      ) TMP" + cEol

   TCQuery cQuery New Alias "WTMP"
   TcSetField( "WTMP" , "TOT_FALTA" , "N", 08, 0 )

   // Atribui o Resultado da Query เ Variแvel de Retorno
   nDiasRet := WTMP->TOT_FALTA

   WTMP->(dbCloseArea())
EndIf

/*
   // Conta as Faltas a Partir da Tabela do Perํodo Aberto
   dbSelectArea( "SPC" )
   dbSeek( SRA->(RA_FILIAL + RA_MAT) + cEvPesq + Dtos(dDtIni), .T. )
   Do While !Eof() .And. SPC->(PC_FILIAL + PC_MAT + PC_PD + Dtos(PC_DATA)) <= SRA->(RA_FILIAL + RA_MAT) + cEvPesq + Dtos(dDtFim)
      If SPC->PC_DATA >= dDtIni .And. SPC->PC_DATA <= dDtFim
         If SPC->PC_PD == cEvPesq .And. Empty(SPC->PC_PDI)      // Abonos Sใo Feitos no C๓digo Informado (PC_PDI)
            nDiasRet++
         EndIf
      EndIf

      dbSkip()
   EndDo

   // Conta as Faltas a Partir da Tabela do Perํodo Fechado
   dbSelectArea( "SPH" )
   dbSeek( SRA->(RA_FILIAL + RA_MAT) + cEvPesq + Dtos(dDtIni), .T. )
   Do While !Eof() .And. SPH->(PH_FILIAL + PH_MAT + PH_PD + Dtos(PH_DATA)) <= SRA->(RA_FILIAL + RA_MAT) + cEvPesq + Dtos(dDtFim)
      If SPH->PH_DATA >= dDtIni .And. SPH->PH_DATA <= dDtFim
         If SPH->PH_PD == cEvPesq .And. Empty(SPH->PH_PDI)      // Abonos Sใo Feitos no C๓digo Informado (PH_PDI)
            nDiasRet++
         EndIf
      EndIf

      dbSkip()
   EndDo
*/

RESTAREA( aOldAtu )

Return( nDiasRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLIB_DIVER บAutor  ณMicrosiga           บ Data ณ  09/10/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP12                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
/*
Static Function fDefData(cMesAno,nDia,dDtRef,lCalc13o)

Local nContad := 0
Local dRet    := Ctod("")

If nDia < Day(dDtRef) .And. !lCalc13o
   cMesAno := U_fSmaMesAno(cMesAno)
EndIf

Do While Empty(dRet)
   dRet := Stod(cMesAno+StrZero(nDia,2))
   If Empty(dRet)
      If nDia > 28
         nDia--
         nDia := If(nDia < 1, 1, nDia)
      EndIf
   EndIf
   If (++nContad) > 5
      dRet := Stod(cMesAno+"01")
      Exit
   EndIf
EndDo

Return( dRet )
*/

// Comandos para Identificacao do Computador e Usuario Windows
  /*
  GetComputerName() --> SABBATH
  GetCredential()   --> S-1-5-21-561934061-1961091559-3183808906-1002
  LogUserName()     --> Adilson Silva

  cTGetDomain := space(40)
  cTGetUser := space(40)
  GetUserFromSID(GetCredential(), @cTGetDomain, @cTGetUser)
  cTGetDomain -- SABBATH
  cTGetUser   -- Adilson Silva


Composicao GetCredential() --> S-1-5-21-561934061-1961091559-3183808906-1002
1. S
2. ID de usuแrio real do processo (real user ID)
3. ID de usuแrio efetivo (effective user ID)
4. ID do grupo real do processo (real group ID)
5. ID do grupo efetivo (effective group ID)
6. Identificador ๚nico do host: Corresponde ao "machine-id" em Linux e ao "Hardware UUID" em Mac OS
7. Os valores acima sใo separados por hํfen. O identificador de host do Mac OS possui hifens em sua composi็ใo original.
8. Falhas na obten็ใo de qualquer um desses valores podem indicar mแ configura็ใo do Sistema Operacional e devem ser analisadas pelo administrador da esta็ใo.
*/
