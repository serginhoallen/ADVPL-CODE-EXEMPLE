#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                                  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : ZX1                                                         ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: MVC ZX1                                                      ±±   
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/    
User Function ZX1()
// Declaração de variaval
Local oBrowse        

u_ATUZX1()

/*
Dbselectarea("ZX1")
Dbsetorder(1)
Dbgotop()
While !Eof()

    If RECLOCK("ZX1", .F.) 
        REPLACE ZX1_LAB         With    IIF(SUBSTR(ZX1_ARQ,4,3)=="SDZ","Sandoz ",IIF(SUBSTR(ZX1_ARQ,4,3)=="TEV","TEVA",IIF(SUBSTR(ZX1_ARQ,4,3)=="CHS","Chiesi","Outros"))) 
    Endif

    If Alltrim(ZX1->ZX1_PEDPRO) <> "" .And. Alltrim(ZX1->ZX1_DOC) == ""
    
        DbselectArea("SUB")
        Dbsetorder(1)
        Dbgotop()
    
        If Dbseek(xFilial("SUB")+ZX1->ZX1_PEDPRO)

            If Alltrim(UB_NUMPV+UB_ITEMPV) <> ""
    
                DbselectArea("SD2")
                Dbsetorder(8)
                Dbgotop()    
                If Dbseek(xFilial("SD2")+SUB->UB_NUMPV+SUB->UB_ITEMPV)

                    Dbselectarea("ZX1")
                    If RECLOCK("ZX1", .F.) 
                        REPLACE ZX1_DOC   WITH SD2->D2_DOC
                        REPLACE ZX1_SERIE WITH SD2->D2_SERIE     
                        REPLACE ZX1_DTFAT WITH SD2->D2_EMISSAO
                    Endif
                    U_mRETIQVIA()

                Else

                    Dbselectarea("ZX1")
                    If RECLOCK("ZX1", .F.) 
                        REPLACE ZX1_NUMPV   WITH SUB->UB_NUMPV
                    //    REPLACE ZX1_SERIE WITH SD2->D2_SERIE     
                    //    REPLACE ZX1_DTFAT WITH SD2->D2_EMISSAO
                    Endif

                Endif

            Endif

        Endif

    Else

        DbselectArea("SUB")
        Dbsetorder(1)
        Dbgotop()
    
        If Dbseek(xFilial("SUB")+ZX1->ZX1_PEDPRO)

            If Alltrim(UB_NUMPV+UB_ITEMPV) <> ""

                Dbselectarea("ZX1")
                If RECLOCK("ZX1", .F.) 
                    REPLACE ZX1_NUMPV   WITH SUB->UB_NUMPV
                    //    REPLACE ZX1_SERIE WITH SD2->D2_SERIE     
                    //    REPLACE ZX1_DTFAT WITH SD2->D2_EMISSAO
                Endif

            Endif

        Endif

    Endif

    

    Dbselectarea("ZX1")
    Dbskip()

Enddo
*/

//Instânciando FWMBrowse - Somente com dicionário de dados
oBrowse := FWMBrowse():New()           
oBrowse:SetMenuDef('ZX1MVC')	                  
//Setando a tabela de cadastro de Autor/Interprete
oBrowse:SetAlias("ZX1")
//Setando a descrição da rotina
oBrowse:SetDescription("Pedidos IQVIA")   
oBrowse:AddLegend("ZX1_STATUS == 'A'","GREEN"   ,"Aberto"       ,"1")
oBrowse:AddLegend("ZX1_STATUS == 'M'","YELLOW"  ,"Advertencia"  ,"1")	
oBrowse:AddLegend("ZX1_STATUS == 'O' .AND. Alltrim(ZX1_DOC) == '' ","BLUE"    ,"Processado"     ,"1")	
oBrowse:AddLegend("ZX1_STATUS == 'O' .AND. Alltrim(ZX1_DOC) <> '' ","RED"     ,"Faturado"    ,"1")	
//oBrowse:AddLegend("ZX1_STATUS == 'R'","BLACK"     ,"100% reprovado"    ,"1")	
oBrowse:AddLegend("ZX1_STATUS == 'C'","BLACK"     ,"Cancelado ou reprovado"    ,"1")	


//Ativa a Browse
oBrowse:Activate()

Return

User Function ATUZX1()

Dbselectarea("ZX1")
Dbsetorder(1)
Dbgotop()
While !Eof()
    
    If Alltrim(ZX1->ZX1_PEDPRO) <> "" .And. Alltrim(ZX1->ZX1_DOC) == ""
    
        DbselectArea("SUB")
        Dbsetorder(1)
        Dbgotop()
    
        If Dbseek(xFilial("SUB")+ZX1->ZX1_PEDPRO)

            If Alltrim(UB_NUMPV+UB_ITEMPV) <> ""
    
            DbselectArea("SD2")
            Dbsetorder(8)
            Dbgotop()    
            If Dbseek(xFilial("SD2")+SUB->UB_NUMPV+SUB->UB_ITEMPV)

                Dbselectarea("ZX1")
                If RECLOCK("ZX1", .F.) 
                    REPLACE ZX1_DOC   WITH SD2->D2_DOC
                    REPLACE ZX1_SERIE WITH SD2->D2_SERIE     
                    REPLACE ZX1_DTFAT WITH SD2->D2_EMISSAO
                Endif

                DbSelectArea("SF2")
                DbSetOrder(1) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
                DbSeek(xFilial("SF2")+ZX1->ZX1_DOC+ZX1->ZX1_SERIE)
                DbSelectArea("ZX1")
                U_FATIQVIA(ZX1_DOC,ZX1_SERIE)
                //U_mRETIQVIA()

            Endif

            Endif

        Endif

    Endif

    Dbselectarea("ZX1")
    Dbskip()

Enddo
Return
