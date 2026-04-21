import java.util.Scanner;

public class PasswordValidator {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        while (true) {
            String password = sc.nextLine();
            if (password.length() < 8) {
                System.out.println("Please Enter Minimum of 8 Characters");
            } else {
                if (!Character.isUpperCase(password.charAt(0))) {
                    System.out.println("Please Enter First Character Capital!");

                } else {
                    boolean hasDigit = false;
                    for (int i = 1; i < password.length(); i++) {
                        char ch = password.charAt(i);
                        if (Character.isDigit(ch)) {
                            hasDigit = true;
                        }
                    }
                    if (hasDigit) {
                        System.out.print("Your Password is Strong");
                        return;
                    } else {
                        System.out.println("Please Enter atleast one number");
                    }
                }
            }
        }
    }
}