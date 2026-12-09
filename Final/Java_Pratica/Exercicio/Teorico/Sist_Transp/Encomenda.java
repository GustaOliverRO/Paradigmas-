public abstract class Encomenda extends Comparable implements Rastreavel{
    // Atributos
    protected String codigo;
    protected double pesoKg;
    protected double distanciaKm;

    // Construtor
    public Encomenda (){}

    private Encomenda(double pesoKg, double distKM){
        this.pesoKg = this.setPesoKG(pesoKg);
        this.distanciaKm = this.setDistanciaKm(distKm);
    }

    public Encomenda(String codigo, double pesoKg, double distKm){
        this(pesoKg,distKm);
        this.codigo = this.setCodigo(codigo);
    }

    // Getters and Setters
    public String getCodigo(){return this.codigo;}
    public double getPesoKG(){return this.pesoKg;}
    public double getDistanciaKm(){return this.distanciaKm;}

    public void setCodigo(String codigo){
        if (codigo != null)
            this.codigo = codigo;
    }

    public void setPesoKG(double peso){
        if (peso >= 0)
            this.pesoKg = peso;
        else
            this.pesoKg = 0;
    }

    public void setDistanciaKm(double dist){
        if (dist >= 0)
            this.distanciaKm = dist;
        else
            this.distanciaKm = 0;
    }

    public abstract double calcularFrete();

    // não peguei a ideia
    @Override
    public int compareTo(){

    }

}