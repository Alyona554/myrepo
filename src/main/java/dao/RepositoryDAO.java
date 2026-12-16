package dao;

import java.util.List;
import exception.DAOException;

public interface RepositoryDAO<T> {

    public Long insert(T o) throws DAOException;

    public void update(T o) throws DAOException;

    public void delete(Long Id) throws DAOException;

    public T findById(Long Id) throws DAOException;

    public List<T> findAll() throws DAOException;
}