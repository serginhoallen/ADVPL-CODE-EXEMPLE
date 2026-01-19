#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE 'Protheus.ch'
#INCLUDE 'FWMVCDef.ch'
 


//================================================================================//
/*/{Protheus.doc} CLIECORE
@type function
@version  
@author Patini
/*/
//=================================================================================//
User Function CLIECORE()
Local oButton1
Local oButton2
Local oButton3
Local oFontArial10 := TFont():New("Arial",,018,,.F.,,,,,.F.,.F.)
Local oGet1
Local cGet1 := ""
Local oSay1
Local cMascara := "Comma Separated Values *.csv|*.csv" 
Local cTitulo  := "Busca diretorio"
Local nOpcoes  := GETF_LOCALHARD

Static oDlg

if MsgYesNO("Importa Cadastro de Clientes?","Importação do Cadastro de Clientes")

  DEFINE MSDIALOG oDlg TITLE "Importação do Cadastro de Clientes SOLVIMM" FROM 000, 000  TO 250, 500 COLORS 0, 16777215 PIXEL

    @ 045, 014 SAY oSay1 PROMPT "Local do arquivo" SIZE 100, 013 OF oDlg FONT oFontArial10 COLORS 0, 16777215 PIXEL
    @ 042, 069 MSGET oGet1 VAR cGet1 SIZE 131, 012 OF oDlg COLORS 0, 16777215 PIXEL
    @ 100, 135 BUTTON oButton1 PROMPT "&Confirmar" SIZE 037, 012 OF oDlg ACTION Processa({ || RunProce(cGet1),oDlg:End() },"Importação Cadastro de Clientes","Por favor, aguarde! Importando registros...",.F.) PIXEL
    @ 100, 180 BUTTON oButton2 PROMPT "C&ancelar" SIZE 037, 012 OF oDlg ACTION oDlg:End() PIXEL
    @ 042, 204 BUTTON oButton3 PROMPT "..." SIZE 012, 012 OF oDlg ACTION cGet1 := cGetFile(cMascara,cTitulo,/*nMascpadrao*/,/*cDirinicial*/,.T.,nOpcoes,.T.,.T.)  PIXEL

  ACTIVATE MSDIALOG oDlg CENTERED
	MsgInfo("Clientes importados com sucesso!!!", "Parabens")
endif

return

