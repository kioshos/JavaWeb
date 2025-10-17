package org.example;

import Entities.MenuItem;

import java.sql.*;
import java.util.ArrayList;

//TIP To <b>Run</b> code, press <shortcut actionId="Run"/> or
// click the <icon src="AllIcons.Actions.Execute"/> icon in the gutter.
public class Main {
    private static String queryGetAllItems = """
            SELECT * FROM public."Items"
            """;
    private static String queryFavDrinkLastMonth = """
            SELECT OI."itemId", I."name_UA", COUNT(OI."itemId") AS OC
            
            FROM public."Orders" O
            JOIN public."OrderItems" OI
            ON O.id = OI."orderId"
            JOIN public."Items" I
            ON OI."itemId" = I.id\s
            WHERE "orderDate" >= CURRENT_DATE - INTERVAL '60 DAYS'
            GROUP BY OI."itemId", I."name_UA"
            ORDER BY OC DESC
            LIMIT 5
    """;
    private static String queryGetWorkers = """
            SELECT * FROM public."ViewWorkers"
            """;
    public static void main(String[] args) {
        try(Connection connection = DriverManager.getConnection("jdbc:postgresql://localhost:15432/Caffe","stefio","alina2003");){
            System.out.println(connection.getMetaData());
            Statement statement = connection.createStatement();
            ResultSet resultSet = statement.executeQuery(queryGetAllItems);

            ArrayList<MenuItem> menuItems = new ArrayList();
            while(resultSet.next()){
                MenuItem menuItem = new MenuItem();
                menuItem.setName_EN(resultSet.getString("name_EN").trim());
                menuItem.setName_UA(resultSet.getString("name_UA").trim());
                menuItem.setType(resultSet.getString("type").trim());
                menuItem.setPrice(resultSet.getDouble("price"));
                menuItems.add(menuItem);
            }
            menuItems.stream().filter(i -> i.getType().equals("напій")).forEach(System.out::println);
            System.out.println();
            menuItems.stream().filter(i -> i.getType().equals("десерт")).forEach(System.out::println);

            ResultSet resultViewWorkers = statement.executeQuery(queryGetWorkers);

            while(resultViewWorkers.next()){
                String name = resultViewWorkers.getString("fullname").trim();
                String title = resultViewWorkers.getString("title").trim();

                System.out.println(String.format("%s - %s", name, title));
            }

            ResultSet resultViewFavDrink = statement.executeQuery(queryFavDrinkLastMonth);


        } catch (SQLException e) {
            throw new RuntimeException(e);
        }


    }


}