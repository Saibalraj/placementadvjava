package model;

public class Company {
    private int id;
    private String name;
    private String industry;
    private String hrEmail;
    private String contactPerson;
    private String password;
    
 // --- NEW FIELDS ---
    private String logoUrl;
    private String website;
    private String description;
    private String address;

    // Constructor for registration
    public Company(String name, String industry, String hrEmail, String contactPerson, String password) {
        this.name = name;
        this.industry = industry;
        this.hrEmail = hrEmail;
        this.contactPerson = contactPerson;
        this.password = password;
    }

    // Constructor for fetching/login
    public Company(int id, String name, String industry, String hrEmail, String contactPerson) {
        this.id = id;
        this.name = name;
        this.industry = industry;
        this.hrEmail = hrEmail;
        this.contactPerson = contactPerson;
    }
    
    
 // --- NEW Constructor for full profile ---
    public Company(int id, String name, String hrEmail, String password, 
                   String logoUrl, String website, String description, 
                   String industry, String address) {
    	this.id = id;
        this.name = name;
        this.hrEmail = hrEmail;
        this.logoUrl = logoUrl;
        this.website = website;
        this.description = description;
        this.industry = industry;
        this.address = address;
    }

    // Getters
    public int getId() { return id; }
    public String getName() { return name; }
    public String getIndustry() { return industry; }
    public String getHrEmail() { return hrEmail; }
    public String getContactPerson() { return contactPerson; }
    public String getPassword() { return password; }
    public void setId(int id) { this.id = id; }
    // Other setters omitted for brevity
    
    public String getLogoUrl() { return logoUrl; }
    public void setLogoUrl(String logoUrl) { this.logoUrl = logoUrl; }

    public String getWebsite() { return website; }
    public void setWebsite(String website) { this.website = website; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public void setIndustry(String industry) { this.industry = industry; }
    public void setName(String name) { this.name = name; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

	public void setHrEmail(String hrEmail) {
		this.hrEmail = hrEmail;
	}

	public void setContactPerson(String contactPerson) {
		this.contactPerson = contactPerson;
	}

	public void setPassword(String password) {
		this.password = password;
	}
}
