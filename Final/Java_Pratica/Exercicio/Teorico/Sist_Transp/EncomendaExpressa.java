public class EncomendaExpressa extends Encomenda implements Rastreavel{
    // Atributo
    private double taxaUrgencia;

    // Construtor
    public EncomendaExpressa(String codigo, double pesoKg, double distKm, double taxa){
        super(codigo,pesoKg,distKm);
        this.setTaxaUrgencia(taxa);
    }

    // Gett e Set
    public double getTaxaUrgencia(){return this.taxaUrgencia;}

    public void setTaxaUrgencia(double taxa){
        if (taxa >= 0)
            this.taxaUrgencia = taxa;
        else
            this.taxaUrgencia = 0;
    }

    @Override 
    public String gerarCodigoRastreio(){
        return "EXP-" + this.getCodigo();
    }
    
    @Override
    public double calcularFrete(){
        double parcela1, parcela2, parcela3;
        parcela1 = this.getPesoKG() * 2.5;
        parcela2 = this.getDistanciaKm() * 0.45;
        parcela3 = this.getTaxaUrgencia();
        return parcela1 + parcela2 + parcela3;
    }

}