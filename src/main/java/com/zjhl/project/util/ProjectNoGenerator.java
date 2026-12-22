package com.zjhl.project.util;

import java.time.Year;
import java.util.Collections;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.zjhl.project.mapper.ProjectNoSeqMapper;

/**
 * 项目编号生成器。
 *
 * 编号规则：年份-来源代码-五位流水号，例如 2026-01-00001
 *   来源代码：01=招投标，02=自拓，03=公司渠道（只做标识，不参与计数）
 *   流水号按年连续递增：2026-01-00001、2026-02-00002、2026-03-00003 ...
 *   跨年重新从 00001 开始
 *
 * project_year 在库里是 varchar(4)，所以年份参数统一用 String。
 *
 * 注意：必须在 @Transactional 方法内调用，否则"取号"与"入库"不在同一事务，
 * 一旦入库失败会白白消耗掉号段（出现空号），并发下也可能重号。
 */
@Component
public class ProjectNoGenerator {

    @Autowired
    private ProjectNoSeqMapper projectNoSeqMapper;

    /**
     * 单个新增：生成 1 个编号。
     *
     * @param year       年份，如 "2026"（须为 4 位数字，可用 resolveYear 规范化）
     * @param sourceCode 来源代码（01 / 02 / 03）
     * @return 形如 2026-01-00001
     */
    public String next(String year, String sourceCode) {
        return nextBatch(year, Collections.singletonList(sourceCode))[0];
    }

    /**
     * 批量导入：按顺序生成 n 个连续编号。
     * 一次性把计数器的值加上 n，再把这一段号 [max-n+1, max] 依次分配给每条记录。
     *
     * @param year        年份
     * @param sourceCodes 每条记录对应的来源代码，顺序即编号顺序
     * @return 与 sourceCodes 一一对应的编号数组
     */
    public String[] nextBatch(String year, List<String> sourceCodes) {
        if (sourceCodes == null || sourceCodes.isEmpty()) {
            return new String[0];
        }
        int n = sourceCodes.size();
        // 1. 一次性占用 n 个号
        projectNoSeqMapper.increase(year, n);
        // 2. 同一事务内读回当前最大号
        Integer max = projectNoSeqMapper.selectCurrent(year);
        if (max == null) {
            throw new IllegalStateException("项目编号流水号生成失败：" + year);
        }
        // 3. 本次号段为 [max - n + 1, max]，按顺序分配
        int start = max - n + 1;
        String[] result = new String[n];
        for (int i = 0; i < n; i++) {
            result[i] = year + "-" + sourceCodes.get(i)
                    + "-" + String.format("%05d", start + i);
        }
        return result;
    }

    /**
     * 规范化年份：project_year 是 varchar(4)，为空或不是 4 位数字时取当前年。
     */
    public static String resolveYear(String projectYear) {
        if (projectYear != null) {
            String y = projectYear.trim();
            if (y.length() == 4 && y.matches("\\d{4}")) {
                return y;
            }
        }
        return String.valueOf(Year.now().getValue());
    }

    /**
     * 项目来源 → 来源代码。
     *   1 自拓非招投标 / 2 自拓+招投标       → 02 自拓
     *   3 渠道维护非招投标 / 4 渠道维护+招投标 → 03 公司渠道
     *   5 公开招投标                         → 01 招投标
     *
     * @return 来源代码；来源为空或无法识别时返回 null
     */
    public static String toSourceCode(String projectSource) {
        if (projectSource == null) {
            return null;
        }
        switch (projectSource.trim()) {
            case "1":
            case "2":
                return "02";
            case "3":
            case "4":
                return "03";
            case "5":
                return "01";
            default:
                return null;
        }
    }
}
