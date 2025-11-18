package model;

public class Student {
    private int id;
    private String name;
    private String rollNo;
    private String branch;
    private double cgpa;
    private String email;
    private String password;
    private String phone;
    
 // --- NEW PROFILE FIELDS ---
    private String photoUrl; // To store a URL if photos are hosted externally
    // private InputStream photo; // Alternative: if storing photo in DB (BLOB)
    private String resumeLink; // Link to resume (e.g., Google Drive, LinkedIn)
    private double tenthMarks;
    private double twelfthMarks;
    private String address;
    private String skills; // Comma-separated or JSON string
    private String githubLink;
    private String linkedinLink;
    // --- END NEW PROFILE FIELDS ---

    // Constructor for registration
    public Student(String name, String rollNo, String branch, double cgpa, String email, String password) {
        this.name = name;
        this.rollNo = rollNo;
        this.branch = branch;
        this.cgpa = cgpa;
        this.email = email;
        this.password = password;
    }

    // Constructor for fetching/login/dashboard (without password)
    public Student(int id, String name, String rollNo, String branch, double cgpa, String email) {
        this.id = id;
        this.name = name;
        this.rollNo = rollNo;
        this.branch = branch;
        this.cgpa = cgpa;
        this.email = email;
    }
    
    
 // Constructor for fetching all profile details
    public Student(int id, String name, String email, String password, String rollNo, double cgpa, String branch, String phone,
                   String photoUrl, String resumeLink, double tenthMarks, double twelfthMarks, String address, String skills,
                   String githubLink, String linkedinLink) {
    	this.id = id;
        this.name = name;
        this.rollNo = rollNo;
        this.branch = branch;
        this.cgpa = cgpa;
        this.email = email;
        this.phone = phone;
        this.photoUrl = photoUrl;
        this.resumeLink = resumeLink;
        this.tenthMarks = tenthMarks;
        this.twelfthMarks = twelfthMarks;
        this.address = address;
        this.skills = skills;
        this.githubLink = githubLink;
        this.linkedinLink = linkedinLink;
    }
    
    // Getters
    public int getId() { return id; }
    public String getName() { return name; }
    public String getRollNo() { return rollNo; }
    public String getBranch() { return branch; }
    public double getCgpa() { return cgpa; }
    public String getEmail() { return email; }
    public String getPassword() { return password; }
    public void setId(int id) { this.id = id; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    // Other setters omitted for brevity
    
 // --- NEW PROFILE GETTERS AND SETTERS ---
    public String getPhotoUrl() { return photoUrl; }
    public void setName(String name) {
		this.name = name;
	}

	public void setRollNo(String rollNo) {
		this.rollNo = rollNo;
	}

	public void setBranch(String branch) {
		this.branch = branch;
	}

	public void setCgpa(double cgpa) {
		this.cgpa = cgpa;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public void setPhotoUrl(String photoUrl) { this.photoUrl = photoUrl; }
    public String getResumeLink() { return resumeLink; }
    public void setResumeLink(String resumeLink) { this.resumeLink = resumeLink; }
    public double getTenthMarks() { return tenthMarks; }
    public void setTenthMarks(double tenthMarks) { this.tenthMarks = tenthMarks; }
    public double getTwelfthMarks() { return twelfthMarks; }
    public void setTwelfthMarks(double twelfthMarks) { this.twelfthMarks = twelfthMarks; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getSkills() { return skills; }
    public void setSkills(String skills) { this.skills = skills; }
    public String getGithubLink() { return githubLink; }
    public void setGithubLink(String githubLink) { this.githubLink = githubLink; }
    public String getLinkedinLink() { return linkedinLink; }
    public void setLinkedinLink(String linkedinLink) { this.linkedinLink = linkedinLink; }
    // --- END NEW PROFILE GETTERS AND SETTERS ---
}
