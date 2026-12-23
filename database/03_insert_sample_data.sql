INSERT INTO Agent
(FirstName, LastName, Status)
VALUES
('Arun', 'Kumar', 'Available'),
('Priya', 'Sharma', 'Available'),
('Rahul', 'Das', 'Busy'),
('Divya', 'Ravi', 'Available'),
('Karthik', 'Raj', 'Offline'),
('Sneha', 'Devi', 'Available'),
('Vijay', 'Kumar', 'Busy'),
('Meena', 'S', 'Available'),
('Ajay', 'R', 'Offline'),
('Nisha', 'K', 'Available');
INSERT INTO Skill (SkillName)
VALUES
('Python'),
('SQL Server'),
('Java'),
('Technical Support'),
('Billing'),
('Order Tracking'),
('Refund'),
('Customer Service'),
('Networking'),
('Software Support');
INSERT INTO Customer
(FirstName, LastName, Tier)
VALUES
('Amit', 'Shah', 'Premium'),
('Bhavi', 'Patel', 'Standard'),
('Ravi', 'Kumar', 'VIP'),
('Neha', 'Singh', 'Standard'),
('Karan', 'Mehta', 'Premium'),
('Anu', 'Raj', 'Standard'),
('Manoj', 'Das', 'VIP'),
('Priya', 'S', 'Standard'),
('Arun', 'R', 'Premium'),
('Divya', 'K', 'Standard');
INSERT INTO AgentSkill
(AgentID, SkillID, ProficiencyLevel)
VALUES
(1, 1, 5),
(2, 2, 4),
(3, 3, 3),
(4, 4, 5),
(5, 5, 2),
(6, 6, 4),
(7, 7, 3),
(8, 8, 5),
(9, 9, 2),
(10, 10, 4);
DECLARE @i INT = 1;

WHILE @i <= 200
BEGIN
    INSERT INTO [Request]
    (
        CustomerID,
        RequiredSkillID,
        Priority,
        Channel,
        ReceivedAt
    )
    VALUES
    (
        ((@i - 1) % 10) + 1,
        ((@i - 1) % 10) + 1,
        @i % 6,
        CASE
            WHEN @i % 2 = 0 THEN 'Call'
            ELSE 'Chat'
        END,
        DATEADD(SECOND, -@i, SYSDATETIME())
    );

    SET @i = @i + 1;
END;
INSERT INTO RoutingDecision
(RequestID, AgentID, RoutedAt, WaitSeconds)
VALUES
(1, 1, SYSDATETIME(), 10),
(2, 2, SYSDATETIME(), 15),
(3, 3, SYSDATETIME(), 20),
(4, 4, SYSDATETIME(), 12),
(5, 5, SYSDATETIME(), 18),
(6, 6, SYSDATETIME(), 25),
(7, 7, SYSDATETIME(), 30),
(8, 8, SYSDATETIME(), 14),
(9, 9, SYSDATETIME(), 16),
(10, 10, SYSDATETIME(), 22);
