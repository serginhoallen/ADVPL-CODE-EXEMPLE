É uma maneira da varaivel ter acesso a visualização de objeto de maneira segura.
 
Um usuário (private) pede para quem tem acesso ao objeto de maneira publica 

Exemplo:
O usuário (variavel) quer acessar o total de documentos da estante (objeto), ele pede pro trabalhador (getter) que tem acesso olhar e retorna pra ele a informação de quantos documentos tem na mesa

![[Pasted image 20250901233447.png]]

``` java

public class Caneta {  
    private String modelo;  
    private float ponta;  
    private boolean tampada;  
    private String cor;  
  
    public Caneta(String m, String c, float p) {  
        this.tampar();  
        this.cor = c;  
        this.ponta = p;  
        this.modelo = m;  
    }  
  
    public String getModelo() {  
        return this.modelo;  
    }  
  
    public void setModelo(String m) {  
        this.modelo = m;  
    }  
  
    public float getPonta() {  
        return this.ponta;  
    }  
  
    public void setPonta(float p) {  
        this.ponta = p;  
    }  
  
    public void tampar() {  
        this.tampada = true;  
    }  
  
    public void destampar() {  
        this.tampada = false;  
    }  
  
  
    public void status() {  
        System.out.println("SOBRE A CANETA:");  
        System.out.println("Modelo da caneta: " + this.modelo);  
        System.out.println("Ponta da caneta: " + this.ponta);  
        System.out.println("Caneta da cor: " + this.cor);  
        System.out.println("Esta tampada?: " + this.tampada);  
    }  
}
```