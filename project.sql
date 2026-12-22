CREATE TABLE `sys_role` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `role_name` varchar(50) NOT NULL COMMENT '角色名称',
  `role_code` varchar(50) NOT NULL COMMENT '角色编码',
  `role_desc` varchar(200) DEFAULT NULL COMMENT '角色描述',
  `status` tinyint DEFAULT '1' COMMENT '状态 1正常 0禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_code` (`role_code`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='角色表';

CREATE TABLE `sys_user_role` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_role` (`user_id`,`role_id`),
  KEY `idx_role_id` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户角色中间表'

CREATE TABLE `sys_role_menu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_menu` (`role_id`,`menu_id`),
  KEY `idx_menu_id` (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='角色菜单中间表';

CREATE TABLE `sys_menu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `parent_id` bigint DEFAULT '0' COMMENT '父菜单ID 0=顶级',
  `menu_name` varchar(50) NOT NULL COMMENT '菜单名称',
  `menu_icon` varchar(100) DEFAULT NULL COMMENT '图标',
  `menu_path` varchar(100) DEFAULT NULL COMMENT '访问路径',
  `sort_num` int DEFAULT '0' COMMENT '排序号',
  `status` tinyint DEFAULT '1' COMMENT '状态 1正常 0禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统菜单表';

CREATE TABLE `sys_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL COMMENT '账号',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `real_name` varchar(50) DEFAULT NULL COMMENT '姓名',
  `sys_position` varchar(20) DEFAULT NULL COMMENT '职位：0董事长 1总裁 2副总裁 3处长 4副处长 5技术学术委员会主任 、6副主任 7处长助理 8普通员工',
  `phone` varchar(20) DEFAULT NULL COMMENT '电话',
  `status` tinyint DEFAULT '1' COMMENT '1正常 0禁用',
  `is_assess` tinyint DEFAULT null COMMENT '是否参与考核：1=是 0=否',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统用户表';

CREATE TABLE `sys_dept` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `parent_id` bigint DEFAULT '0' COMMENT '父部门ID 0=顶级',
  `dept_name` varchar(50) NOT NULL COMMENT '部门名称',
  `dept_code` varchar(50) DEFAULT NULL COMMENT '部门编码',
  `dept_level` varchar(20) NOT NULL COMMENT '1：一级；2：二级；3：三级；4：四级',
  `leader` varchar(50) DEFAULT NULL COMMENT '负责人',
  `phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `sort_num` int DEFAULT '0' COMMENT '排序号',
  `status` tinyint DEFAULT '1' COMMENT '状态 1正常 0禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='部门表';

