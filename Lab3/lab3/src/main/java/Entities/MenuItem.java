package Entities;

import lombok.Data;
import lombok.NoArgsConstructor;

@NoArgsConstructor
@Data
public class MenuItem {
    String name_UA;
    String name_EN;
    String type;
    double price;
}
