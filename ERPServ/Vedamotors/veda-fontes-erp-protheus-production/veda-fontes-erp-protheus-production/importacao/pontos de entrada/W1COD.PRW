user function w1cod()
DBSELECTAREA("SA5")
DBSETORDER(2)
DBSEEK(xFilial("SA5")+M->W1_COD_I)
forn:= SA5->A5_FORNECE
return(forn)


user function w1cod2()
DBSELECTAREA("SA5")
DBSETORDER(2)
DBSEEK(xFilial("SA5")+M->W1_COD_I)
fabr:= SA5->A5_FABR 
return(fabr)


user function w1cod3()
DBSELECTAREA("SB1")
DBSETORDER(1)
DBSEEK(xFilial("SB1")+M->W1_COD_I)
preco:= SB1->B1_UPRC 
return(preco) 

user function w1cod4()
DBSELECTAREA("SB1")
DBSETORDER(1)
DBSEEK(xFilial("SB1")+M->W1_COD_I)
DESC:= SB1->B1_DESC 
return(DESC)    


user function w1cod5()
prazo:= M->W1_DT_EMB 
cod:= TRB->W1_COD_I
DBSELECTAREA("SB1")
DBSETORDER(1)
DBSEEK(xFilial("SB1")+cod)
prazo1:= prazo+SB1->B1_PE 
return(prazo1)