#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"
#INCLUDE "TOTVS.CH"

User Function ValidaPDF()

    Local cQuery := ''
    Local cDir := ''
    Local aDados := {}
    Local cDataini := ''
    Local oArquivos
    
    RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')

    cDataini := DtoS(MonthSub(Date(),1))

    // ========  BOLETO ========
    IIF( Select('T_PDF')  !=0, T_PDF->(DbCLoseArea()  ), )
    cQuery := "SELECT E1_PREFIXO,E1_NUM,E1_PARCELA FROM SE1010 WHERE E1_ZENCHVU <> '' AND E1_PREFIXO = 'RSP' "
    cQuery += "AND E1_EMISSAO >= '" + cDataini + "' AND D_E_L_E_T_ = ' ' AND E1_LINKBOL <> '' "
    ConOut(cQuery)	   
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_PDF", .T., .T. )

    While T_PDF->(!EOF())
        aadd(aDados,{'boleto_'+AllTrim(T_PDF->E1_PREFIXO)+'_'+AllTrim(T_PDF->E1_NUM)+'_'+T_PDF->E1_PARCELA+'.pdf'})
        T_PDF->(dbskip())
    EndDo 

    cDir := 'D:\TOTVS\PROD\Protheus12\Protheus_data\workflow\wsfatura\boletos\'

    ConOut("=== BOLETOS ===")
    oArquivos := ValidaArquivos():new(cDir,aDados)					
	aDados := oArquivos:Validacao()
	freeobj(oArquivos) 
    ConOUT('================')
    aDados := {}

    // ========  FATURA ========
    IIF( Select('T_PDF')  !=0, T_PDF->(DbCLoseArea()  ), )
    cQuery := "SELECT E1_PREFIXO,E1_NUM,E1_PARCELA FROM SE1010 WHERE E1_ZENCHVU <> '' AND E1_PREFIXO = 'SVA' "
    cQuery += "AND E1_EMISSAO > '" + cDataini + "' AND D_E_L_E_T_ = ' ' AND E1_LINKFAT <> '' "
    ConOut(cQuery)	   
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_PDF", .T., .T. )

    While T_PDF->(!EOF())
        aadd(aDados,{'fatura_'+AllTrim(T_PDF->E1_PREFIXO)+'_'+AllTrim(T_PDF->E1_NUM)+'_'+AllTrim(T_PDF->E1_NUM)+'.pdf'})
        T_PDF->(dbskip())
    EndDo 

    cDir := 'D:\TOTVS\PROD\Protheus12\Protheus_data\workflow\wsfatura\faturas\'

    ConOut("=== FATURA ===")
    oArquivos := ValidaArquivos():new(cDir,aDados)					
	aDados := oArquivos:Validacao()
	freeobj(oArquivos) 
    ConOUT('================')
    aDados := {}

    // ========  XML ======== xml_000013115_rsp_0101
    IIF( Select('T_PDF')  !=0, T_PDF->(DbCLoseArea()  ), )
    cQuery := "SELECT E1_PREFIXO,E1_NUM,E1_PARCELA FROM SE1010 WHERE E1_ZENCHVU <> '' AND E1_PREFIXO = 'RSP' "
    cQuery += "AND E1_EMISSAO > '" + cDataini + "' AND D_E_L_E_T_ = ' ' AND E1_LINKXML <> '' "
    ConOut(cQuery)	   
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_PDF", .T., .T. )

    While T_PDF->(!EOF())
        aadd(aDados,{'xml_'+AllTrim(T_PDF->E1_NUM)+'_'+AllTrim(T_PDF->E1_PREFIXO)+'_0101.xml'})
        T_PDF->(dbskip())
    EndDo 

    cDir := 'D:\TOTVS\PROD\Protheus12\Protheus_data\workflow\wsfatura\xml\'

    ConOut("=== XML ===")
    oArquivos := ValidaArquivos():new(cDir,aDados)					
	aDados := oArquivos:Validacao()
	freeobj(oArquivos) 
    ConOUT('================')
    aDados := {}

    // ========  NOTA ======== nota_rsp_000013115_0101
    IIF( Select('T_PDF')  !=0, T_PDF->(DbCLoseArea()  ), )
    cQuery := "SELECT E1_PREFIXO,E1_NUM,E1_PARCELA FROM SE1010 WHERE E1_ZENCHVU <> '' AND E1_PREFIXO = 'RSP' "
    cQuery += "AND E1_EMISSAO > '" + cDataini + "' AND D_E_L_E_T_ = ' ' AND E1_LINKNOT <> '' "
    ConOut(cQuery)	   
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_PDF", .T., .T. )

    While T_PDF->(!EOF())
        aadd(aDados,{'nota_'+AllTrim(T_PDF->E1_PREFIXO)+'_'+AllTrim(T_PDF->E1_NUM)+'_0101.pdf'})
        T_PDF->(dbskip())
    EndDo 
    

    cDir := 'D:\TOTVS\PROD\Protheus12\Protheus_data\workflow\wsfatura\notas\'

    ConOut("=== NOTA ===")
    oArquivos := ValidaArquivos():new(cDir,aDados)					
	aDados := oArquivos:Validacao()
	freeobj(oArquivos) 
    ConOUT('================')
    aDados := {}

    RpcClearEnv()
Return
