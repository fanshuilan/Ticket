package com.ljx.dao;

import com.ljx.entity.TSort;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface TSortDao {

    TSort queryById(Integer id);

    List<TSort> queryAllByLimit(@Param("offset") int offset, @Param("limit") int limit);

    List<TSort> queryAll(TSort tSort);

    int insert(TSort tSort);

    int update(TSort tSort);

    int deleteById(Integer id);

    void deleteByMid(Integer mid);

    void insertm_s(@Param("mid") Integer mid,@Param("sid") Integer sid);

    List<TSort> findNotByMid(Integer mid);

    Integer[] findByMid(Integer movieid);

    void deletetByMid(Integer mid);

    Integer count();

    void deletems(Integer sid);

    List<TSort> findMS(Integer id);
}