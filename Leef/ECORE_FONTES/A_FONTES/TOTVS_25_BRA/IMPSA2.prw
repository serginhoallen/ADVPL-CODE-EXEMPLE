#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'       
#DEFINE ENTER chr(13)+chr(10)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : IMPSA2                                                      ±±
±± Autor     : Leandro - RPO Soluções                                      ±±
±± Data      : 03/01/2023                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Rotina q gera importa SA2 de arquivo EXCELL                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Leef tecnologia                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 
User Function IMPSA2
// Declaracao de variavel
Private nOpc        :=  0
Private cCadastro   :=  "Ler arquivo XLSX"
Private aSay        :=  {}
Private aButton     :=  {}
Private aEntrega	:=	{}

// TELA
aAdd( aSay, "O objetivo desta rotina e efetuar a leitura e importacao de um arquivo csv" )

aAdd( aButton, { 1,.T.,{|| nOpc := 1,FechaBatch()}})
aAdd( aButton, { 2,.T.,{|| FechaBatch()}})

FormBatch( cCadastro, aSay, aButton )

If nOpc == 1
	Processa( {|| aEntrega:=Import() }, "Importando Arquivo CSV.......")
	If Len(aEntrega) <> 0
		Processa( {|| Atualiza(aEntrega)}, "Atualizando cadastro de fornecedores - SA2...")
	Else
		MsgStop("Atenção Não Foi Possível Efetuar a Leitura Correta do Arquivo de Importação, Verifique !!!")
	EndIf
Endif

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : Import                                                      ±±
±± Autor     : Leandro - RPO Soluções                                      ±±
±± Data      : 03/01/2023                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Importa SA2                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Leef tecnologia                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 
Static Function Atualiza(aEntrega)
// Declaracao de variavel 
Local nPos := 1

For nPOs := 2 To Len(aEntrega)

    // BLoqueia o registro para alteração    
    If RECLOCK("SA2", .T.) 

        cCOD := GETSX8NUM("SA2","A2_COD")
        SA2->A2_FILIAL  :=  XFILIAL("SA2")
        SA2->A2_COD     :=  cCOD
        SA2->A2_LOJA    :=  '01'        
        SA2->A2_CGC     :=  Limpa(aEntrega[nPOs][01])
	    SA2->A2_NOME    :=  aEntrega[nPOs][02]	
	    SA2->A2_NREDUZ  :=  aEntrega[nPOs][03]	
	    SA2->A2_BAIRRO  :=  aEntrega[nPOs][04]	
	    SA2->A2_MUN     :=  aEntrega[nPOs][05]	
	    SA2->A2_EST     :=  aEntrega[nPOs][06]	
	    SA2->A2_CEP     :=  Limpa(aEntrega[nPOs][07])
	    SA2->A2_TEL     :=  Limpa(aEntrega[nPOs][08])
	    SA2->A2_EMAIL   :=  aEntrega[nPOs][09]	
	    SA2->A2_INSCR   :=  Limpa(aEntrega[nPOs][10])	
	    //SEM CAMPO     :=  aEntrega[nPOs][11]	
	    //SEM CAMPO     :=  aEntrega[nPOs][12]	
	    //SEM CAMPO     :=  aEntrega[nPOs][13]	
	    //SA2->A2_PAISDES :=  aEntrega[nPOs][14]	
	    //SEM CAMPO     :=  aEntrega[nPOs][15]	
	    SA2->A2_TIPO    :=  IIF(Alltrim(aEntrega[nPOs][16])$"Jurídico","J","F")
               
        // Campos extra       
        SA2->A2_COD_MUN :=  BuscaMun(aEntrega[nPOs][05],aEntrega[nPOs][06])
        SA2->A2_MSBLQL  :=  '2'

        // Destrava o registro
        MSUNLOCK()  

        ConfirmSX8()

    Endif

Next

Return

