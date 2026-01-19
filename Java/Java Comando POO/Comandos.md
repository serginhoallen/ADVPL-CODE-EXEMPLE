
# Construtor

Uma classe que cria um objeto via parametro:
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

Na Main class:
``` java 
public class Main {  
    public static void main(String[] args) {  
        Caneta c1 = new Caneta("bic", "amaralo",0.5f);  
        c1.status();  
    }  
}
```
# GETTER (Retornar/receber uma variavel)

``` java
public int getIdade() {  
    return idade;  
}
```

# SETTER (Alterar/redefinir uma variavel)

``` java
public void setIdade(int idade) {  
    this.idade = idade;  
}
```

Observação, o intellij faz automatico, clique com o botão direito abaixo do construtor -> generate -> getter and setter:
![[Pasted image 20260104225041.png]]

![[Pasted image 20260104225050.png]]
# Encapsulamento:

Crie uma interface () e defina os métodos dela:
![[Pasted image 20260104224656.png]]
Implemente no seu objeto e ele vai ser obrigado a ter os métodos da sua interface. Como implementar:

``` java
public class ControleRemoto /* -> */ implements Controlador // <--
```

A IDE constrói os métodos sozinhos:
![[Pasted image 20260102203422.png]]
Override vai sobrescrever os métodos para os métodos abstratos 
![[Pasted image 20260102203531.png]]



