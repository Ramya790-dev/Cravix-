package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.CollectionDAO;
import com.tap.model.Collection;
import com.tap.util.DBConnection;

public class CollectionDAOImpl implements CollectionDAO {

    @Override
    public List<Collection> getAllCollections() {

        List<Collection> collectionList = new ArrayList<>();

        String query = "SELECT * FROM Collection";

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                System.out.println("Database connection is NULL");
                return collectionList;
            }

            PreparedStatement pstmt = con.prepareStatement(query);

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {

                Collection collection = new Collection();

                collection.setCollectionId(rs.getInt("CollectionID"));
                collection.setCollectionName(rs.getString("CollectionName"));
                collection.setDescription(rs.getString("Description"));
                collection.setImagePath(rs.getString("ImagePath"));
                collection.setActive(rs.getBoolean("IsActive"));

                collectionList.add(collection);
            }

            rs.close();
            pstmt.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return collectionList;
    }

    @Override
    public Collection getCollectionById(int collectionId) {

        Collection collection = null;

        String query = "SELECT * FROM Collection WHERE CollectionID = ?";

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                System.out.println("Database connection is NULL");
                return null;
            }

            PreparedStatement pstmt = con.prepareStatement(query);

            pstmt.setInt(1, collectionId);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {

                collection = new Collection();

                collection.setCollectionId(rs.getInt("CollectionID"));
                collection.setCollectionName(rs.getString("CollectionName"));
                collection.setDescription(rs.getString("Description"));
                collection.setImagePath(rs.getString("ImagePath"));
                collection.setActive(rs.getBoolean("IsActive"));
            }

            rs.close();
            pstmt.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return collection;
    }
}