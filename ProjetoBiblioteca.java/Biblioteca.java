import java.util.List;
import java.util.ArrayList;

public class Biblioteca {
    private List<Livro> livros; 

    public Biblioteca(){
        livros = new ArrayList<>();
    }

    public void adicionarLivro(Livro livro) {
        for(Livro l : livros) {
            if(l.getCodigo() == livro.getCodigo()) {
                System.err.println("Livro já cadastrado!");
                return;
            }

        }
        int quantidade = 0;
        for(Livro l : livros) {
            if(l.getCategoria() == livro.getCategoria()) {
                quantidade++;
            }
        }
        if(quantidade >= livro.getCategoria().getquantidadeMaxima()) {
            System.err.println("Quantidade maxima atingida!");
            return;
        }
        livros.add(livro);

    }
    public Livro buscarLivro(int codigo) {
        for(Livro l : livros) {
            if(l.getCodigo() == codigo) {
                return l;
            }
        }
        return null;
    }
    public boolean removerLivro(int codigo){
        Livro livro = buscarLivro(codigo);
        if(livro != null){
            livros.remove(livro);
            return true;
        }
        return false;
    }
    
    
}
    

