#INCLUDE 'PROTHEUS.CH'
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#DEFINE  ENTER CHR(13)+CHR(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ClearAcent³ Autor ³ Fabiano Pereira       ³ Data ³21/05/2018³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para retirar caracteres especial.                   ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³ Para compilar esse fonte no TDS-Ecplise:                   ³±±
±±³          ³ Janela->Preferencias->Gerais->Espaço de Trabalho           ³±±
±±³          ³ Codificação do Arquivo de Texto = UTF-8                    ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                      									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
**************************************************************************
User Function ClearAcentos()
**************************************************************************
Local cTexto := ParamIxb

If !Empty(cTexto)
   cTexto := Strtran(cTexto,Char(9)," ")	//	<- TAB
   cTexto := Strtran(cTexto,"´"," ")
   cTexto := Strtran(cTexto,"'"," ")
   cTexto := Strtran(cTexto,"&","e")	
   cTexto := Strtran(cTexto,"€","C")
   cTexto := Strtran(cTexto,"‡","c")
   cTexto := Strtran(cTexto,"Ž","A")
   cTexto := Strtran(cTexto,"Å","A")
   cTexto := Strtran(cTexto,"…","a")
   cTexto := Strtran(cTexto,"†","a")
   cTexto := Strtran(cTexto," ","a")
   cTexto := Strtran(cTexto,"„","a")
   cTexto := Strtran(cTexto,"¦","a")
   cTexto := Strtran(cTexto,"å","a")
   cTexto := Strtran(cTexto,"ˆ","e")
   cTexto := Strtran(cTexto,"‚","e")               
   cTexto := Strtran(cTexto,"¡","i")
   cTexto := Strtran(cTexto,"“","o")
   cTexto := Strtran(cTexto,"”","o")
   cTexto := Strtran(cTexto,"•","o")   
   cTexto := Strtran(cTexto,"¢","o")
   cTexto := Strtran(cTexto,"§","o")
   cTexto := Strtran(cTexto,"ð","o")
   cTexto := Strtran(cTexto,"£","u")
   cTexto := Strtran(cTexto,"Ñ","N")
   cTexto := Strtran(cTexto,"ñ","n")
   cTexto := Strtran(cTexto,"$","S")
   cTexto := Strtran(cTexto,"þ","c")
   cTexto := Strtran(cTexto,"÷","o")
   cTexto := Strtran(cTexto,"Ý","i")
   cTexto := Strtran(cTexto,"°","o")                  
   cTexto := Strtran(cTexto,"¬","q")
   cTexto := Strtran(cTexto,"ƒ","a")
   cTexto := Strtran(cTexto,"Ÿ","a")
   cTexto := Strtran(cTexto,"Æ","a")
   cTexto := Strtran(cTexto,"µ","a")
   cTexto := Strtran(cTexto,"¶","A")
                        
   cTexto := Strtran(cTexto,"º","o")
   cTexto := Strtran(cTexto,"ª","a")
   cTexto := Strtran(cTexto,"ã","a")
   cTexto := Strtran(cTexto,"Ã","A")
   cTexto := Strtran(cTexto,"õ","o")
   cTexto := Strtran(cTexto,"Õ","O")
   cTexto := Strtran(cTexto,"ç","c")
   cTexto := Strtran(cTexto,"Ç","C")
   cTexto := Strtran(cTexto,"á","a")
   cTexto := Strtran(cTexto,"é","e")
   cTexto := Strtran(cTexto,"í","i")
   cTexto := Strtran(cTexto,"ó","o")
   cTexto := Strtran(cTexto,"ú","u")
   cTexto := Strtran(cTexto,"à","a")
   cTexto := Strtran(cTexto,"è","e")
   cTexto := Strtran(cTexto,"ì","i")
   cTexto := Strtran(cTexto,"ò","o")
   cTexto := Strtran(cTexto,"ù","u")
   cTexto := Strtran(cTexto,"â","a")
   cTexto := Strtran(cTexto,"ê","e")
   cTexto := Strtran(cTexto,"î","i")
   cTexto := Strtran(cTexto,"ô","o")
   cTexto := Strtran(cTexto,"û","u")
   cTexto := Strtran(cTexto,"ä","a")
   cTexto := Strtran(cTexto,"ë","e")
   cTexto := Strtran(cTexto,"ï","i")
   cTexto := Strtran(cTexto,"ö","o")
   cTexto := Strtran(cTexto,"ü","u")
   cTexto := Strtran(cTexto,"Á","A")
   cTexto := Strtran(cTexto,"É","E")
   cTexto := Strtran(cTexto,"Í","I")
   cTexto := Strtran(cTexto,"Ó","O")
   cTexto := Strtran(cTexto,"Ú","U")
   cTexto := Strtran(cTexto,"À","A")
   cTexto := Strtran(cTexto,"È","E")
   cTexto := Strtran(cTexto,"Ì","I")
   cTexto := Strtran(cTexto,"Ò","O")
   cTexto := Strtran(cTexto,"Ù","U")
   cTexto := Strtran(cTexto,"Â","A")
   cTexto := Strtran(cTexto,"Ê","E")
   cTexto := Strtran(cTexto,"Î","I")
   cTexto := Strtran(cTexto,"Ô","O")
   cTexto := Strtran(cTexto,"Û","U")
   cTexto := Strtran(cTexto,"Ä","A")
   cTexto := Strtran(cTexto,"Ë","E")
   cTexto := Strtran(cTexto,"Ï","I")
   cTexto := Strtran(cTexto,"Ö","O")
   cTexto := Strtran(cTexto,"Ü","U")
   cTexto := Strtran(cTexto,"–","-")
   cTexto := Strtran(cTexto,"š","U")
   cTexto := Strtran(cTexto,"‰","e")
   cTexto := Strtran(cTexto,"©","e")

   //cTexto := Strtran(cTexto,"*","")
//   cTexto := Strtran(cTexto,"?","A")
//   cTexto := Strtran(cTexto,"?","E")
//   cTexto := Strtran(cTexto,"?","i")
//   cTexto := Strtran(cTexto,"?","o")
//   cTexto := Strtran(cTexto,"%","P")


	//Retira os espacos em brancos duplos/triplos etc...
	For n:=1 To Len(AllTrim(cTexto))
		If SubStr(cTexto,n,1) == Space(1)
			y:=n ;	n++		
			If SubStr(cTexto,n,1) == Space(1)
				cTexto	:= SubStr(cTexto,1,y)+SubStr(cTexto,n+1,Len(cTexto))
				n:=y-1
			Endif
		EndIf 
	Next

EndIf
              
cTexto 	:= AllTrim(cTexto)
Return(cTexto)