//---------------------------------------------------------------------------//
/*/{Protheus.doc} RunProc
description : Processamento do arquivo
@type function
@version  
@author Patini
/*/
//----------------------------------------------------------------------------//
Static Function RunProce(cPath)
Private nContador:=0
Private  nHdl      := FT_FUse(cPath)
Private  nHdl2         
Private  cNewPath
Private  nTamFile  := 0
Private  aReg      := {}
Private  cAux   := ""
Private  i
Private  cError    := "" 
Private  cMemoPath := Left(cPath, RAt("\", cPath))+"error"+FWTimeStamp(1)+".txt"
//Private  cCodClie  := PegCodClie()
Private  aSA1Auto  := {}
Private  aAI0Auto  := {} 
//Private  nOpcAuto  := nOpc //MODEL_OPERATION_INSERT
Private  lRet      := .T.
Private  aLog      := {}
Private  nX
Private  lParam    := GetMV("MV_MVCSA1")  //Parametro para identificar se esta usando rotina em mvc CRMA980 = .T. OU MATA030 = .F.
Private lMsErroAuto     := .F.
Private lMsHelpAuto	    := .T.
Private lAutoErrNoFile  := .T.

If nHdl == -1
    MsgInfo("O arquivo informado não pode ser aberto!","Atencao!")
    return(.F.)
Endif

// log file
cNewPath := substr( cPath,1,len(alltrim(cPath))-4 )
cNewPath := cNewPath+"_"+substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)+".log"

nHdl2 := FCREATE(cNewPath)

If nHdl2 = -1
	MsgInfo("Erro ao criar arquivo - error " + Str(Ferror()),"Atenção!")
	Return(.F.)
endif

nTamFile 	:= FT_FLastRec()

FT_FGoTop()              	

ProcRegua(nTamFile)			

FT_FSkip() // pula a primeira linha do cabeçalho

while !FT_FEOF()
	
  cBuffer := FT_FReadLn()
	aReg    := separa(cBuffer,";",.T.)
  
  //tratamento para A1_CGC cnpj/cpf/A1_PESSOA
    if cvaltochar(len(aReg[2])) >= "14"
      _cCGC:= alltrim(aReg[2])  //A1_CGC  == CNPJ
      _cPessoa:= "J"            //A1_TIPO 
    Else 
      _cCGC:= alltrim(aReg[2])         //A1_CGC  == CPF
      _cPessoa:="F"             //A1_PESSOA
    Endif
  
  //tratamento para A1_END +A1_NUMERO + A1_COMPLEM
    _cEnd := alltrim(aReg[8])
    _cNumero := alltrim(aReg[9])
    _cComplem:=  alltrim(aReg[10])
    If (len(alltrim(aReg[8]))) > 0
      _cEnd1 := (_cEnd+" "+_cNumero+" "+_cComplem )
    Endif  

  //tratamento para inscrição estadual
  if Upper(alltrim(aReg[6])) <> ''
    cIE := alltrim(aReg[6])
    aReg[6] := upper(alltrim(cIE))    
  else
    aReg[6] := "ISENTO"
  endif
  
  //tratamento para a Inscricao municipal
  if Upper(alltrim(aReg[5])) <> '' 
    cIM := alltrim(aReg[5])
    aReg[5] := upper(alltrim(cIM))
  else
    aReg[5] := "ISENTO"
  endif

  if Len(aReg) < 17
    fwrite( nHdl2, "tamanho do registro inválido" + CRLF )
    IncProc()
    FT_FSkip()
    loop
  endif

    //Pegando o codigo de DDD para carregar o A1_DDD
    If !empty(aReg[17]) 
      _cDDD := substr(aReg[17],1,3)
    Endif

    //Pego o numero de telefone sem o DDD
    If !empty(aReg[17]) 
        _cTelef :=  SubStr(aReg[17],5)
    Endif
    
    if empty(aReg[6]) 
        //fwrite( nHdl2, strzero(val(aReg[01]),6) + "INSCR ESTADUAL INVALIDA."  + CRLF )
        cError += "IE invalido"  + ' [Cliente.: '+ cValToChar(aReg[04]) + ']' + ' [I.E.: ' + cValToChar(aReg[6]) + ']' + chr(13) + chr(10)
    endif

  // VALIDO COD MUNICIPIO
      _cCodMun := Posicione("CC2",4,xFilial("CC2")+ upper(alltrim(aReg[13])+alltrim(aReg[12])),"CC2_CODMUN")
      _cMun    := upper(alltrim(aReg[12]))
    If Empty(_cCodMun) 
      cError += "Codigo do Municipio invalido."  + ' [Cliente.: '+ cValToChar(aReg[04]) + ']' + ' [Município: ' + _cMun + ']' + chr(13) + chr(10)
    Endif

    //Chama rotina de inclusão do cadastro de cliente.
    postNew(aReg,3)

  IncProc()

  FT_FSkip()

EndDo

return

//------------------------------------------------------------------------------//
/*/{Protheus.doc} postNewRec
description  : processa a inclusao dos registros para a tabela SA1
@type function
@version  
@author Patini
/*/
//-------------------------------------------------------------------------------//
Static Function postNew(aReg)
Local cQuery:= ""
Local cCodigo := ""
//controle de numeracao
cQuery:=" SELECT MAX(A1_COD) CodSA1 "
cQuery+=" FROM "+RetSqlName("SA1")+ ' SA1 ' 
cQuery+=" WHERE D_E_L_E_T_='' " 
cQuery+=" GROUP BY A1_COD  "
cQuery+=" ORDER BY A1_COD DESC "
  If Select("TPSA1") > 0
		dbSelectArea("TPSA1")
	  ("TPSA1")->(dbCloseArea())
	EndIf
MEMOWRITE('C:\postnew.sql',cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TPSA1",.T.,.T.)
cCodigo :=SOMA1(ALLTRIM(TPSA1->CodSA1)) 

//----------------------------------
// Dados do Cliente
//----------------------------------
aAdd(aSA1Auto,{"A1_FILIAL"  , alltrim(xFilial('SA1'))                                  , Nil})
aAdd(aSA1Auto,{"A1_COD"     , cCodigo                                                 , Nil}) //GETSXENUM('SA1','A1_COD') 
aAdd(aSA1Auto,{"A1_LOJA"    , "01"                                                     , Nil})
aAdd(aSA1Auto,{"A1_NOME"    , UPPER(NoAcento(AnsiToOem(substr(aReg[03],1,TamSx3("A1_NOME")[1])) )) , Nil})
aAdd(aSA1Auto,{"A1_PESSOA"  , _cPessoa                                                 , Nil})
aAdd(aSA1Auto,{"A1_END"     , UPPER(NoAcento(AnsiToOem(alltrim(_cEnd1))))              , Nil}) 
aAdd(aSA1Auto,{"A1_NREDUZ"  , UPPER(NoAcento(AnsiToOem(substr(aReg[4],1,TamSx3("A1_NREDUZ")[1])) ) )        , Nil}) 
aAdd(aSA1Auto,{"A1_BAIRRO"  , UPPER(NoAcento(AnsiToOem(substr(alltrim(aReg[11]),1,TamSx3("A1_BAIRRO")[1])))), Nil})
aAdd(aSA1Auto,{"A1_TIPO"    , "F"                                                      , Nil}) 
aAdd(aSA1Auto,{"A1_EST"     , aReg[13]                                                 , Nil})
aAdd(aSA1Auto,{"A1_CEP"     , aReg[14]                                                 , Nil})
aAdd(aSA1Auto,{"A1_COD_MUN" , _cCodMun                                                 , Nil})
aAdd(aSA1Auto,{"A1_MUN"    , UPPER(_cMun)                                             , Nil})
aAdd(aSA1Auto,{"A1_DDD"     , _cDDD                                                    , Nil})
aAdd(aSA1Auto,{"A1_TEL"     , _cTelef                                                  , Nil})
aAdd(aSA1Auto,{"A1_CGC"     , _cCGC                                                    , Nil})
aAdd(aSA1Auto,{"A1_INSCR"   , aReg[6]                                                  , Nil}) //INSC ESTADUAL
aAdd(aSA1Auto,{"A1_INSCRM"  , aReg[5]                                                  , Nil}) //INSC MUNICIPAL
aAdd(aSA1Auto,{"A1_RECISS"  , aReg[7]                                                  , Nil})
aAdd(aSA1Auto,{"A1_CODPAIS" , "105"                                                   , Nil})
aAdd(aSA1Auto,{"A1_EMAIL"   , aReg[16]                                                 , Nil})

Begin Transaction
If lParam == .T.
  MSExecAuto({|x, y| CRMA980(x, y)}, aSA1Auto, 3)
Else
  MSExecAuto({|x, y| MATA030(x, y)}, aSA1Auto, 3)
Endif

if lMsErroAuto
  DisarmTransaction
  lMsErroAuto := .f.
  nContador++
  RecLock("SA1", .T.)
    SA1->A1_FILIAL  := alltrim(xFilial('SA1'))                                                
    SA1->A1_COD     := cCodigo//GETSXENUM('SA1','A1_COD')                             
    SA1->A1_LOJA    := '01'                                           
    SA1->A1_NOME    := UPPER(NoAcento(AnsiToOem(substr(aReg[03],1,TamSx3("A1_NOME")[1])) ))
    SA1->A1_PESSOA  := _cPessoa                                  
    SA1->A1_END     := UPPER(NoAcento(AnsiToOem(alltrim(_cEnd1))))                                  
    SA1->A1_NREDUZ  := UPPER(NoAcento(AnsiToOem(substr(aReg[4],1,TamSx3("A1_NREDUZ")[1])) ) )
    SA1->A1_BAIRRO  := UPPER(NoAcento(AnsiToOem(substr(alltrim(aReg[11]),1,TamSx3("A1_BAIRRO")[1]))))
    SA1->A1_TIPO    := "F"                                             
    SA1->A1_EST     := aReg[13]                                           
    SA1->A1_CEP     := aReg[14]                                           
    SA1->A1_COD_MUN :=  _cCodMun                                               
    SA1->A1_MUN    :=  UPPER(_cMun)                                     
    SA1->A1_DDD     :=  _cDDD                                               
    SA1->A1_TEL     :=  _cTelef                                             
    SA1->A1_CGC     :=  _cCGC                                              
    SA1->A1_INSCR   :=  aReg[6]                                                
    SA1->A1_INSCRM  :=  aReg[5]                                                
    SA1->A1_RECISS  :=  aReg[7]          
    SA1->A1_CODPAIS := '105'
    SA1->A1_EMAIL   := aReg[16]                                        
  MsUnlock('SA1')
ENDIF 
//  U_MsgTimer1(2,"<B>CLIENTE</B> " + SA1->A1_COD + "<B> CADASTRADO COM SUCESSO:</B>", "ATENÇÃO:" +cUserName, MT_ISUCCES,MT_TDEFAULT)
End Transaction
Return lMsErroAuto
