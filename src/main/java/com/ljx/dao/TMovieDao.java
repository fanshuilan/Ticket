package com.ljx.dao;

import com.ljx.entity.TMovie;
import com.ljx.entity.TSort;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface TMovieDao {

    TMovie queryById(Integer movieid);

    List<TMovie> findall();

    Integer findCount();

    List<TMovie> queryAll(TMovie tMovie);

    int insert(TMovie tMovie);

    int update(TMovie tMovie);

    int deleteById(Integer movieid);

    List<TMovie> findBySort(Integer sid);

    List<TMovie> findByname(String name);

    List<TSort> countHit();

    List<TMovie> findSome(TMovie tMovie);

    List<TMovie> tMovieTop();

    List<TMovie> findmoviesBySort(Integer id);

    List<TMovie> findTopBySort(@Param("id") Integer id,@Param("start") Integer start,@Param("limit") Integer limit);

    Integer countBysort(Integer id);

}