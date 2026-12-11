public enum CategoriaLivroEnum {
    FICCAO(3), NAO_FICCAO(2), INFANTIL(4);

    private final int quantidadeMaxima;

    private CategoriaLivroEnum(int quantidadeMaxima) {
        this.quantidadeMaxima = quantidadeMaxima;
    }
    public int getquantidadeMaxima() {
        return this.quantidadeMaxima;
    }
}