# Encapsulamento:
Encapsular é ocultar partes independente da implementação, permitindo construir partes invisíveis ao mundo exterior. Encapsulamento permite que usuario/programador conversem(mensagem) diretamente com meu objeto/codigo, fazendo com que o objeto converse diretamente com programa sem necessariamente o programa saber como o objeto funciona. 
#### Interface:
E para que o encapsulamento funcione corretamente, eu protejo meu codigo com essa "capsula" e diga "É isso que meu objeto fornece", e ele vai dizer através de uma **interface**.

A interface é uma lista de serviços fornecidos por um componente, é o contato com o mundo exterior, que define o que pode ser feito com um objeto dessa classe.

#### Vantagens de encapsulamento: 
- Tornar mudanças invisíveis
- Facilitar a reutilização do código
- Reduzir efeitos colaterais (problemas no codigo)
#### Exemplo de encapsulamento: 
Imagine um controle:
![[Pasted image 20260102183045.png]]

Esse controle não esta seguro, voce pode apertar o botão de maneira errada e danificar o circuito, tirar a bateria, entre outros problemas. Mas como resolvemos isso? Com uma capa (capsula protegida) ou seja a interface: 
![[Pasted image 20260102183242.png]]

E como encapsulamos? Bom vamos encapsular o controle. 
Primeiro lugar criamos a interface controlador (uma interface é parecida com uma classe, porém ela **não** tem atributos **somente** métodos):
![[Pasted image 20260102183842.png]]
Todos esses métodos são métodos abstratos (métodos abstratos são métodos que não são desenvolvidos na interface, a interface só retorna a reação) e todos esse métodos são públicos.

Agora que temos a interface, vamos criar nosso objeto/classe ControleRemoto:
![[Pasted image 20260102184341.png]]
Todos os atributos são privados ou protegidos e o objeto precisa conter os metodos do controlador, ou seja, nosso ControleRemoto é um Controlador:
![[Pasted image 20260102184651.png]]

Agora botando a mão no codigo, primeiro vamos criar nossa interface somente com os métodos:
``` java
interface Controlador {  
  
    public abstract void ligar();  
    public abstract void desligar();  
    public abstract void abriMenu();  
    public abstract void fecharMenu();  
    public abstract void maisVolume();  
    public abstract void menosVolume();  
    public abstract void ligarMudo();  
    public abstract void desligarMudo();  
    public abstract void play();  
    public abstract void pause();  
  
}
```

Posterior a criar nossa interface, vamos criar o nosso objeto Controle Remoto, definindo getters e Setters:

``` Java
public class ControleRemoto {  
    private int volume;  
    private boolean ligado;  
    private boolean tocando;  
  
    public ControleRemoto(){  
        this.volume = 50;  
        this.ligado = false;  
        this.tocando = false;  
    }  
  
    private int getVolume(){  
        return this.volume;  
    }  
    private int setVolume(int v){  
         return this.volume = v;  
    }  
  
    private boolean getLigado(){  
        return ligado;  
    }  
    private boolean setLigado(boolean l){  
        return ligado = l;  
    }  
  
    private boolean getTocando(){  
        return tocando;  
    }  
    private boolean setTocando(boolean t){  
        return tocando = t;  
    }  
  }

```

Posterior vamos implementar a interface, adicionando a implementação na classe:

``` java
public class ControleRemoto /* -> */ implements Controlador // <--
```

A IDE constrói os métodos sozinhos:
![[Pasted image 20260102203422.png]]


Override vai sobreescrever os métodos para os métodos abstratos 
![[Pasted image 20260102203531.png]]

Agora vamos dar abstração aos metodos:

``` java
public class ControleRemoto implements Controlador {  
  
    private int volume;  
    private boolean ligado;  
    private boolean tocando;  
  
    public ControleRemoto() {  
        this.volume = 50;  
        this.ligado = false;  
        this.tocando = false;  
    }  
  
    public int getVolume() {  
        return this.volume;  
    }  
  
    public void setVolume(int volume) {  
        this.volume = volume;  
    }  
  
    public boolean getLigado() {  
        return ligado;  
    }  
  
    public void setLigado(boolean ligado) {  
        this.ligado = ligado;  
    }  
  
    public boolean getTocando() {  
        return tocando;  
    }  
  
    public void setTocando(boolean tocando) {  
        this.tocando = tocando;  
    }  
  
  
    @Override  
    public void ligar() {  
        this.setLigado(true);  
    }  
  
    @Override  
    public void desligar() {  
        this.setLigado(false);  
    }  
  
    @Override  
    public void abriMenu() {  
        System.out.println("Esta ligado? " + this.getLigado());  
        System.out.println("Esta tocando? " + this.getTocando());  
        System.out.println("Qual volume esta? " + this.getVolume());  
  
    }  
    
  //ABSTRAÇÃO:
    @Override  
    public void fecharMenu() {  
        System.out.println("Fechando menu...");  
    }  
  
    @Override  
    public void maisVolume() {  
        if (this.getLigado()){  
            this.setVolume(this.getVolume()+1);  
        }  
    }  
  
    @Override  
    public void menosVolume() {  
        if (this.getLigado()){  
            this.setVolume(this.getVolume()-1);  
        }  
    }  
  
    @Override  
    public void ligarMudo() {  
        if (this.getLigado() && this.getVolume() > 0){  
            this.setVolume(0);  
        }  
    }  
  
    @Override  
    public void desligarMudo() {  
        if (this.getLigado() && this.getVolume() == 0){  
            this.setVolume(50);  
        }  
    }  
  
    @Override  
    public void play() {  
        if (this.getLigado() && (!this.getTocando())){  
            this.setTocando(true);  
        }  
    }  
  
    @Override  
    public void pause() {  
        if (this.getLigado() && this.getTocando()){  
            this.setTocando(false);  
        }  
    }  
}

```

"Ah mas por que eu não crio os metodos no objeto sem uma interface?" Porque a partir do momento que o objeto tem a interface implementada, ele precisa implementar os metodos daquela interface, ou seja, a classe assume um **contrato estrutural**..

Por exemplo o controle tem o botão de volume, a partir do momento que meu objeto ControleRemoto pertence a interface controlador, não interessa pra interface como tu vai fazer pra aumentar o volume, interessa pra ela que tu declarou o metodo maisVolume, recebeu um inteiro e retornou um inteiro (e aumento o volume).
# Herança:
Permite basear uma nova classe na definição de uma outra classe previamente existente.
![[Pasted image 20260104223351.png]]

Um aluno não tem as mesmas funções que um professor, um aluno e professor não tem as mesmas funções de um funcionário, mas todos compartilhar características que podem ser herdadas.   
![[Pasted image 20260104223506.png]]
Todos eles são **pessoas** que compartilham heranças. Vamos para o codigo, primeiro vamos criar a classe Pessoa:



# Polimorfismo