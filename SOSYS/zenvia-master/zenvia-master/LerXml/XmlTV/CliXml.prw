#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: CliXml.PRW                                                                ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight            				##
// Data......: 09/06/2020                                                           ##
// Objetivo..: Cadastrar cliente automático com base no Xml                         ##
//					                                            					##
// ###################################################################################

User Function CliXml(oLido)

    Local aSA1Auto  := {}
    Local aRegCC2   := {}
    Local nOpcAuto  := 3//MODEL_OPERATION_INSERT
    Local nRet      := 0
    Local cNum      := ""
    Local cPais     := ""
    //Local cEstrang  := ""
    Local cCodPais  := ""
    Local cDdd      := ""
    Local cTel      := ""
    Local cQuery    := ""
    Local cNome     := ""
    Local cCodMun   := ""
    Local cEst      := ""
    Local cCGC      := ""
    Local cCep      := ""
    Local cTipo     := ""
    Local cEmail    := ""
    Local cComplem  := ""
    Local cBairro   := ""
    Local cEnd      := ""
    Local cPessoa   := ""
    Local cMun      := ""
    Local cNomeFant := ""
    Local cNull     := "NULL"

    Private lMsErroAuto := .F.
    
    cNum := GetSxeNum("SA1", "A1_COD")

    IIF( Select('T_CC2')  !=0, T_CC2->(DbCLoseArea()  ), ) // Pegando dados da cidade
	cQuery := "SELECT * FROM " + RetSqlName("CC2") + " WHERE D_E_L_E_T_ <> '*' AND CC2_CDSIAF = '"+OLIDO:_NFSE:_TOMADOR:_CIDADE:TEXT+"'"
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_CC2", .F., .T.)

    aRegCC2 := {} 							// Limpa Array
	WHILE T_CC2->(!EOF()) 					// Salva o Índice 1
        Aadd(aRegCC2,{T_CC2->CC2_EST,T_CC2->CC2_CODMUN})
        T_CC2->(dbSkip()) 					// Próximo registro
    EndDo
    T_CC2->(dbCloseArea())

    If len(aRegCC2) == 1 // Se encontra a cidade, pega o estado
        cPais    := "105"
        cCodPais := "01058"
        cTipo    := "F"
        cEst     := aRegCC2[1][1]
        cCodMun  := aRegCC2[1][2]
    else
        cTipo    := "F"
        cPais    := "105"
        cCodPais := "01058"

        iF  OLIDO:_NFSE:_TOMADOR:_ESTADO:TEXT == "0" .OR. empty(OLIDO:_NFSE:_TOMADOR:_ESTADO:TEXT )
            nRet := 3
            Return nRet
        Else
            cEst := OLIDO:_NFSE:_TOMADOR:_ESTADO:TEXT 
            If !empty(OLIDO:_NFSE:_TOMADOR:_CIDADE:TEXT) .AND.  OLIDO:_NFSE:_TOMADOR:_CIDADE:TEXT <> "0"
                cCodMun := Substr(OLIDO:_NFSE:_TOMADOR:_CIDADE:TEXT,3,7)
            Endif
        Endif
    Endif
    /*ElseIf len(aRegCC2) == 0 // Se não encontra cidade cadastra como internacional
        If UPPER(OLIDO:_NFSE:_TOMADOR:_TIPO:TEXT) == "E"
            dbSelectArea("SYA")	
	        dbSetOrder(2) // Busca pelo país que vem entre parenteses
            cPt1 := "("
            cPt2 := ")"
            cEstrang := AllTrim(UPPER(SubStr(oLido:_NFSE:_TOMADOR:_CIDADE:TEXT,At(cPt1,oLido:_NFSE:_TOMADOR:_CIDADE:TEXT)+1,At(cPt2,oLido:_NFSE:_TOMADOR:_CIDADE:TEXT) - At(cPt1,oLido:_NFSE:_TOMADOR:_CIDADE:TEXT)-1)))
            If cEstrang == "ESTADOS UNIDOS DA AMÉRICA"
                cEstrang := 'ESTADOS UNIDOS'
            EndIf 
            If dbSeek( SYA->( xFilial("SYA") + PadR( cEstrang , TamSX3("YA_DESCR")[01] ) ))
                cPais    := SYA->YA_CODGI
                cCodPais := StrZero(Val(AllTrim(SYA->YA_SISEXP)),5)
                cTipo    := "X"
                cEst     := "EX"
                cCodMun  := "99999"
                cCGC := "00000000000000"
                cMun := 'EXTERIOR                                                    '
                cBairro := AllTrim(UPPER(SubStr(oLido:_NFSE:_TOMADOR:_CIDADE:TEXT,1,At(cPt1,oLido:_NFSE:_TOMADOR:_CIDADE:TEXT)-1)))
                cCep := OLIDO:_NFSE:_TOMADOR:_CEP:TEXT
                IIF(Empty(cCep), cCep := "00000000", )
                SYA->(dbCloseArea())
            else // retorna o erro se não encontrar o país
                nRet := 3
                Return nRet
            EndIf
        Else // Retorna erro se não encontrar a tag ou for estrangeiro
            nRet := 4
            Return nRet
        EndIf
    ElseIf len(aRegCC2) > 1  // Caso mais de uma cidade cadastro manual
        nRet := 0
        Return nRet*/

    
    // Pega os campos do Xml
    If Empty(OLIDO:_NFSE:_TOMADOR:_DDD_FONE_COMERCIAL:TEXT) // Pega os dados telefônicos se existir
        If !Empty(OLIDO:_NFSE:_TOMADOR:_DDD_FONE_RESIDENCIAL:TEXT)
            cDdd := OLIDO:_NFSE:_TOMADOR:_DDD_FONE_RESIDENCIAL:TEXT
            cTel := OLIDO:_NFSE:_TOMADOR:_FONE_RESIDENCIAL:TEXT
        EndIf 
    Else  
        cDdd := OLIDO:_NFSE:_TOMADOR:_DDD_FONE_COMERCIAL:TEXT
        cTel := OLIDO:_NFSE:_TOMADOR:_FONE_COMERCIAL:TEXT
    EndIf

    If Empty(UPPER(OLIDO:_NFSE:_TOMADOR:_SOBRENOME_NOME_FANTASIA:TEXT)) .OR. OLIDO:_NFSE:_TOMADOR:_SOBRENOME_NOME_FANTASIA:TEXT == '0' // Sem nome Fanztasia coloca a razao social
        cNomeFant := SubStr(UPPER(OLIDO:_NFSE:_TOMADOR:_NOME_RAZAO_SOCIAL:TEXT),0,20)
    Else 
        cNomeFant := UPPER(OLIDO:_NFSE:_TOMADOR:_SOBRENOME_NOME_FANTASIA:TEXT)
    EndIf 

    If Empty(cCGC)
        cCGC := StrTran(oLido:_NFSE:_TOMADOR:_CPFCNPJ:TEXT,".","")
		cCGC := StrTran(cCGC,"/","")
		cCGC := StrTran(cCGC,"-","") 
        Do Case // Valida o tamanho do CPF/CNPJ
            Case len(cCGC) == 13                           // Valida CNPJ para adicionar '0' na busca
                cCGC := "0"+cCGC
            Case len(cCGC) == 12
                cCGC := "00"+cCGC
            Case len(cCGC) == 10                           // Valida CPF para adicionar '0' na busca
                cCGC := "0"+cCGC
            Case len(cCGC) == 09
                cCGC := "00"+cCGC
        EndCase
    EndIf 

    If Empty(cCep)
        cCep := OLIDO:_NFSE:_TOMADOR:_CEP:TEXT
        IIF(Empty(cCep), cCep := "00000000", )
    EndIf

    If Empty(cMun)
        cMun := UPPER(OLIDO:_NFSE:_TOMADOR:_CIDADE:TEXT)
    EndIf

    If Empty(cPessoa)
        If oLido:_NFSE:_TOMADOR:_TIPO:TEXT == "1" .OR. oLido:_NFSE:_TOMADOR:_TIPO:TEXT == 'F'
            cPessoa := "F"
        ElseIf oLido:_NFSE:_TOMADOR:_TIPO:TEXT == "2" .OR. oLido:_NFSE:_TOMADOR:_TIPO:TEXT == 'J'
            cPessoa := "J"
        EndIf
    EndIf

    If Empty(cEnd)
        cEnd := UPPER(OLIDO:_NFSE:_TOMADOR:_LOGRADOURO:TEXT)
        IIF(Empty(cEnd), cEnd := "NAO INFO NO XML", )
    EndIf

    If Empty(cBairro)
        cBairro := UPPER(OLIDO:_NFSE:_TOMADOR:_BAIRRO:TEXT)
        IIF(Empty(cBairro), cBairro := "NAO INFO NO XML", )
    EndIf

    If Empty(cComplem)
        cComplem := UPPER(OLIDO:_NFSE:_TOMADOR:_COMPLEMENTO:TEXT)
    EndIf

    If Empty(cEmail)
        cEmail := OLIDO:_NFSE:_TOMADOR:_EMAIL:TEXT
    EndIf

    If Empty(cNome)
        cNome := UPPER(OLIDO:_NFSE:_TOMADOR:_NOME_RAZAO_SOCIAL:TEXT)
    EndIf
        
    // Dados do Cliente
    aAdd(aSA1Auto,{"A1_COD"     , cNum      , Nil })
    aAdd(aSA1Auto,{"A1_LOJA"    , "01"      , Nil })
    aAdd(aSA1Auto,{"A1_NATUREZ" , "1000"    , Nil })
    aAdd(aSA1Auto,{"A1_TIPO"    , cTipo     , Nil })
    aAdd(aSA1Auto,{"A1_NREDUZ"  , cNomeFant , Nil }) 
    aAdd(aSA1Auto,{"A1_DDD"     , cDdd      , Nil })
    aAdd(aSA1Auto,{"A1_TEL"     , cTel      , Nil })
    aAdd(aSA1Auto,{"A1_EST"     , cEst      , Nil })
    aAdd(aSA1Auto,{"A1_COD_MUN" , cCodMun   , Nil }) // Deve ser colocado após o estado
    aAdd(aSA1Auto,{"A1_PAIS"    , cPais     , Nil })
    aAdd(aSA1Auto,{"A1_CODPAIS" , cCodPais  , Nil })
    aAdd(aSA1Auto,{"A1_NOME"    , cNome     , Nil })
    aAdd(aSA1Auto,{"A1_PESSOA"  , cPessoa   , Nil })
    aAdd(aSA1Auto,{"A1_END"     , cEnd      , Nil }) 
    aAdd(aSA1Auto,{"A1_BAIRRO"  , cBairro   , Nil }) 
    aAdd(aSA1Auto,{"A1_MUN"     , cMun      , Nil })
    aAdd(aSA1Auto,{"A1_COMPLEM" , cComplem  , Nil })
    aAdd(aSA1Auto,{"A1_CGC"     , cCGC      , Nil })
    aAdd(aSA1Auto,{"A1_EMAIL"   , cEmail    , Nil })
    aAdd(aSA1Auto,{"A1_CEP"     , cCep      , Nil })
    aAdd(aSA1Auto,{"A1_ESTADO"  , cNull     , Nil })
    MSExecAuto({|x,y| Mata030(x,y)},aSA1Auto,nOpcAuto)  // Chamada para cadastrar o cliente.

    If lMsErroAuto 
        ConOut("Erro ao incluir cliente.")
        //mostraerro()
        nRet := 1
    Else
        Conout("Cliente incluído com sucesso!")
        nRet := 2
    EndIf            
Return nRet 
