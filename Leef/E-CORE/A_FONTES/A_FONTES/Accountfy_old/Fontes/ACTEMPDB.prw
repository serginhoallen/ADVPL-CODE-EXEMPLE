#include 'protheus.ch'
#include 'topconn.ch'

/*/{Protheus.doc} ACTEMPDB
    Classe criação da tabela temporaria
    @type  User Function
    @author Fernando Oliveira Feres
    @since 26/10/2020
    @version 1.0
    @param param, param_type, param_descr
    @return return, return_type, return_description
    @example
    (examples)
    @see (links_or_references)
/*/
Class ACTEMPDB

    method new() constructor
    method criaTemp()
    method logNum()
    method DropTemp() 

    data dDataDe  as Date
    data dDataAte as Date
    data lClean   as Logical
    data cFil     as String
    data cLayout  as String

endClass

//-------------------------------------------------------------------
/*/{Protheus.doc} new
Método construtor
@author Fernando Oliveira Feres
@since   26/10/2020
@version 1.0
@param   dDataDe , Date , Data inicial de extraï¿½ï¿½o
@param   dDataAte ,Date, Data Final de extraï¿½ï¿½o
@param   lClean , Logico , variavel de control referente a limpeza da tabela
@param   cLayout , Carater , variavel referente ao codigo do layout
@return  object, self
/*/
//-------------------------------------------------------------------

method new(cFil,cLayout,lClean) class ACTEMPDB
    
    self:lClean     := lClean
    self:cLayout    := cLayout
    self:cFil       := cFil