Static Function BuscaMun(_pMunic,_pEst)
Local _aArea 	:= GetArea()
Local _cAlAux 	:= GetNextAlias()
Local _cQuery 	:= ""
Local _cRet 	:= ""

// Primeiro verifica se encontra pelo nome
_cQuery := "SELECT CC2.CC2_CODMUN, CC2.CC2_MUN "
_cQuery += "  FROM " + RetSqlName("CC2") + " CC2 "
_cQuery += " WHERE CC2.CC2_FILIAL = '" + xFilial("CC2") + "' "
_cQuery += "   AND CC2.CC2_EST = '" + Alltrim(_pEst) + "' "
_cQuery += "   AND CC2.CC2_MUN LIKE '" + Alltrim(UPPER(TiraGraf(_pMunic))) + "%' "
_cQuery += "   AND CC2.D_E_L_E_T_ <> '*' "
TCQUERY _cQuery NEW ALIAS (_cAlAux)

While !(_cAlAux)->(EOF())
	If Alltrim((_cAlAux)->CC2_MUN) == Alltrim(UPPER(TiraGraf(_pMunic)))
		_cRet := (_cAlAux)->CC2_CODMUN
		Exit
	Endif
	(_cAlAux)->(dbSkip())
Enddo
(_cAlAux)->(dbCloseArea())
RestArea(_aArea)
Return(_cRet)

Static Function Limpa(cConteudo)

