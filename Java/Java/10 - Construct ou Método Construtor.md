Defini um padrão de criação de objeto.

Exemplo:

C1 esta definindo que a caneta será BIC, AZUL de ponta 0.5, o método construtor esta criando o objeto caneta se baseando nas respectivas caracteriza enviadas por parâmetro na definição do objeto

![[Pasted image 20250902085242.png]]

Método construtor: 
``` java
public class Caneta {  
    private String modelo;  
    private float ponta;  
    private boolean tampada;  
    private String cor;  
  
    public  Caneta(String m, String c, float p) {  
        this.tampar();  
        this.cor = c;  
        this.ponta = p;  
        this.modelo = m;  
    }
}
```

Criando o objeto pelo método construtor:

``` java 
public class Main {  
    public static void main(String[] args) {  
        Caneta c1 = new Caneta("bic", "amaralo",0.5f);  
        c1.status();  
    }  
}
```