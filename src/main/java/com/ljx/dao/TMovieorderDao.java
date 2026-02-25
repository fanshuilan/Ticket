package com.ljx.dao;

import com.ljx.entity.Msm;
import com.ljx.entity.TMovieorder;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface TMovieorderDao {

    TMovieorder queryById(Integer orderid);

    List<TMovieorder> queryAllByLimit(@Param("offset") int offset, @Param("limit") int limit);

    List<TMovieorder> queryAll(TMovieorder tMovieorder);

    int insert(TMovieorder tMovieorder);

    int update(TMovieorder tMovieorder);

    int deleteById(Integer orderid);

    List<TMovieorder> findByUsername(String name);

    Integer count(String name);

    Msm findByid(Integer id);

    List<Msm> findCr(Integer id);

    void deleteBySid(Integer id);

    List<TMovieorder> findAll();

    Integer countAll();

    TMovieorder details(Integer id);

    List<TMovieorder> findSome(@Param("orderid") Integer orderid,@Param("userName") String userName);
}