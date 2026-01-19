#INCLUDE "PROTHEUS.CH"

User Function KLLAOP001() 
    Local aVetor    := {} 
    Local aVet      := {}
    Local aRet      := {}
    Local aParamBox := {}
    Local nOpc      := 7 //-7) Encerramento
    Local ni        := 0
    Local ValidaData:= 0

    aAdd(aParamBox,{1,"Data Inicial"  ,Ctod(Space(8)),"","","","",50,.F.}) // Data Inicial

    aAdd(aParamBox,{1,"Data Final"  ,Ctod(Space(8)),"","","","",50,.F.}) // Data Final

    aAdd(aParamBox,{1,"OP Inicial"  ,Space(11),"","","","",50,.F.}) // Op Inicial

    aAdd(aParamBox,{1,"OP Final"  ,"99999999999","","","","",50,.F.}) // Op Final

    If ParamBox(aParamBox,"Seleção",@aRet)
        if Len(aRet) > 0
            For ni:=1 To 2
                if DTOC(aRet[ni]) == NIL
                    Alert("Data informada é inválida")
                    Validadata := 1
                Endif
            Next
    
            if ValidaData == 0
                lMsErroAuto := .F.  
                BEGINSQL ALIAS "TRBSC2"
                SELECT SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN OP, SC2.C2_FILIAL, SC2.C2_LOCAL,
                    SC2.C2_PRODUTO, SC2.C2_QUANT, SC2.C2_UM, SC2.C2_TPOP, SC2.C2_CLASPRD, SC2.C2_OBS,
                    SC2.R_E_C_N_O_ RECSC2, SD3.R_E_C_N_O_ RECSD3
                    FROM %Table:SC2% SC2 INNER JOIN  %Table:SD3% SD3 
                                        ON ( C2_FILIAL = D3_FILIAL AND 
                                        SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN = D3_OP AND 
                                        SD3.%notDel%)
                WHERE SC2.C2_FILIAL = %xFilial:SC2% AND         
                    SC2.C2_EMISSAO BETWEEN %Exp:aRet[1]% AND %Exp:aRet[2]% AND
                    SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN BETWEEN %Exp:aRet[3]% AND %Exp:aRet[4]% AND
                    SC2.%notDel%      AND
                    SC2.C2_DATRF = '        '      
                ENDSQL

                DbSelectArea("TRBSC2")
	            DbGotop()
        
                while !Eof()

                    aVetor := {;
                        {"D3_FILIAL",TRBSC2->C2_FILIAL ,NIL},;
                        {"D3_OP"    ,TRBSC2->OP        ,NIL},;
                        {"D3_COD"   ,TRBSC2->C2_PRODUTO,NIL},;
                        {"D3_LOCAL" ,TRBSC2->C2_LOCAL  ,NIL},;
                        {"INDEX"    ,1                 ,NIL}}

                    DBSelectArea("SC2")
                    DBGoto( TRBSC2->RECSC2 )

                    DBSelectArea("SD3")
                    DBGoto( TRBSC2->RECSD3 )
                    MSExecAuto({|x, y| mata250(x, y)},aVetor, nOpc )  

                    aVet := {{TRBSC2->C2_PRODUTO},;
                             {TRBSC2->C2_QUANT},;
                             {TRBSC2->C2_LOCAL},;
                             {TRBSC2->C2_OBS},;
                             {TRBSC2->C2_CLASPRD},;
                             {TRBSC2->C2_UM},;
                             {TRBSC2->OP}}
                    CRIA_OP(aVet)

                    DbSelectArea("TRBSC2")
                    DbSkip()
                EndDo
            
                MsgInfo( "OK", "Procedimento concluído!" )
                TRBSC2->(dbCloseArea())
            EndIf
        EndIf
    EndIf      
Return

static function cria_op(aVetor)   
   // formato esperado : PN;QTD;DTENTREGA
   //            3010437402;999;25/12/2023
   Local cPRODUTO  := padr(PADL(ALLTRIM(aVetor[1]), 10, '0'), LEN(sb1->b1_cod))
   local nQUANT    := val(aVetor[2])
   local cLocal    := aVetor[3]
   local dDATPRF   := date()
   local dDatLanc  := date()
   local cObs      := aVetor[7]
   local cClaOp    := aVetor[5]
   local cUm       := aVetor[6]
   local cFilSB1   := xFilial("SB1")
   local cTipoOp   := 'F'

   Private lMsErroAuto := .F.
   // MATA650 = ordens de producao (pra incluir, se necessario)
   //           https://tdn.totvs.com/pages/releaseview.action?pageId=323618122
   dbselectarea("SB1")
   dbsetorder(1)
   dbseek(cFilSB1+cPRODUTO)
   if !found()
      aVetor := {	{"NAO LOCALIZADO", cPRODUTO}}
      Log_ZZ(aVetor)
      return
   endif
   lMsErroAuto := .F.
   aVetor := {	{"C2_NUM"    , GetNumSC2()	   , Nil},; 
                {"C2_ITEM"   , "01"			   , Nil},;
	            {"C2_SEQUEN" , "001"		   , Nil},;
	            {"C2_PRODUTO", cPRODUTO	       , Nil},;
	            {"C2_QUANT"  , nQUANT		   , Nil},;
	            {"C2_LOCAL"  , cLocal          , Nil},;
                {"C2_UM"     , cUm	           , Nil},;
                {"C2_TPOP"   , cTipoOp	       , Nil},;
                {"C2_TPPR"   , "I"	           , Nil},;
	            {"C2_DATPRI" , dDatLanc		   , Nil},;
	            {"C2_DATPRF" , dDATPRF         , Nil},;
	            {"C2_EMISSAO", dDatLanc		   , Nil},;
	            {"C2_CLASPRD", cClaOp		   , Nil},;
	            {"C2_OBS"    , cObs		       , Nil},;
	            {"AUTEXPLODE", "S"			   , Nil}  }
	MSExecAuto({|x, y| mata650(x, y)}, aVetor, 3)	// Inclusao
   If lMsErroAuto
      conout(replicate("-",80))
      conout("[ERROAPO] C2 NAO INCLUIDA : "+aVetor[2]+" Produto : "+cPRODUTO+" Faltou apontar : "+str(nQUANT))
	   MostraErro()
		DisarmTransaction()
      aVetor:={{"Erro na Inclusao de OP [l:726]", ""},{"Produto", cPRODUTO},{"Quantidade", nQUANT},{"Entrega", dDATPRF}}
      Log_ZZ(aVetor)
   Endif
   conout(replicate("*",80))
RETURN
