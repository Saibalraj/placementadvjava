package model;

public class PlacedStudentDTO {
    private String studentName;
    private String jobTitle;
    private String companyName;
    private double salaryPackage;

    public PlacedStudentDTO(String studentName, String jobTitle, String companyName, double salaryPackage) {
        this.studentName = studentName;
        this.jobTitle = jobTitle;
        this.companyName = companyName;
        this.salaryPackage = salaryPackage;
    }

    // --- Add Getters for all fields ---
    public String getStudentName() { return studentName; }
    public String getJobTitle() { return jobTitle; }
    public String getCompanyName() { return companyName; }
    public double getSalaryPackage() { return salaryPackage; }

	public void setStudentName(String studentName) {
		this.studentName = studentName;
	}

	public void setJobTitle(String jobTitle) {
		this.jobTitle = jobTitle;
	}

	public void setCompanyName(String companyName) {
		this.companyName = companyName;
	}

	public void setSalaryPackage(double salaryPackage) {
		this.salaryPackage = salaryPackage;
	}
}