#INCLUDE "RWMAKE.CH"
#Include "TOPCONN.CH"

USER FUNCTION RS01DEPA()
 
Local npos := 0
Local xParam1 := PARAMIXB[1] 
Local xParam2 := PARAMIXB[2] 
Local cCmpSb  := ""
     
     If ascan(xParam1,{|x| x[2]=="M->RA_EMAIL"}) = 0
        aadd(xParam1,{SQG->QG_EMAIL,"M->RA_EMAIL"})
    EndIf

    If ascan(xParam1,{|x| x[2]=="M->RA_EMAIL2"}) = 0
        aadd(xParam1,{SQG->QG_EMAIL,"M->RA_EMAIL2"})
    EndIf
    
    If ascan(xParam1,{|x| x[2]=="M->RA_RACACOR"}) = 0
        aadd(xParam1,{SQG->QG_RACACOR,"M->RA_RACACOR"})
    EndIf  
         
    If ascan(xParam1,{|x| x[2]=="M->RA_DDDCELU"}) = 0
        aadd(xParam1,{SQG->QG_DDDCELU,"M->RA_DDDCELU"})
    EndIf  

    If ascan(xParam1,{|x| x[2]=="M->RA_DDDFONE"}) = 0
        aadd(xParam1,{SQG->QG_DDDFONE,"M->RA_DDDFONE"})
    EndIf
    
    If ascan(xParam1,{|x| x[2]=="M->RA_CLAURES"}) = 0
        aadd(xParam1,{"2","M->RA_CLAURES"})
    EndIf 
    
     If ascan(xParam1,{|x| x[2]=="M->RA_CRACHA"}) = 0
        aadd(xParam1,{Substr(SQG->QG_PIS,1,11),"M->RA_CRACHA"})
    EndIf
    
     If ascan(xParam1,{|x| x[2]=="M->RA_XOPTVT"}) = 0
        aadd(xParam1,{"S","M->RA_XOPTVT"})
    EndIf   

     If ascan(xParam1,{|x| x[2]=="M->RA_XOPTVR"}) = 0
        aadd(xParam1,{"S","M->RA_XOPTVR"})
    EndIf      
   
   
    /*
    If ascan(xParam1,{|x| x[2]=="M->RA_DTFIMCT"}) = 0
        aadd(xParam1,{CTOD("//"),"M->RA_DTFIMCT"})
    EndIf
    */    
    
    If ascan(xParam1,{|x| x[2]=="M->RA_NUMCELU"}) = 0
        aadd(xParam1,{SQG->QG_NUMCELU,"M->RA_NUMCELU"})
    EndIf 
    
    If ascan(xParam1,{|x| x[2]=="M->RA_TELEFON"}) = 0
        aadd(xParam1,{SQG->QG_TELEFON,"M->RA_TELEFON"})
    EndIf                
  
    If ascan(xParam1,{|x| x[2]=="M->RA_CPAISOR"}) = 0
        aadd(xParam1,{SQG->QG_CPAISOR,"M->RA_CPAISOR"})
    EndIf
        
    If ascan(xParam1,{|x| x[2]=="M->RA_LOGRDSC"}) = 0
        aadd(xParam1,{SQG->QG_ENDEREC,"M->RA_LOGRDSC"})
    EndIf
    
    If ascan(xParam1,{|x| x[2]=="M->RA_LOGRNUM"}) = 0
        aadd(xParam1,{SQG->QG_NUMENDE,"M->RA_LOGRNUM"})
    EndIf     
    
    If ascan(xParam1,{|x| x[2]=="M->RA_LOGRNUM"}) = 0
        aadd(xParam1,{SQG->QG_NUMENDE,"M->RA_LOGRNUM"})
    EndIf     
    
    
    If ascan(xParam1,{|x| x[2]=="M->RA_NUMENDE"}) = 0
        aadd(xParam1,{SQG->QG_NUMENDE,"M->RA_NUMENDE"})
    EndIf

    If ascan(xParam1,{|x| x[2]=="M->RA_LOGRTP"}) = 0
        aadd(xParam1,{"R","M->RA_LOGRTP"})
    EndIf
    
    If ascan(xParam1,{|x| x[2]=="M->RA_SINDICA"}) = 0
        aadd(xParam1,{SQG->QG_SINDICA,"M->RA_SINDICA"})
    EndIf   
    
    If ascan(xParam1,{|x| x[2]=="M->RA_PGCTSIN"}) = 0
        aadd(xParam1,{SQG->QG_PGCTSIN,"M->RA_PGCTSIN"})
    EndIf 
    
    If ascan(xParam1,{|x| x[2]=="M->RA_PERCADT"}) = 0
        aadd(xParam1,{SQG->QG_PERCADT,"M->RA_PERCADT"})
    EndIf          
    
    If ascan(xParam1,{|x| x[2]=="M->RA_NOMECMP"}) = 0
        aadd(xParam1,{SQG->QG_NOMECMP,"M->RA_NOMECMP"})
    Else
       xParam1[npos]:= {SQG->QG_NOMECMP,"M->RA_NOMECMP"}        
    EndIf 

    If ascan(xParam1,{|x| x[2]=="M->RA_NSOCIAL"}) = 0
        aadd(xParam1,{SQG->QG_XNOMESO,"M->RA_NSOCIAL"})
    Else
       xParam1[npos]:= {SQG->QG_XNOMESO,"M->RA_NSOCIAL"}        
    EndIf 
    
    If ascan(xParam1,{|x| x[2]=="M->RA_CODMUNN"}) = 0
        aadd(xParam1,{SQG->QG_CODMUNN,"M->RA_CODMUNN"})
    EndIf       
    
    If ascan(xParam1,{|x| x[2]=="M->RA_GRINRAI"}) = 0
        aadd(xParam1,{SQG->QG_GRINRAI,"M->RA_GRINRAI"})
    EndIf  
    
    If ascan(xParam1,{|x| x[2]=="M->RA_CODFUNC"}) = 0
        aadd(xParam1,{SQG->QG_CODFUNC,"M->RA_CODFUNC"})
    EndIf
    
    If ascan(xParam1,{|x| x[2]=="M->RA_BCDEPSA"}) = 0
        aadd(xParam1,{SQG->QG_BCDEPSA,"M->RA_BCDEPSA"})
    EndIf      

    If ascan(xParam1,{|x| x[2]=="M->RA_CTDEPSA"}) = 0
        aadd(xParam1,{SQG->QG_CTDEPSA,"M->RA_CTDEPSA"})
    EndIf
    
    If ascan(xParam1,{|x| x[2]=="M->RA_PROCES"}) = 0
        aadd(xParam1,{SQG->QG_PROCES,"M->RA_PROCES"})
    EndIf            
         
    If ascan(xParam1,{|x| x[2]=="M->RA_TIPOPGT"}) = 0
        aadd(xParam1,{SQG->QG_TIPOPGT,"M->RA_TIPOPGT"})
    EndIF
         
    If ascan(xParam1,{|x| x[2]=="M->RA_CATEFD"}) = 0
        aadd(xParam1,{SQG->QG_CATEFD,"M->RA_CATEFD"})
    EndIF
    
    If ascan(xParam1,{|x| x[2]=="M->RA_HRSMES"}) = 0
        aadd(xParam1,{SQG->QG_HRSMES,"M->RA_HRSMES"})
    EndIF

    If ascan(xParam1,{|x| x[2]=="M->RA_HRSEMAN"}) = 0
        aadd(xParam1,{SQG->QG_HRSEMAN,"M->RA_HRSEMAN"})
    EndIF

    If ascan(xParam1,{|x| x[2]=="M->RA_CATFUNC"}) = 0
        aadd(xParam1,{"M","M->RA_CATFUNC"})
    EndIF  
             
    If ascan(xParam1,{|x| x[2]=="M->RA_PGCTSIN"}) = 0
        aadd(xParam1,{"S","M->RA_PGCTSIN"})
    EndIF      

    If ascan(xParam1,{|x| x[2]=="M->RA_COMPSAB"}) = 0
        aadd(xParam1,{SQG->QG_COMPSAB,"M->RA_COMPSAB"})
    EndIF

    If ascan(xParam1,{|x| x[2]=="M->RA_TNOTRAB"}) = 0
        aadd(xParam1,{SQG->QG_TNOTRAB,"M->RA_TNOTRAB"})
    EndIF

    If ascan(xParam1,{|x| x[2]=="M->RA_RESERVI"}) = 0
        aadd(xParam1,{SQG->QG_RESERVI,"M->RA_RESERVI"})
    EndIF

    If ascan(xParam1,{|x| x[2]=="M->RA_REGRA"}) = 0
        aadd(xParam1,{SQG->QG_REGRA,"M->RA_REGRA"})
    EndIF    

    If ascan(xParam1,{|x| x[2]=="M->RA_SEQTURN"}) = 0
        aadd(xParam1,{"01","M->RA_SEQTURN"})
    EndIF  
    
    If (npos := ascan(xParam1,{|x| x[2]=="M->RA_VIEMRAI"})) = 0   
        aadd(xParam1,{"10","M->RA_VIEMRAI"})         
    Else
       xParam1[npos]:= {"10","M->RA_VIEMRAI"}
    EndIF   
      
    If ascan(xParam1,{|x| x[2]=="M->RA_HRSDIA"}) = 0     	
        aadd(xParam1,{Round((SQG->QG_HRSMES/30),2),"M->RA_HRSDIA"})
    EndIF   

    
    If ascan(xParam1,{|x| x[2]=="M->RA_XHRSDIA"}) = 0     	
        aadd(xParam1,{SQG->QG_HRSDIA,"M->RA_XHRSDIA"})
    EndIF   
    
    If ascan(xParam1,{|x| x[2]=="M->RA_MUNNASC"}) = 0
        aadd(xParam1,{SQG->QG_MUNNASC,"M->RA_MUNNASC"})
    EndIF   
    
    If ascan(xParam1,{|x| x[2]=="M->RA_NACIONC"}) = 0
        aadd(xParam1,{"01058","M->RA_NACIONC"})
    EndIF  
    
    If ascan(xParam1,{|x| x[2]=="M->RA_CODMUN"}) = 0
        aadd(xParam1,{SQG->QG_CODMUN,"M->RA_CODMUN"})
    EndIF
    
    If ascan(xParam1,{|x| x[2]=="M->RA_SALARIO"}) = 0
        aadd(xParam1,{SQG->QG_SALARIO,"M->RA_SALARIO"})
    EndIF   
    
    If ascan(xParam1,{|x| x[2]=="M->RA_ANTEAUM"}) = 0
        aadd(xParam1,{SQG->QG_ANTEAUM,"M->RA_ANTEAUM"})
    EndIF  
    
   	If ascan(xParam1,{|x| x[2]=="M->RA_SECAO"}) = 0
        aadd(xParam1,{SQG->QG_SECAO,"M->RA_SECAO"})
    EndIF   

	If ascan(xParam1,{|x| x[2]=="M->RA_ADMISSA"}) = 0
        aadd(xParam1,{SQG->QG_ADMISSA,"M->RA_ADMISSA"})
    EndIF    
    
   	If ascan(xParam1,{|x| x[2]=="M->RA_VCTOEXP"}) = 0
        aadd(xParam1,{SQG->QG_VCTOEXP,"M->RA_VCTOEXP"})
    EndIF 
    
	If ascan(xParam1,{|x| x[2]=="M->RA_VCTEXP2"}) = 0
        aadd(xParam1,{SQG->QG_VCTEXP2,"M->RA_VCTEXP2"})
    EndIF  

    If ascan(xParam1,{|x| x[2]=="M->RA_DTFIMCT"}) = 0
        aadd(xParam1,{SQG->QG_VCTEXP2,"M->RA_DTFIMCT"})
    EndIF         

	If ascan(xParam1,{|x| x[2]=="M->RA_RG"}) = 0
        aadd(xParam1,{SQG->QG_RG,"M->RA_RG"})
    EndIF
    
	If ascan(xParam1,{|x| x[2]=="M->RA_DTRGEXP"}) = 0
        aadd(xParam1,{SQG->QG_DTRGEXP,"M->RA_DTRGEXP"})
    EndIF

    If ascan(xParam1,{|x| x[2]=="M->RA_DTCPEXP"}) = 0
        aadd(xParam1,{SQG->QG_DTCPEXP,"M->RA_DTCPEXP"})
    EndIF               
    
	If ascan(xParam1,{|x| x[2]=="M->RA_RGUF"}) = 0
        aadd(xParam1,{SQG->QG_RGUF,"M->RA_RGUF"})
    EndIF 
    
    If ascan(xParam1,{|x| x[2]=="M->RA_XUFRG"}) = 0
        aadd(xParam1,{SQG->QG_RGUF,"M->RA_XUFRG"})
    EndIF     
    
   	If ascan(xParam1,{|x| x[2]=="M->RA_RGORG"}) = 0
        aadd(xParam1,{SQG->QG_RGORG,"M->RA_RGORG"})
    EndIF      
             
   	If ascan(xParam1,{|x| x[2]=="M->RA_RGEXP"}) = 0
        aadd(xParam1,{SQG->QG_RGEXP,"M->RA_RGEXP"})
    EndIF   
    
   	If ascan(xParam1,{|x| x[2]=="M->RA_ORGEMRG"}) = 0
        aadd(xParam1,{SQG->QG_ORGEMRG,"M->RA_ORGEMRG"})
    EndIF     

   	If ascan(xParam1,{|x| x[2]=="M->RA_TPDEFFI"}) = 0
        aadd(xParam1,{SQG->QG_XTPDEFF,"M->RA_TPDEFFI"})
    EndIF   

   	If ascan(xParam1,{|x| x[2]=="M->RA_XDIRETO"}) = 0
        aadd(xParam1,{SQG->QG_XDIRETO,"M->RA_XDIRETO"})
    EndIF   

   	If ascan(xParam1,{|x| x[2]=="M->RA_XLOCAL"}) = 0
        aadd(xParam1,{SQG->QG_XLOCAL,"M->RA_XLOCAL"})
    EndIF   

	If ascan(xParam1,{|x| x[2]=="M->RA_XAREA"}) = 0
        aadd(xParam1,{SQG->QG_XAREA,"M->RA_XAREA"})
    EndIF   

    If ascan(xParam1,{|x| x[2]=="M->RA_PERFGTS"}) = 0
        aadd(xParam1,{8.00,"M->RA_PERFGTS"})
    EndIf  

    If ascan(xParam1,{|x| x[2]=="M->RA_XATEADM"}) = 0
        aadd(xParam1,{"1","M->RA_XATEADM"})
    EndIf  
    
Return ( {xParam1,xParam2} )
