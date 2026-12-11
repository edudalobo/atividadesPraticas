abstract class ItemBiblioteca {
    private String titulo;
    private int codigo;

    public ItemBiblioteca(String titulo, int codigo) {
        setTitulo(titulo);
        setCodigo(codigo);
    }
    public String getTitulo() {
        return titulo;
    }
    public void setTitulo(String titulo) {
        if(titulo == null || titulo.isEmpty()) {
            throw new IllegalArgumentException("Por favor adicione um titulo!");
        }
        this.titulo = titulo;
    }
    public int getCodigo() {
        return codigo;
    }
    public void setCodigo(int codigo) {
        if(codigo <= 0) {
            throw new IllegalArgumentException("Codigo Invalido!");       
            
        }
        this.codigo = codigo;
    }

    public abstract String exibirInformacoes();


}