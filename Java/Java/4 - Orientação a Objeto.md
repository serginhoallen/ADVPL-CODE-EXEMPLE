Todo objeto possui classe e atributos, abaixo segue as suas respectivas declarações. 
Os metodos são "funções" que as classes fazem

```Java
import class java.util.ArrayList;

public class Main {

public.static.void main(String[],args){
// Declaro a varivel do tipo da classe
    Carro meuCarro = new Carro();  
    }
}

class Carro{ // Crio a classe
    public Carro(){ // Declaro o tipo de metodo
        System.out.println("Meu carro"); // Oque ela retorna
    }
}
```

Explorando um pouco mais seus atributos

```Java
import class java.util.ArrayList;

public class Main {

// Declaro a varivel do tipo da classe
Carro meuCarro = new Carro("Fusca");  
}

class Carro{ // Crio a classe

Sting modelo; // Atributo

    public Carro(String modelo){ // Declaro o tipo de metodo e seu parametro
        this.modelo(modelo); // faço ela chamar o atributo da classe dentro do metodo
    }
    
}
```

Para declarar o metodo temos que dizer seu modificador de acesso 

```Java
class Carro{ // Crio a classe

    public Carro(String modelo){ // Declaro o tipo de metodo e seu parametro
        this.modelo(modelo); // faço ela chamar o atributo da classe dentro do metodo
    }
    
    public String(){ // Declaro o tipo de metodo e seu parametro
        "AHAM" // faço ela chamar o atributo da classe dentro do metodo
    }
    public int(){ // Declaro o tipo de metodo e seu parametro
        1 // faço ela chamar o atributo da classe dentro do metodo
    }    
    
}
```

Mas ele também pode retornar nada através do Void

```Java
class Carro{ // Crio a classe

    public Carro(String modelo){ // Declaro o tipo de metodo e seu parametro
        this.modelo(modelo); // faço ela chamar o atributo da classe dentro do metodo
    }
    
    public void acelerar(){
    System.out.println("Acelerar")
    }
    
}

```


