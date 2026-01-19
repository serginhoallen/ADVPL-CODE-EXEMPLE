*+---------------------------------------------------------------------------+*
*|Fonte       | LAYOUTNFTS | Autor |    SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 02/03/2022	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |                                                              |*
*|                Importação de notas foras do municipio de SP               |*
*|                 no site da prefeitura  de SP                              |*
*|                                                                           |*   
*+------------+--------------------------------------------------------------+*
*|Solicitante | ZENVIA                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	     |	Data	   |		Funcao e Descricao               |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    |  02/03/2022 |                                    |*
*|                                                                           |*
*+-------------------+-------------+-----------------------------------------+*

#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "Protheus.Ch"
#INCLUDE "topconn.ch"
#include "TOTVS.CH"

User Function LAYOUTNFTS()


    Private oDlg := FWDIALOGMODAL():NEW()
    Private dDatadeEM := STOD("")
    Private dDataateEM := STOD("")
    Private dDatadeEN := STOD("")
    Private dDataateEN := STOD("")
    Private cEscrita := ""
    Private nAtual    := 0
    Private nTotal := 0

    oDlg:SetTitle("IMPORTAR LAYOUT PARA TRANSMISSAO NFSE")
    oDlg:setSize(200, 140)

    oDlg:createDialog()


    oPN1 := oDlg:GetPanelMain()
    oMeter := TMeter():Create(oPN1,{|u|if(Pcount()>0,nAtual:=u,nAtual)},125,22,nTotal,100,16,,.T.)

    oFont := TFont():New('Tahoma',,-14,.T.)
    @ 0,10 SAY 'Escolha as Datas de EMISSAO das notas ' SIZE 150,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oPN1 PIXEL
    @ 10,10 SAY 'De' SIZE 200,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oPN1 PIXEL
    @ 10,50 MsGet dDatadeEM Size 50,10 Of oPN1 Pixel
    @ 20,10 SAY 'Ate' SIZE 200,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oPN1 PIXEL
    @ 20,50 MsGet dDataateEM Size 50,10 Of oPN1 Pixel

    @ 32,10 SAY 'Escolha as Datas de ENTRADA das notas ' SIZE 150,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oPN1 PIXEL
    @ 40,10 SAY 'De' SIZE 200,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oPN1 PIXEL
    @ 40,50 MsGet dDatadeEN Size 50,10 Of oPN1 Pixel
    @ 50,10 SAY 'Ate' SIZE 200,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oPN1 PIXEL
    @ 50,50 MsGet dDataateEN Size 50,10 Of oPN1 Pixel

    @ 85,100 BUTTON "Abrir" SIZE 20,15 PIXEL OF oPN1 ACTION escreverArquivo()
    @ 75,20 SAY 'Escolha onde salvar o arquivo txt' SIZE 200,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oPN1 PIXEL
    @ 85,20 GET oGet VAR cEscrita SIZE 80,8 OF oPN1 PIXEL READONLY
    @ 100,55 BUTTON "OK !" SIZE 30,15 PIXEL OF oPN1 ACTION carregardados()


    
    oDlg:addCloseButton(nil, "Fechar")
    oDlg:ACTIVATE()

Return    

STATIC FUNCTION escreverArquivo

    Local cTmp := getTempPath()
    
    cEscrita := tFileDialog( "All(*)", 'Selecao de Arquivos',, cTmp, .T. ) 

return 

