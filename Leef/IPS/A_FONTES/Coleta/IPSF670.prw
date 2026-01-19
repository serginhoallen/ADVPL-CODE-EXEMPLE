#INCLUDE "Protheus.ch"
#DEFINE CRLF ( chr(13)+chr(10) )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF670 º Autor ³ Fernando Mazzarolo  º Data ³  22/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Diario Certificados de Coletados  Real                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IPS - ndustria Petroquimica do Sul                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF670()
    
  	Private cPerg     	 := PADR("IPSF670",10)
	Private aLinha       := {}
	Private cDesc1       := "Emitir relatorio Diario de Certificados de Coletados Real"
	Private cDesc2       := "" 
	Private cDesc3       := ""
	Private cPict        := ""
	Private titulo       := "Diario de Certificados de Coletados Real"
	Private Imprime      := .T.
	Private aOrd 		 := {}
	Private nLin         := 80
	Private Li           := 80
	Private lEnd         := .F.
	Private lAbortPrint  := .F.
	Private limite       := 80
	Private tamanho      := "P"
	Private nomeprog     := "IPSF670" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo        := 18
	Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
	Private nLastKey     := 0
	Private cbtxt      	 := Space(10)
	Private cbcont     	 := 00
	Private CONTFL     	 := 01
	Private M_Pag      	 := 01
	Private wnrel      	 := "IPSF670" // Coloque aqui o nome do arquivo usado para impressao em disco
	Private cString      := "ZF6"
	Private Cabec2       := ""
	Private Cabec1       :=   " Data        Coleta   Certificado/NF      Quantidade Fornecedor Oleo      UF "
	                        //  99/99/9999  xxxxxxxx AAAAAAAAAAAAAAAAA 9,999,999.99 XXXXXXXXXXXXXXXxxxx  XX
/*..                           0         1         2         3         4         5         6         7         8         9         10        11        12        13
	                           0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 12  .........*/
	
	DbSelectArea(cString)
	
	//..  Grupo Ordem Perguntas                      Var     Tip Tm  Dc    GSC Vl F3           Variavel  01 02 03 04 05
	PutSx1(cPerg,"01","Data De ............:","","","mv_ch1","D",008,00,00,"G","",""      ,"","","MV_PAR01","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"02","Data Até ...........:","","","mv_ch2","D",008,00,00,"G","",""      ,"","","MV_PAR02","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"03","Do Certificado .....:","","","mv_ch3","C",006,00,00,"G","","ZF7"   ,"","","MV_PAR03","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"04","Até Certificado ....:","","","mv_ch4","C",006,00,00,"G","","ZF7"   ,"","","MV_PAR04","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"05","Do Fornecedor Oleo..:","","","mv_ch5","C",006,00,00,"G","","FORLOG","","","MV_PAR05","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"06","Até Fornecedor Oleo.:","","","mv_ch6","C",006,00,00,"G","","FORLOG","","","MV_PAR06","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"07","Do Estado ..........:","","","mv_ch7","C",002,00,00,"G","","12 "   ,"","","MV_PAR07","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"08","Até o Estado .......:","","","mv_ch8","C",002,00,00,"G","","12 "   ,"","","MV_PAR08","","","","","","","","","","","","","","","","","")

	If !Pergunte(cPerg,.t.)
		Return	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a interface padrao com o usuario...                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
	
	If nLastKey == 27
		Return
	EndIf
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Return
	Endif
	
	nTipo := If(aReturn[4]==1,15,18)
	
	DbSelectArea("ZF6") 
	DbSetOrder(1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RptStatus({|| U_IPS670C() },"Imprimindo.. ","Aguarde.." ) 


	If aReturn[5] == 1
		ourspool(wnrel) //Chamada do Spool de Impressao
	Endif
	MS_FLUSH() //Libera fila de relatorios em spool
	



	
Return

/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/

User Function IPS670C()

    Local dDataAux := CtoD("")
	Local nTotGer  := 0
	  
	cQuery := "SELECT * " 
	cQuery += "FROM " + RetSqlName("ZF6") + " ZF6 "
	cQuery += "WHERE ZF6_FILIAL       = '" + xFilial("ZF6") + "' "
 	cQuery += "  AND ZF6_DATA        >= '" + DtoS(MV_PAR01) + "' "
	cQuery += "  AND ZF6_DATA        <= '" + DtoS(MV_PAR02) + "' "
	cQuery += "  AND ZF6_CERTIF      >= '" +      MV_PAR03  + "' "
	cQuery += "  AND ZF6_CERTIF      <= '" +      MV_PAR04  + "' "
	cQuery += "  AND ZF6_CODFOR      >= '" +      MV_PAR05  + "' "
	cQuery += "  AND ZF6_CODFOR      <= '" +      MV_PAR06  + "' "
	cQuery += "  AND ZF6_UF          >= '" +      MV_PAR07  + "' "
	cQuery += "  AND ZF6_UF          <= '" +      MV_PAR08  + "' "
	cQuery += "  AND ZF6_STATUS       = 'S' " 
	cQuery += "  AND ZF6.D_E_L_E_T_   = ' ' "
	cQuery += " ORDER BY ZF6_DATA, ZF6_CERTIF "		
	cQuery := ChangeQuery(cQuery)
	MemoWrite("IPSF670.SQL",cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB01",.F.,.T.)
	TcSetField("TRB01", "ZF6_DATA", "D")
	DbSelectArea("TRB01")
	Count To nRecno
	DbGotop()
	SetRegua( nRecno ) 
	While !Eof()
				
		If Li > 55
		   Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
		EndIf
	                
	    dDataAux := TRB01->ZF6_DATA
	    nTotDia  := 0
	    While !Eof() .And. dDataAux == TRB01->ZF6_DATA

	        IncRegua() 

			If Li > 55
			   Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
			EndIf
		
			Li += 1 
			@ Li, 001 PSay DtoC( TRB01->ZF6_DATA )
			@ Li ,013 PSay TRB01->ZF6_COLETA
			@ Li ,023 PSay IF(Empty(TRB01->ZF6_CERTIF) , TRB01->ZF6_NF ,TRB01->ZF6_CERTIF )
			@ Li ,040 PSay TRB01->ZF6_QTDE   Picture "@E 9,999,999.99"		  
		    @ Li ,053 PSay Left(TRB01->ZF6_NOMFOR,20)
		    @ Li ,074 PSay TRB01->ZF6_UF
	
			nTotDia += TRB01->ZF6_QTDE                      
		    nTotGer += TRB01->ZF6_QTDE

		    
			DbSelectArea("TRB01")
		    DbSkip()
		EndDo
            
		If nTotDia > 0
				
			Li += 2 
			@ Li, 010  PSay "Total do Dia ->( " + DtoC( dDataAux ) + " ) "  
			@ Li ,039  PSay nTotDia  Picture "@E 99,999,999.99"
			Li += 1 
			
			nTotDia := 0

		EndIf

	EndDo		
	TRB01->( DbCloseArea() )	        
	            
	If nTotGer > 0
	
		Li += 2 
		@ Li, 000  PSay "Total Geral -> " 
		@ Li ,038  PSay nTotGer  Picture "@E 999,999,999.99"
       
		Roda(0,"",Tamanho)

	EndIf	
	
Return
			
