package model;

public class Doctor {
    private int id;
    private String name;
    private String specialization;
    private String contact;

    public Doctor(int id, String name, String specialization, String contact) {
        this.id = id;
        this.name = name;
        this.specialization = specialization;
        this.contact = contact;
    }

    public Doctor(String name, String specialization, String contact) {
        this(0, name, specialization, contact);
    }

    // Getters
    public int getId() { return id; }
    public String getName() { return name; }
    public String getSpecialization() { return specialization; }
    public String getContact() { return contact; }
}

