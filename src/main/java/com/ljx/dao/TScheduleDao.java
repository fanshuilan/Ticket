package com.ljx.dao;

import com.ljx.entity.TSchedule;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface TScheduleDao {

    TSchedule queryById(Integer scheduleid);

    List<TSchedule> queryAllByLimit(@Param("offset") int offset, @Param("limit") int limit);

    List<TSchedule> queryAll(TSchedule tSchedule);

    int insert(TSchedule tSchedule);

    int update(TSchedule tSchedule);

    int deleteById(Integer scheduleid);

    void deleteByMid(Integer mid);

    List<TSchedule> findBymovieID(Integer id);

    List<TSchedule> findAll();

    Integer count();

    TSchedule selectByMid(Integer id);
}