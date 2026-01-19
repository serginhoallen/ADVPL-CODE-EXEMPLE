#include 'totvs.ch'
#include 'tbiconn.ch'

user function setfield(cGrpEmp as character, cGrpFil as character)
    local aButtons  := {}   as array
    local aSays     := {}   as array
    local cCadastro := 'STAMP - Coluna' as character
    local lAutoExec	:= type('oMainWnd') <> 'O' as logical

    default cGrpEmp := '99'
    default cGrpFil := '01'

    if lAutoExec

        if type('cFilAnt') == 'U'

            //RpcSetType(3)
			prepare environment empresa cGrpEmp filial cGrpFil
			
            Msgrun('Processando...','Criação da coluna STAMP',{||exec000001()})

            reset environment

		endif
    
    else

        aAdd(aSays,OemToAnsi('Criação da coluna STAMP...'))
		aAdd(aSays,OemToAnsi(''))
		aAdd(aSays,OemToAnsi(''))
		aAdd(aSays,OemToAnsi(''))
		aAdd(aSays,OemToAnsi(''))
		aAdd(aSays,OemToAnsi(''))
		aAdd(aSays,OemToAnsi(''))
		aAdd(aButtons, { 1,.T.,{|o| (iif(exec000002(),o:oWnd:End(),nil))}})
		aAdd(aButtons, { 2,.T.,{|o| o:oWnd:End()}})
		FormBatch( cCadastro, aSays, aButtons )	

    endif

return

static function exec000001() as logical
    local aTables   := {}   as array
    local aFiles    := {}   as array
    local nX        := 0    as numeric
    local aArea     := {}   as array
    local cFun      := 'TCCONFIG' as character
    local lRet      := .T.  as logical

    aArea   := FWGetArea()

    //aTables := StrToKarr('SF4|SD2|SF2|SD1|SF1|SC1|SC5|SC6|SC7|SB1|SA1|SA2|SD3|SE1|SE2','|')
    aTables := exec000003()

    aEval( aTables, { |x| aAdd(aFiles,{RetSqlName(x),x}) } )

    if (&cFun.('SETAUTOSTAMP = ON') == 'OK') .and. (&cFun.('SETUSEROWSTAMP = ON') == 'OK')

        for nX := 1 to len(aTables)      

            IncProc()
            //ProcessMessages()
                    
            if (select(aFiles[nX][2]) > 0)
                &(aFiles[nX][2])->(dbCloseArea())
            endif
                    
            TCRefresh(aFiles[nX][1])
            dbUseArea(.T., 'TOPCONN', aFiles[nX][1], aFiles[nX][2], .F. , .F.)
                //&( "("+aFiles[nX][2] + ")->(dbCloseArea()" )
                &(aFiles[nX][2])->(dbCloseArea())
                    
            if aScan(TCStruct(aFiles[nX][1] ), {|x| x[1] == 'S_T_A_M_P_'}) = 0
                lRet := .F.
                Help(' ', 1,'NOSTAMP' ,,EncodeUTF8('Não foi possível obter acesso exclusivo para adequação do dicionário.') ,1,0) 
                Exit
            Endif

        next

        &cFun.('SETAUTOSTAMP = OFF')
        &cFun.('SETUSEROWSTAMP = OFF')
            
    else
        
        lRet := .F.
        Help(' ', 1,'NODBSTAMP' ,,EncodeUTF8('Não foi possível ativar o recurso S_T_A_M_P_ para o banco de dados.') ,1,0)
    
    endif

    FWRestArea(aArea)

return(lRet)

static function exec000002() As Logical
    //Msgrun('Processando...','Criação da coluna STAMP',{||exec000001()})
    Processa( {|| exec000001() }, "Aguarde...", "Criação da coluna STAMP...",.T.)
return(.T.)

static function exec000003() As Array
    local aKey      := {} As Array
    local cAliasKey := GetNextAlias() As Character

    beginsql alias cAliasKey
        SELECT X2_CHAVE X2KEY
            FROM SX2010 X2TBL
            WHERE X2TBL.%NotDel%
    endsql

    while !(cAliasKey)->(Eof())
        aAdd(aKey,(cAliasKey)->X2KEY)
        (cAliasKey)->(dbSkip())
    enddo
    (cAliasKey)->(dbCloseArea())
return(aKey)
