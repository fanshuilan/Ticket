package com.ljx.dao;

import com.ljx.entity.TMoviehall;
import org.apache.ibatis.annotations.Param;

import java.util.List;


public interface TMoviehallDao {

    TMoviehall queryById(Integer moviehallid);

    List<TMoviehall> queryAllByLimit(@Param("offset") int offset, @Param("limit") int limit);

    List<TMoviehall> queryAll(TMoviehall tMoviehall);

    int insert(TMoviehall tMoviehall);

    int update(TMoviehall tMoviehall);

    int deleteById(Integer moviehallid);

    void deleteSC(Integer hid);

}