CREATE TABLE `project_info` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '项目ID（主键）',
  `project_name` varchar(255) NOT NULL COMMENT '项目名称',
  `project_no` varchar(255) NOT NULL COMMENT '项目编号',
  `project_year` varchar(4) NOT NULL COMMENT '项目年份',
  `project_type` tinyint DEFAULT NULL COMMENT '项目类型 1=环评,2=场调,3=应急预案,4=验收,5=环评入围,6=场调入围,7=环保咨询,8=环评+验收,10=水污染治理，20=大气污染治理，30=污染土壤修复，99=其他',
  `bid_type` tinyint DEFAULT NULL COMMENT '招标类型 1=公开招标,2=邀请招标,3=竞争性谈判，4=单一来源,5=询价,6=竞争性磋商',
  `bid_way` tinyint DEFAULT NULL COMMENT '评标方式 1=综合评分法,2=竞争性谈判,3=竞争性磋商,4=询价采购,5=单一来源采购,6=框架协议采购,7=电子竞价,8=均价比选,9=最低价中标',
  `area` varchar(100) DEFAULT NULL COMMENT '项目所在区域',
  `project_source` varchar(100) DEFAULT '5' COMMENT '项目来源，1=自拓非招投标，2=自拓+招投标，3=渠道维护非招投标，4=渠道维护+招投标，5=公开招投标',
  `owner_company` varchar(255) DEFAULT NULL COMMENT '项目业主单位',
  `owner_contact` varchar(50) DEFAULT NULL COMMENT '业主单位联系人',
  `owner_phone` varchar(20) DEFAULT NULL COMMENT '联系方式',
  `owner_post` varchar(50) DEFAULT NULL COMMENT '职位',
  `bid_website` varchar(100) DEFAULT NULL COMMENT '选择来源哪个招标网',
  `bid_url` varchar(500) DEFAULT NULL COMMENT '招标网址',
   `price_type` tinyint DEFAULT NULL COMMENT '报价类型 1=金额 0=其他',
   `project_cycle` int DEFAULT NULL COMMENT '项目周期',
  `project_amount` decimal(12,2) DEFAULT NULL COMMENT '项目金额',
  `max_price` decimal(12,2) DEFAULT NULL COMMENT '最高限价',
  `min_price` decimal(12,2) DEFAULT NULL COMMENT '最低限价',
  `price_unit` varchar(20) DEFAULT NULL COMMENT '限价单位',
  `score_method` text DEFAULT NULL COMMENT '评分方式',
  `bid_document_fee` decimal(10,2) DEFAULT NULL COMMENT '标书费',
  `platform_fee` decimal(10,2) DEFAULT NULL COMMENT '平台使用费',
  `agency_fee` decimal(10,2) DEFAULT NULL COMMENT '中标代理费',
  `bid_deposit` decimal(12,2) DEFAULT NULL COMMENT '投标保证金',
  `contract_deposit` decimal(12,2) DEFAULT NULL COMMENT '合同履约保证金',
  `question_end_time` datetime DEFAULT NULL COMMENT '质疑时间截至日期',
  `bid_time` datetime DEFAULT NULL COMMENT '投标时间',
  `qualification_require` varchar(1000) DEFAULT NULL COMMENT '资质要求',
  `document_binding_fee` decimal(10,2) DEFAULT NULL COMMENT '标书装订费',
  `remark` varchar(1000) DEFAULT NULL COMMENT '备注',
  `content_detail` text DEFAULT NULL COMMENT '项目详细内容',
  `bisness_user_id` bigint DEFAULT NULL COMMENT '业务员用户ID',
  `bisness_user_name` varchar(50) DEFAULT NULL COMMENT '业务员姓名',
  `bisness_user_phone` varchar(20) DEFAULT NULL COMMENT '业务员手机号',
   `tech_user_id` bigint DEFAULT NULL COMMENT '技术负责人用户ID',
  `tech_user_name` varchar(50) DEFAULT NULL COMMENT '技术负责人姓名',
  `tech_user_phone` varchar(20) DEFAULT NULL COMMENT '技术负责人手机号',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目基本信息表';

