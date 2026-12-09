import java.util.TreeSet;

public class Principal {
    public static void main(String[] args) {
        TreeSet<Encomenda> set = new TreeSet<>();

        set.add(new EncomendaNormal("101", 2.0, 50.0));
        set.add(new EncomendaExpressa("202", 2.0, 50.0, 15.0));
        set.add(new EncomendaNormal("103", 10.0, 100.0));
        set.add(new EncomendaExpressa("204", 1.0, 10.0, 5.0));

        for (Encomenda e : set) {
            System.out.printf("%s -> Frete: R$ %.2f%n",
                    e.gerarCodigoRastreio(), e.calcularFrete());
        }
    }
}