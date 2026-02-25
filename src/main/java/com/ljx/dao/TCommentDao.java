package com.ljx.dao;

import com.ljx.entity.TComment;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * (TComment)表数据库访问层
 */
public interface TCommentDao {


    TComment queryById(Integer commentid);

    List<TComment> queryAllByLimit(@Param("offset") int offset, @Param("limit") int limit);

    List<TComment> queryAll(TComment tComment);

    List<TComment> selectAll();

    int insert(TComment tComment);

    int update(TComment tComment);

    int deleteById(Integer commentid);

    Integer count();

    void deleteByMid(Integer id);
}