cConteudo := StrTran(cConteudo, "'", "")
cConteudo := StrTran(cConteudo, ".", "")
cConteudo := StrTran(cConteudo, "/", "")
cConteudo := StrTran(cConteudo, "(", "")
cConteudo := StrTran(cConteudo, ")", "")
cConteudo := StrTran(cConteudo, "#", "")
cConteudo := StrTran(cConteudo, "%", "")
cConteudo := StrTran(cConteudo, "*", "")
cConteudo := StrTran(cConteudo, "&", "E")
cConteudo := StrTran(cConteudo, ">", "")
cConteudo := StrTran(cConteudo, "<", "")
cConteudo := StrTran(cConteudo, "!", "")
cConteudo := StrTran(cConteudo, "@", "")
cConteudo := StrTran(cConteudo, "$", "")
cConteudo := StrTran(cConteudo, "(", "")
cConteudo := StrTran(cConteudo, ")", "")
cConteudo := StrTran(cConteudo, "_", "")
cConteudo := StrTran(cConteudo, "-", "")
cConteudo := StrTran(cConteudo, "=", "")
cConteudo := StrTran(cConteudo, "+", "")
cConteudo := StrTran(cConteudo, "{", "")
cConteudo := StrTran(cConteudo, "}", "")
cConteudo := StrTran(cConteudo, "[", "")
cConteudo := StrTran(cConteudo, "]", "")
cConteudo := StrTran(cConteudo, "/", "")
cConteudo := StrTran(cConteudo, "?", "")
cConteudo := StrTran(cConteudo, ".", "")
cConteudo := StrTran(cConteudo, "\", "")
cConteudo := StrTran(cConteudo, "|", "")
cConteudo := StrTran(cConteudo, ":", "")
cConteudo := StrTran(cConteudo, ";", "")
cConteudo := StrTran(cConteudo, '"', '')
cConteudo := StrTran(cConteudo, '°', '')
cConteudo := StrTran(cConteudo, 'ª', '')

Return cConteudo


/*
+----------------------------------------------------------------------------------+
! Função    ! TiraGraf     ! Autor ! Cleverson Funaki         ! Data !  26/04/2019 !
+-----------+--------------+-------+--------------------------+------+-------------+
! Parâmetros! _sOrig                                   						       !
+-----------+----------------------------------------------------------------------+
! Retorno   ! _sRet                    	                                           !
+-----------+----------------------------------------------------------------------+
! Descricao ! Remove caracteres especiais									       !
+-----------+----------------------------------------------------------------------+
*/
Static function TiraGraf (_sOrig)
	local _sRet := _sOrig
	if !empty(_sRet) .OR. _sRet <> NIL
		_sRet = strtran (_sRet, "á", "a")
		_sRet = strtran (_sRet, "é", "e")
		_sRet = strtran (_sRet, "í", "i")
		_sRet = strtran (_sRet, "ó", "o")
		_sRet = strtran (_sRet, "ú", "u")
		_SRET = STRTRAN (_SRET, "Á", "A")
		_SRET = STRTRAN (_SRET, "É", "E")
		_SRET = STRTRAN (_SRET, "Í", "I")
		_SRET = STRTRAN (_SRET, "Ó", "O")
		_SRET = STRTRAN (_SRET, "Ú", "U")
		_sRet = strtran (_sRet, "ã", "a")
		_sRet = strtran (_sRet, "õ", "o")
		_SRET = STRTRAN (_SRET, "Ã", "A")
		_SRET = STRTRAN (_SRET, "Õ", "O")
		_sRet = strtran (_sRet, "â", "a")
		_sRet = strtran (_sRet, "ê", "e")
		_sRet = strtran (_sRet, "î", "i")
		_sRet = strtran (_sRet, "ô", "o")
		_sRet = strtran (_sRet, "û", "u")
		_SRET = STRTRAN (_SRET, "Â", "A")
		_SRET = STRTRAN (_SRET, "Ê", "E")
		_SRET = STRTRAN (_SRET, "Î", "I")
		_SRET = STRTRAN (_SRET, "Ô", "O")
		_SRET = STRTRAN (_SRET, "Û", "U")
		_sRet = strtran (_sRet, "ç", "c")
		_sRet = strtran (_sRet, "Ç", "C")
		_sRet = strtran (_sRet, "à", "a")
		_sRet = strtran (_sRet, "À", "A")
		_sRet = strtran (_sRet, "º", ".")
		_sRet = strtran (_sRet, "ª", ".")
		_sRet = strtran (_sRet, "#", ".")
		_sRet = strtran (_sRet, "@", ".")
		_sRet = strtran (_sRet, '"', " ")
		_sRet = strtran (_sRet, "'", " ")
		_sRet = strtran (_sRet, "&", "E")
		_sRet = strtran (_sRet, chr (9), " ") // TAB
		_sRet = strtran (_sRet, "³", "3")
		_sRet = strtran (_sRet, "ø", "0")
		_sRet = strtran (_sRet, "”", " ")
		_sRet = strtran (_sRet, "  ", " ")
		_sRet = strtran (_sRet, "²", "2")
		_sRet = strtran (_sRet, "¼", "1/4")
		_sRet = strtran (_sRet, "<", " ")
		_sRet = strtran (_sRet, ">", " ")
		_sRet = strtran (_sRet, "€", " ")
	Endif
return _sRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : Import      sipa@7016                                                ±±
±± Autor     : Leandro - RPO Soluções                                      ±±
±± Data      : 03/01/2023                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Importa SA2                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Leef tecnologia                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 
Static Function Import()
// Declaracao
Local cFileOpen := ""
Local cTitulo1  := "Selecione o arquivo"
Local cExtens	:= "Arquivo CSV | *.CSV"
Local aRet
/*
_________________________________________________________
cGetFile(<ExpC1>,<ExpC2>,<ExpN1>,<ExpC3>,<ExpL1>,<ExpN2>)
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
<ExpC1> - Expressao de filtro
<ExpC2> - Titulo da janela
<ExpN1> - Numero de mascara default 1 para *.Exe
<ExpC3> - Diretório inicial se necessário
<ExpL1> - .F. botão salvar - .T. botão abrir
<ExpN2> - Mascara de bits para escolher as opções de visualização do objeto (prconst.ch)
*/
cFileOpen := cGetFile(cExtens,cTitulo1,2,,.T.,GETF_LOCALHARD+GETF_NETWORKDRIVE,.T.)

If !File(cFileOpen)
	MsgAlert("Arquivo: "+cFileOpen+" não localizado",cCadastro)
	Return(.F.)
else
    aRet := IntegraArq(cFileOpen)
Endif

Return(aRet)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : IntegraArq                                                  ±±
±± Autor     : Leandro - RPO Soluções                                      ±±
±± Data      : 03/01/2023                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Converte o arquivo para CSV                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Leef tecnologia                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 
Static Function IntegraArq(cArq)
// Declaracao de variavel
//Local lConv         := .F.
//Local aArquivos     :=  {cArq}
Local aRet          
//Converte arquivos xls para csv copiando para a pasta temp
//MsAguarde({||ConOut("Começou conversão do arquivo "+cArq+" - "+Time()),lConv:=ConvArqs(aArquivos)},"Convertendo arquivos","Convertendo arquivos")

//If lConv

   //Carrega do xls no array
   //ConOut("Terminou conversão do arquivo "+cArq+ " - "+Time())   

   //ConOut("Começou carregamento do arquivo "+cArq+ " - "+Time())
   
   Processa( {||aRet:=CargaArray(AllTrim(cArq))},"Aguarde, carregando planilha..."+ENTER+"Pode demorar") 
   
   //ConOut("Terminou carregamento do arquivo "+cArq+ " - "+Time())
   
//EndIf

Return aRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  :      ConvArqs                                               ±±
±± Autor     : Leandro - RPO Soluções                                      ±±
±± Data      : 03/01/2023                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Converte o arquivo para CSV                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Leef tecnologia                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 
Static Function convArqs(aArqs)
// Declaracao de variavel
Local oExcelApp
Local cNomeXLS      :=  ""
Local cFile         :=  ""
Local cExtensao     :=  ""
Local i             :=  1
Local j             :=  1
Local aExtensao     :=  {}
Local cPath         :=  ""
Local cFileName     :=  ""
Local cExtension    :=  ""
Local cTemp         := GetTempPath() //pega caminho do temp do client
Local cDrive        :=  ""
Local cArqMacro     :=  "XLS2DBF.XLA"
Local cSystem    := Upper(GetSrvProfString("STARTPATH",""))//Pega o caminho do sistema
Local cOrigem := ""

//Loop em todos arquivos que serão convertidos
For i := 1 To Len(aArqs)      

    If !"." $ AllTrim(aArqs[i])   
        //Passa por aqui para verifica se a extensão do arquivo é .xls ou .xlsx
        aExtensao := Directory(cOrigem+AllTrim(aArqs[i])+".*")
        For j := 1 To Len(aExtensao)
            If "XLSX" $ Upper(aExtensao[j][1])
                cExtensao := SubStr(aExtensao[j][1],Rat(".",aExtensao[j][1]),Len(aExtensao[j][1])+1-Rat(".",aExtensao[j][1]))
                Exit
            EndIf
        Next j
    EndIf
   
    //Recebe o nome do arquivo corrente
    cNomeXLS := AllTrim(aArqs[i])
    cFile    := cOrigem+cNomeXLS+cExtensao
   
    If !File(cFile)
      MsgInfo("O arquivo "+cFile+" não foi encontrado!" ,"Arquivo")      
      Return .F.
    EndIf

    //HB_FNameSplit( cNomeXLS, @cPath, @cFileName, @cExtension )
    SplitPath(cNomeXLS, @cDrive, @cPath, @cFileName, @cExtension )
 
    //Verifica se existe o arquivo na pasta temporaria e apaga
    If File(cTemp+cFileName+cExtension)
      fErase(cTemp+cFileName+cExtension)
    EndIf                 
   
    //Copia o arquivo XLS para o Temporario para ser executado
    If !AvCpyFile(cFile,cTemp+cFileName+cExtension,.F.) 
      MsgInfo("Problemas na copia do arquivo "+cFile+" para "+cTemp+cFileName+cExtension ,"AvCpyFile()")
      Return .F.
    EndIf                                       
   
    //Apaga macro da pasta temporária se existir
    If File(cTemp+cArqMacro)
        fErase(cTemp+cArqMacro)
    EndIf

    //Copia o arquivo XLA para o Temporario para ser executado
    If !AvCpyFile(cSystem+cArqMacro,cTemp+cArqMacro,.F.) 
        MsgInfo("Problemas na copia do arquivo "+cSystem+cArqMacro+"para"+cTemp+cArqMacro ,"AvCpyFile()")
        Return .F.
    EndIf
   
    //Exclui o arquivo antigo (se existir)
    If File(cTemp+cNomeXLS+".csv")
        fErase(cTemp+cNomeXLS+".csv")
    EndIf
   
    //Inicializa o objeto para executar a macro
    oExcelApp := MsExcel():New()             
   
    //Define qual o caminho da macro a ser executada
    oExcelApp:WorkBooks:Open(cTemp+cArqMacro)       
   
    //Executa a macro passando como parametro da macro o caminho e o nome do excel corrente
    oExcelApp:Run(cArqMacro+'!XLS2DBF',cTemp,cFileName+cExtension)
   
    //Fecha a macro sem salvar
    //oExcelApp:WorkBooks:Close('savechanges:=False')
   
    //Sai do arquivo e destrói o objeto
    oExcelApp:Quit()
    oExcelApp:Destroy()

    //Exclui o Arquivo excel da temp
    fErase(cTemp+cNomeXLS+cExtensao)
  
    //Exclui a Macro no diretorio temporario    
    fErase(cTemp+cArqMacro) 
   
Next i

Return .T. 
Static Function CargaArray(cArq)
Local cLinha  := ""
Local nLin    := 1 
Local nTotLin := 0
Local aDados  := {}
Local cPath         :=  ""
Local cFileName     :=  ""
Local cExtension    :=  ""
Local cTemp         := GetTempPath() //pega caminho do temp do client
Local cDrive        :=  ""
Local cFile   := ""//cTemp + cArq + ".csv"
Local nHandle := 0
Local NLINTIT

 //HB_FNameSplit( cNomeXLS, @cPath, @cFileName, @cExtension )
SplitPath(cArq, @cDrive, @cPath, @cFileName, @cExtension )

cFile   := cArq //cTemp + cFileName + ".csv"

//abre o arquivo csv gerado na temp
nHandle := Ft_Fuse(cFile)
If nHandle == -1
   Return aDados
EndIf
Ft_FGoTop()                                                         
nLinTot := FT_FLastRec()-1
ProcRegua(nLinTot)

//percorre todas linhas do arquivo csv
Do While !Ft_FEof()
   //exibe a linha a ser lida
   IncProc("Carregando Linha "+AllTrim(Str(nLin))+" de "+AllTrim(Str(nLinTot)))
   nLin++
   //le a linha
   cLinha := Ft_FReadLn()
   //verifica se a linha está em branco, se estiver pula
   If Empty(AllTrim(StrTran(cLinha,';','')))
      Ft_FSkip()
      Loop
   EndIf
   //transforma as aspas duplas em aspas simples
   cLinha := StrTran(cLinha,'"',"'")
   cLinha := '{"'+cLinha+'"}' 
   //adiciona o cLinha no array trocando o delimitador ; por , para ser reconhecido como elementos de um array 
   cLinha := StrTran(cLinha,';','","')
   aAdd(aDados, &cLinha)
   
   //passa para a próxima linha
   FT_FSkip()
   //
EndDo

//libera o arquivo CSV
FT_FUse()             

//Exclui o arquivo csv
If File(cFile)
   FErase(cFile)
EndIf

Return aDados
