/*
  学生选课数据库触发器作业
  说明：本脚本按 SQL Server 语法编写。
  如表字段顺序不同，请以字段名为准执行，不要省略字段列表。
*/

/* ============================================================
   1. 转入计算机专业学生自动补修“计算机应用基础”
   ============================================================ */

-- （1）在 C 表中插入课程：（K002，计算机应用基础，NULL，2）
INSERT INTO C (cno, cn, cpno, ct)
VALUES ('K002', '计算机应用基础', NULL, 2);
GO

-- （2）创建触发器：
-- 当向学生表 S 中插入转入计算机专业的学生信息时，
-- 向成绩表 SC 中插入该生的“计算机应用基础”选修信息，成绩设为 NULL。
CREATE TRIGGER trg_s_insert_computer_course
ON S
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO SC (sno, cno, score)
    SELECT i.sno, 'K002', NULL
    FROM inserted AS i
    WHERE i.sd = '计算机'
      AND NOT EXISTS (
          SELECT 1
          FROM SC AS sc
          WHERE sc.sno = i.sno
            AND sc.cno = 'K002'
      );
END;
GO

-- （3）在 S 表中插入学生信息
INSERT INTO S (sno, sn, sex, sb, sd)
VALUES ('0593', '王志军', '男', '2004-01-01', '计算机');
GO

-- （4）验证触发器功能
SELECT *
FROM SC
WHERE sno = '0593'
  AND cno = 'K002';
GO


/* ============================================================
   2. 学生退学时同步删除选课信息，并保存退学信息
   ============================================================ */

-- （1）创建 exit_information 表
CREATE TABLE exit_information (
    sno CHAR(4) PRIMARY KEY,
    sn NVARCHAR(20),
    sd NVARCHAR(20),
    sb DATE,
    sex NCHAR(1),
    exit_time DATETIME DEFAULT GETDATE()
);
GO

-- （2）创建触发器：
-- 删除 S 表学生信息时，保存该同学信息到 exit_information，
-- 同时删除 SC 表中该同学的选课信息。
CREATE TRIGGER trg_s_delete_exit_information
ON S
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO exit_information (sno, sn, sd, sb, sex, exit_time)
    SELECT d.sno, d.sn, d.sd, d.sb, d.sex, GETDATE()
    FROM deleted AS d
    WHERE NOT EXISTS (
        SELECT 1
        FROM exit_information AS e
        WHERE e.sno = d.sno
    );

    DELETE sc
    FROM SC AS sc
    INNER JOIN deleted AS d
        ON sc.sno = d.sno;

    DELETE s
    FROM S AS s
    INNER JOIN deleted AS d
        ON s.sno = d.sno;
END;
GO

-- （3）删除 0593 同学
DELETE FROM S
WHERE sno = '0593';
GO

-- （4）查询 0593 的选课信息
SELECT *
FROM SC
WHERE sno = '0593';
GO

-- （5）查询 exit_information 表的信息
SELECT *
FROM exit_information
WHERE sno = '0593';
GO


/* ============================================================
   3. 修改 SC 表成绩时限制成绩范围
   ============================================================ */

-- 当修改后的成绩小于 60 时，按 60 分设定；
-- 当修改后的成绩大于 90 时，按 90 分设定。
CREATE TRIGGER trg_sc_update_score_range
ON SC
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(score)
    BEGIN
        UPDATE sc
        SET score = CASE
                        WHEN i.score < 60 THEN 60
                        WHEN i.score > 90 THEN 90
                        ELSE i.score
                    END
        FROM SC AS sc
        INNER JOIN inserted AS i
            ON sc.sno = i.sno
           AND sc.cno = i.cno
        WHERE i.score IS NOT NULL
          AND (i.score < 60 OR i.score > 90);
    END;
END;
GO

-- 验证示例：
-- UPDATE SC SET score = 45 WHERE sno = '某学号' AND cno = '某课程号';
-- SELECT * FROM SC WHERE sno = '某学号' AND cno = '某课程号';
-- UPDATE SC SET score = 98 WHERE sno = '某学号' AND cno = '某课程号';
-- SELECT * FROM SC WHERE sno = '某学号' AND cno = '某课程号';
GO
