public class Livro extends ItemBiblioteca {
    private CategoriaLivroEnum categoria;
    private int id;
    private static int proximoId = 1;

    public Livro(String titulo, int codigo, CategoriaLivroEnum categoria) {
        super(titulo, codigo);
        this.categoria = categoria;
        this.id = proximoId++;
    }

    @Override
    public String exibirInformacoes() {
        return "ID: " + id + "| Titulo: " + getTitulo() + "| Codigo: " + getCodigo() + "| Categoria: " + categoria;
    }

    public String exibirInformacoes (boolean detalhado) {
        if(detalhado == true) {
            return "Livro: " + id + getTitulo() + "| Codigo: " + getCodigo() + "| Categoria: " + categoria;
        }
        return getTitulo();
    }

    public CategoriaLivroEnum getCategoria(){
        return categoria;
    }


}