STATIC FUNCTION carregardados
    Local aArea  := GetArea()
    Local T_SF1  := GetNextAlias()
    Local nHandle
    Local nLinha    := 0
    Local nValor    := 0
    Local nDesconto := 0
    Local nIss      := 0
    Local nCredito  := 0

    If empty(dDatadeEM) .and. empty(dDatadeEM)
        MsgStop("Por favor, informe uma data de emissao", "Erro")
        RETURN
    endif

    IF empty(dDatadeEN) .or. Empty(dDataateEN)
        MsgStop("Por favor, informe uma data de entrada", "Erro")
        RETURN
    else  
        If Empty(cEscrita)
            MsgStop("Por favor, verifique os locais dos arquivos ", "Erro")
            RETURN
        else

            
            cSql := " SELECT DISTINCT A2_MUN, A2_EST, A2_CGC, A2_EMAIL, A2_BAIRRO, A2_END, A2_NREDUZ, "
            cSql += " A2_NOME, A2_INSCRM, A2_NR_END, A2_GRPTRIB,  "
            cSql += " A2_CEP, A2_SIMPNAC, A2_ENDCOMP, F1_DOC, F1_EMISSAO, F1_SERIE, F1_VALBRUT, F1_DESCONT, F1_CODNFE, "
            cSql += " F1_IPI, F1_ISS, F1_CREDNFE, B1_CODISS  "
            cSql += " FROM " + RetSqlName("SF1") + " SF1 "
            cSql += " INNER JOIN "+ RetSqlName("SA2")+ " SA2 "
            cSql += " ON F1_FORNECE = A2_COD AND F1_LOJA = A2_LOJA"
            cSql += " INNER JOIN "+ RetSqlName("SD1")+ " SD1"
            cSql += " ON D1_DOC  = F1_DOC AND "
            cSql += " D1_SERIE = F1_SERIE AND D1_FORNECE = F1_FORNECE AND D1_LOJA = F1_LOJA"
            cSql += " INNER JOIN "+ RetSqlName("SB1")+ " SB1"
            cSql += " ON B1_COD  = D1_COD "        
            cSql += "   WHERE F1_DTDIGIT BETWEEN '" + dtos(dDatadeEN) + "' AND '"+dtos(dDataateEN) + "'"
            cSql += " AND F1_EMISSAO BETWEEN '" + dtos(dDatadeEM) + "' AND '"+dtos(dDataateEM) + "'"
            cSql += "   AND A2_MUN <> 'SAO PAULO' AND "
            cSql += " F1_ESPECIE IN ('NFS','NTSC') AND "
            cSql += "  SF1.D_E_L_E_T_ = '' AND 
            cSql += " SB1.D_E_L_E_T_ = '' AND "
            cSql += " SA2.D_E_L_E_T_ = '' AND "
            cSql += " SF1.F1_FILIAL = '"+XfILIAL("SF1")+"'"

            if Select(T_SF1) > 0
                (T_SF1)->( DbCloseArea() )
            endif

            dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SF1",.T.,.T.)
          
            If T_SF1->(EOF())
                MsgStop("Nenhuma nota de SP encontrada por favor verifique ", "Erro")
            Else
                Count To nTotal
                oMeter:nTotal := nTotal
                T_SF1->(DbGoTop())
                nHandle := FCREATE(cEscrita +".txt")
                FT_FGoTop()
                FWrite(nHandle,"1") //Será preenchido com valor “1”,indicando linha de cabeçalho.
                FWrite(nHandle,"001") //Indica a versão do layout a ser utilizada
                FWrite(nHandle,"68062699") //Inscrição municipal docontribuinte a que se refere o arquivo  
                FWrite(nHandle,dtos(dDatadeEM)) //O arquivo de exportação conterá todas as Notas Fiscais referentes ao período escolhido.
                FWrite(nHandle,dtos(dDataateEM) + chr(13)+chr(10)) //O arquivo de exportação conterá todas as Notas Fiscais referentes ao período escolhido.
                        
                While !T_SF1->(EOF())

                    
                    FWrite(nHandle,"4") // Será preenchido com valor “4”,indicando linha de detalhe.
                    FWrite(nHandle,"02") //tipo do documento
                    FWrite(nHandle,PADR(T_SF1->F1_SERIE, 5)) // serie documento
                    FWrite(nHandle,StrZero(VAL(T_SF1->F1_DOC),12)) //numero documento

                        
                    FWrite(nHandle,T_SF1->F1_EMISSAO ) 
                    FWrite(nHandle,"N" )              // Situacao NFTS
                    FWrite(nHandle,"T" )              // operacao normal
                    FWrite(nHandle,STRZERO(val(STRTRAN(ALLTRIM(STR(T_SF1->F1_VALBRUT,,2)),".","")),15)) //Valor dos Serviços
                    FWrite(nHandle,STRZERO(val(STRTRAN(ALLTRIM(STR(T_SF1->F1_DESCONT,,2)),".","")),15)) //Valor das Deduções

                    FWrite(nHandle,CodIss(T_SF1->B1_CODISS)) // codigo do serviço
                    FWrite(nHandle,"    ") // Código do Subitem da lista de serviços
                    FWrite(nHandle,StrZero((T_SF1->F1_IPI),4)) //Valor da Alíquota com 4 posições
                    FWrite(nHandle,"2") //ISS Retido pelo tomador.
                        //FWrite(nHandle,StrZero(T_SF1->F1_ISS,4))
                    FWrite(nHandle,"2") // será fornecido no campo CNPJ/CPF do Prestador
                    FWrite(nHandle,T_SF1->A2_CGC ) //CPF DO PRESTADOR
                    FWrite(nHandle,"        " ) //INSCRICAO MUNICIPAL DO PRESTADOR
                    FWrite(nHandle,PADR(T_SF1->A2_NOME,75)) //razaosocial
                    FWrite(nHandle,"   " )
                    FWrite(nHandle,PADR(T_SF1->A2_END,50))
                    FWrite(nHandle,PADR(T_SF1-> A2_NR_END,10))
                    FWrite(nHandle,PADR(T_SF1->A2_ENDCOMP,30))
                    FWrite(nHandle,PADR(T_SF1->A2_BAIRRO,30)) 
                    FWrite(nHandle,PADR(T_SF1->A2_MUN,50))
                    FWrite(nHandle,PADR(T_SF1->A2_EST,2))
                    FWrite(nHandle,PADR(T_SF1->A2_CEP,8))
                    FWrite(nHandle,PADR(T_SF1->A2_EMAIL,75))
                    FWrite(nHandle,"1") //Tipo de NFTS
                    FWrite(nHandle,"0") //regime de tributacao
                    FWrite(nHandle,"        ") //Data em que o serviço foi pago ao prestador
                    FWrite(nHandle,chr(13)+chr(10))
                    nLinha++ 
                    nValor    := nValor + T_SF1->F1_VALBRUT 
                    nDesconto := nDesconto + T_SF1->F1_DESCONT  
                    nIss      := nIss + T_SF1->F1_ISS
                    nCredito  := nCredito + T_SF1->F1_CREDNFE
                    nAtual++
                    oMeter:Set(nAtual)
                        /*FWrite(nHandle,"6" )//dadostomador6
                        FWrite(nHandle,"2" )//tipo de dados que será fornecido no campo CPF/CNPJ
                        FWrite(nHandle,"14096190000105") //CNPJ do tomador com 14 posições
                        FWrite(nHandle,PADR("ZENVIA MOBILE SERVICOS DIGITAIS SA ",75)) 
                        FWrite(nHandle,chr(13)+chr(10))*/
                    T_SF1->(Dbskip())
                   
                End
                //rodape

                FWrite(nHandle,"9" )//rodape
                FWrite(nHandle,STRZERO(nLinha, 7))
                FWrite(nHandle,STRZERO(val(STRTRAN(ALLTRIM(STR(nvalor,,2)),".","")),15))  // Informa a soma dos valores dos serviços das linhas detalhe
                FWrite(nHandle,STRZERO(val(STRTRAN(ALLTRIM(STR(ndesconto,,2)),".","")),15))  //Informa a soma dos valoresdas deduções das linhas detalhes
                //FWrite(nHandle,STR(nIss) )
                //FWrite(nHandle,STR(nCredito) )
                FWrite(nHandle,chr(13)+chr(10))
                Msginfo("ARQUIVO TXT SALVO COM SUCESSO","PROCESSO CONCLUIDO")
                FCLOSE(nHandle) 
               
                nAtual := 0
                nTotal := 0
                oMeter:Set(nAtual)
            Endif
            T_SF1->(DbClosearea())
        endif
    Endif
   RestArea(aArea)
