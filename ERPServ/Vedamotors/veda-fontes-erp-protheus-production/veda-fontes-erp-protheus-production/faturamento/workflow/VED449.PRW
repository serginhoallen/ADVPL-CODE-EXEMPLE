#include "protheus.ch"
#include "topconn.ch"
#include "rwmake.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271END    บAutor  Willian Wamser    บ Data ณ  25/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que dispara o workflow de packing lista da nota.     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED449(cNf)

	Local cQuery:=""
	Local cEmails:=""
		
    If(SuperGetMV("VD449ATIVO",.F.,"/C/D/"))

        If(AllTrim(SuperGetMV("VD449EMAIL",.F.,"/C/D/"))<>"")
            cEmails:=AllTrim(SuperGetMV("VD449EMAIL",.F.,"/C/D/"))
        EndIf

        cQuery:= " SELECT "
        cQuery+= "   Z06_PALLET, "
        cQuery+= "   Z06_CAIXA, "
        cQuery+= "   Z06_PRODUT, "
        cQuery+= "   B1.B1_DESC, "
        cQuery+= "   Z06_QTLIB, "
        cQuery+= "   Z06_NF, "
        cQuery+= "   CASE "
        cQuery+= "     WHEN Z06_EAN = 'T' THEN 'Caixa Fechada' "
        cQuery+= "     ELSE 'Unitario' "
        cQuery+= "   END Z06_EAN, "
        cQuery+= "   A1.A1_EMAIL, "
        cQuery+= "   A1.A1_COD, "
        cQuery+= "   A1.A1_LOJA, "
        cQuery+= "   A1.A1_NOME, "
        cQuery+= "   A1.A1_CGC, "
        cQuery+= "   A1.A1_MUN, "
        cQuery+= "   A1.A1_EST, "
        cQuery+= "   F2.F2_EMISSAO "

        cQuery+= " FROM "+RetSqlName("Z06")+" Z06 "
        
        cQuery+= " INNER JOIN SB1010 B1 ON " 
        cQuery+= "     B1.B1_COD = Z06.Z06_PRODUT AND B1.B1_FILIAL='"+xFilial("SB1")+"' AND B1.D_E_L_E_T_<>'*' "

        cQuery+= " INNER JOIN "+RetSqlName("SC5")+" C5 ON "
        cQuery+= " 	C5.C5_NUM = Z06.Z06_PEDIDO AND C5.C5_FILIAL='"+xFilial("SC5")+"' AND C5.D_E_L_E_T_<>'*' "

        cQuery+= " INNER JOIN "+RetSqlName("SA1")+" A1 ON "
        cQuery+= " 	A1.A1_COD = C5.C5_CLIENT AND A1.A1_FILIAL='"+xFilial("SA1")+"' AND A1.D_E_L_E_T_<>'*' AND (A1.A1_PAIS='105' OR A1.A1_PAIS='') "

        cQuery+= " INNER JOIN "+RetSqlName("SF2")+" F2 ON "
        cQuery+= " 	F2.F2_DOC = Z06.Z06_NF AND F2.F2_FILIAL='"+xFilial("SF2")+"' AND F2.D_E_L_E_T_<>'*' "

        cQuery+= " WHERE Z06_FILIAL = '"+xFilial("Z06")+"' "
        cQuery+= "   AND Z06_NF = '"+cNf+"' "
        //cQuery+= "   AND Z06_AGREG = '"+QRYZ06WF->Z06_AGREG+"' "
        cQuery+= "   AND Z06.D_E_L_E_T_ <> '*' "
        cQuery+= " ORDER BY Z06_CAIXA, "
        cQuery+= "   Z06_PRODUT "

        If Select("QRYZ06WF") <> 0
            QRYZ06WF->(dbCloseArea())
        EndIf

        TCQUERY cQuery NEW ALIAS "QRYZ06WF"

        If (QRYZ06WF->(!Eof()))

            If(AllTrim(QRYZ06WF->A1_EMAIL)<>"" .and. !Empty(QRYZ06WF->A1_EMAIL))
                cEmails+=";"+QRYZ06WF->A1_EMAIL
            Else
                Conout("VED449: Workflow abortado por falta de e-mail no campo A1_EMAIL do cliente de c๓digo "+AllTrim(QRYZ06WF->A1_COD)+", referente a nota "+AllTrim(cNf)+".")
                Return
            EndIf

            oProcess := TWFProcess():New("WFVD449",OemToAnsi("Packing List - Nota: "+AllTrim(QRYZ06WF->Z06_NF)))
            oProcess:NewTask("WFVD449","\WORKFLOW\WFVD449.HTM")
            
            oProcess:cSubject := "Packing List - Nota: "+AllTrim(QRYZ06WF->Z06_NF)
                    
            oProcess:bReturn  := ""
            oHTML := oProcess:oHTML

            oHtml:ValByName("emissao",DTOC(Date()))
            
            oHtml:ValByName("titulo","Packing List - Nota: "+AllTrim(QRYZ06WF->Z06_NF))

            oHtml:ValByName("cliente",AllTrim(QRYZ06WF->A1_COD)+" "+AllTrim(QRYZ06WF->A1_LOJA)+" - "+AllTrim(QRYZ06WF->A1_NOME))
            
            If(Len(QRYZ06WF->A1_CGC)=14)
                oHtml:ValByName("cnpjcpf",TRANSFORM(AllTrim(QRYZ06WF->A1_CGC),"@R 99.999.999/9999-99"))
            Else
                oHtml:ValByName("cnpjcpf",TRANSFORM(AllTrim(QRYZ06WF->A1_CGC),"@R 999.999.999-99"))
            EndIf

            oHtml:ValByName("ufcidade",AllTrim(QRYZ06WF->A1_MUN)+" - "+AllTrim(QRYZ06WF->A1_EST))

            oHtml:ValByName("nota",AllTrim(cNf))
                            
            oHtml:ValByName("dtfatura",DTOC(STOD(QRYZ06WF->F2_EMISSAO)))

            oHtml:ValByName("data",DTOC(Date()))

            oProcess:cTo := cEmails
            
            While (QRYZ06WF->(!Eof()))

                //AAdd(oHtml:ValByName("it.pallet"), Iif(QRYZ06WF->Z06_PALLET=0,'',AllTrim(QRYZ06WF->Z06_PALLET)))
                AAdd(oHtml:ValByName("it.caixa"), AllTrim(QRYZ06WF->Z06_CAIXA))
                AAdd(oHtml:ValByName("it.produto"), SUBSTR(AllTrim(QRYZ06WF->Z06_PRODUT)+" - "+AllTrim(QRYZ06WF->B1_DESC),1,70))
                AAdd(oHtml:ValByName("it.qtde"), (QRYZ06WF->Z06_QTLIB))
                AAdd(oHtml:ValByName("it.ean"), (QRYZ06WF->Z06_EAN))
    
                QRYZ06WF->(DBSkip())
            EndDo

            oProcess:Start()
            oProcess:Finish()

        EndIf
    EndIf
Return


User Function VD449TST()
    RPCSETENV("01","01") 
        //U_VED449('132420')
        //U_VED449('132239')
        U_VED449('132452')
         
    RpcClearEnv()
Return