return 

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaTemp
Método para criar a tabela temporaria
@author Fernando Oliveira Feres
@since   26/10/2020
@version 1.0
/*/
//-------------------------------------------------------------------
method criaTemp(cLayout, cCard, cFiliais, cData, lClean) CLASS ACTEMPDB

Local cQry       as character
Local lRet       as logical
Local cTabela    as character
Local nRec       as numeric
Local aCpos      as character
Local aSelect    as character
Local aCampos    as character
Local aCposCab    as character
Local aCposInt   as character
Local cId        as character
Local aCampId    as array
Local cNameIndex as character
Local nI
Local cDB        := TcGetDB()
Local cFilexp   := cFiliais

Private cNomeBlock  := ""
private cAliasZKU   := GetNextAlias()
private cAliasCT2   := GetNextAlias()
private cAliasTAB   := GetNextAlias()

lRet     := .T.
cTabela  := ""
nRec     := 0
aCpos    := ""
aCposCab := ""
aSelect  := {}
aCampos  := ""
aCposInt := ""
aSX3     := {}
aCampId  := {}
cId      := ""

conout("---> TABELA TEMPORARIA INICIO: " + TIME())

Begin transaction

    //Nome de tabela sugerido para criação da tmp
    cTabela := alltrim(ZKT->ZKT_NOMTEM) + cEmpAnt

    cId := Self:logNum() 


    if !lockbyname(cTabela)
        Msginfo("O processamento já está em andamento em outra instância e Não poderia existir a concorrência.")
        lret := .f.
        return .F.
    endif
    
    //Verifica se existe a tabela temporï¿½ria 
    
    beginSql alias cAliasZKU               
        SELECT *
        FROM %table:ZKU% ZKU (NOLOCK)
        WHERE ZKU.ZKU_FILIAL = %xFilial:ZKU%
        AND ZKU.ZKU_CODIGO = %Exp:cLayout%
        AND ZKU.%notDel%
    endsql

    //Verifica se existe o layout de depara
    if (cAliasZKU)->(!Eof())         
        while (cAliasZKU)->(!Eof())
            dbSelectArea("SX3")
            SX3->( dbsetorder(2) )
            SX3->( dbgotop() )
            SX3->( dbSeek( alltrim((cAliasZKU)->ZKU_CPPROT) ) )
            
            if SX3->X3_ARQUIVO == "CT1" .or. SX3->X3_ARQUIVO == "CT2" .or. SX3->X3_ARQUIVO == "CTT"
                If SX3->X3_CONTEXT <> "V"
                    aAdd(aSX3, {SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL, (cAliasZKU)->ZKU_ALIAS})  
                    
                    aCposCab += alltrim((cAliasZKU)->ZKU_ALIAS) + ","                
                    aCpos += alltrim(SX3->X3_CAMPO) + "," 
                EndIf
            Endif            
            (cAliasZKU)->(dbSkip())
        EndDo
    else
        ///Caso não exista o parametro de layout, o sistema irá considerar todas as colunas da CT2 e CT1
       DbSelectArea("SX3")
        SX3->(DbSetOrder(1))
        SX3->(DbSeek("CT1"))
        While !Eof() .and. SX3->X3_ARQUIVO == "CT1"
            If SX3->X3_CONTEXT <> "V"
                aAdd(aSX3, {SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})  
                aCpos += alltrim(SX3->X3_CAMPO) + "," 
            EndIf
            SX3->(dbSkip())
        EndDo 

        SX3->(dbGoTop())
        SX3->(DbSeek("CT2"))
        While !Eof() .and. SX3->X3_ARQUIVO == "CT2"
            If SX3->X3_CONTEXT <> "V"
                aAdd(aSX3, {SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})  
                aCpos += alltrim(SX3->X3_CAMPO) + "," 
            EndIf
            SX3->(dbSkip())
        EndDo      

        //Inclusao do campo CTT_CUSTO
        aAdd(aSX3, {"CTT_CUSTO","C",9,0})  
        aCpos += "CTT_CUSTO ," 

        MsgAlert ("Não foi definido o layout de importação !")
    endif
               
    if Len(aSX3) > 0
        //Verifica se não existe a tabela temporária criada
        if TCCanOpen(cTabela)
            if !TCDelFile(cTabela)
                cQuery := "DROP TABLE "+cTabela
                TCSqlExec( cQuery )    
            EndIf
        EndIf
        if !TCCanOpen(cTabela)
            cQry := "Create Table " + cTabela
            cQry += " ( "

            For nI := 1 To Len(aSX3)
                If !Empty( aSX3[nI][2] )
                    Do Case
                        Case (aSX3[nI][2] == "C")
                            cQry += "[" + STRTRAN(alltrim(aSX3[nI][5])," ", "_") + "] VARCHAR(" + cValToChar(aSX3[nI][3]) + ") NULL, "
                        Case (aSX3[nI][2] == "N")
                            cQry += "[" + STRTRAN(alltrim(aSX3[nI][5])," ", "_") + "]  DECIMAL(" + cValToChar(aSX3[nI][3])+","+cValToChar(aSX3[nI][4]) + ") NULL, "
                        Case (aSX3[nI][2] == "D")
                            cQry += "["+ STRTRAN(alltrim(aSX3[nI][5])," ", "_") + "] VARCHAR(8) NULL, "
                        Case (aSX3[nI][2] == "L")
                            cQry += "["+ STRTRAN(alltrim(aSX3[nI][5])," ", "_") + "] VARCHAR(1) NULL, "
                        Case (aSX3[nI][2] == "M")
                            cQry += "["+ STRTRAN(alltrim(aSX3[nI][5])," ", "_") + "] VARBINARY(MAX) NULL, "
                    EndCase
                EndIf            
            Next nI

           cQry += " TMPRECNO VARCHAR(10) NULL, ID_LOG VARCHAR(6) NULL, FLAG int, DC VARCHAR(1) )"  
            
            If TCSqlExec( cQry ) <> 0
                UserException("Erro ao criar a tabela" + CRLF + TCSqlError())   
                conout(TcSqlError())
                DisarmTransaction()                
                lret := .f.
                return .F.          
            EndIf

            cNameIndex := cTabela + "_idx"
            cQry := "CREATE INDEX "+ cNameIndex + " ON " + cTabela + " (TMPRECNO, ID_LOG, FLAG)"

            If TCSqlExec( cQry ) <> 0
                UserException("Erro ao criar indice" + CRLF + TCSqlError())   
                conout(TcSqlError())
                DisarmTransaction()                
                lret := .f.
                return .F.          
            EndIf
        endif

        //Gravação na tabela Log
        dbSelectArea("ZKV")
        ZKV->(dbSetOrder(2))
        //processamento da primeira barra de progresso
        //oProcess:IncRegua1("Processando as informaçães")                
        
        if ZKV->(!dbSeek( xFilial("ZKV") + cId))
            If RecLock("ZKV", .T.)
                ZKV->ZKV_FILIAL  := xFilial("ZKV")
                ZKV->ZKV_ID      := cId
                ZKV->ZKV_LAYOUT  := cLayout
                ZKV->ZKV_DATAIN := date()
                ZKV->ZKV_HORAIN := time()
                ZKV->ZKV_ETAPA   := "1"
                ZKV->ZKV_USER    := UsrRetName(__cuserID)
                ZKV->ZKV_CARD    := cCard  
                ZKV->(MsUnLock())
            Endif
        endif

       cFilExp :=  substr(cFilexp,1,(len(cFilexp)-1))
       cFilExp :=  FormatIn( cFilExp,"/")

        //Insere as informações da query do layout Debito
        If cDB == "ORACLE" .OR. cDB == "POSTGRES"
            cQry := "INSERT INTO " + cTabela + " (" + aCposCab + " TMPRECNO, ID_LOG, FLAG, DC ) " + CRLF
            cQry += " (SELECT " + aCpos + " CT2.R_E_C_N_O_ , '" + cId + "', 0, 'D' "
            cQry += " FROM " + RetSqlName("CT1") + " CT1 "
            cQry += " INNER JOIN " + RetSqlName("CT2") + " CT2 "
            cQry += " ON CT2.CT2_DEBITO = CT1.CT1_CONTA "
            if !Empty(cFilExp)
                cQry += " AND CT2.CT2_FILIAL IN " + cFilExp  + " "
            endif
            cQry += " AND CT2.CT2_TPSALD = '1' "
            cQry += " AND SUBSTR(CT2.CT2_DATA, 1, 6) = '" + cData + "' "
            cQry += " AND CT2.D_E_L_E_T_ <> '*'"
            cQry += " LEFT JOIN " + RetSqlName("CTT") + " CTT "
            cQry += " ON CTT.CTT_CUSTO = CT2.CT2_CCD "
            cQry += " AND CTT.D_E_L_E_T_ <> '*' "            
            cQry += " WHERE CT1.D_E_L_E_T_ <> '*')"
        else
            cQry := "INSERT INTO " + cTabela + " (" + aCposCab + " TMPRECNO, ID_LOG, FLAG, DC ) " + CRLF
            cQry += " SELECT " + aCpos + " CT2.R_E_C_N_O_ , '" + cId + "', 0, 'D' "
            cQry += " FROM " + RetSqlName("CT1") + " CT1 (NOLOCK)"
            cQry += " INNER JOIN " + RetSqlName("CT2") + " CT2 (NOLOCK) "
            cQry += " ON CT2.CT2_DEBITO = CT1.CT1_CONTA "
            if !Empty(cFilExp)
                cQry += " AND CT2.CT2_FILIAL IN " + cFilExp  + " "
            endif
            cQry += " AND CT2.CT2_TPSALD = '1' "
            cQry += " AND SUBSTRING(CT2.CT2_DATA, 1, 6) = '" + cData + "' "
            cQry += " AND CT2.D_E_L_E_T_ <> '*'"
            cQry += " LEFT JOIN " + RetSqlName("CTT") + " CTT (NOLOCK)"
            cQry += " ON CTT.CTT_CUSTO = CT2.CT2_CCD "
            cQry += " AND CTT.D_E_L_E_T_ <> '*' "
            cQry += " WHERE CT1.D_E_L_E_T_ <> '*' " 
        Endif          
        
        If TCSqlExec( cQry ) <> 0
            UserException("Erro ao criar a tabela" + CRLF + TCSqlError())   
            conout(TcSqlError())
            DisarmTransaction()
            lret := .f.
            return .F.          
        EndIf

        //Insere as informações da query do layout Credito
        If cDB == "ORACLE" .OR. cDB == "POSTGRES"
            cQry := "INSERT INTO " + cTabela + " (" + aCposCab + " TMPRECNO, ID_LOG, FLAG, DC ) " + CRLF
            cQry += " (SELECT " + aCpos + " CT2.R_E_C_N_O_ , '" + cId + "', 0, 'C' "
            cQry += " FROM " + RetSqlName("CT1") + " CT1 "
            cQry += " INNER JOIN " + RetSqlName("CT2") + " CT2 "
            cQry += " ON CT2.CT2_CREDIT = CT1.CT1_CONTA "
            if !Empty(cFilExp)
                cQry += " AND CT2.CT2_FILIAL IN " + cFilExp  + " "
            endif
            cQry += " AND CT2.CT2_TPSALD = '1' "
            cQry += " AND SUBSTR(CT2.CT2_DATA, 1, 6) = '" + cData + "' "
            cQry += " AND CT2.D_E_L_E_T_ <> '*'"
            cQry += " LEFT JOIN " + RetSqlName("CTT") + " CTT "
            cQry += " ON CTT.CTT_CUSTO = CT2.CT2_CCC "
            cQry += " AND CTT.D_E_L_E_T_ <> '*' "
            cQry += " WHERE CT1.D_E_L_E_T_ <> '*')"        
        Else
            cQry := "INSERT INTO " + cTabela + " (" + aCposCab + " TMPRECNO, ID_LOG, FLAG, DC ) " + CRLF
            cQry += " SELECT " + aCpos + " CT2.R_E_C_N_O_ , '" + cId + "', 0, 'C' "
            cQry += " FROM " + RetSqlName("CT1") + " CT1 (NOLOCK)"
            cQry += " INNER JOIN " + RetSqlName("CT2") + " CT2 (NOLOCK) "
            cQry += " ON CT2.CT2_CREDIT = CT1.CT1_CONTA "
            if !Empty(cFilExp)
                cQry += " AND CT2.CT2_FILIAL IN " + cFilExp  + " "
            endif
            cQry += " AND CT2.CT2_TPSALD = '1' "
            cQry += " AND SUBSTRING(CT2.CT2_DATA, 1, 6) = '" + cData + "' "
            cQry += " AND CT2.D_E_L_E_T_ <> '*'"
            cQry += " LEFT JOIN " + RetSqlName("CTT") + " CTT (NOLOCK)"
            cQry += " ON CTT.CTT_CUSTO = CT2.CT2_CCC "
            cQry += " AND CTT.D_E_L_E_T_ <> '*' "
            cQry += " WHERE CT1.D_E_L_E_T_ <> '*'"
        Endif

        If TCSqlExec( cQry ) <> 0
            UserException("Erro ao criar a tabela" + CRLF + TCSqlError())   
            conout(TcSqlError())
            DisarmTransaction()
            lret := .f.
            return .F.          
        EndIf
    else
        MsgAlert("Não existem campos de integração!","TOTVS")
        DisarmTransaction()
        lRet := .F.        
    endif
    unlockbyname(cTabela)   
    
End Transaction

Begin Transaction
    
    //atualiza data e hora final da tabela de log.    
    dbSelectArea("ZKV")
    ZKV->(dbSetOrder(2))
    //oProcess:IncRegua2("Processando as informações")                                   
    if ZKV->(dbSeek( xFilial("ZKV") + cId))
        If RecLock("ZKV", .F.)
            ZKV->ZKV_DATAFI := date()
            ZKV->ZKV_HORAFI := time()
            ZKV->ZKV_USER    := UsrRetName(__cuserID)   
            ZKV->(MsUnLock())
        Endif    
    endif                    
    

End Transaction

conout("---> TABELA TEMPORARIA TÉRMINO: " + TIME())

Return cId


method logNum() CLASS ACTEMPDB
    Local cQuery := ""
    Local cRet := ""
    Local cAlias := GetNextAlias()
    Local cDB := TcGetDB()

    If cDB == "ORACLE" .OR. cDB == "POSTGRES"
        cQuery:= "SELECT MAX(ZKV_ID) AS ZKV_ID FROM "+ RetSqlName("ZKV") + " ZKV "
    Else
        cQuery:= "SELECT MAX(ZKV_ID) AS ZKV_ID FROM "+ RetSqlName("ZKV") + " ZKV (NOLOCK) "
    Endif
    dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAlias, .F., .T. )

    If ! Empty((cAlias)->ZKV_ID)

        cRet:= Soma1((cAlias)->ZKV_ID)

    Else
        cRet:= "000001"

    Endif 

return cRet