-- ============================================================
-- 项目编号流水号（按年连续）
-- 编号规则：年份-来源代码-五位流水号，例如 2026-01-00001
--   来源代码：01=招投标，02=自拓，03=公司渠道（只标识，不参与计数）
--   流水号按年连续递增：2026-01-00001、2026-02-00002、2026-03-00003 ...
--   跨年重新从 00001 开始
--   project_info.project_year 是 varchar(4)，这里 seq_year 也用 varchar(4)
-- ============================================================
CREATE TABLE `project_no_seq` (
  `seq_year` varchar(4) NOT NULL COMMENT '年份，如 2026',
  `current_seq` int NOT NULL DEFAULT 0 COMMENT '该年已分配的最大流水号',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`seq_year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目编号流水号（按年）';


CREATE TABLE `project_file` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '关联项目ID',
  `stage_type` tinyint NOT NULL COMMENT '阶段类型 1=投标阶段,2=签约阶段,3=实施阶段,4=维护阶段',
  `file_path` varchar(1000) DEFAULT NULL COMMENT '附件路径',
  `original_name` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '文件名',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_project_id` (`project_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='项目附件表'

CREATE TABLE `project_stage` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '关联项目ID',
  `stage_type` tinyint NOT NULL COMMENT '阶段类型 1=投标阶段,2=签约阶段,3=实施阶段,4=维护阶段',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `stage_status` tinyint DEFAULT '0' COMMENT '阶段状态 0=未开始 1=进行中 2=已完成',
  `stage_remark` varchar(1000) DEFAULT NULL COMMENT '阶段备注',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目阶段表';

CREATE TABLE `project_task` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID（主键）',
  `project_id` bigint NOT NULL COMMENT '项目ID（关联project_info.id）',
  `stage_type` tinyint DEFAULT NULL COMMENT '项目阶段类型 1=投标阶段,2=签约阶段,3=实施阶段,4=维护阶段',
  `assign_user_id` bigint DEFAULT NULL COMMENT '任务分配的用户ID',
  `assign_user_name` varchar(50) DEFAULT NULL COMMENT '任务分配人姓名',
  `assign_user_phone` varchar(20) DEFAULT NULL COMMENT '任务分配人手机号',
  `task_type` tinyint DEFAULT NULL COMMENT '任务类型 1=业主调研,2=资料收集,3=现场勘察,4=成本估算,5=风险分析,6=方案设计,7=方案一审,8=方案二审,9=实施任务',
  `task_content` text DEFAULT NULL COMMENT '任务内容',
  `exec_user_id` bigint DEFAULT NULL COMMENT '任务执行人用户ID',
  `exec_user_name` varchar(50) DEFAULT NULL COMMENT '任务执行人姓名',
  `exec_user_phone` varchar(20) DEFAULT NULL COMMENT '任务执行人手机号',
  `need_car` tinyint DEFAULT '0' COMMENT '是否派车 0=否,1=是',
  `toll_fee` decimal(10,2) DEFAULT '0.00' COMMENT '通行费',
  `mileage` decimal(10,2) DEFAULT '0.00' COMMENT '里程数（公里）',
  `task_start_time` datetime DEFAULT NULL COMMENT '任务开始时间',
  `task_end_time` datetime DEFAULT NULL COMMENT '任务结束时间',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '任务创建时间',
  `deliver_type` tinyint DEFAULT NULL COMMENT '工作成果类型 1=文档,2=表格,3=图片,4=其他',
  `work_content` varchar(1000) DEFAULT NULL COMMENT '工作成果',
  `relate_user_ids` varchar(500) DEFAULT NULL COMMENT '关联提醒用户id以,号隔开',
  `work_amount` varchar(50) DEFAULT NULL COMMENT '耗时（天）',
  `task_status` tinyint DEFAULT '0' COMMENT '任务状态 0=未开始,1=执行中,2=延时执行中,3=按时完成,4=延时完成,5=未完成,6=申请延期中',
  `exec_start_time` datetime DEFAULT NULL COMMENT '任务执行开始时间',
  `exec_finish_time` datetime DEFAULT NULL COMMENT '任务完成时间',
  `task_desc` varchar(1000) DEFAULT NULL COMMENT '任务说明',
  `remark` varchar(1000) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`),
  KEY `idx_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目任务信息表';

CREATE TABLE `project_task_attachment` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '附件ID',
  `task_id` bigint NOT NULL COMMENT '任务ID（关联project_task.id）',
  `attach_type` tinyint DEFAULT NULL COMMENT '附件类型 1=分配时附件,2=执行时附件',
  `file_path` varchar(500) DEFAULT NULL COMMENT '附件路径',
  `file_name` varchar(255) DEFAULT NULL COMMENT '附件文件名',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_task_id` (`task_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目任务执行附件表';

CREATE TABLE `sys_message` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '消息ID',
  `project_id` bigint DEFAULT NULL COMMENT '项目ID',
  `task_id` bigint DEFAULT NULL COMMENT '任务ID',
  `receive_user_id` bigint NOT NULL COMMENT '消息接收用户ID',
  `msg_type` tinyint DEFAULT '1' COMMENT '消息类型 1=任务提醒,2=消息通知3=消息预警',
  `content` varchar(1000) NOT NULL COMMENT '消息内容',
  `read_status` tinyint DEFAULT '0' COMMENT '消息状态 0=未读,1=已读',
  `read_time` datetime DEFAULT NULL COMMENT '消息读取时间',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_receive_user_id` (`receive_user_id`),
  KEY `idx_task_id` (`task_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='消息信息表';

CREATE TABLE `project_bid_result` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '关联项目ID(project_info.id)',
  `bid_company_name` varchar(255) NOT NULL COMMENT '投标单位名称',
  `bid_price` varchar(500) DEFAULT NULL COMMENT '报价(字符型，支持金额、费率等)',
  `price_score` decimal(5,2) DEFAULT NULL COMMENT '报价得分',
  `business_score` decimal(5,2) DEFAULT NULL COMMENT '商务得分',
  `tech_score` decimal(5,2) DEFAULT NULL COMMENT '技术得分',
  `final_score` decimal(5,2) DEFAULT NULL COMMENT '最终得分',
  `final_rank` int DEFAULT NULL COMMENT '最终排名',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='投标结果表';

CREATE TABLE `project_extend` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '关联项目ID(project_info.id)',
  `is_win_bid` tinyint DEFAULT '0' COMMENT '是否中标 0=否,1=是',
  `win_bid_amount` varchar(500) DEFAULT NULL COMMENT '中标金额(字符型，支持金额、费率等)',
   `contract_amount` decimal(12,2) DEFAULT NULL COMMENT '合同金额',
  `file_path` varchar(500) DEFAULT NULL COMMENT '中标通知书路径',
  `file_name` varchar(255) DEFAULT NULL COMMENT '中标通知书文件名',
  `sign_end_time` datetime DEFAULT null COMMENT '签约截止时间',
  `sign_time` datetime DEFAULT null COMMENT '签约时间',
  `is_sign` tinyint DEFAULT '0' COMMENT '是否签约 0=否,1=是',
  
  `assess_type` tinyint DEFAULT NULL COMMENT '项目考核类型（ 1=报告书 ，7=报告表，8=登记表,2=场调,3=应急预案,4=验收,5=环评入围,6=场调入围,99=其他',
  `is_government_approve` tinyint DEFAULT NULL COMMENT '是否通过政府部门审批或备案 0=否 1=是',
  `meeting_approve` tinyint DEFAULT NULL COMMENT '过会审批(0=一次性过会、1=多次过会、2=其他等)',
  `is_archive_finish` tinyint DEFAULT NULL COMMENT '存档是否完成 0=否 1=是',
  `progress_info` varchar(500) DEFAULT NULL COMMENT '进展情况',
  
  `is_receive_money` tinyint DEFAULT '0' COMMENT '是否收款 0=否,1=是',
  `is_deliver` tinyint DEFAULT '0' COMMENT '是否已确定项目分配 0=否,1=是',
  `is_finish` tinyint DEFAULT '0' COMMENT '是否结束 0=否,1=是',
  `ys_user_id` bigint DEFAULT NULL COMMENT '一审用户ID',
  `ys_user_name` varchar(50) DEFAULT NULL COMMENT '一审姓名',
  `es_user_id` bigint DEFAULT NULL COMMENT '二审用户ID',
  `es_user_name` varchar(50) DEFAULT NULL COMMENT '二审姓名',
  `ss_user_id` bigint DEFAULT NULL COMMENT '三审用户ID',
  `ss_user_name` varchar(50) DEFAULT NULL COMMENT '三审姓名',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目拓展信息表';

CREATE TABLE `sign_visit` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '关联项目ID',
  `visit_target` varchar(1000) DEFAULT NULL COMMENT '拜访对象(支持多人自行填写)',
  `communicate_content` text DEFAULT NULL COMMENT '交流内容',
  `visit_start_time` datetime DEFAULT NULL COMMENT '拜访开始时间',
  `visit_end_time` datetime DEFAULT NULL COMMENT '拜访结束时间',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户拜访表';

CREATE TABLE `sign_visit_file` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `visit_id` bigint NOT NULL COMMENT '拜访记录ID(关联sign_visit.id)',
  `file_name` varchar(255) DEFAULT NULL COMMENT '文件名',
  `file_path` varchar(500) DEFAULT NULL COMMENT '文件路径',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_visit_id` (`visit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='拜访记录附件表';

CREATE TABLE `sign_milestone` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '关联项目ID(project_info.id)',
  `milestone_name` varchar(200) NOT NULL COMMENT '里程碑节点名称',
  `expect_finish_date` date DEFAULT NULL COMMENT '预计完成日期(yyyy-MM-dd)',
  `milestone_desc` text DEFAULT NULL COMMENT '节点说明',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目里程碑节点表';

CREATE TABLE `sign_payment` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '关联项目ID(project_info.id)',
  `payment_node` varchar(200) NOT NULL COMMENT '收款节点名称',
  `receive_amount` decimal(14,2) DEFAULT NULL COMMENT '收款金额(元)',
  `payment_rate` decimal(5,2) DEFAULT NULL COMMENT '收款比例(百分比，如30代表30%)',
  `expect_pay_date` date DEFAULT NULL COMMENT '预计收款日期(yyyy-MM-dd)',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目收款节点表';

-- 工作日志主表
CREATE TABLE `project_task_log` (
    `id`          bigint NOT NULL AUTO_INCREMENT  COMMENT '主键',
    `project_id`  bigint NOT NULL                 COMMENT '关联项目ID',
    `task_id`     bigint NOT NULL                 COMMENT '关联任务ID',
    `log_date`    date NOT NULL                   COMMENT '日志日期',
    `work_content` varchar(2000) DEFAULT NULL     COMMENT '工作内容',
    `recorder_id`  bigint NOT NULL                COMMENT '记录人ID',
    `recorder_name` varchar(50) DEFAULT NULL      COMMENT '记录人姓名',
    `remark`      varchar(500) DEFAULT NULL       COMMENT '备注',
    `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_project_id` (`project_id`),
    KEY `idx_task_id` (`task_id`),
    KEY `idx_recorder_id` (`recorder_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工作日志表';

-- 工作日志附件表
CREATE TABLE `project_task_log_attachment` (
    `id`          bigint NOT NULL AUTO_INCREMENT  COMMENT '主键',
    `log_id`      bigint NOT NULL                 COMMENT '关联日志ID',
    `file_path`   varchar(500) DEFAULT NULL       COMMENT '文件路径',
    `file_name`   varchar(255) DEFAULT NULL       COMMENT '文件名',
    `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_log_id` (`log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工作日志附件表';

-- 项目费用明细表
CREATE TABLE `project_fee_info` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '关联项目ID(project_info.id)',
  `fee_type` tinyint DEFAULT NULL COMMENT '费用类型（ 1=监测费/工程直接成本 ，2=评审费,3=协作费/业务费,4=公示公告费,5=材料费,6=差旅费,7=装订费/快递费,8=其他直接费用）',
  `fee_amount` decimal(16,4) DEFAULT NULL COMMENT '费用金额（元）',
  `fee_status` tinyint DEFAULT NULL COMMENT '费用状态（0=未提交，1=已提交）',
  `submit_user_id` bigint DEFAULT NULL COMMENT '报销人用户ID',
  `submit_user_name` varchar(50) DEFAULT NULL COMMENT '报销人姓名',
  `submit_user_phone` varchar(20) DEFAULT NULL COMMENT '报销人手机号',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目费用明细表';

CREATE TABLE `project_ratio` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '关联项目ID(project_info.id)',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `ratio` decimal(5,2) DEFAULT NULL COMMENT '占比(%)，例如 30.50 代表30.50%',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_project_user` (`project_id`,`user_id`),
  KEY `idx_project_id` (`project_id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目分配表';

CREATE TABLE `project_income` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_id` bigint NOT NULL COMMENT '关联项目ID(project_info.id)',
  `receive_amount` decimal(14,2) DEFAULT NULL COMMENT '到账金额',
  `receive_time` date DEFAULT NULL COMMENT '到账时间',
  `payer_company_name` varchar(255) DEFAULT NULL COMMENT '付款单位名字',
  `pay_type` tinyint DEFAULT NULL COMMENT '付款方式 1=银承，2=转账',
  `is_matchnode` tinyint DEFAULT '0' COMMENT '是否与合同节点一致 0=否，1=是',
  `payment_node_id` bigint DEFAULT NULL COMMENT '收款节点id(关联sign_payment.id)',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='收款信息表';

CREATE TABLE `project_income_file` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `income_id` bigint NOT NULL COMMENT '收款记录ID(关联project_income.id)',
  `file_name` varchar(255) DEFAULT NULL COMMENT '文件名',
  `file_path` varchar(500) DEFAULT NULL COMMENT '文件路径',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_income_id` (`income_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='收款记录附件表';

CREATE TABLE `project_assessment_user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `project_id` bigint NOT NULL COMMENT '项目id',
  `user_id` bigint NOT NULL COMMENT '人员id',
  `user_name` varchar(50) DEFAULT NULL COMMENT '人员姓名',
  `ratio` decimal(5,2) NOT NULL COMMENT '占比(数值，20代表20%)',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
   UNIQUE KEY `uk_project_user` (`project_id`,`user_id`),
  PRIMARY KEY (`id`) 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目考核人员分配表';

CREATE TABLE `assessment_batch` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `batch_name` varchar(255) NOT NULL COMMENT '批次名称',
  `assess_begin_day` date NOT NULL COMMENT '考核开始日期',
  `assess_end_day` date NOT NULL COMMENT '考核结束日期',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `assess_status` tinyint DEFAULT NULL COMMENT '考核状态 1=未开始，2=统计中,3=已完成,4=统计失败',
  `assess_result` varchar(255) DEFAULT null COMMENT '考核统计结果',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='考核批次表';

CREATE TABLE `water_station_info` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `station_name` varchar(255) DEFAULT NULL COMMENT '站点名称',
  `station_code` varchar(255) DEFAULT NULL COMMENT '站点编号',
  `station_type` varchar(255) DEFAULT NULL COMMENT '站点类型（RR=雨量站 ZZ=水位站 ZQ=流量站 TT=潮位站 DD=堰闸站）',
  `longitude` varchar(255) DEFAULT NULL COMMENT '经度',
  `latitude` varchar(255) DEFAULT NULL COMMENT '纬度',
  `city` varchar(255) DEFAULT NULL COMMENT '地市',
  `county` varchar(255) DEFAULT NULL COMMENT '区县',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='水利站点信息表';

CREATE TABLE `water_station_data` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `data_day` DATE DEFAULT NULL COMMENT '数据日期（yyyy-mm-dd）',
  `station_name` varchar(255) DEFAULT NULL COMMENT '站名',
  `station_code` varchar(255) DEFAULT NULL COMMENT '站号',
  `water_level`  DECIMAL(10,3) DEFAULT NULL COMMENT '水位（m）',
  `water_limit_level` DECIMAL(10,3) DEFAULT NULL COMMENT '汛限水位（m）',
  `is_out` tinyint DEFAULT NULL COMMENT '是否超汛限：1=是，0=否',
  `longitude` DECIMAL(10,6) DEFAULT NULL COMMENT '经度',
  `latitude` DECIMAL(10,6) DEFAULT NULL COMMENT '纬度',
  `province` varchar(255) DEFAULT NULL COMMENT '省',
  `city` varchar(255) DEFAULT NULL COMMENT '市',
  `county` varchar(255) DEFAULT NULL COMMENT '区县',
  `report_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '上报时间',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) ,
  INDEX idx_data_day (data_day),
  UNIQUE KEY uk_day_station (data_day, station_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='水利站点水情信息表';

CREATE TABLE `dim_biz_type` (
  `biz_id`       INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '业务类型ID',
  `biz_code`     VARCHAR(30)  NOT NULL COMMENT '业务编码',
  `biz_name`     VARCHAR(50)  NOT NULL COMMENT '业务名称',
  `parent_id`    INT UNSIGNED DEFAULT 0 COMMENT '上级业务ID,一级为0',
  `biz_level`    TINYINT      NOT NULL DEFAULT 1 COMMENT '层级:1一级 2二级',
  `biz_tag`      VARCHAR(100) DEFAULT NULL COMMENT '标签(用于关键词匹配)',
  PRIMARY KEY (`biz_id`),
  UNIQUE KEY `uk_biz_code` (`biz_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='业务类型维度表';

CREATE TABLE `dim_region` (
  `region_id`     INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '地区ID',
  `region_code`   VARCHAR(12)  NOT NULL COMMENT '行政区划代码(如330106)',
  `region_name`   VARCHAR(50)  NOT NULL COMMENT '地区名称(如西湖区)',
  `parent_id`     INT UNSIGNED DEFAULT 0 COMMENT '上级地区ID,省级为0',
  `region_level`  TINYINT      NOT NULL COMMENT '层级:1省 2市 3区县',
  `full_path`     VARCHAR(120) DEFAULT NULL COMMENT '全路径(浙江省/杭州市/西湖区)',
  PRIMARY KEY (`region_id`),
  UNIQUE KEY `uk_region_code` (`region_code`),
  KEY `idx_parent` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='地区维度表';

CREATE TABLE `tender_project` (
  `project_id`      BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '项目ID',
  `project_name`    VARCHAR(300) NOT NULL COMMENT '项目名称',
  `project_code`    VARCHAR(80)  DEFAULT NULL COMMENT '项目编号/招标编号',
  `region_id`       INT UNSIGNED NOT NULL COMMENT '地区ID',
  `biz_id`          INT UNSIGNED NOT NULL COMMENT '业务类型ID',
  `biz_sub`         VARCHAR(50)  DEFAULT NULL COMMENT '二级业务类型',
  `tender_type`     TINYINT      NOT NULL DEFAULT 0 COMMENT '采购方式:1公开招标 2竞争性磋商 3竞争性谈判 4询价 5单一来源 6邀请招标',

  `purchaser_name`  VARCHAR(200) DEFAULT NULL COMMENT '招标人/采购单位名称',
  `purchaser_id`    INT UNSIGNED DEFAULT NULL COMMENT '关联业主库ID',
  `agency_name`     VARCHAR(200) DEFAULT NULL COMMENT '招标代理机构',

  `budget_amount`   DECIMAL(18,2) DEFAULT NULL COMMENT '预算金额/最高限价(元)',
  `is_amount_pub`   TINYINT      NOT NULL DEFAULT 0 COMMENT '是否公开金额:1是 0否',

  `publish_time`    DATETIME     DEFAULT NULL COMMENT '公告发布时间',
  `bid_deadline`    DATETIME     DEFAULT NULL COMMENT '投标截止时间',
  `open_time`       DATETIME     DEFAULT NULL COMMENT '开标时间',
  `project_status`  TINYINT      NOT NULL DEFAULT 1 COMMENT '状态:1招标中 2已开标 3已中标 4流标 5已终止',

  `source_site`     VARCHAR(50)  DEFAULT NULL COMMENT '来源平台:省公共资源/政采云等',
  `source_url`      VARCHAR(500) DEFAULT NULL COMMENT '原文链接',
  `raw_file_path`   VARCHAR(300) DEFAULT NULL COMMENT '招标文件存储路径',

  `create_time`     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time`     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  PRIMARY KEY (`project_id`),
  UNIQUE KEY `uk_project_code` (`project_code`),
  KEY `idx_region`  (`region_id`),
  KEY `idx_biz`     (`biz_id`),
  KEY `idx_publish` (`publish_time`),
  KEY `idx_status_deadline` (`project_status`, `bid_deadline`),
  KEY `idx_purchaser` (`purchaser_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='招标项目主表';

CREATE TABLE `tender_result` (
  `result_id`       BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '中标结果ID',
  `project_id`      BIGINT UNSIGNED NOT NULL COMMENT '关联项目ID',
  `package_name`    VARCHAR(200) DEFAULT NULL COMMENT '标包名称(无标包则空)',
  `package_no`      VARCHAR(30)  DEFAULT NULL COMMENT '标包序号',

  `winner_name`     VARCHAR(200) NOT NULL COMMENT '中标单位名称',
  `winner_id`       INT UNSIGNED DEFAULT NULL COMMENT '关联企业库ID',
  `winner_score`    DECIMAL(6,2) DEFAULT NULL COMMENT '中标评审得分',
  `winner_rank`     TINYINT      DEFAULT 1 COMMENT '排名',

  `win_amount`      DECIMAL(18,2) DEFAULT NULL COMMENT '中标金额(元)',
  `budget_amount`   DECIMAL(18,2) DEFAULT NULL COMMENT '对应标包预算(冗余,便于算下浮率)',
  `discount_rate`   DECIMAL(8,4) DEFAULT NULL COMMENT '下浮率(1-中标价/预算)',

  `is_consortium`   TINYINT      NOT NULL DEFAULT 0 COMMENT '是否联合体:1是 0否',
  `consortium_info` VARCHAR(500) DEFAULT NULL COMMENT '联合体成员(牵头方+成员)',
  `project_manager` VARCHAR(50)  DEFAULT NULL COMMENT '项目负责人',

  `pub_time`        DATETIME     DEFAULT NULL COMMENT '中标公示时间',
  `source_url`      VARCHAR(500) DEFAULT NULL COMMENT '中标公告链接',

  `create_time`     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`result_id`),
  KEY `idx_project` (`project_id`),
  KEY `idx_winner`  (`winner_name`),
  KEY `idx_pubtime` (`pub_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='中标结果表';

CREATE TABLE `dim_company` (
  `company_id`    INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '企业ID',
  `company_name`  VARCHAR(200) NOT NULL COMMENT '企业名称',
  `company_role`  TINYINT      NOT NULL DEFAULT 0 COMMENT '角色:1业主 2中标企业 3代理机构(可多选,用位运算或另建关联表)',
  `region_id`     INT UNSIGNED DEFAULT NULL COMMENT '注册地区',
  `credit_code`   VARCHAR(30)  DEFAULT NULL COMMENT '统一社会信用代码',
  `is_competitor` TINYINT      NOT NULL DEFAULT 0 COMMENT '是否竞对:1是 0否',
  `remark`        VARCHAR(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`company_id`),
  KEY `idx_name` (`company_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='企业库(业主/竞对/代理)';

CREATE TABLE `my_bid_record` (
  `id`             BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `project_id`     BIGINT UNSIGNED NOT NULL COMMENT '关联项目',
  `bid_status`     TINYINT      NOT NULL DEFAULT 1 COMMENT '1已投标 2中标 3未中标 4放弃',
  `my_quote`       DECIMAL(18,2) DEFAULT NULL COMMENT '我方报价',
  `my_score`       DECIMAL(6,2) DEFAULT NULL COMMENT '我方得分',
  `win_amount`     DECIMAL(18,2) DEFAULT NULL COMMENT '中标价',
  `lose_reason`    VARCHAR(500) DEFAULT NULL COMMENT '落标原因/复盘',
  `create_time`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_project` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='我方投标记录表';