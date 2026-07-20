USE knowflow;

INSERT INTO kf_roles (role_code, role_name, description)
VALUES
  ('admin', '管理员', '系统管理员'),
  ('support', '客服人员', '处理客户问答和售后工单')
ON DUPLICATE KEY UPDATE role_name = VALUES(role_name);

INSERT INTO kf_users (username, password_hash, display_name, email)
VALUES
  ('admin', 'change_me_in_real_project', '系统管理员', 'admin@example.com')
ON DUPLICATE KEY UPDATE display_name = VALUES(display_name);

INSERT INTO kf_user_roles (user_id, role_id)
SELECT u.id, r.id
FROM kf_users u
JOIN kf_roles r ON r.role_code = 'admin'
WHERE u.username = 'admin'
ON DUPLICATE KEY UPDATE user_id = VALUES(user_id);

INSERT INTO kf_knowledge_bases (name, description, owner_id)
SELECT '空调售后知识库', '用于演示企业售后文档问答的知识库', u.id
FROM kf_users u
WHERE u.username = 'admin';

INSERT INTO kf_tickets (ticket_no, user_id, title, content, category, priority, status)
SELECT
  'TICKET-DEMO-001',
  u.id,
  '空调显示 E3 并自动关机',
  '客户反馈空调开机 10 分钟后自动关机，屏幕显示 E3，重启后仍然出现。',
  '故障报修',
  'normal',
  'open'
FROM kf_users u
WHERE u.username = 'admin'
ON DUPLICATE KEY UPDATE title = VALUES(title);

