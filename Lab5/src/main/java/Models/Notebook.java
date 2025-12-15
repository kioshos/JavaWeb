package Models;

import jakarta.persistence.*;
import lombok.Data;

@Data
@Entity
@Table(name = "Notebooks")
public class Notebook {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    private String manufacturer;
    private String name;
    private int pages;
    private String coverType;
    private String country;
    private int circulation;
    private String pageStyle;

}