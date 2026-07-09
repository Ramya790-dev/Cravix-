package com.tap.DAO;

import java.util.List;
import com.tap.model.Collection;

public interface CollectionDAO {

    // Fetch all collections
    List<Collection> getAllCollections();

    // Fetch a collection by ID
    Collection getCollectionById(int collectionId);

}