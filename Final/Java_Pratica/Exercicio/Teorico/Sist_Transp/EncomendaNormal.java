public class EncomendaNormal extends Encomenda{
    // Construtor
    public EncomendaNormal(String codigo, double peso, double distancia){
        super(codigo,peso,distancia);
    }

    @Override 
    public String gerarCodigoRastreio(){
        return "NRM-" + this.getCodigo();
    }

    @Override
    public double calcularFrete(){
        return (this.pesoKg * 1.5) + (this.distanciaKm * 0.20);
    }
}