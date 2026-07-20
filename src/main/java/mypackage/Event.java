package mypackage;

public class Event {

	private int id;  
    private String title;
    private String date;
    private String time;
    private String imagePath;
    private String location;

    public Event(int id, String title, String date, String time, String location, String imagePath) {
    	this.id =id;
        this.title = title;
        this.date = date;
        this.time = time;
        this.location = location;
        this.imagePath = imagePath;
    }
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getTime() { return time; }
    public void setTime(String time) { this.time = time; }

    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }
    
   

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

}
