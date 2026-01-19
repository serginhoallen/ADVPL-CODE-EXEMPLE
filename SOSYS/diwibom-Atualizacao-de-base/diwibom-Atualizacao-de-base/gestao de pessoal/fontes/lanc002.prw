#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LANC002      º Autor Jose Vergani      º Data ³  17/02/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa que gera informa as contas contabeis que o siste  º±±
±±º          ³ ma deve utilizar para debitar os descontos de unimed       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Diwibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function lanc002()       //Unimed Funcionário

Local _aAmb  := {}
Local _CONTA := SPACE(12)

_aAmb := U_SalvaAmb()

DbselectArea("SRZ")

If alltrim(SUBSTR(SRZ->RZ_CC,1,4))="1013"  //Industria
   _CONTA:="3130211"
Endif
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10141" //Administração Produção 
   _CONTA:="3140211"
Endif
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10111"//Administração Geral
   _CONTA:="3210111"
Endif
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10112" // Patrimonio Ambiental
   _CONTA:="3220111"
Endif  
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10121" //Comercial 
   _CONTA:="3230111"
Endif
If alltrim(SUBSTR(SRZ->RZ_CC,1,4))="1015" //Florestal
   _CONTA:="3110211"
Endif 
If alltrim(SUBSTR(SRZ->RZ_CC,1,4))="1016" //Pecuaria 
   _CONTA:="3120211" 
Endif  
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10211" //Administracao 
   _CONTA:="3210111"
Endif   
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10212" //Adm.Patrimonio Ambiental
   _CONTA:="3220111" 
Endif 
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10221" //Vendas Servicos
   _CONTA:="3230111" 
Endif 
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10231" //Diretos       
   _CONTA:="3130211" 
Endif 
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10232" //Indiretos     
   _CONTA:="3130211" 
Endif 
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10241" //Administracao producao
   _CONTA:="3140211" 
Endif 
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10311"//Administracao
   _CONTA:="3210111" 
Endif 
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10312"//Administracao Patrimonio Ambiental
   _CONTA:="3220111" 
Endif 
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10351"//Fazenda Ipe                       
   _CONTA:="3110211" 
Endif
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10352"//Fazenda Jua                     
   _CONTA:="3110211" 
Endif
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10353"//Fazenda Cazuza                     
   _CONTA:="3110211" 
Endif 
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10354"//Fazenda do Pinhao                    
   _CONTA:="3110211" 
Endif
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10355"//Fazenda Enxovia                   
   _CONTA:="3110211" 
Endif
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10356"//Fazenda São Pedro                   
   _CONTA:="3110211" 
Endif
If alltrim(SUBSTR(SRZ->RZ_CC,1,5))="10357"//Fazenda São José               
   _CONTA:="3110211" 
Endif
  
U_SalvaAmb(_aAmb)

Return(_CONTA)
