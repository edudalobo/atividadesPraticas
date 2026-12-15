import java.util.Scanner;

public class processamento20Alunos {
    public static void main (String[] agrs) {
        Scanner tc = new Scanner(System.in);

        String nomeAluno;
        double media;

        for(int i = 1; i <= 20; i++) {

            System.out.print("Nome do Aluno(a): ");
            nomeAluno = tc.nextLine();

            System.out.print("Media do Aludo(a): ");
            media = tc.nextDouble();
            tc.nextLine();


            if(media > 8) {

                System.out.println("Aluno de maior média: " + nomeAluno);
            }

        }
        tc.close();

    }



}