Return


Static Function CodIss(cCod)

    Local cCodconv := "     " 

    cCod := Alltrim(cCod)

    DO CASE
        CASE cCod = "1.01" 
            cCodconv := "02660"
        CASE cCod = "1.03"
            cCodconv := "02684"
        CASE cCod = "1.04"
            cCodconv := "02692"
        CASE cCod = "1.05"
            cCodconv := "02800"
        CASE cCod = "1.06"
            cCodconv := "02881"
        CASE cCod = "1.07"
            cCodconv := "02919"
        CASE cCod = "17.04"
            cCodconv := "06475"
        CASE cCod = "13.03"
            cCodconv := "06808"
        CASE cCod = "3.03"
            cCodconv := "07774"
        CASE cCod = "10.04"
            cCodconv := "06238"
        CASE cCod = "12.08"
            cCodconv := "08176"
        CASE cCod = "14.05"
            cCodconv := "07579"
        CASE cCod = "17.01"
            cCodconv := "03115"
        CASE cCod = "17.02"
            cCodconv := "03123"
        CASE cCod = "17.04" 
            cCodconv := "06475"
        CASE cCod = "17.05"
            cCodconv := "06491"
        CASE cCod = "17.06"
            cCodconv := "02496"
        CASE cCod = "17.10"
            cCodconv := "07161"
        CASE cCod = "17.14"
            cCodconv := "03220"
        CASE cCod = "17.19"
            cCodconv := "03476"
        CASE cCod = "23.01"
            cCodconv := "02501"
        CASE cCod = "31.01"
            cCodconv := "02151"
        CASE cCod = "35.01"
            cCodconv := "02534"
        CASE cCod = "6.04"
            cCodconv := "05657"
        CASE cCod = "7.02"
            cCodconv := "01023"
        CASE cCod = "8.02"
            cCodconv := "05762"
        CASE cCod = "9.02"
            cCodconv := "07123"
    ENDCASE

Return cCodconv
