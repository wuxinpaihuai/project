package com.zjhl.project.mapper;

import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

/**
 * 项目编号流水号 Mapper（按年计数）。
 * 表结构见 project_no_seq.sql。
 */
@Mapper
public interface ProjectNoSeqMapper {

    /**
     * 取 count 个连续号（count=1 即单个取号）。
     * 记录不存在时插入 count，已存在时累加 count。
     *
     * 主键 seq_year 上有一行，自增时加 X 锁，直到事务提交才释放；
     * 并发请求会在这行上排队，因此不会取到重复号。
     */
    @Insert("INSERT INTO project_no_seq (seq_year, current_seq) VALUES (#{year}, #{count}) "
            + "ON DUPLICATE KEY UPDATE current_seq = current_seq + #{count}")
    int increase(@Param("year") String year, @Param("count") int count);

    /**
     * 读取该年当前已分配到的最大流水号。
     * 必须与 increase 在同一个事务内执行，才能读到本事务刚更新的值。
     */
    @Select("SELECT current_seq FROM project_no_seq WHERE seq_year = #{year}")
    Integer selectCurrent(@Param("year") String year);
}
