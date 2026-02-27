package model;

public class Booking {

    private String name;
    private String eventType;
    private String date;
    private String location;
    private int price;
    private String status;

    public Booking(String name, String eventType, String date,
                   String location, int price, String status) {
        this.name = name;
        this.eventType = eventType;
        this.date = date;
        this.location = location;
        this.price = price;
        this.status = status;
    }

    public String getName() { return name; }
    public String getEventType() { return eventType; }
    public String getDate() { return date; }
    public String getLocation() { return location; }
    public int getPrice() { return price; }
    public String getStatus() { return status; }

    public void setStatus(String status) {
        this.status = status;
    }
}