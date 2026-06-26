abstract class Approver {
    protected Approver next;

    public void setNext(Approver next) {
        this.next = next;
    }

    abstract void approve(double amount);
}

class Cashier extends Approver {
    void approve(double amount) {
        if (amount < 10000) {
            System.out.println("Approved by Cashier");
        } else if (next != null) {
            next.approve(amount);
        }
    }
}

class SeniorOfficer extends Approver {
    void approve(double amount) {
        if (amount >= 10000 && amount <= 1000000) {
            System.out.println("Approved by Senior Officer");
        } else if (next != null) {
            next.approve(amount);
        }
    }
}

class Manager extends Approver {
    void approve(double amount) {
        if (amount > 1000000) {
            System.out.println("Approved by Manager");
        }
    }
}

public class obj2 {
    public static void main(String[] args) {
        Cashier cashier = new Cashier();
        SeniorOfficer seniorOfficer = new SeniorOfficer();
        Manager manager = new Manager();

        cashier.setNext(seniorOfficer);
        seniorOfficer.setNext(manager);

        cashier.approve(5000);
        cashier.approve(500000);
        cashier.approve(1500000);
    }
}