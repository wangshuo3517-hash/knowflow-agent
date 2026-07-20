CREATE DATABASE IF NOT EXISTS knowflow
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE knowflow;

CREATE TABLE IF NOT EXISTS kf_users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
  username VARCHAR(64) NOT NULL COMMENT '用户名',
  password_hash VARCHAR(255) NOT NULL COMMENT '密码哈希',
  display_name VARCHAR(64) NOT NULL COMMENT '展示名称',
  email VARCHAR(128) DEFAULT NULL COMMENT '邮箱',
  status VARCHAR(32) NOT NULL DEFAULT 'active' COMMENT '状态：active/disabled',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除：0否，1是',
  UNIQUE KEY uk_kf_users_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

CREATE TABLE IF NOT EXISTS kf_roles (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '角色ID',
  role_code VARCHAR(64) NOT NULL COMMENT '角色编码',
  role_name VARCHAR(64) NOT NULL COMMENT '角色名称',
  description VARCHAR(255) DEFAULT NULL COMMENT '角色说明',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  UNIQUE KEY uk_kf_roles_code (role_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='角色表';

CREATE TABLE IF NOT EXISTS kf_user_roles (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '关联ID',
  user_id BIGINT NOT NULL COMMENT '用户ID',
  role_id BIGINT NOT NULL COMMENT '角色ID',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  UNIQUE KEY uk_kf_user_roles_user_role (user_id, role_id),
  KEY idx_kf_user_roles_role_id (role_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户角色关联表';

CREATE TABLE IF NOT EXISTS kf_knowledge_bases (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '知识库ID',
  name VARCHAR(128) NOT NULL COMMENT '知识库名称',
  description VARCHAR(512) DEFAULT NULL COMMENT '知识库说明',
  owner_id BIGINT DEFAULT NULL COMMENT '创建人ID',
  status VARCHAR(32) NOT NULL DEFAULT 'active' COMMENT '状态：active/disabled',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除：0否，1是',
  KEY idx_kf_kb_owner_id (owner_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='知识库表';

CREATE TABLE IF NOT EXISTS kf_documents (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '文档ID',
  knowledge_base_id BIGINT NOT NULL COMMENT '知识库ID',
  file_name VARCHAR(255) NOT NULL COMMENT '原始文件名',
  file_type VARCHAR(32) DEFAULT NULL COMMENT '文件类型',
  file_path VARCHAR(512) DEFAULT NULL COMMENT '文件存储路径',
  file_size BIGINT DEFAULT 0 COMMENT '文件大小，单位字节',
  parse_status VARCHAR(32) NOT NULL DEFAULT 'pending' COMMENT '解析状态',
  embedding_status VARCHAR(32) NOT NULL DEFAULT 'pending' COMMENT '向量化状态',
  chunk_count INT NOT NULL DEFAULT 0 COMMENT '分块数量',
  uploaded_by BIGINT DEFAULT NULL COMMENT '上传人ID',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除：0否，1是',
  KEY idx_kf_documents_kb_id (knowledge_base_id),
  KEY idx_kf_documents_parse_status (parse_status),
  KEY idx_kf_documents_embedding_status (embedding_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文档表';

CREATE TABLE IF NOT EXISTS kf_document_chunks (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '文档分块ID',
  document_id BIGINT NOT NULL COMMENT '文档ID',
  knowledge_base_id BIGINT NOT NULL COMMENT '知识库ID',
  chunk_index INT NOT NULL COMMENT '分块序号',
  content MEDIUMTEXT NOT NULL COMMENT '分块内容',
  token_count INT DEFAULT 0 COMMENT '估算token数量',
  embedding_id VARCHAR(128) DEFAULT NULL COMMENT '向量数据库ID',
  metadata_json JSON DEFAULT NULL COMMENT '页码、章节等元数据',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  UNIQUE KEY uk_kf_chunks_document_index (document_id, chunk_index),
  KEY idx_kf_chunks_kb_id (knowledge_base_id),
  KEY idx_kf_chunks_embedding_id (embedding_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文档分块表';

CREATE TABLE IF NOT EXISTS kf_qa_records (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '问答记录ID',
  user_id BIGINT DEFAULT NULL COMMENT '提问用户ID',
  knowledge_base_id BIGINT DEFAULT NULL COMMENT '知识库ID',
  question TEXT NOT NULL COMMENT '用户问题',
  answer MEDIUMTEXT DEFAULT NULL COMMENT 'AI回答',
  model_name VARCHAR(128) DEFAULT NULL COMMENT '模型名称',
  token_usage INT DEFAULT 0 COMMENT 'Token用量',
  status VARCHAR(32) NOT NULL DEFAULT 'success' COMMENT '状态：success/failed',
  error_message TEXT DEFAULT NULL COMMENT '错误信息',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  KEY idx_kf_qa_user_id (user_id),
  KEY idx_kf_qa_kb_id (knowledge_base_id),
  KEY idx_kf_qa_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='问答记录表';

CREATE TABLE IF NOT EXISTS kf_qa_references (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '引用ID',
  qa_record_id BIGINT NOT NULL COMMENT '问答记录ID',
  document_id BIGINT DEFAULT NULL COMMENT '文档ID',
  chunk_id BIGINT DEFAULT NULL COMMENT '文档分块ID',
  score DECIMAL(8,6) DEFAULT NULL COMMENT '检索相似度分数',
  snippet TEXT DEFAULT NULL COMMENT '引用片段',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  KEY idx_kf_qa_refs_qa_id (qa_record_id),
  KEY idx_kf_qa_refs_document_id (document_id),
  KEY idx_kf_qa_refs_chunk_id (chunk_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='问答引用来源表';

CREATE TABLE IF NOT EXISTS kf_tickets (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '工单ID',
  ticket_no VARCHAR(64) NOT NULL COMMENT '工单编号',
  user_id BIGINT DEFAULT NULL COMMENT '提交用户ID',
  title VARCHAR(255) NOT NULL COMMENT '工单标题',
  content TEXT NOT NULL COMMENT '工单内容',
  category VARCHAR(64) DEFAULT NULL COMMENT '问题分类',
  priority VARCHAR(32) NOT NULL DEFAULT 'normal' COMMENT '优先级：low/normal/high/urgent',
  status VARCHAR(32) NOT NULL DEFAULT 'open' COMMENT '状态：open/processing/resolved/closed',
  ai_summary TEXT DEFAULT NULL COMMENT 'AI问题摘要',
  ai_suggested_reply MEDIUMTEXT DEFAULT NULL COMMENT 'AI回复建议',
  assigned_to BIGINT DEFAULT NULL COMMENT '处理人ID',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  deleted TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除：0否，1是',
  UNIQUE KEY uk_kf_tickets_ticket_no (ticket_no),
  KEY idx_kf_tickets_user_id (user_id),
  KEY idx_kf_tickets_status (status),
  KEY idx_kf_tickets_priority (priority)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='工单表';

CREATE TABLE IF NOT EXISTS kf_ai_task_logs (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT 'AI任务日志ID',
  task_type VARCHAR(64) NOT NULL COMMENT '任务类型：rag_ask/document_parse/ticket_agent等',
  biz_type VARCHAR(64) DEFAULT NULL COMMENT '关联业务类型',
  biz_id BIGINT DEFAULT NULL COMMENT '关联业务ID',
  request_json JSON DEFAULT NULL COMMENT '请求内容',
  response_json JSON DEFAULT NULL COMMENT '响应内容',
  model_name VARCHAR(128) DEFAULT NULL COMMENT '模型名称',
  token_usage INT DEFAULT 0 COMMENT 'Token用量',
  status VARCHAR(32) NOT NULL DEFAULT 'success' COMMENT '状态：pending/running/success/failed',
  error_message TEXT DEFAULT NULL COMMENT '错误信息',
  started_at DATETIME DEFAULT NULL COMMENT '开始时间',
  finished_at DATETIME DEFAULT NULL COMMENT '结束时间',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  KEY idx_kf_ai_logs_task_type (task_type),
  KEY idx_kf_ai_logs_biz (biz_type, biz_id),
  KEY idx_kf_ai_logs_status (status),
  KEY idx_kf_ai_logs_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI处理记录表';

