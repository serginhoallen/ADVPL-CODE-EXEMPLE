É uma maneira da variável ter acesso a modificação de um objeto de maneira segura.

Exemplo:

A pessoa (variável) precisa dar um documento (parâmetro) para o funcionario (setter) que vai pegar o documento e organizar a estante (objeto)
![[Pasted image 20250902083215.png]]


``` java
public class Caneta {

    private String modelo;
    private float ponta;
    private boolean tampada;
    private String cor;

    public Caneta(String modelo, String cor, float ponta) {
        setModelo(modelo);
        setCor(cor);
        setPonta(ponta);
        setTampada(true);
    }

    public String getModelo() {
        return modelo;
    }

    public void setModelo(String modelo) {
        this.modelo = modelo;
    }

    public float getPonta() {
        return ponta;
    }

    public void setPonta(float ponta) {
        this.ponta = ponta;
    }

    public String getCor() {
        return cor;
    }

    public void setCor(String cor) {
        this.cor = cor;
    }

    public boolean isTampada() {
        return tampada;
    }

    public void setTampada(boolean tampada) {
        this.tampada = tampada;
    }

    public void tampar() {
        setTampada(true);
    }

    public void destampar() {
        setTampada(false);
    }

    public void status() {
        System.out.println("SOBRE A CANETA:");
        System.out.println("Modelo da caneta: " + modelo);
        System.out.println("Ponta da caneta: " + ponta);
        System.out.println("Caneta da cor: " + cor);
        System.out.println("Está tampada?: " + tampada);
    }
}


```