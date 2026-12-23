CREATE TABLE Agent
(
    AgentID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Status NVARCHAR(20) DEFAULT 'Offline'
);
GO
CREATE TABLE Skill
(
    SkillID INT IDENTITY(1,1) PRIMARY KEY,
    SkillName NVARCHAR(50)
);
GO
CREATE TABLE AgentSkill
(
    AgentSkillID INT IDENTITY(1,1) PRIMARY KEY,
    AgentID INT,
    SkillID INT,
    ProficiencyLevel INT,

    FOREIGN KEY (AgentID)
        REFERENCES Agent(AgentID),

    FOREIGN KEY (SkillID)
        REFERENCES Skill(SkillID)
);
GO
CREATE TABLE Customer
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Tier NVARCHAR(20) DEFAULT 'Standard'
);
GO
CREATE TABLE [Request]
(
    RequestID BIGINT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    RequiredSkillID INT,
    Priority INT DEFAULT 0,
    Channel NVARCHAR(10),
    ReceivedAt DATETIME2(6),
    Status NVARCHAR(20) DEFAULT 'Queued',

    FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID),

    FOREIGN KEY (RequiredSkillID)
        REFERENCES Skill(SkillID)
);
GO
CREATE TABLE RoutingDecision
(
    DecisionID BIGINT IDENTITY(1,1) PRIMARY KEY,
    RequestID BIGINT,
    AgentID INT,
    RoutedAt DATETIME2(6),
    WaitSeconds INT,

    FOREIGN KEY (RequestID)
        REFERENCES [Request](RequestID),

    FOREIGN KEY (AgentID)
        REFERENCES Agent(AgentID)
);
GO
CREATE INDEX IX_Request_Skill_Status
ON [Request](RequiredSkillID, Status);
GO


