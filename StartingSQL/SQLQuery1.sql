USE [master]
GO
/****** Object:  Database [VirtualSoccerLeague]    Script Date: 25/12/2025 15:51:33 ******/
CREATE DATABASE [VirtualSoccerLeague]
 
GO

USE [VirtualSoccerLeague]
GO
/****** Object:  Table [dbo].[Fixtures]    Script Date: 25/12/2025 15:51:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Fixtures](
	[FixtureId] [int] IDENTITY(1,1) NOT NULL,
	[HomeTeamCode] [nvarchar](3) NOT NULL,
	[HomeScore] [int] NOT NULL,
	[AwayTeamCode] [nvarchar](3) NOT NULL,
	[AwayScore] [int] NOT NULL,
	[SeasonNumber] [int] NOT NULL,
	[Matchday] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[FixtureId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HistoricalResults]    Script Date: 25/12/2025 15:51:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HistoricalResults](
	[HistoricalResultId] [int] IDENTITY(1,1) NOT NULL,
	[HomeTeamCode] [nvarchar](3) NOT NULL,
	[AwayTeamCode] [nvarchar](3) NOT NULL,
	[HomeScore] [int] NOT NULL,
	[AwayScore] [int] NOT NULL,
	[OriginalSeason] [int] NOT NULL,
	[OriginalMatchday] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[HistoricalResultId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Seasons]    Script Date: 25/12/2025 15:51:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Seasons](
	[SeasonId] [int] IDENTITY(1,1) NOT NULL,
	[SeasonNumber] [int] NOT NULL,
	[SeasonName] [nvarchar](50) NOT NULL,
	[SimulatedDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[SeasonId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Teams]    Script Date: 25/12/2025 15:51:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Teams](
	[TeamId] [int] IDENTITY(1,1) NOT NULL,
	[TeamCode] [nvarchar](3) NOT NULL,
	[TeamName] [nvarchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[TeamId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Fixtures] ON 
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1, N'ARS', 1, N'WOL', 0, 1, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (2, N'ASV', 2, N'WHU', 1, 1, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (3, N'BOU', 1, N'TOT', 2, 1, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (4, N'BRI', 1, N'SUN', 0, 1, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (5, N'BRN', 3, N'NWC', 0, 1, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (6, N'BUR', 0, N'MNU', 0, 1, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (7, N'CHE', 0, N'MNC', 0, 1, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (8, N'CRY', 0, N'LIV', 2, 1, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (9, N'EVE', 1, N'LEE', 1, 1, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (10, N'FOR', 2, N'FUL', 4, 1, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (11, N'WHU', 3, N'ARS', 1, 1, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (12, N'TOT', 1, N'WOL', 1, 1, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (13, N'SUN', 0, N'ASV', 1, 1, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (14, N'NWC', 0, N'BOU', 2, 1, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (15, N'MNU', 0, N'BRI', 1, 1, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (16, N'MNC', 3, N'BRN', 0, 1, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (17, N'LIV', 1, N'BUR', 1, 1, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (18, N'LEE', 0, N'CHE', 1, 1, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (19, N'FUL', 3, N'CRY', 1, 1, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (20, N'FOR', 1, N'EVE', 0, 1, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (21, N'ARS', 3, N'TOT', 1, 1, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (22, N'WHU', 2, N'SUN', 0, 1, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (23, N'WOL', 1, N'NWC', 2, 1, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (24, N'ASV', 1, N'MNU', 4, 1, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (25, N'BOU', 0, N'MNC', 2, 1, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (26, N'BRI', 1, N'LIV', 1, 1, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (27, N'BRN', 2, N'LEE', 1, 1, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (28, N'BUR', 0, N'FUL', 2, 1, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (29, N'CHE', 3, N'FOR', 0, 1, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (30, N'CRY', 2, N'EVE', 1, 1, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (31, N'SUN', 0, N'ARS', 3, 1, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (32, N'NWC', 4, N'TOT', 1, 1, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (33, N'MNU', 0, N'WHU', 2, 1, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (34, N'MNC', 3, N'WOL', 0, 1, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (35, N'LIV', 0, N'ASV', 3, 1, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (36, N'LEE', 3, N'BOU', 1, 1, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (37, N'FUL', 1, N'BRI', 0, 1, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (38, N'FOR', 1, N'BRN', 0, 1, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (39, N'EVE', 1, N'BUR', 2, 1, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (40, N'CRY', 0, N'CHE', 0, 1, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (41, N'ARS', 1, N'NWC', 1, 1, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (42, N'SUN', 0, N'MNU', 0, 1, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (43, N'TOT', 2, N'MNC', 4, 1, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (44, N'WHU', 2, N'LIV', 0, 1, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (45, N'WOL', 1, N'LEE', 1, 1, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (46, N'ASV', 2, N'FUL', 1, 1, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (47, N'BOU', 3, N'FOR', 1, 1, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (48, N'BRI', 1, N'EVE', 2, 1, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (49, N'BRN', 0, N'CRY', 1, 1, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (50, N'BUR', 2, N'CHE', 3, 1, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (51, N'MNU', 3, N'ARS', 2, 1, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (52, N'MNC', 4, N'NWC', 0, 1, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (53, N'LIV', 6, N'SUN', 0, 1, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (54, N'LEE', 0, N'TOT', 5, 1, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (55, N'FUL', 0, N'WHU', 0, 1, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (56, N'FOR', 2, N'WOL', 1, 1, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (57, N'EVE', 3, N'ASV', 2, 1, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (58, N'CRY', 3, N'BOU', 1, 1, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (59, N'CHE', 1, N'BRI', 1, 1, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (60, N'BUR', 0, N'BRN', 0, 1, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (61, N'ARS', 1, N'MNC', 0, 1, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (62, N'MNU', 1, N'LIV', 1, 1, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (63, N'NWC', 1, N'LEE', 2, 1, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (64, N'SUN', 3, N'FUL', 3, 1, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (65, N'TOT', 4, N'FOR', 1, 1, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (66, N'WHU', 3, N'EVE', 0, 1, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (67, N'WOL', 1, N'CRY', 1, 1, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (68, N'ASV', 0, N'CHE', 2, 1, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (69, N'BOU', 3, N'BUR', 0, 1, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (70, N'BRI', 2, N'BRN', 1, 1, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (71, N'LIV', 2, N'ARS', 2, 1, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (72, N'LEE', 1, N'MNC', 3, 1, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (73, N'FUL', 0, N'MNU', 1, 1, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (74, N'FOR', 3, N'NWC', 3, 1, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (75, N'EVE', 2, N'SUN', 2, 1, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (76, N'CRY', 1, N'TOT', 3, 1, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (77, N'CHE', 4, N'WHU', 0, 1, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (78, N'BUR', 2, N'WOL', 2, 1, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (79, N'BRN', 1, N'ASV', 1, 1, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (80, N'BRI', 2, N'BOU', 1, 1, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (81, N'ARS', 2, N'LEE', 0, 1, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (82, N'LIV', 1, N'FUL', 1, 1, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (83, N'MNC', 1, N'FOR', 0, 1, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (84, N'MNU', 2, N'EVE', 0, 1, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (85, N'NWC', 1, N'CRY', 0, 1, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (86, N'SUN', 1, N'CHE', 2, 1, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (87, N'TOT', 3, N'BUR', 0, 1, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (88, N'WHU', 4, N'BRN', 0, 1, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (89, N'WOL', 0, N'BRI', 3, 1, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (90, N'ASV', 5, N'BOU', 1, 1, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (91, N'FUL', 2, N'ARS', 1, 1, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (92, N'FOR', 1, N'LEE', 0, 1, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (93, N'EVE', 0, N'LIV', 0, 1, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (94, N'CRY', 0, N'MNC', 1, 1, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (95, N'CHE', 2, N'MNU', 1, 1, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (96, N'BUR', 1, N'NWC', 2, 1, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (97, N'BRN', 2, N'SUN', 0, 1, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (98, N'BRI', 0, N'TOT', 1, 1, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (99, N'BOU', 3, N'WHU', 3, 1, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (100, N'ASV', 1, N'WOL', 0, 1, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (101, N'ARS', 2, N'FOR', 0, 1, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (102, N'FUL', 1, N'EVE', 0, 1, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (103, N'LEE', 3, N'CRY', 0, 1, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (104, N'LIV', 1, N'CHE', 0, 1, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (105, N'MNC', 4, N'BUR', 0, 1, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (106, N'MNU', 5, N'BRN', 0, 1, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (107, N'NWC', 0, N'BRI', 1, 1, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (108, N'SUN', 2, N'BOU', 0, 1, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (109, N'TOT', 2, N'ASV', 1, 1, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (110, N'WHU', 0, N'WOL', 0, 1, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (111, N'EVE', 1, N'ARS', 1, 1, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (112, N'CRY', 1, N'FOR', 2, 1, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (113, N'CHE', 4, N'FUL', 1, 1, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (114, N'BUR', 2, N'LEE', 1, 1, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (115, N'BRN', 0, N'LIV', 1, 1, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (116, N'BRI', 3, N'MNC', 1, 1, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (117, N'BOU', 0, N'MNU', 4, 1, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (118, N'ASV', 0, N'NWC', 4, 1, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (119, N'WOL', 3, N'SUN', 0, 1, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (120, N'WHU', 4, N'TOT', 1, 1, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (121, N'ARS', 1, N'CRY', 0, 1, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (122, N'EVE', 0, N'CHE', 1, 1, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (123, N'FOR', 2, N'BUR', 0, 1, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (124, N'FUL', 0, N'BRN', 1, 1, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (125, N'LEE', 3, N'BRI', 3, 1, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (126, N'LIV', 2, N'BOU', 0, 1, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (127, N'MNC', 1, N'ASV', 0, 1, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (128, N'MNU', 2, N'WOL', 0, 1, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (129, N'NWC', 3, N'WHU', 2, 1, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (130, N'SUN', 2, N'TOT', 1, 1, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (131, N'CHE', 2, N'ARS', 1, 1, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (132, N'BUR', 2, N'CRY', 1, 1, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (133, N'BRN', 3, N'EVE', 0, 1, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (134, N'BRI', 2, N'FOR', 2, 1, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (135, N'BOU', 1, N'FUL', 1, 1, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (136, N'ASV', 0, N'LEE', 1, 1, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (137, N'WOL', 2, N'LIV', 1, 1, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (138, N'WHU', 3, N'MNC', 3, 1, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (139, N'TOT', 1, N'MNU', 3, 1, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (140, N'SUN', 3, N'NWC', 3, 1, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (141, N'ARS', 3, N'BUR', 0, 1, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (142, N'CHE', 3, N'BRN', 1, 1, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (143, N'CRY', 2, N'BRI', 1, 1, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (144, N'EVE', 1, N'BOU', 1, 1, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (145, N'FOR', 1, N'ASV', 1, 1, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (146, N'FUL', 1, N'WOL', 1, 1, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (147, N'LEE', 0, N'WHU', 2, 1, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (148, N'LIV', 0, N'TOT', 0, 1, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (149, N'MNC', 5, N'SUN', 0, 1, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (150, N'MNU', 1, N'NWC', 1, 1, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (151, N'BRN', 0, N'ARS', 2, 1, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (152, N'BRI', 2, N'BUR', 1, 1, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (153, N'BOU', 1, N'CHE', 2, 1, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (154, N'ASV', 1, N'CRY', 1, 1, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (155, N'WOL', 4, N'EVE', 1, 1, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (156, N'WHU', 0, N'FOR', 2, 1, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (157, N'TOT', 2, N'FUL', 0, 1, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (158, N'SUN', 0, N'LEE', 0, 1, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (159, N'NWC', 1, N'LIV', 0, 1, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (160, N'MNU', 0, N'MNC', 2, 1, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (161, N'ARS', 2, N'BRI', 1, 1, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (162, N'BRN', 1, N'BOU', 2, 1, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (163, N'BUR', 4, N'ASV', 2, 1, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (164, N'CHE', 0, N'WOL', 1, 1, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (165, N'CRY', 0, N'WHU', 0, 1, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (166, N'EVE', 1, N'TOT', 1, 1, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (167, N'FOR', 1, N'SUN', 1, 1, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (168, N'FUL', 1, N'NWC', 2, 1, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (169, N'LEE', 0, N'MNU', 3, 1, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (170, N'LIV', 1, N'MNC', 1, 1, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (171, N'BOU', 2, N'ARS', 2, 1, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (172, N'ASV', 1, N'BRI', 0, 1, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (173, N'WOL', 2, N'BRN', 0, 1, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (174, N'WHU', 0, N'BUR', 0, 1, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (175, N'TOT', 0, N'CHE', 0, 1, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (176, N'SUN', 2, N'CRY', 1, 1, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (177, N'NWC', 0, N'EVE', 0, 1, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (178, N'MNU', 3, N'FOR', 0, 1, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (179, N'MNC', 1, N'FUL', 0, 1, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (180, N'LIV', 2, N'LEE', 0, 1, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (181, N'ARS', 3, N'ASV', 1, 1, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (182, N'BOU', 0, N'WOL', 2, 1, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (183, N'BRI', 0, N'WHU', 2, 1, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (184, N'BRN', 0, N'TOT', 1, 1, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (185, N'BUR', 3, N'SUN', 0, 1, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (186, N'CHE', 0, N'NWC', 2, 1, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (187, N'CRY', 1, N'MNU', 2, 1, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (188, N'EVE', 0, N'MNC', 3, 1, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (189, N'FOR', 1, N'LIV', 2, 1, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (190, N'FUL', 1, N'LEE', 3, 1, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (191, N'WOL', 1, N'ARS', 3, 1, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (192, N'WHU', 1, N'ASV', 1, 1, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (193, N'TOT', 1, N'BOU', 1, 1, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (194, N'SUN', 1, N'BRI', 0, 1, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (195, N'NWC', 1, N'BRN', 1, 1, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (196, N'MNU', 3, N'BUR', 1, 1, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (197, N'MNC', 1, N'CHE', 2, 1, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (198, N'LIV', 2, N'CRY', 1, 1, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (199, N'LEE', 2, N'EVE', 1, 1, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (200, N'FUL', 2, N'FOR', 1, 1, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (201, N'ARS', 2, N'WHU', 3, 1, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (202, N'WOL', 3, N'TOT', 3, 1, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (203, N'ASV', 1, N'SUN', 0, 1, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (204, N'BOU', 1, N'NWC', 2, 1, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (205, N'BRI', 1, N'MNU', 2, 1, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (206, N'BRN', 0, N'MNC', 2, 1, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (207, N'BUR', 2, N'LIV', 0, 1, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (208, N'CHE', 1, N'LEE', 1, 1, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (209, N'CRY', 2, N'FUL', 1, 1, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (210, N'EVE', 1, N'FOR', 1, 1, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (211, N'TOT', 0, N'ARS', 4, 1, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (212, N'SUN', 3, N'WHU', 2, 1, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (213, N'NWC', 1, N'WOL', 1, 1, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (214, N'MNU', 2, N'ASV', 1, 1, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (215, N'MNC', 3, N'BOU', 0, 1, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (216, N'LIV', 0, N'BRI', 1, 1, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (217, N'LEE', 0, N'BRN', 0, 1, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (218, N'FUL', 1, N'BUR', 0, 1, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (219, N'FOR', 1, N'CHE', 1, 1, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (220, N'EVE', 0, N'CRY', 0, 1, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (221, N'ARS', 4, N'SUN', 0, 1, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (222, N'TOT', 0, N'NWC', 2, 1, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (223, N'WHU', 2, N'MNU', 2, 1, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (224, N'WOL', 0, N'MNC', 2, 1, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (225, N'ASV', 1, N'LIV', 2, 1, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (226, N'BOU', 0, N'LEE', 2, 1, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (227, N'BRI', 1, N'FUL', 2, 1, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (228, N'BRN', 5, N'FOR', 1, 1, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (229, N'BUR', 0, N'EVE', 2, 1, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (230, N'CHE', 1, N'CRY', 1, 1, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (231, N'NWC', 1, N'ARS', 1, 1, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (232, N'MNU', 2, N'SUN', 3, 1, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (233, N'MNC', 2, N'TOT', 2, 1, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (234, N'LIV', 3, N'WHU', 1, 1, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (235, N'LEE', 1, N'WOL', 1, 1, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (236, N'FUL', 1, N'ASV', 0, 1, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (237, N'FOR', 2, N'BOU', 3, 1, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (238, N'EVE', 3, N'BRI', 0, 1, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (239, N'CRY', 1, N'BRN', 0, 1, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (240, N'CHE', 1, N'BUR', 1, 1, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (241, N'ARS', 2, N'MNU', 0, 1, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (242, N'NWC', 1, N'MNC', 0, 1, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (243, N'SUN', 1, N'LIV', 0, 1, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (244, N'TOT', 3, N'LEE', 0, 1, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (245, N'WHU', 2, N'FUL', 3, 1, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (246, N'WOL', 1, N'FOR', 2, 1, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (247, N'ASV', 1, N'EVE', 1, 1, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (248, N'BOU', 1, N'CRY', 0, 1, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (249, N'BRI', 2, N'CHE', 2, 1, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (250, N'BRN', 1, N'BUR', 2, 1, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (251, N'MNC', 4, N'ARS', 1, 1, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (252, N'LIV', 1, N'MNU', 0, 1, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (253, N'LEE', 2, N'NWC', 0, 1, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (254, N'FUL', 2, N'SUN', 1, 1, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (255, N'FOR', 0, N'TOT', 1, 1, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (256, N'EVE', 1, N'WHU', 0, 1, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (257, N'CRY', 1, N'WOL', 0, 1, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (258, N'CHE', 0, N'ASV', 2, 1, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (259, N'BUR', 1, N'BOU', 0, 1, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (260, N'BRN', 0, N'BRI', 1, 1, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (261, N'ARS', 0, N'LIV', 2, 1, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (262, N'MNC', 3, N'LEE', 0, 1, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (263, N'MNU', 5, N'FUL', 0, 1, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (264, N'NWC', 1, N'FOR', 1, 1, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (265, N'SUN', 2, N'EVE', 0, 1, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (266, N'TOT', 3, N'CRY', 1, 1, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (267, N'WHU', 1, N'CHE', 0, 1, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (268, N'WOL', 0, N'BUR', 0, 1, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (269, N'ASV', 1, N'BRN', 4, 1, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (270, N'BOU', 2, N'BRI', 3, 1, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (271, N'LEE', 0, N'ARS', 3, 1, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (272, N'FUL', 1, N'LIV', 2, 1, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (273, N'FOR', 2, N'MNC', 2, 1, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (274, N'EVE', 0, N'MNU', 4, 1, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (275, N'CRY', 1, N'NWC', 1, 1, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (276, N'CHE', 4, N'SUN', 0, 1, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (277, N'BUR', 1, N'TOT', 1, 1, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (278, N'BRN', 0, N'WHU', 0, 1, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (279, N'BRI', 0, N'WOL', 0, 1, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (280, N'BOU', 2, N'ASV', 2, 1, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (281, N'ARS', 2, N'FUL', 2, 1, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (282, N'LEE', 1, N'FOR', 1, 1, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (283, N'LIV', 1, N'EVE', 1, 1, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (284, N'MNC', 2, N'CRY', 1, 1, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (285, N'MNU', 1, N'CHE', 3, 1, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (286, N'NWC', 1, N'BUR', 1, 1, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (287, N'SUN', 0, N'BRN', 2, 1, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (288, N'TOT', 0, N'BRI', 2, 1, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (289, N'WHU', 0, N'BOU', 1, 1, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (290, N'WOL', 0, N'ASV', 1, 1, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (291, N'FOR', 3, N'ARS', 2, 1, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (292, N'EVE', 2, N'FUL', 1, 1, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (293, N'CRY', 1, N'LEE', 4, 1, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (294, N'CHE', 2, N'LIV', 1, 1, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (295, N'BUR', 1, N'MNC', 0, 1, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (296, N'BRN', 0, N'MNU', 1, 1, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (297, N'BRI', 1, N'NWC', 2, 1, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (298, N'BOU', 1, N'SUN', 2, 1, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (299, N'ASV', 1, N'TOT', 1, 1, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (300, N'WOL', 1, N'WHU', 1, 1, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (301, N'ARS', 2, N'EVE', 0, 1, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (302, N'FOR', 1, N'CRY', 0, 1, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (303, N'FUL', 1, N'CHE', 0, 1, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (304, N'LEE', 1, N'BUR', 0, 1, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (305, N'LIV', 0, N'BRN', 1, 1, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (306, N'MNC', 3, N'BRI', 1, 1, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (307, N'MNU', 4, N'BOU', 0, 1, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (308, N'NWC', 2, N'ASV', 2, 1, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (309, N'SUN', 0, N'WOL', 3, 1, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (310, N'TOT', 1, N'WHU', 1, 1, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (311, N'CRY', 1, N'ARS', 0, 1, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (312, N'CHE', 1, N'EVE', 3, 1, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (313, N'BUR', 1, N'FOR', 1, 1, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (314, N'BRN', 2, N'FUL', 3, 1, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (315, N'BRI', 2, N'LEE', 1, 1, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (316, N'BOU', 0, N'LIV', 3, 1, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (317, N'ASV', 0, N'MNC', 2, 1, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (318, N'WOL', 1, N'MNU', 2, 1, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (319, N'WHU', 0, N'NWC', 0, 1, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (320, N'TOT', 3, N'SUN', 0, 1, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (321, N'ARS', 2, N'CHE', 1, 1, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (322, N'CRY', 1, N'BUR', 0, 1, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (323, N'EVE', 4, N'BRN', 1, 1, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (324, N'FOR', 1, N'BRI', 2, 1, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (325, N'FUL', 1, N'BOU', 4, 1, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (326, N'LEE', 2, N'ASV', 3, 1, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (327, N'LIV', 3, N'WOL', 0, 1, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (328, N'MNC', 4, N'WHU', 2, 1, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (329, N'MNU', 0, N'TOT', 2, 1, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (330, N'NWC', 3, N'SUN', 1, 1, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (331, N'BUR', 1, N'ARS', 2, 1, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (332, N'BRN', 0, N'CHE', 0, 1, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (333, N'BRI', 1, N'CRY', 1, 1, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (334, N'BOU', 0, N'EVE', 1, 1, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (335, N'ASV', 4, N'FOR', 2, 1, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (336, N'WOL', 3, N'FUL', 0, 1, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (337, N'WHU', 3, N'LEE', 0, 1, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (338, N'TOT', 2, N'LIV', 2, 1, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (339, N'SUN', 1, N'MNC', 3, 1, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (340, N'NWC', 1, N'MNU', 3, 1, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (341, N'ARS', 3, N'BRN', 1, 1, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (342, N'BUR', 1, N'BRI', 3, 1, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (343, N'CHE', 2, N'BOU', 4, 1, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (344, N'CRY', 1, N'ASV', 3, 1, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (345, N'EVE', 0, N'WOL', 0, 1, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (346, N'FOR', 1, N'WHU', 1, 1, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (347, N'FUL', 1, N'TOT', 0, 1, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (348, N'LEE', 2, N'SUN', 0, 1, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (349, N'LIV', 2, N'NWC', 1, 1, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (350, N'MNC', 4, N'MNU', 0, 1, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (351, N'BRI', 2, N'ARS', 1, 1, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (352, N'BOU', 1, N'BRN', 2, 1, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (353, N'ASV', 3, N'BUR', 0, 1, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (354, N'WOL', 3, N'CHE', 1, 1, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (355, N'WHU', 3, N'CRY', 1, 1, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (356, N'TOT', 2, N'EVE', 0, 1, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (357, N'SUN', 2, N'FOR', 1, 1, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (358, N'NWC', 1, N'FUL', 1, 1, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (359, N'MNU', 3, N'LEE', 1, 1, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (360, N'MNC', 1, N'LIV', 2, 1, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (361, N'ARS', 2, N'BOU', 2, 1, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (362, N'BRI', 1, N'ASV', 0, 1, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (363, N'BRN', 2, N'WOL', 0, 1, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (364, N'BUR', 0, N'WHU', 0, 1, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (365, N'CHE', 0, N'TOT', 0, 1, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (366, N'CRY', 2, N'SUN', 0, 1, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (367, N'EVE', 1, N'NWC', 1, 1, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (368, N'FOR', 0, N'MNU', 0, 1, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (369, N'FUL', 2, N'MNC', 2, 1, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (370, N'LEE', 3, N'LIV', 1, 1, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (371, N'ASV', 0, N'ARS', 3, 1, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (372, N'WOL', 3, N'BOU', 3, 1, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (373, N'WHU', 1, N'BRI', 0, 1, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (374, N'TOT', 4, N'BRN', 0, 1, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (375, N'SUN', 3, N'BUR', 1, 1, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (376, N'NWC', 3, N'CHE', 1, 1, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (377, N'MNU', 0, N'CRY', 3, 1, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (378, N'MNC', 5, N'EVE', 0, 1, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (379, N'LIV', 4, N'FOR', 1, 1, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (380, N'LEE', 0, N'FUL', 0, 1, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (381, N'ARS', 1, N'WOL', 0, 2, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (382, N'ASV', 1, N'WHU', 4, 2, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (383, N'BOU', 2, N'TOT', 3, 2, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (384, N'BRI', 0, N'SUN', 1, 2, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (385, N'BRN', 0, N'NWC', 1, 2, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (386, N'BUR', 0, N'MNU', 0, 2, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (387, N'CHE', 0, N'MNC', 0, 2, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (388, N'CRY', 0, N'LIV', 2, 2, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (389, N'EVE', 2, N'LEE', 1, 2, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (390, N'FOR', 2, N'FUL', 4, 2, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (391, N'WHU', 1, N'ARS', 2, 2, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (392, N'TOT', 1, N'WOL', 1, 2, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (393, N'SUN', 2, N'ASV', 4, 2, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (394, N'NWC', 0, N'BOU', 2, 2, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (395, N'MNU', 0, N'BRI', 1, 2, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (396, N'MNC', 3, N'BRN', 0, 2, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (397, N'LIV', 1, N'BUR', 1, 2, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (398, N'LEE', 1, N'CHE', 4, 2, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (399, N'FUL', 0, N'CRY', 2, 2, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (400, N'FOR', 3, N'EVE', 0, 2, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (401, N'ARS', 1, N'TOT', 0, 2, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (402, N'WHU', 1, N'SUN', 2, 2, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (403, N'WOL', 1, N'NWC', 2, 2, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (404, N'ASV', 0, N'MNU', 1, 2, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (405, N'BOU', 0, N'MNC', 3, 2, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (406, N'BRI', 1, N'LIV', 1, 2, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (407, N'BRN', 2, N'LEE', 1, 2, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (408, N'BUR', 1, N'FUL', 2, 2, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (409, N'CHE', 3, N'FOR', 0, 2, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (410, N'CRY', 2, N'EVE', 1, 2, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (411, N'SUN', 0, N'ARS', 3, 2, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (412, N'NWC', 4, N'TOT', 1, 2, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (413, N'MNU', 1, N'WHU', 1, 2, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (414, N'MNC', 3, N'WOL', 0, 2, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (415, N'LIV', 2, N'ASV', 1, 2, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (416, N'LEE', 1, N'BOU', 0, 2, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (417, N'FUL', 2, N'BRI', 4, 2, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (418, N'FOR', 0, N'BRN', 1, 2, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (419, N'EVE', 1, N'BUR', 1, 2, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (420, N'CRY', 0, N'CHE', 0, 2, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (421, N'ARS', 1, N'NWC', 1, 2, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (422, N'SUN', 2, N'MNU', 1, 2, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (423, N'TOT', 1, N'MNC', 2, 2, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (424, N'WHU', 3, N'LIV', 2, 2, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (425, N'WOL', 2, N'LEE', 2, 2, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (426, N'ASV', 2, N'FUL', 1, 2, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (427, N'BOU', 3, N'FOR', 1, 2, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (428, N'BRI', 1, N'EVE', 0, 2, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (429, N'BRN', 2, N'CRY', 2, 2, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (430, N'BUR', 0, N'CHE', 1, 2, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (431, N'MNU', 2, N'ARS', 2, 2, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (432, N'MNC', 0, N'NWC', 0, 2, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (433, N'LIV', 1, N'SUN', 2, 2, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (434, N'LEE', 1, N'TOT', 0, 2, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (435, N'FUL', 3, N'WHU', 0, 2, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (436, N'FOR', 2, N'WOL', 1, 2, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (437, N'EVE', 3, N'ASV', 2, 2, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (438, N'CRY', 2, N'BOU', 2, 2, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (439, N'CHE', 2, N'BRI', 1, 2, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (440, N'BUR', 0, N'BRN', 2, 2, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (441, N'ARS', 1, N'MNC', 0, 2, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (442, N'MNU', 1, N'LIV', 1, 2, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (443, N'NWC', 1, N'LEE', 2, 2, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (444, N'SUN', 1, N'FUL', 0, 2, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (445, N'TOT', 4, N'FOR', 1, 2, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (446, N'WHU', 3, N'EVE', 0, 2, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (447, N'WOL', 4, N'CRY', 0, 2, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (448, N'ASV', 1, N'CHE', 2, 2, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (449, N'BOU', 5, N'BUR', 1, 2, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (450, N'BRI', 2, N'BRN', 1, 2, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (451, N'LIV', 2, N'ARS', 2, 2, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (452, N'LEE', 2, N'MNC', 3, 2, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (453, N'FUL', 1, N'MNU', 0, 2, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (454, N'FOR', 3, N'NWC', 3, 2, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (455, N'EVE', 2, N'SUN', 2, 2, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (456, N'CRY', 3, N'TOT', 1, 2, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (457, N'CHE', 0, N'WHU', 1, 2, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (458, N'BUR', 0, N'WOL', 0, 2, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (459, N'BRN', 4, N'ASV', 2, 2, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (460, N'BRI', 2, N'BOU', 1, 2, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (461, N'ARS', 0, N'LEE', 1, 2, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (462, N'LIV', 1, N'FUL', 1, 2, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (463, N'MNC', 3, N'FOR', 0, 2, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (464, N'MNU', 1, N'EVE', 0, 2, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (465, N'NWC', 3, N'CRY', 1, 2, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (466, N'SUN', 0, N'CHE', 2, 2, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (467, N'TOT', 4, N'BUR', 0, 2, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (468, N'WHU', 4, N'BRN', 0, 2, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (469, N'WOL', 0, N'BRI', 1, 2, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (470, N'ASV', 1, N'BOU', 1, 2, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (471, N'FUL', 1, N'ARS', 1, 2, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (472, N'FOR', 1, N'LEE', 0, 2, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (473, N'EVE', 0, N'LIV', 0, 2, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (474, N'CRY', 0, N'MNC', 1, 2, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (475, N'CHE', 1, N'MNU', 1, 2, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (476, N'BUR', 1, N'NWC', 2, 2, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (477, N'BRN', 2, N'SUN', 0, 2, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (478, N'BRI', 2, N'TOT', 1, 2, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (479, N'BOU', 2, N'WHU', 1, 2, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (480, N'ASV', 1, N'WOL', 0, 2, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (481, N'ARS', 0, N'FOR', 0, 2, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (482, N'FUL', 1, N'EVE', 0, 2, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (483, N'LEE', 1, N'CRY', 1, 2, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (484, N'LIV', 1, N'CHE', 0, 2, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (485, N'MNC', 1, N'BUR', 1, 2, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (486, N'MNU', 1, N'BRN', 0, 2, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (487, N'NWC', 0, N'BRI', 1, 2, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (488, N'SUN', 0, N'BOU', 0, 2, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (489, N'TOT', 2, N'ASV', 1, 2, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (490, N'WHU', 2, N'WOL', 1, 2, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (491, N'EVE', 1, N'ARS', 4, 2, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (492, N'CRY', 1, N'FOR', 2, 2, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (493, N'CHE', 1, N'FUL', 1, 2, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (494, N'BUR', 1, N'LEE', 2, 2, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (495, N'BRN', 0, N'LIV', 1, 2, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (496, N'BRI', 2, N'MNC', 3, 2, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (497, N'BOU', 0, N'MNU', 4, 2, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (498, N'ASV', 0, N'NWC', 4, 2, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (499, N'WOL', 1, N'SUN', 1, 2, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (500, N'WHU', 4, N'TOT', 1, 2, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (501, N'ARS', 2, N'CRY', 0, 2, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (502, N'EVE', 0, N'CHE', 1, 2, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (503, N'FOR', 2, N'BUR', 0, 2, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (504, N'FUL', 4, N'BRN', 2, 2, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (505, N'LEE', 3, N'BRI', 3, 2, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (506, N'LIV', 1, N'BOU', 2, 2, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (507, N'MNC', 1, N'ASV', 0, 2, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (508, N'MNU', 2, N'WOL', 0, 2, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (509, N'NWC', 2, N'WHU', 1, 2, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (510, N'SUN', 0, N'TOT', 2, 2, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (511, N'CHE', 1, N'ARS', 2, 2, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (512, N'BUR', 3, N'CRY', 0, 2, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (513, N'BRN', 2, N'EVE', 1, 2, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (514, N'BRI', 3, N'FOR', 1, 2, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (515, N'BOU', 2, N'FUL', 2, 2, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (516, N'ASV', 4, N'LEE', 0, 2, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (517, N'WOL', 2, N'LIV', 1, 2, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (518, N'WHU', 3, N'MNC', 3, 2, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (519, N'TOT', 3, N'MNU', 2, 2, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (520, N'SUN', 2, N'NWC', 4, 2, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (521, N'ARS', 3, N'BUR', 0, 2, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (522, N'CHE', 1, N'BRN', 5, 2, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (523, N'CRY', 2, N'BRI', 1, 2, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (524, N'EVE', 0, N'BOU', 0, 2, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (525, N'FOR', 1, N'ASV', 1, 2, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (526, N'FUL', 0, N'WOL', 2, 2, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (527, N'LEE', 0, N'WHU', 0, 2, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (528, N'LIV', 0, N'TOT', 0, 2, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (529, N'MNC', 5, N'SUN', 0, 2, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (530, N'MNU', 1, N'NWC', 2, 2, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (531, N'BRN', 0, N'ARS', 5, 2, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (532, N'BRI', 0, N'BUR', 0, 2, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (533, N'BOU', 1, N'CHE', 2, 2, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (534, N'ASV', 1, N'CRY', 1, 2, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (535, N'WOL', 3, N'EVE', 3, 2, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (536, N'WHU', 3, N'FOR', 2, 2, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (537, N'TOT', 0, N'FUL', 2, 2, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (538, N'SUN', 0, N'LEE', 0, 2, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (539, N'NWC', 0, N'LIV', 3, 2, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (540, N'MNU', 1, N'MNC', 5, 2, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (541, N'ARS', 2, N'BRI', 0, 2, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (542, N'BRN', 3, N'BOU', 1, 2, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (543, N'BUR', 1, N'ASV', 1, 2, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (544, N'CHE', 2, N'WOL', 2, 2, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (545, N'CRY', 0, N'WHU', 0, 2, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (546, N'EVE', 2, N'TOT', 1, 2, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (547, N'FOR', 1, N'SUN', 3, 2, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (548, N'FUL', 1, N'NWC', 2, 2, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (549, N'LEE', 0, N'MNU', 3, 2, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (550, N'LIV', 1, N'MNC', 1, 2, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (551, N'BOU', 0, N'ARS', 2, 2, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (552, N'ASV', 1, N'BRI', 0, 2, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (553, N'WOL', 1, N'BRN', 1, 2, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (554, N'WHU', 0, N'BUR', 0, 2, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (555, N'TOT', 2, N'CHE', 0, 2, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (556, N'SUN', 2, N'CRY', 1, 2, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (557, N'NWC', 0, N'EVE', 0, 2, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (558, N'MNU', 2, N'FOR', 0, 2, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (559, N'MNC', 1, N'FUL', 1, 2, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (560, N'LIV', 2, N'LEE', 0, 2, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (561, N'ARS', 3, N'ASV', 1, 2, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (562, N'BOU', 0, N'WOL', 2, 2, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (563, N'BRI', 2, N'WHU', 0, 2, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (564, N'BRN', 2, N'TOT', 1, 2, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (565, N'BUR', 3, N'SUN', 0, 2, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (566, N'CHE', 1, N'NWC', 1, 2, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (567, N'CRY', 3, N'MNU', 2, 2, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (568, N'EVE', 1, N'MNC', 2, 2, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (569, N'FOR', 1, N'LIV', 2, 2, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (570, N'FUL', 2, N'LEE', 1, 2, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (571, N'WOL', 1, N'ARS', 2, 2, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (572, N'WHU', 2, N'ASV', 3, 2, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (573, N'TOT', 3, N'BOU', 2, 2, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (574, N'SUN', 0, N'BRI', 2, 2, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (575, N'NWC', 0, N'BRN', 1, 2, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (576, N'MNU', 3, N'BUR', 1, 2, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (577, N'MNC', 1, N'CHE', 1, 2, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (578, N'LIV', 2, N'CRY', 1, 2, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (579, N'LEE', 2, N'EVE', 1, 2, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (580, N'FUL', 2, N'FOR', 1, 2, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (581, N'ARS', 2, N'WHU', 3, 2, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (582, N'WOL', 0, N'TOT', 4, 2, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (583, N'ASV', 2, N'SUN', 1, 2, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (584, N'BOU', 1, N'NWC', 2, 2, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (585, N'BRI', 1, N'MNU', 1, 2, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (586, N'BRN', 0, N'MNC', 2, 2, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (587, N'BUR', 0, N'LIV', 2, 2, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (588, N'CHE', 1, N'LEE', 1, 2, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (589, N'CRY', 2, N'FUL', 1, 2, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (590, N'EVE', 0, N'FOR', 1, 2, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (591, N'TOT', 1, N'ARS', 4, 2, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (592, N'SUN', 3, N'WHU', 1, 2, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (593, N'NWC', 3, N'WOL', 3, 2, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (594, N'MNU', 1, N'ASV', 1, 2, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (595, N'MNC', 3, N'BOU', 0, 2, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (596, N'LIV', 0, N'BRI', 1, 2, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (597, N'LEE', 1, N'BRN', 1, 2, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (598, N'FUL', 2, N'BUR', 1, 2, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (599, N'FOR', 1, N'CHE', 1, 2, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (600, N'EVE', 0, N'CRY', 0, 2, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (601, N'ARS', 2, N'SUN', 1, 2, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (602, N'TOT', 1, N'NWC', 2, 2, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (603, N'WHU', 2, N'MNU', 2, 2, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (604, N'WOL', 0, N'MNC', 2, 2, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (605, N'ASV', 1, N'LIV', 2, 2, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (606, N'BOU', 2, N'LEE', 1, 2, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (607, N'BRI', 2, N'FUL', 1, 2, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (608, N'BRN', 2, N'FOR', 0, 2, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (609, N'BUR', 0, N'EVE', 2, 2, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (610, N'CHE', 4, N'CRY', 1, 2, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (611, N'NWC', 0, N'ARS', 1, 2, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (612, N'MNU', 4, N'SUN', 0, 2, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (613, N'MNC', 5, N'TOT', 1, 2, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (614, N'LIV', 3, N'WHU', 1, 2, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (615, N'LEE', 1, N'WOL', 1, 2, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (616, N'FUL', 1, N'ASV', 0, 2, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (617, N'FOR', 2, N'BOU', 3, 2, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (618, N'EVE', 3, N'BRI', 0, 2, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (619, N'CRY', 0, N'BRN', 0, 2, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (620, N'CHE', 1, N'BUR', 1, 2, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (621, N'ARS', 5, N'MNU', 0, 2, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (622, N'NWC', 2, N'MNC', 2, 2, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (623, N'SUN', 0, N'LIV', 1, 2, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (624, N'TOT', 3, N'LEE', 0, 2, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (625, N'WHU', 2, N'FUL', 3, 2, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (626, N'WOL', 0, N'FOR', 1, 2, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (627, N'ASV', 1, N'EVE', 1, 2, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (628, N'BOU', 0, N'CRY', 1, 2, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (629, N'BRI', 1, N'CHE', 3, 2, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (630, N'BRN', 1, N'BUR', 2, 2, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (631, N'MNC', 3, N'ARS', 0, 2, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (632, N'LIV', 1, N'MNU', 0, 2, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (633, N'LEE', 0, N'NWC', 1, 2, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (634, N'FUL', 2, N'SUN', 1, 2, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (635, N'FOR', 0, N'TOT', 1, 2, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (636, N'EVE', 3, N'WHU', 1, 2, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (637, N'CRY', 1, N'WOL', 0, 2, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (638, N'CHE', 1, N'ASV', 2, 2, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (639, N'BUR', 1, N'BOU', 2, 2, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (640, N'BRN', 4, N'BRI', 2, 2, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (641, N'ARS', 0, N'LIV', 2, 2, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (642, N'MNC', 2, N'LEE', 0, 2, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (643, N'MNU', 1, N'FUL', 1, 2, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (644, N'NWC', 2, N'FOR', 1, 2, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (645, N'SUN', 2, N'EVE', 0, 2, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (646, N'TOT', 0, N'CRY', 2, 2, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (647, N'WHU', 1, N'CHE', 0, 2, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (648, N'WOL', 0, N'BUR', 0, 2, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (649, N'ASV', 3, N'BRN', 1, 2, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (650, N'BOU', 2, N'BRI', 3, 2, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (651, N'LEE', 0, N'ARS', 3, 2, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (652, N'FUL', 1, N'LIV', 0, 2, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (653, N'FOR', 2, N'MNC', 2, 2, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (654, N'EVE', 0, N'MNU', 4, 2, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (655, N'CRY', 1, N'NWC', 1, 2, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (656, N'CHE', 4, N'SUN', 0, 2, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (657, N'BUR', 1, N'TOT', 1, 2, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (658, N'BRN', 1, N'WHU', 1, 2, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (659, N'BRI', 3, N'WOL', 1, 2, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (660, N'BOU', 2, N'ASV', 2, 2, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (661, N'ARS', 2, N'FUL', 2, 2, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (662, N'LEE', 3, N'FOR', 1, 2, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (663, N'LIV', 1, N'EVE', 1, 2, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (664, N'MNC', 3, N'CRY', 0, 2, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (665, N'MNU', 1, N'CHE', 4, 2, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (666, N'NWC', 2, N'BUR', 2, 2, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (667, N'SUN', 1, N'BRN', 2, 2, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (668, N'TOT', 1, N'BRI', 1, 2, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (669, N'WHU', 0, N'BOU', 1, 2, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (670, N'WOL', 0, N'ASV', 1, 2, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (671, N'FOR', 3, N'ARS', 2, 2, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (672, N'EVE', 2, N'FUL', 1, 2, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (673, N'CRY', 1, N'LEE', 4, 2, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (674, N'CHE', 4, N'LIV', 2, 2, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (675, N'BUR', 1, N'MNC', 0, 2, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (676, N'BRN', 3, N'MNU', 2, 2, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (677, N'BRI', 2, N'NWC', 2, 2, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (678, N'BOU', 1, N'SUN', 2, 2, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (679, N'ASV', 1, N'TOT', 1, 2, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (680, N'WOL', 1, N'WHU', 1, 2, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (681, N'ARS', 2, N'EVE', 0, 2, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (682, N'FOR', 1, N'CRY', 0, 2, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (683, N'FUL', 0, N'CHE', 1, 2, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (684, N'LEE', 3, N'BUR', 0, 2, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (685, N'LIV', 2, N'BRN', 2, 2, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (686, N'MNC', 4, N'BRI', 0, 2, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (687, N'MNU', 2, N'BOU', 2, 2, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (688, N'NWC', 1, N'ASV', 1, 2, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (689, N'SUN', 3, N'WOL', 0, 2, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (690, N'TOT', 2, N'WHU', 0, 2, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (691, N'CRY', 1, N'ARS', 0, 2, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (692, N'CHE', 1, N'EVE', 3, 2, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (693, N'BUR', 1, N'FOR', 1, 2, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (694, N'BRN', 0, N'FUL', 0, 2, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (695, N'BRI', 2, N'LEE', 3, 2, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (696, N'BOU', 1, N'LIV', 0, 2, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (697, N'ASV', 1, N'MNC', 0, 2, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (698, N'WOL', 0, N'MNU', 0, 2, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (699, N'WHU', 2, N'NWC', 2, 2, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (700, N'TOT', 1, N'SUN', 2, 2, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (701, N'ARS', 2, N'CHE', 2, 2, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (702, N'CRY', 1, N'BUR', 0, 2, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (703, N'EVE', 4, N'BRN', 1, 2, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (704, N'FOR', 1, N'BRI', 2, 2, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (705, N'FUL', 1, N'BOU', 0, 2, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (706, N'LEE', 1, N'ASV', 1, 2, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (707, N'LIV', 4, N'WOL', 0, 2, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (708, N'MNC', 2, N'WHU', 0, 2, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (709, N'MNU', 0, N'TOT', 0, 2, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (710, N'NWC', 3, N'SUN', 2, 2, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (711, N'BUR', 0, N'ARS', 3, 2, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (712, N'BRN', 0, N'CHE', 0, 2, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (713, N'BRI', 3, N'CRY', 0, 2, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (714, N'BOU', 1, N'EVE', 0, 2, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (715, N'ASV', 3, N'FOR', 1, 2, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (716, N'WOL', 1, N'FUL', 1, 2, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (717, N'WHU', 0, N'LEE', 1, 2, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (718, N'TOT', 2, N'LIV', 2, 2, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (719, N'SUN', 1, N'MNC', 3, 2, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (720, N'NWC', 5, N'MNU', 1, 2, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (721, N'ARS', 3, N'BRN', 1, 2, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (722, N'BUR', 2, N'BRI', 4, 2, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (723, N'CHE', 2, N'BOU', 4, 2, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (724, N'CRY', 2, N'ASV', 0, 2, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (725, N'EVE', 2, N'WOL', 2, 2, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (726, N'FOR', 1, N'WHU', 1, 2, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (727, N'FUL', 1, N'TOT', 0, 2, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (728, N'LEE', 3, N'SUN', 2, 2, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (729, N'LIV', 0, N'NWC', 0, 2, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (730, N'MNC', 0, N'MNU', 1, 2, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (731, N'BRI', 0, N'ARS', 2, 2, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (732, N'BOU', 1, N'BRN', 2, 2, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (733, N'ASV', 4, N'BUR', 2, 2, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (734, N'WOL', 3, N'CHE', 1, 2, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (735, N'WHU', 1, N'CRY', 2, 2, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (736, N'TOT', 2, N'EVE', 0, 2, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (737, N'SUN', 2, N'FOR', 1, 2, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (738, N'NWC', 1, N'FUL', 1, 2, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (739, N'MNU', 3, N'LEE', 0, 2, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (740, N'MNC', 2, N'LIV', 1, 2, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (741, N'ARS', 2, N'BOU', 2, 2, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (742, N'BRI', 1, N'ASV', 0, 2, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (743, N'BRN', 3, N'WOL', 3, 2, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (744, N'BUR', 2, N'WHU', 3, 2, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (745, N'CHE', 0, N'TOT', 0, 2, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (746, N'CRY', 2, N'SUN', 0, 2, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (747, N'EVE', 1, N'NWC', 0, 2, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (748, N'FOR', 2, N'MNU', 2, 2, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (749, N'FUL', 2, N'MNC', 2, 2, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (750, N'LEE', 2, N'LIV', 2, 2, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (751, N'ASV', 1, N'ARS', 1, 2, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (752, N'WOL', 3, N'BOU', 3, 2, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (753, N'WHU', 1, N'BRI', 1, 2, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (754, N'TOT', 4, N'BRN', 0, 2, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (755, N'SUN', 1, N'BUR', 2, 2, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (756, N'NWC', 3, N'CHE', 1, 2, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (757, N'MNU', 0, N'CRY', 0, 2, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (758, N'MNC', 0, N'EVE', 2, 2, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (759, N'LIV', 2, N'FOR', 1, 2, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (760, N'LEE', 0, N'FUL', 0, 2, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (761, N'ARS', 1, N'WOL', 0, 3, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (762, N'ASV', 2, N'WHU', 0, 3, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (763, N'BOU', 2, N'TOT', 3, 3, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (764, N'BRI', 1, N'SUN', 2, 3, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (765, N'BRN', 0, N'NWC', 1, 3, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (766, N'BUR', 0, N'MNU', 0, 3, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (767, N'CHE', 1, N'MNC', 2, 3, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (768, N'CRY', 0, N'LIV', 2, 3, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (769, N'EVE', 1, N'LEE', 1, 3, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (770, N'FOR', 0, N'FUL', 2, 3, 1)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (771, N'WHU', 1, N'ARS', 2, 3, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (772, N'TOT', 1, N'WOL', 1, 3, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (773, N'SUN', 2, N'ASV', 3, 3, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (774, N'NWC', 2, N'BOU', 2, 3, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (775, N'MNU', 4, N'BRI', 1, 3, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (776, N'MNC', 0, N'BRN', 0, 3, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (777, N'LIV', 3, N'BUR', 0, 3, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (778, N'LEE', 1, N'CHE', 4, 3, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (779, N'FUL', 0, N'CRY', 2, 3, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (780, N'FOR', 3, N'EVE', 0, 3, 2)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (781, N'ARS', 3, N'TOT', 1, 3, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (782, N'WHU', 2, N'SUN', 2, 3, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (783, N'WOL', 0, N'NWC', 2, 3, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (784, N'ASV', 0, N'MNU', 1, 3, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (785, N'BOU', 0, N'MNC', 1, 3, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (786, N'BRI', 0, N'LIV', 0, 3, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (787, N'BRN', 2, N'LEE', 1, 3, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (788, N'BUR', 0, N'FUL', 2, 3, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (789, N'CHE', 2, N'FOR', 1, 3, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (790, N'CRY', 2, N'EVE', 1, 3, 3)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (791, N'SUN', 2, N'ARS', 2, 3, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (792, N'NWC', 2, N'TOT', 2, 3, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (793, N'MNU', 0, N'WHU', 2, 3, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (794, N'MNC', 3, N'WOL', 0, 3, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (795, N'LIV', 2, N'ASV', 1, 3, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (796, N'LEE', 3, N'BOU', 1, 3, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (797, N'FUL', 3, N'BRI', 3, 3, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (798, N'FOR', 0, N'BRN', 1, 3, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (799, N'EVE', 1, N'BUR', 2, 3, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (800, N'CRY', 0, N'CHE', 0, 3, 4)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (801, N'ARS', 1, N'NWC', 1, 3, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (802, N'SUN', 0, N'MNU', 0, 3, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (803, N'TOT', 2, N'MNC', 4, 3, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (804, N'WHU', 2, N'LIV', 0, 3, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (805, N'WOL', 2, N'LEE', 2, 3, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (806, N'ASV', 2, N'FUL', 1, 3, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (807, N'BOU', 3, N'FOR', 1, 3, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (808, N'BRI', 1, N'EVE', 0, 3, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (809, N'BRN', 0, N'CRY', 1, 3, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (810, N'BUR', 1, N'CHE', 3, 3, 5)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (811, N'MNU', 2, N'ARS', 2, 3, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (812, N'MNC', 0, N'NWC', 0, 3, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (813, N'LIV', 2, N'SUN', 4, 3, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (814, N'LEE', 0, N'TOT', 5, 3, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (815, N'FUL', 1, N'WHU', 2, 3, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (816, N'FOR', 2, N'WOL', 2, 3, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (817, N'EVE', 1, N'ASV', 3, 3, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (818, N'CRY', 4, N'BOU', 0, 3, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (819, N'CHE', 2, N'BRI', 1, 3, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (820, N'BUR', 0, N'BRN', 2, 3, 6)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (821, N'ARS', 1, N'MNC', 1, 3, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (822, N'MNU', 1, N'LIV', 1, 3, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (823, N'NWC', 0, N'LEE', 0, 3, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (824, N'SUN', 3, N'FUL', 3, 3, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (825, N'TOT', 4, N'FOR', 1, 3, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (826, N'WHU', 3, N'EVE', 1, 3, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (827, N'WOL', 1, N'CRY', 1, 3, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (828, N'ASV', 3, N'CHE', 2, 3, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (829, N'BOU', 2, N'BUR', 2, 3, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (830, N'BRI', 2, N'BRN', 1, 3, 7)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (831, N'LIV', 2, N'ARS', 4, 3, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (832, N'LEE', 1, N'MNC', 1, 3, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (833, N'FUL', 1, N'MNU', 1, 3, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (834, N'FOR', 0, N'NWC', 3, 3, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (835, N'EVE', 4, N'SUN', 2, 3, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (836, N'CRY', 3, N'TOT', 1, 3, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (837, N'CHE', 4, N'WHU', 0, 3, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (838, N'BUR', 1, N'WOL', 1, 3, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (839, N'BRN', 0, N'ASV', 1, 3, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (840, N'BRI', 2, N'BOU', 1, 3, 8)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (841, N'ARS', 2, N'LEE', 0, 3, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (842, N'LIV', 1, N'FUL', 2, 3, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (843, N'MNC', 3, N'FOR', 1, 3, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (844, N'MNU', 1, N'EVE', 0, 3, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (845, N'NWC', 1, N'CRY', 0, 3, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (846, N'SUN', 0, N'CHE', 2, 3, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (847, N'TOT', 3, N'BUR', 0, 3, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (848, N'WHU', 1, N'BRN', 0, 3, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (849, N'WOL', 2, N'BRI', 1, 3, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (850, N'ASV', 3, N'BOU', 3, 3, 9)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (851, N'FUL', 2, N'ARS', 1, 3, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (852, N'FOR', 1, N'LEE', 0, 3, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (853, N'EVE', 0, N'LIV', 1, 3, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (854, N'CRY', 1, N'MNC', 3, 3, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (855, N'CHE', 2, N'MNU', 1, 3, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (856, N'BUR', 2, N'NWC', 2, 3, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (857, N'BRN', 2, N'SUN', 0, 3, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (858, N'BRI', 0, N'TOT', 1, 3, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (859, N'BOU', 2, N'WHU', 1, 3, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (860, N'ASV', 2, N'WOL', 1, 3, 10)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (861, N'ARS', 2, N'FOR', 0, 3, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (862, N'FUL', 4, N'EVE', 2, 3, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (863, N'LEE', 1, N'CRY', 1, 3, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (864, N'LIV', 1, N'CHE', 0, 3, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (865, N'MNC', 4, N'BUR', 0, 3, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (866, N'MNU', 5, N'BRN', 0, 3, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (867, N'NWC', 2, N'BRI', 1, 3, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (868, N'SUN', 0, N'BOU', 0, 3, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (869, N'TOT', 2, N'ASV', 0, 3, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (870, N'WHU', 0, N'WOL', 0, 3, 11)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (871, N'EVE', 1, N'ARS', 1, 3, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (872, N'CRY', 2, N'FOR', 0, 3, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (873, N'CHE', 1, N'FUL', 1, 3, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (874, N'BUR', 1, N'LEE', 2, 3, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (875, N'BRN', 0, N'LIV', 0, 3, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (876, N'BRI', 2, N'MNC', 3, 3, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (877, N'BOU', 0, N'MNU', 4, 3, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (878, N'ASV', 0, N'NWC', 4, 3, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (879, N'WOL', 3, N'SUN', 0, 3, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (880, N'WHU', 3, N'TOT', 0, 3, 12)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (881, N'ARS', 1, N'CRY', 3, 3, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (882, N'EVE', 2, N'CHE', 2, 3, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (883, N'FOR', 0, N'BUR', 2, 3, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (884, N'FUL', 4, N'BRN', 2, 3, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (885, N'LEE', 3, N'BRI', 3, 3, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (886, N'LIV', 2, N'BOU', 0, 3, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (887, N'MNC', 1, N'ASV', 0, 3, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (888, N'MNU', 0, N'WOL', 1, 3, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (889, N'NWC', 3, N'WHU', 2, 3, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (890, N'SUN', 2, N'TOT', 1, 3, 13)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (891, N'CHE', 1, N'ARS', 4, 3, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (892, N'BUR', 2, N'CRY', 1, 3, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (893, N'BRN', 2, N'EVE', 1, 3, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (894, N'BRI', 2, N'FOR', 2, 3, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (895, N'BOU', 2, N'FUL', 2, 3, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (896, N'ASV', 1, N'LEE', 1, 3, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (897, N'WOL', 2, N'LIV', 1, 3, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (898, N'WHU', 0, N'MNC', 1, 3, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (899, N'TOT', 1, N'MNU', 3, 3, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (900, N'SUN', 2, N'NWC', 4, 3, 14)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (901, N'ARS', 3, N'BUR', 0, 3, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (902, N'CHE', 1, N'BRN', 5, 3, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (903, N'CRY', 2, N'BRI', 1, 3, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (904, N'EVE', 0, N'BOU', 0, 3, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (905, N'FOR', 2, N'ASV', 0, 3, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (906, N'FUL', 0, N'WOL', 2, 3, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (907, N'LEE', 0, N'WHU', 2, 3, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (908, N'LIV', 0, N'TOT', 0, 3, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (909, N'MNC', 0, N'SUN', 0, 3, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (910, N'MNU', 0, N'NWC', 4, 3, 15)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (911, N'BRN', 0, N'ARS', 2, 3, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (912, N'BRI', 0, N'BUR', 0, 3, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (913, N'BOU', 1, N'CHE', 2, 3, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (914, N'ASV', 1, N'CRY', 1, 3, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (915, N'WOL', 3, N'EVE', 3, 3, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (916, N'WHU', 0, N'FOR', 2, 3, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (917, N'TOT', 1, N'FUL', 0, 3, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (918, N'SUN', 0, N'LEE', 2, 3, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (919, N'NWC', 1, N'LIV', 0, 3, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (920, N'MNU', 0, N'MNC', 2, 3, 16)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (921, N'ARS', 2, N'BRI', 0, 3, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (922, N'BRN', 3, N'BOU', 0, 3, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (923, N'BUR', 1, N'ASV', 1, 3, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (924, N'CHE', 2, N'WOL', 2, 3, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (925, N'CRY', 0, N'WHU', 0, 3, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (926, N'EVE', 1, N'TOT', 1, 3, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (927, N'FOR', 4, N'SUN', 1, 3, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (928, N'FUL', 1, N'NWC', 2, 3, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (929, N'LEE', 0, N'MNU', 3, 3, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (930, N'LIV', 1, N'MNC', 1, 3, 17)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (931, N'BOU', 0, N'ARS', 1, 3, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (932, N'ASV', 1, N'BRI', 0, 3, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (933, N'WOL', 1, N'BRN', 1, 3, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (934, N'WHU', 1, N'BUR', 0, 3, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (935, N'TOT', 0, N'CHE', 0, 3, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (936, N'SUN', 0, N'CRY', 1, 3, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (937, N'NWC', 1, N'EVE', 1, 3, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (938, N'MNU', 2, N'FOR', 0, 3, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (939, N'MNC', 1, N'FUL', 1, 3, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (940, N'LIV', 2, N'LEE', 0, 3, 18)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (941, N'ARS', 3, N'ASV', 1, 3, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (942, N'BOU', 2, N'WOL', 1, 3, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (943, N'BRI', 1, N'WHU', 0, 3, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (944, N'BRN', 0, N'TOT', 1, 3, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (945, N'BUR', 3, N'SUN', 0, 3, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (946, N'CHE', 1, N'NWC', 1, 3, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (947, N'CRY', 1, N'MNU', 2, 3, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (948, N'EVE', 0, N'MNC', 1, 3, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (949, N'FOR', 0, N'LIV', 2, 3, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (950, N'FUL', 2, N'LEE', 1, 3, 19)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (951, N'WOL', 1, N'ARS', 3, 3, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (952, N'WHU', 2, N'ASV', 3, 3, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (953, N'TOT', 1, N'BOU', 1, 3, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (954, N'SUN', 2, N'BRI', 2, 3, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (955, N'NWC', 1, N'BRN', 1, 3, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (956, N'MNU', 3, N'BUR', 1, 3, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (957, N'MNC', 1, N'CHE', 1, 3, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (958, N'LIV', 2, N'CRY', 1, 3, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (959, N'LEE', 0, N'EVE', 0, 3, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (960, N'FUL', 2, N'FOR', 1, 3, 20)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (961, N'ARS', 2, N'WHU', 3, 3, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (962, N'WOL', 0, N'TOT', 4, 3, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (963, N'ASV', 2, N'SUN', 1, 3, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (964, N'BOU', 2, N'NWC', 0, 3, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (965, N'BRI', 0, N'MNU', 1, 3, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (966, N'BRN', 0, N'MNC', 2, 3, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (967, N'BUR', 0, N'LIV', 2, 3, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (968, N'CHE', 1, N'LEE', 1, 3, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (969, N'CRY', 1, N'FUL', 2, 3, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (970, N'EVE', 1, N'FOR', 1, 3, 21)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (971, N'TOT', 0, N'ARS', 4, 3, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (972, N'SUN', 3, N'WHU', 2, 3, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (973, N'NWC', 1, N'WOL', 4, 3, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (974, N'MNU', 1, N'ASV', 1, 3, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (975, N'MNC', 3, N'BOU', 0, 3, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (976, N'LIV', 3, N'BRI', 0, 3, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (977, N'LEE', 0, N'BRN', 0, 3, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (978, N'FUL', 1, N'BUR', 0, 3, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (979, N'FOR', 1, N'CHE', 1, 3, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (980, N'EVE', 0, N'CRY', 0, 3, 22)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (981, N'ARS', 4, N'SUN', 0, 3, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (982, N'TOT', 1, N'NWC', 2, 3, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (983, N'WHU', 1, N'MNU', 1, 3, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (984, N'WOL', 0, N'MNC', 2, 3, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (985, N'ASV', 1, N'LIV', 0, 3, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (986, N'BOU', 2, N'LEE', 1, 3, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (987, N'BRI', 1, N'FUL', 2, 3, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (988, N'BRN', 2, N'FOR', 0, 3, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (989, N'BUR', 3, N'EVE', 1, 3, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (990, N'CHE', 3, N'CRY', 2, 3, 23)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (991, N'NWC', 0, N'ARS', 1, 3, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (992, N'MNU', 4, N'SUN', 0, 3, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (993, N'MNC', 6, N'TOT', 0, 3, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (994, N'LIV', 3, N'WHU', 1, 3, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (995, N'LEE', 3, N'WOL', 3, 3, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (996, N'FUL', 1, N'ASV', 0, 3, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (997, N'FOR', 0, N'BOU', 0, 3, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (998, N'EVE', 2, N'BRI', 0, 3, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (999, N'CRY', 5, N'BRN', 1, 3, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1000, N'CHE', 2, N'BUR', 1, 3, 24)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1001, N'ARS', 5, N'MNU', 0, 3, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1002, N'NWC', 2, N'MNC', 2, 3, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1003, N'SUN', 1, N'LIV', 0, 3, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1004, N'TOT', 2, N'LEE', 0, 3, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1005, N'WHU', 1, N'FUL', 2, 3, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1006, N'WOL', 0, N'FOR', 2, 3, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1007, N'ASV', 2, N'EVE', 2, 3, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1008, N'BOU', 1, N'CRY', 0, 3, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1009, N'BRI', 1, N'CHE', 3, 3, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1010, N'BRN', 2, N'BUR', 1, 3, 25)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1011, N'MNC', 2, N'ARS', 4, 3, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1012, N'LIV', 1, N'MNU', 0, 3, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1013, N'LEE', 0, N'NWC', 0, 3, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1014, N'FUL', 2, N'SUN', 1, 3, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1015, N'FOR', 3, N'TOT', 0, 3, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1016, N'EVE', 3, N'WHU', 1, 3, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1017, N'CRY', 4, N'WOL', 1, 3, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1018, N'CHE', 0, N'ASV', 2, 3, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1019, N'BUR', 1, N'BOU', 2, 3, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1020, N'BRN', 4, N'BRI', 2, 3, 26)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1021, N'ARS', 4, N'LIV', 2, 3, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1022, N'MNC', 2, N'LEE', 2, 3, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1023, N'MNU', 1, N'FUL', 1, 3, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1024, N'NWC', 1, N'FOR', 0, 3, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1025, N'SUN', 0, N'EVE', 1, 3, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1026, N'TOT', 0, N'CRY', 2, 3, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1027, N'WHU', 3, N'CHE', 0, 3, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1028, N'WOL', 1, N'BUR', 1, 3, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1029, N'ASV', 3, N'BRN', 1, 3, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1030, N'BOU', 0, N'BRI', 2, 3, 27)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1031, N'LEE', 0, N'ARS', 3, 3, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1032, N'FUL', 1, N'LIV', 2, 3, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1033, N'FOR', 2, N'MNC', 2, 3, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1034, N'EVE', 1, N'MNU', 4, 3, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1035, N'CRY', 1, N'NWC', 1, 3, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1036, N'CHE', 1, N'SUN', 2, 3, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1037, N'BUR', 1, N'TOT', 1, 3, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1038, N'BRN', 0, N'WHU', 0, 3, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1039, N'BRI', 0, N'WOL', 0, 3, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1040, N'BOU', 4, N'ASV', 0, 3, 28)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1041, N'ARS', 2, N'FUL', 2, 3, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1042, N'LEE', 1, N'FOR', 1, 3, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1043, N'LIV', 1, N'EVE', 3, 3, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1044, N'MNC', 2, N'CRY', 1, 3, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1045, N'MNU', 1, N'CHE', 3, 3, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1046, N'NWC', 1, N'BUR', 1, 3, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1047, N'SUN', 0, N'BRN', 2, 3, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1048, N'TOT', 1, N'BRI', 1, 3, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1049, N'WHU', 1, N'BOU', 1, 3, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1050, N'WOL', 3, N'ASV', 3, 3, 29)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1051, N'FOR', 1, N'ARS', 4, 3, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1052, N'EVE', 2, N'FUL', 1, 3, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1053, N'CRY', 0, N'LEE', 1, 3, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1054, N'CHE', 2, N'LIV', 1, 3, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1055, N'BUR', 1, N'MNC', 4, 3, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1056, N'BRN', 0, N'MNU', 2, 3, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1057, N'BRI', 2, N'NWC', 1, 3, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1058, N'BOU', 0, N'SUN', 0, 3, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1059, N'ASV', 1, N'TOT', 1, 3, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1060, N'WOL', 3, N'WHU', 1, 3, 30)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1061, N'ARS', 3, N'EVE', 1, 3, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1062, N'FOR', 0, N'CRY', 2, 3, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1063, N'FUL', 1, N'CHE', 0, 3, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1064, N'LEE', 2, N'BUR', 1, 3, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1065, N'LIV', 0, N'BRN', 0, 3, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1066, N'MNC', 4, N'BRI', 0, 3, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1067, N'MNU', 4, N'BOU', 0, 3, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1068, N'NWC', 2, N'ASV', 2, 3, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1069, N'SUN', 0, N'WOL', 2, 3, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1070, N'TOT', 2, N'WHU', 1, 3, 31)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1071, N'CRY', 0, N'ARS', 2, 3, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1072, N'CHE', 1, N'EVE', 1, 3, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1073, N'BUR', 1, N'FOR', 1, 3, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1074, N'BRN', 2, N'FUL', 3, 3, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1075, N'BRI', 2, N'LEE', 1, 3, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1076, N'BOU', 0, N'LIV', 3, 3, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1077, N'ASV', 0, N'MNC', 2, 3, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1078, N'WOL', 0, N'MNU', 0, 3, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1079, N'WHU', 0, N'NWC', 0, 3, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1080, N'TOT', 1, N'SUN', 2, 3, 32)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1081, N'ARS', 0, N'CHE', 0, 3, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1082, N'CRY', 1, N'BUR', 0, 3, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1083, N'EVE', 1, N'BRN', 0, 3, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1084, N'FOR', 2, N'BRI', 3, 3, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1085, N'FUL', 1, N'BOU', 0, 3, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1086, N'LEE', 1, N'ASV', 1, 3, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1087, N'LIV', 3, N'WOL', 0, 3, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1088, N'MNC', 2, N'WHU', 0, 3, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1089, N'MNU', 0, N'TOT', 2, 3, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1090, N'NWC', 3, N'SUN', 1, 3, 33)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1091, N'BUR', 1, N'ARS', 2, 3, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1092, N'BRN', 0, N'CHE', 0, 3, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1093, N'BRI', 3, N'CRY', 0, 3, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1094, N'BOU', 0, N'EVE', 1, 3, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1095, N'ASV', 4, N'FOR', 2, 3, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1096, N'WOL', 1, N'FUL', 1, 3, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1097, N'WHU', 0, N'LEE', 0, 3, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1098, N'TOT', 1, N'LIV', 0, 3, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1099, N'SUN', 1, N'MNC', 3, 3, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1100, N'NWC', 1, N'MNU', 3, 3, 34)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1101, N'ARS', 5, N'BRN', 1, 3, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1102, N'BUR', 2, N'BRI', 1, 3, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1103, N'CHE', 2, N'BOU', 1, 3, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1104, N'CRY', 1, N'ASV', 0, 3, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1105, N'EVE', 1, N'WOL', 2, 3, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1106, N'FOR', 1, N'WHU', 1, 3, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1107, N'FUL', 1, N'TOT', 0, 3, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1108, N'LEE', 2, N'SUN', 0, 3, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1109, N'LIV', 2, N'NWC', 1, 3, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1110, N'MNC', 1, N'MNU', 1, 3, 35)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1111, N'BRI', 0, N'ARS', 2, 3, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1112, N'BOU', 1, N'BRN', 2, 3, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1113, N'ASV', 3, N'BUR', 0, 3, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1114, N'WOL', 1, N'CHE', 1, 3, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1115, N'WHU', 3, N'CRY', 1, 3, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1116, N'TOT', 0, N'EVE', 0, 3, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1117, N'SUN', 1, N'FOR', 2, 3, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1118, N'NWC', 1, N'FUL', 1, 3, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1119, N'MNU', 2, N'LEE', 2, 3, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1120, N'MNC', 2, N'LIV', 1, 3, 36)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1121, N'ARS', 3, N'BOU', 1, 3, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1122, N'BRI', 2, N'ASV', 1, 3, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1123, N'BRN', 2, N'WOL', 0, 3, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1124, N'BUR', 0, N'WHU', 0, 3, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1125, N'CHE', 0, N'TOT', 0, 3, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1126, N'CRY', 2, N'SUN', 0, 3, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1127, N'EVE', 2, N'NWC', 1, 3, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1128, N'FOR', 2, N'MNU', 2, 3, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1129, N'FUL', 0, N'MNC', 2, 3, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1130, N'LEE', 2, N'LIV', 2, 3, 37)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1131, N'ASV', 0, N'ARS', 3, 3, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1132, N'WOL', 0, N'BOU', 0, 3, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1133, N'WHU', 1, N'BRI', 1, 3, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1134, N'TOT', 3, N'BRN', 1, 3, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1135, N'SUN', 1, N'BUR', 2, 3, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1136, N'NWC', 0, N'CHE', 0, 3, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1137, N'MNU', 0, N'CRY', 3, 3, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1138, N'MNC', 5, N'EVE', 0, 3, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1139, N'LIV', 4, N'FOR', 1, 3, 38)
GO
INSERT [dbo].[Fixtures] ([FixtureId], [HomeTeamCode], [HomeScore], [AwayTeamCode], [AwayScore], [SeasonNumber], [Matchday]) VALUES (1140, N'LEE', 0, N'FUL', 0, 3, 38)
GO
SET IDENTITY_INSERT [dbo].[Fixtures] OFF
GO
SET IDENTITY_INSERT [dbo].[HistoricalResults] ON 
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1, N'BOU', N'TOT', 1, 2, 1, 1)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (2, N'BUR', N'EVE', 0, 0, 1, 1)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (3, N'WHU', N'FUL', 1, 2, 1, 1)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (4, N'LEE', N'BRI', 1, 2, 1, 1)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (5, N'SUN', N'ASV', 0, 1, 1, 1)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (6, N'NWC', N'LIV', 0, 2, 1, 1)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (7, N'FOR', N'BRN', 0, 1, 1, 1)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (8, N'CHE', N'CRY', 4, 1, 1, 1)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (9, N'ARS', N'MNU', 2, 0, 1, 1)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (10, N'MNC', N'WOL', 3, 0, 1, 1)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (11, N'FOR', N'ARS', 1, 4, 1, 2)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (12, N'BRN', N'EVE', 3, 0, 1, 2)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (13, N'TOT', N'MNC', 1, 2, 1, 2)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (14, N'FUL', N'NWC', 2, 1, 1, 2)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (15, N'MNU', N'WHU', 2, 0, 1, 2)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (16, N'BRI', N'BUR', 2, 1, 1, 2)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (17, N'ASV', N'LEE', 4, 0, 1, 2)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (18, N'LIV', N'CHE', 1, 0, 1, 2)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (19, N'CRY', N'BOU', 4, 0, 1, 2)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (20, N'WOL', N'SUN', 1, 0, 1, 2)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (21, N'LEE', N'WOL', 3, 3, 1, 3)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (22, N'MNC', N'CRY', 0, 0, 1, 3)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (23, N'SUN', N'TOT', 0, 2, 1, 3)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (24, N'EVE', N'BRI', 3, 1, 1, 3)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (25, N'CHE', N'FUL', 1, 1, 1, 3)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (26, N'WHU', N'FOR', 1, 1, 1, 3)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (27, N'BUR', N'ASV', 4, 2, 1, 3)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (28, N'BOU', N'LIV', 1, 4, 1, 3)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (29, N'ARS', N'BRN', 5, 1, 1, 3)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (30, N'NWC', N'MNU', 1, 3, 1, 3)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (31, N'CRY', N'SUN', 0, 1, 1, 4)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (32, N'ARS', N'WHU', 3, 2, 1, 4)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (33, N'FUL', N'BOU', 1, 4, 1, 4)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (34, N'ASV', N'EVE', 1, 1, 1, 4)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (35, N'TOT', N'LEE', 1, 1, 1, 4)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (36, N'FOR', N'NWC', 0, 1, 1, 4)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (37, N'BRN', N'BRI', 0, 1, 1, 4)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (38, N'MNU', N'CHE', 1, 1, 1, 4)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (39, N'LIV', N'MNC', 2, 4, 1, 4)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (40, N'WOL', N'BUR', 1, 1, 1, 4)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (41, N'BRI', N'ASV', 2, 1, 1, 5)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (42, N'NWC', N'ARS', 1, 4, 1, 5)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (43, N'LEE', N'CRY', 3, 0, 1, 5)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (44, N'CHE', N'FOR', 2, 1, 1, 5)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (45, N'MNC', N'FUL', 2, 1, 1, 5)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (46, N'EVE', N'WOL', 2, 2, 1, 5)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (47, N'SUN', N'LIV', 0, 1, 1, 5)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (48, N'WHU', N'BRN', 1, 0, 1, 5)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (49, N'BUR', N'TOT', 1, 1, 1, 5)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (50, N'BOU', N'MNU', 0, 4, 1, 5)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (51, N'LIV', N'LEE', 2, 0, 1, 6)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (52, N'WHU', N'NWC', 0, 0, 1, 6)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (53, N'WOL', N'BRI', 0, 3, 1, 6)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (54, N'ARS', N'CHE', 0, 0, 1, 6)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (55, N'CRY', N'BUR', 1, 0, 1, 6)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (56, N'BRN', N'ASV', 4, 2, 1, 6)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (57, N'FOR', N'BOU', 2, 3, 1, 6)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (58, N'TOT', N'EVE', 1, 1, 1, 6)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (59, N'FUL', N'SUN', 0, 1, 1, 6)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (60, N'MNU', N'MNC', 0, 2, 1, 6)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (61, N'EVE', N'CRY', 0, 0, 1, 7)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (62, N'CHE', N'WHU', 4, 0, 1, 7)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (63, N'BRI', N'TOT', 0, 1, 1, 7)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (64, N'BUR', N'LIV', 0, 1, 1, 7)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (65, N'ASV', N'WOL', 0, 0, 1, 7)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (66, N'BOU', N'ARS', 0, 2, 1, 7)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (67, N'MNC', N'FOR', 3, 0, 1, 7)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (68, N'SUN', N'MNU', 1, 1, 1, 7)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (69, N'LEE', N'FUL', 2, 2, 1, 7)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (70, N'NWC', N'BRN', 0, 1, 1, 7)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (71, N'MNU', N'LEE', 3, 0, 1, 8)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (72, N'ARS', N'MNC', 1, 0, 1, 8)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (73, N'LIV', N'EVE', 1, 0, 1, 8)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (74, N'FOR', N'SUN', 4, 1, 1, 8)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (75, N'WHU', N'BOU', 1, 1, 1, 8)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (76, N'BRN', N'WOL', 2, 0, 1, 8)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (77, N'CRY', N'BRI', 2, 0, 1, 8)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (78, N'FUL', N'BUR', 1, 0, 1, 8)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (79, N'NWC', N'CHE', 2, 1, 1, 8)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (80, N'TOT', N'ASV', 2, 0, 1, 8)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (81, N'LEE', N'FOR', 1, 0, 1, 9)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (82, N'ASV', N'CRY', 3, 3, 1, 9)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (83, N'BRI', N'LIV', 0, 0, 1, 9)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (84, N'BUR', N'MNU', 0, 0, 1, 9)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (85, N'SUN', N'ARS', 2, 2, 1, 9)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (86, N'BOU', N'NWC', 2, 0, 1, 9)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (87, N'CHE', N'BRN', 3, 1, 1, 9)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (88, N'EVE', N'FUL', 2, 1, 1, 9)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (89, N'MNC', N'WHU', 2, 0, 1, 9)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (90, N'WOL', N'TOT', 0, 2, 1, 9)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (91, N'CHE', N'BOU', 2, 4, 1, 10)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (92, N'CRY', N'WOL', 1, 0, 1, 10)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (93, N'NWC', N'MNC', 2, 2, 1, 10)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (94, N'FUL', N'BRI', 2, 4, 1, 10)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (95, N'WHU', N'SUN', 2, 2, 1, 10)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (96, N'LIV', N'ASV', 0, 3, 1, 10)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (97, N'BRN', N'TOT', 0, 1, 1, 10)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (98, N'FOR', N'BUR', 2, 0, 1, 10)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (99, N'ARS', N'LEE', 3, 1, 1, 10)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (100, N'MNU', N'EVE', 1, 0, 1, 10)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (101, N'BUR', N'ARS', 0, 3, 1, 11)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (102, N'WOL', N'LIV', 2, 1, 1, 11)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (103, N'BOU', N'BRN', 2, 2, 1, 11)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (104, N'TOT', N'CRY', 3, 1, 1, 11)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (105, N'MNC', N'CHE', 1, 1, 1, 11)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (106, N'LEE', N'WHU', 0, 0, 1, 11)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (107, N'ASV', N'FUL', 2, 1, 1, 11)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (108, N'SUN', N'NWC', 2, 1, 1, 11)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (109, N'BRI', N'MNU', 1, 1, 1, 11)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (110, N'EVE', N'FOR', 1, 1, 1, 11)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (111, N'NWC', N'LEE', 0, 0, 1, 12)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (112, N'MNU', N'ASV', 1, 1, 1, 12)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (113, N'ARS', N'EVE', 2, 0, 1, 12)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (114, N'LIV', N'TOT', 0, 0, 1, 12)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (115, N'FUL', N'WOL', 1, 2, 1, 12)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (116, N'BRN', N'CRY', 2, 2, 1, 12)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (117, N'BOU', N'MNC', 0, 1, 1, 12)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (118, N'CHE', N'SUN', 4, 0, 1, 12)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (119, N'WHU', N'BUR', 1, 0, 1, 12)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (120, N'FOR', N'BRI', 0, 0, 1, 12)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (121, N'WOL', N'MNU', 0, 0, 1, 13)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (122, N'BUR', N'NWC', 1, 2, 1, 13)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (123, N'ASV', N'FOR', 4, 2, 1, 13)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (124, N'SUN', N'BOU', 2, 0, 1, 13)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (125, N'MNC', N'BRN', 0, 0, 1, 13)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (126, N'EVE', N'WHU', 1, 0, 1, 13)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (127, N'LEE', N'CHE', 1, 4, 1, 13)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (128, N'BRI', N'ARS', 2, 1, 1, 13)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (129, N'CRY', N'LIV', 1, 2, 1, 13)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (130, N'TOT', N'FUL', 1, 0, 1, 13)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (131, N'FUL', N'CRY', 3, 1, 1, 14)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (132, N'MNU', N'TOT', 0, 2, 1, 14)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (133, N'CHE', N'BUR', 3, 2, 1, 14)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (134, N'BOU', N'LEE', 2, 1, 1, 14)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (135, N'MNC', N'SUN', 0, 0, 1, 14)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (136, N'ARS', N'ASV', 3, 1, 1, 14)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (137, N'FOR', N'WOL', 1, 1, 1, 14)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (138, N'NWC', N'EVE', 1, 1, 1, 14)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (139, N'BRN', N'LIV', 0, 1, 1, 14)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (140, N'WHU', N'BRI', 0, 0, 1, 14)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (141, N'SUN', N'BRN', 0, 2, 1, 15)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (142, N'LIV', N'FUL', 1, 0, 1, 15)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (143, N'ASV', N'WHU', 2, 1, 1, 15)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (144, N'WOL', N'ARS', 0, 2, 1, 15)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (145, N'TOT', N'FOR', 2, 2, 1, 15)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (146, N'BUR', N'BOU', 1, 1, 1, 15)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (147, N'EVE', N'CHE', 0, 1, 1, 15)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (148, N'LEE', N'MNC', 2, 3, 1, 15)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (149, N'CRY', N'MNU', 1, 2, 1, 15)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (150, N'BRI', N'NWC', 2, 1, 1, 15)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (151, N'BRN', N'FUL', 2, 3, 1, 16)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (152, N'SUN', N'LEE', 0, 0, 1, 16)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (153, N'MNC', N'BUR', 1, 1, 1, 16)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (154, N'NWC', N'ASV', 2, 2, 1, 16)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (155, N'MNU', N'LIV', 1, 1, 1, 16)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (156, N'FOR', N'CRY', 0, 2, 1, 16)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (157, N'CHE', N'BRI', 2, 1, 1, 16)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (158, N'BOU', N'EVE', 1, 0, 1, 16)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (159, N'WHU', N'WOL', 2, 0, 1, 16)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (160, N'ARS', N'TOT', 1, 0, 1, 16)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (161, N'LIV', N'FOR', 2, 1, 1, 17)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (162, N'BUR', N'SUN', 3, 0, 1, 17)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (163, N'ASV', N'CHE', 1, 2, 1, 17)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (164, N'BRI', N'BOU', 3, 0, 1, 17)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (165, N'TOT', N'WHU', 2, 0, 1, 17)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (166, N'EVE', N'MNC', 0, 1, 1, 17)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (167, N'FUL', N'MNU', 0, 1, 1, 17)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (168, N'LEE', N'BRN', 4, 1, 1, 17)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (169, N'WOL', N'NWC', 0, 2, 1, 17)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (170, N'CRY', N'ARS', 1, 0, 1, 17)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (171, N'BOU', N'ASV', 2, 1, 1, 18)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (172, N'NWC', N'TOT', 4, 1, 1, 18)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (173, N'SUN', N'EVE', 2, 1, 1, 18)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (174, N'LEE', N'BUR', 1, 0, 1, 18)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (175, N'MNC', N'BRI', 4, 1, 1, 18)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (176, N'WHU', N'CRY', 3, 1, 1, 18)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (177, N'CHE', N'WOL', 0, 2, 1, 18)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (178, N'BRN', N'MNU', 0, 2, 1, 18)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (179, N'ARS', N'LIV', 1, 2, 1, 18)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (180, N'FOR', N'FUL', 4, 0, 1, 18)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (181, N'BUR', N'BRN', 0, 0, 1, 19)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (182, N'LIV', N'WHU', 3, 1, 1, 19)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (183, N'MNU', N'FOR', 4, 0, 1, 19)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (184, N'FUL', N'ARS', 1, 5, 1, 19)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (185, N'BRI', N'SUN', 0, 1, 1, 19)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (186, N'CRY', N'NWC', 1, 1, 1, 19)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (187, N'WOL', N'BOU', 3, 3, 1, 19)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (188, N'EVE', N'LEE', 2, 1, 1, 19)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (189, N'TOT', N'CHE', 0, 0, 1, 19)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (190, N'ASV', N'MNC', 1, 0, 1, 19)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (191, N'LIV', N'NWC', 0, 0, 1, 20)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (192, N'ASV', N'SUN', 1, 0, 1, 20)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (193, N'BRI', N'LEE', 2, 1, 1, 20)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (194, N'WOL', N'MNC', 1, 1, 1, 20)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (195, N'TOT', N'BOU', 1, 1, 1, 20)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (196, N'FUL', N'WHU', 1, 2, 1, 20)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (197, N'MNU', N'ARS', 3, 2, 1, 20)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (198, N'CRY', N'CHE', 0, 0, 1, 20)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (199, N'EVE', N'BUR', 1, 2, 1, 20)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (200, N'BRN', N'FOR', 3, 1, 1, 20)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (201, N'LEE', N'ASV', 1, 1, 1, 21)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (202, N'EVE', N'BRN', 0, 0, 1, 21)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (203, N'BUR', N'BRI', 1, 3, 1, 21)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (204, N'BOU', N'CRY', 1, 0, 1, 21)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (205, N'SUN', N'WOL', 0, 2, 1, 21)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (206, N'ARS', N'FOR', 2, 0, 1, 21)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (207, N'NWC', N'FUL', 3, 2, 1, 21)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (208, N'MNC', N'TOT', 6, 0, 1, 21)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (209, N'CHE', N'LIV', 1, 1, 1, 21)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (210, N'WHU', N'MNU', 2, 2, 1, 21)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (211, N'CRY', N'MNC', 2, 1, 1, 22)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (212, N'MNU', N'NWC', 1, 1, 1, 22)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (213, N'BRN', N'ARS', 0, 2, 1, 22)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (214, N'BRI', N'EVE', 1, 0, 1, 22)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (215, N'LIV', N'BOU', 1, 2, 1, 22)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (216, N'ASV', N'BUR', 3, 0, 1, 22)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (217, N'TOT', N'SUN', 1, 2, 1, 22)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (218, N'WOL', N'LEE', 1, 3, 1, 22)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (219, N'FOR', N'WHU', 1, 2, 1, 22)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (220, N'FUL', N'CHE', 1, 0, 1, 22)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (221, N'CHE', N'MNU', 0, 2, 1, 23)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (222, N'LEE', N'TOT', 0, 5, 1, 23)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (223, N'NWC', N'FOR', 1, 0, 1, 23)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (224, N'SUN', N'CRY', 0, 1, 1, 23)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (225, N'BRI', N'BRN', 2, 1, 1, 23)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (226, N'MNC', N'LIV', 2, 3, 1, 23)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (227, N'EVE', N'ASV', 2, 1, 1, 23)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (228, N'WHU', N'ARS', 3, 1, 1, 23)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (229, N'BOU', N'FUL', 1, 1, 1, 23)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (230, N'BUR', N'WOL', 1, 1, 1, 23)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (231, N'ASV', N'BRI', 1, 0, 1, 24)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (232, N'LIV', N'SUN', 6, 0, 1, 24)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (233, N'CRY', N'LEE', 1, 2, 1, 24)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (234, N'ARS', N'NWC', 3, 3, 1, 24)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (235, N'TOT', N'BUR', 4, 0, 1, 24)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (236, N'FUL', N'MNC', 0, 2, 1, 24)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (237, N'MNU', N'BOU', 6, 0, 1, 24)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (238, N'BRN', N'WHU', 0, 0, 1, 24)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (239, N'FOR', N'CHE', 1, 1, 1, 24)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (240, N'WOL', N'EVE', 4, 1, 1, 24)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (241, N'BRI', N'WOL', 0, 0, 1, 25)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (242, N'CHE', N'ARS', 2, 1, 1, 25)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (243, N'ASV', N'BRN', 0, 0, 1, 25)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (244, N'LEE', N'LIV', 2, 2, 1, 25)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (245, N'MNC', N'MNU', 1, 1, 1, 25)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (246, N'EVE', N'TOT', 1, 1, 1, 25)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (247, N'BOU', N'FOR', 3, 1, 1, 25)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (248, N'NWC', N'WHU', 1, 1, 1, 25)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (249, N'SUN', N'FUL', 3, 3, 1, 25)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (250, N'BUR', N'CRY', 2, 1, 1, 25)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (251, N'LIV', N'BUR', 1, 1, 1, 26)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (252, N'FUL', N'LEE', 2, 1, 1, 26)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (253, N'MNU', N'SUN', 4, 0, 1, 26)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (254, N'BRN', N'NWC', 1, 2, 1, 26)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (255, N'WOL', N'ASV', 0, 1, 1, 26)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (256, N'FOR', N'MNC', 1, 1, 1, 26)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (257, N'ARS', N'BOU', 2, 0, 1, 26)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (258, N'CRY', N'EVE', 2, 1, 1, 26)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (259, N'TOT', N'BRI', 0, 2, 1, 26)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (260, N'WHU', N'CHE', 3, 0, 1, 26)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (261, N'CHE', N'NWC', 0, 2, 1, 27)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (262, N'BUR', N'FUL', 1, 2, 1, 27)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (263, N'LEE', N'MNU', 3, 2, 1, 27)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (264, N'BRI', N'CRY', 1, 1, 1, 27)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (265, N'SUN', N'FOR', 0, 1, 1, 27)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (266, N'MNC', N'ARS', 2, 4, 1, 27)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (267, N'EVE', N'LIV', 0, 1, 1, 27)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (268, N'WOL', N'BRN', 2, 0, 1, 27)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (269, N'BOU', N'WHU', 3, 3, 1, 27)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (270, N'ASV', N'TOT', 4, 1, 1, 27)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (271, N'NWC', N'BOU', 0, 0, 1, 28)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (272, N'FUL', N'EVE', 1, 0, 1, 28)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (273, N'ARS', N'SUN', 2, 1, 1, 28)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (274, N'FOR', N'LEE', 1, 0, 1, 28)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (275, N'BRN', N'CHE', 1, 4, 1, 28)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (276, N'TOT', N'WOL', 1, 1, 1, 28)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (277, N'MNU', N'BUR', 0, 0, 1, 28)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (278, N'LIV', N'BRI', 0, 1, 1, 28)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (279, N'WHU', N'MNC', 0, 1, 1, 28)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (280, N'CRY', N'ASV', 1, 0, 1, 28)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (281, N'WOL', N'CRY', 4, 0, 1, 29)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (282, N'BUR', N'FOR', 1, 1, 1, 29)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (283, N'BOU', N'CHE', 2, 1, 1, 29)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (284, N'TOT', N'BRN', 4, 0, 1, 29)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (285, N'LEE', N'ARS', 0, 3, 1, 29)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (286, N'ASV', N'LIV', 1, 0, 1, 29)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (287, N'SUN', N'WHU', 3, 1, 1, 29)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (288, N'EVE', N'MNU', 0, 4, 1, 29)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (289, N'MNC', N'NWC', 0, 0, 1, 29)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (290, N'BRI', N'FUL', 1, 2, 1, 29)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (291, N'NWC', N'SUN', 3, 1, 1, 30)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (292, N'MNU', N'BRI', 2, 3, 1, 30)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (293, N'WHU', N'LEE', 0, 0, 1, 30)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (294, N'LIV', N'WOL', 4, 0, 1, 30)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (295, N'CHE', N'MNC', 0, 0, 1, 30)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (296, N'BRN', N'BOU', 3, 0, 1, 30)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (297, N'FOR', N'EVE', 1, 2, 1, 30)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (298, N'CRY', N'TOT', 3, 1, 1, 30)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (299, N'ARS', N'BUR', 3, 0, 1, 30)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (300, N'FUL', N'ASV', 1, 0, 1, 30)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (301, N'LEE', N'NWC', 0, 0, 1, 31)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (302, N'MNC', N'BOU', 1, 1, 1, 31)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (303, N'BRI', N'FOR', 3, 1, 1, 31)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (304, N'BUR', N'WHU', 0, 0, 1, 31)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (305, N'SUN', N'CHE', 3, 2, 1, 31)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (306, N'TOT', N'LIV', 2, 2, 1, 31)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (307, N'WOL', N'FUL', 0, 1, 1, 31)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (308, N'ASV', N'MNU', 1, 4, 1, 31)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (309, N'CRY', N'BRN', 1, 0, 1, 31)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (310, N'EVE', N'ARS', 1, 1, 1, 31)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (311, N'LIV', N'CRY', 1, 0, 1, 32)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (312, N'BOU', N'SUN', 1, 2, 1, 32)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (313, N'FOR', N'ASV', 2, 0, 1, 32)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (314, N'MNU', N'WOL', 0, 1, 1, 32)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (315, N'CHE', N'LEE', 2, 0, 1, 32)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (316, N'BRN', N'MNC', 0, 2, 1, 32)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (317, N'WHU', N'EVE', 3, 1, 1, 32)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (318, N'FUL', N'TOT', 3, 1, 1, 32)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (319, N'NWC', N'BUR', 1, 1, 1, 32)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (320, N'ARS', N'BRI', 2, 0, 1, 32)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (321, N'TOT', N'MNU', 2, 1, 1, 33)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (322, N'LEE', N'BOU', 1, 0, 1, 33)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (323, N'SUN', N'MNC', 0, 2, 1, 33)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (324, N'ASV', N'ARS', 0, 3, 1, 33)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (325, N'BUR', N'CHE', 2, 3, 1, 33)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (326, N'EVE', N'NWC', 1, 1, 1, 33)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (327, N'LIV', N'BRN', 0, 0, 1, 33)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (328, N'CRY', N'FUL', 1, 1, 1, 33)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (329, N'WOL', N'FOR', 0, 2, 1, 33)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (330, N'BRI', N'WHU', 2, 0, 1, 33)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (331, N'MNU', N'CRY', 1, 1, 1, 34)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (332, N'ARS', N'WOL', 1, 0, 1, 34)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (333, N'FUL', N'LIV', 1, 2, 1, 34)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (334, N'WHU', N'ASV', 1, 1, 1, 34)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (335, N'BOU', N'BUR', 5, 1, 1, 34)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (336, N'CHE', N'EVE', 1, 1, 1, 34)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (337, N'FOR', N'TOT', 1, 2, 1, 34)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (338, N'NWC', N'BRI', 2, 1, 1, 34)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (339, N'BRN', N'SUN', 1, 1, 1, 34)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (340, N'MNC', N'LEE', 2, 0, 1, 34)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (341, N'WOL', N'WHU', 1, 1, 1, 35)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (342, N'BUR', N'MNC', 1, 4, 1, 35)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (343, N'TOT', N'ARS', 0, 0, 1, 35)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (344, N'EVE', N'BOU', 2, 0, 1, 35)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (345, N'ASV', N'NWC', 0, 0, 1, 35)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (346, N'FUL', N'BRN', 0, 1, 1, 35)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (347, N'BRI', N'CHE', 1, 1, 1, 35)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (348, N'CRY', N'FOR', 2, 0, 1, 35)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (349, N'LIV', N'MNU', 1, 0, 1, 35)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (350, N'LEE', N'SUN', 3, 2, 1, 35)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (351, N'ARS', N'CRY', 1, 3, 1, 36)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (352, N'MNU', N'FUL', 1, 1, 1, 36)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (353, N'CHE', N'ASV', 2, 2, 1, 36)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (354, N'NWC', N'WOL', 3, 3, 1, 36)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (355, N'MNC', N'EVE', 5, 0, 1, 36)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (356, N'FOR', N'LIV', 0, 2, 1, 36)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (357, N'BOU', N'BRI', 0, 2, 1, 36)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (358, N'WHU', N'TOT', 3, 0, 1, 36)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (359, N'SUN', N'BUR', 1, 1, 1, 36)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (360, N'BRN', N'LEE', 2, 0, 1, 36)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (361, N'CRY', N'WHU', 2, 3, 1, 37)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (362, N'LIV', N'ARS', 2, 2, 1, 37)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (363, N'TOT', N'NWC', 0, 2, 1, 37)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (364, N'MNU', N'BRN', 5, 0, 1, 37)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (365, N'EVE', N'SUN', 2, 0, 1, 37)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (366, N'WOL', N'CHE', 1, 1, 1, 37)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (367, N'BUR', N'LEE', 1, 2, 1, 37)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (368, N'BRI', N'MNC', 3, 1, 1, 37)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (369, N'ASV', N'BOU', 3, 3, 1, 37)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (370, N'FUL', N'FOR', 2, 1, 1, 37)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (371, N'SUN', N'BRI', 1, 0, 1, 38)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (372, N'FOR', N'MNU', 0, 0, 1, 38)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (373, N'LEE', N'EVE', 0, 1, 1, 38)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (374, N'CHE', N'TOT', 0, 0, 1, 38)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (375, N'BRN', N'BUR', 1, 2, 1, 38)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (376, N'BOU', N'WOL', 2, 1, 1, 38)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (377, N'NWC', N'CRY', 0, 0, 1, 38)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (378, N'WHU', N'LIV', 2, 0, 1, 38)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (379, N'MNC', N'ASV', 1, 0, 1, 38)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (380, N'ARS', N'FUL', 2, 2, 1, 38)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (381, N'BRN', N'CHE', 1, 2, 2, 39)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (382, N'EVE', N'TOT', 1, 0, 2, 39)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (383, N'MNC', N'WHU', 2, 0, 2, 39)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (384, N'LEE', N'LIV', 1, 3, 2, 39)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (385, N'WOL', N'CRY', 1, 1, 2, 39)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (386, N'FUL', N'MNU', 1, 0, 2, 39)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (387, N'FOR', N'ARS', 0, 1, 2, 39)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (388, N'ASV', N'SUN', 2, 1, 2, 39)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (389, N'NWC', N'BRI', 0, 1, 2, 39)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (390, N'BOU', N'BUR', 3, 0, 2, 39)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (391, N'ARS', N'BOU', 2, 2, 2, 40)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (392, N'MNU', N'BRN', 1, 0, 2, 40)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (393, N'LIV', N'WOL', 3, 0, 2, 40)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (394, N'BRI', N'CHE', 1, 3, 2, 40)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (395, N'WHU', N'ASV', 1, 1, 2, 40)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (396, N'TOT', N'FOR', 1, 1, 2, 40)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (397, N'SUN', N'EVE', 2, 0, 2, 40)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (398, N'BUR', N'LEE', 3, 0, 2, 40)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (399, N'NWC', N'MNC', 0, 1, 2, 40)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (400, N'CRY', N'FUL', 1, 2, 2, 40)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (401, N'FOR', N'SUN', 1, 3, 2, 41)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (402, N'MNC', N'BRI', 3, 1, 2, 41)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (403, N'WOL', N'BUR', 1, 0, 2, 41)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (404, N'EVE', N'WHU', 1, 0, 2, 41)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (405, N'FUL', N'LIV', 1, 0, 2, 41)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (406, N'BOU', N'TOT', 2, 3, 2, 41)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (407, N'ASV', N'NWC', 4, 0, 2, 41)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (408, N'CHE', N'MNU', 1, 1, 2, 41)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (409, N'LEE', N'ARS', 0, 3, 2, 41)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (410, N'BRN', N'CRY', 3, 1, 2, 41)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (411, N'NWC', N'EVE', 3, 1, 2, 42)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (412, N'WHU', N'FOR', 0, 2, 2, 42)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (413, N'SUN', N'BOU', 0, 2, 2, 42)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (414, N'TOT', N'LEE', 2, 0, 2, 42)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (415, N'ARS', N'WOL', 1, 1, 2, 42)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (416, N'LIV', N'BRN', 2, 2, 2, 42)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (417, N'MNC', N'ASV', 4, 2, 2, 42)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (418, N'CRY', N'CHE', 0, 4, 2, 42)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (419, N'BRI', N'MNU', 1, 2, 2, 42)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (420, N'BUR', N'FUL', 0, 1, 2, 42)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (421, N'EVE', N'MNC', 1, 2, 2, 43)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (422, N'LEE', N'SUN', 2, 0, 2, 43)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (423, N'CHE', N'LIV', 2, 1, 2, 43)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (424, N'BOU', N'WHU', 2, 1, 2, 43)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (425, N'FUL', N'ARS', 2, 1, 2, 43)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (426, N'WOL', N'TOT', 3, 3, 2, 43)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (427, N'FOR', N'NWC', 0, 3, 2, 43)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (428, N'BRN', N'BUR', 2, 1, 2, 43)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (429, N'MNU', N'CRY', 0, 0, 2, 43)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (430, N'ASV', N'BRI', 4, 2, 2, 43)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (431, N'ARS', N'BRN', 3, 1, 2, 44)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (432, N'BRI', N'CRY', 3, 0, 2, 44)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (433, N'ASV', N'EVE', 2, 2, 2, 44)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (434, N'SUN', N'WOL', 3, 0, 2, 44)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (435, N'TOT', N'FUL', 2, 0, 2, 44)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (436, N'WHU', N'LEE', 0, 1, 2, 44)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (437, N'LIV', N'MNU', 1, 0, 2, 44)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (438, N'MNC', N'FOR', 1, 0, 2, 44)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (439, N'BUR', N'CHE', 0, 1, 2, 44)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (440, N'NWC', N'BOU', 0, 2, 2, 44)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (441, N'FOR', N'ASV', 3, 1, 2, 45)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (442, N'CRY', N'LIV', 0, 2, 2, 45)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (443, N'CHE', N'ARS', 1, 2, 2, 45)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (444, N'BRN', N'TOT', 2, 1, 2, 45)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (445, N'WOL', N'WHU', 3, 1, 2, 45)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (446, N'FUL', N'SUN', 2, 1, 2, 45)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (447, N'EVE', N'BRI', 3, 0, 2, 45)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (448, N'MNU', N'BUR', 3, 1, 2, 45)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (449, N'BOU', N'MNC', 0, 2, 2, 45)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (450, N'LEE', N'NWC', 0, 1, 2, 45)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (451, N'ARS', N'MNU', 5, 0, 2, 46)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (452, N'NWC', N'WOL', 1, 4, 2, 46)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (453, N'WHU', N'FUL', 2, 0, 2, 46)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (454, N'TOT', N'CHE', 0, 0, 2, 46)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (455, N'MNC', N'LEE', 2, 2, 2, 46)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (456, N'BRI', N'LIV', 1, 1, 2, 46)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (457, N'SUN', N'BRN', 1, 2, 2, 46)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (458, N'BUR', N'CRY', 2, 1, 2, 46)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (459, N'EVE', N'FOR', 1, 1, 2, 46)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (460, N'ASV', N'BOU', 1, 1, 2, 46)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (461, N'BOU', N'EVE', 0, 1, 2, 47)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (462, N'LEE', N'ASV', 2, 3, 2, 47)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (463, N'MNU', N'TOT', 0, 1, 2, 47)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (464, N'FOR', N'BRI', 2, 3, 2, 47)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (465, N'LIV', N'BUR', 1, 1, 2, 47)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (466, N'CRY', N'ARS', 0, 2, 2, 47)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (467, N'CHE', N'SUN', 1, 2, 2, 47)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (468, N'WOL', N'MNC', 2, 1, 2, 47)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (469, N'FUL', N'NWC', 1, 2, 2, 47)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (470, N'BRN', N'WHU', 2, 0, 2, 47)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (471, N'WHU', N'CHE', 1, 0, 2, 48)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (472, N'FOR', N'BOU', 0, 0, 2, 48)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (473, N'TOT', N'CRY', 2, 1, 2, 48)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (474, N'NWC', N'BRN', 4, 2, 2, 48)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (475, N'ASV', N'WOL', 2, 1, 2, 48)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (476, N'SUN', N'MNU', 2, 1, 2, 48)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (477, N'BRI', N'BUR', 0, 0, 2, 48)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (478, N'EVE', N'LEE', 1, 1, 2, 48)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (479, N'MNC', N'FUL', 1, 1, 2, 48)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (480, N'ARS', N'LIV', 0, 2, 2, 48)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (481, N'BUR', N'ARS', 1, 2, 2, 49)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (482, N'MNU', N'WHU', 0, 2, 2, 49)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (483, N'CHE', N'NWC', 1, 1, 2, 49)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (484, N'BOU', N'BRI', 1, 3, 2, 49)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (485, N'LEE', N'FOR', 3, 1, 2, 49)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (486, N'FUL', N'ASV', 1, 0, 2, 49)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (487, N'LIV', N'TOT', 3, 0, 2, 49)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (488, N'WOL', N'EVE', 3, 3, 2, 49)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (489, N'BRN', N'MNC', 0, 2, 2, 49)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (490, N'CRY', N'SUN', 2, 0, 2, 49)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (491, N'SUN', N'LIV', 1, 0, 2, 50)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (492, N'MNC', N'CHE', 1, 2, 2, 50)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (493, N'BOU', N'LEE', 1, 1, 2, 50)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (494, N'TOT', N'BUR', 3, 0, 2, 50)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (495, N'EVE', N'FUL', 2, 2, 2, 50)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (496, N'NWC', N'MNU', 0, 0, 2, 50)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (497, N'BRI', N'ARS', 1, 1, 2, 50)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (498, N'FOR', N'WOL', 2, 2, 2, 50)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (499, N'WHU', N'CRY', 1, 0, 2, 50)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (500, N'ASV', N'BRN', 1, 4, 2, 50)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (501, N'FUL', N'FOR', 1, 0, 2, 51)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (502, N'MNU', N'MNC', 1, 5, 2, 51)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (503, N'ARS', N'TOT', 3, 1, 2, 51)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (504, N'BRN', N'EVE', 2, 1, 2, 51)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (505, N'LEE', N'BRI', 3, 3, 2, 51)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (506, N'WOL', N'BOU', 0, 0, 2, 51)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (507, N'BUR', N'SUN', 3, 0, 2, 51)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (508, N'CHE', N'ASV', 1, 2, 2, 51)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (509, N'CRY', N'NWC', 1, 1, 2, 51)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (510, N'LIV', N'WHU', 3, 1, 2, 51)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (511, N'ASV', N'MNU', 0, 1, 2, 52)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (512, N'SUN', N'ARS', 0, 3, 2, 52)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (513, N'BRI', N'TOT', 2, 2, 2, 52)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (514, N'LEE', N'WOL', 1, 1, 2, 52)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (515, N'NWC', N'LIV', 0, 3, 2, 52)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (516, N'FOR', N'BRN', 4, 0, 2, 52)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (517, N'BOU', N'FUL', 2, 2, 2, 52)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (518, N'WHU', N'BUR', 0, 0, 2, 52)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (519, N'MNC', N'CRY', 2, 1, 2, 52)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (520, N'EVE', N'CHE', 2, 2, 2, 52)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (521, N'TOT', N'SUN', 1, 0, 2, 53)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (522, N'CHE', N'FOR', 1, 1, 2, 53)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (523, N'ARS', N'WHU', 2, 3, 2, 53)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (524, N'MNU', N'EVE', 2, 0, 2, 53)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (525, N'CRY', N'ASV', 1, 3, 2, 53)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (526, N'FUL', N'LEE', 1, 3, 2, 53)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (527, N'LIV', N'MNC', 1, 1, 2, 53)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (528, N'BRN', N'BOU', 1, 2, 2, 53)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (529, N'WOL', N'BRI', 2, 1, 2, 53)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (530, N'BUR', N'NWC', 2, 1, 2, 53)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (531, N'BRI', N'SUN', 1, 0, 2, 54)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (532, N'WHU', N'TOT', 1, 0, 2, 54)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (533, N'NWC', N'ARS', 1, 1, 2, 54)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (534, N'ASV', N'LIV', 0, 1, 2, 54)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (535, N'LEE', N'BRN', 1, 1, 2, 54)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (536, N'WOL', N'FUL', 3, 0, 2, 54)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (537, N'EVE', N'CRY', 0, 0, 2, 54)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (538, N'FOR', N'MNU', 2, 2, 2, 54)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (539, N'MNC', N'BUR', 4, 0, 2, 54)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (540, N'BOU', N'CHE', 1, 2, 2, 54)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (541, N'TOT', N'NWC', 1, 2, 2, 55)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (542, N'SUN', N'WHU', 1, 2, 2, 55)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (543, N'FUL', N'BRI', 3, 3, 2, 55)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (544, N'LIV', N'EVE', 1, 3, 2, 55)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (545, N'CRY', N'FOR', 1, 2, 2, 55)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (546, N'ARS', N'MNC', 1, 0, 2, 55)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (547, N'CHE', N'LEE', 3, 0, 2, 55)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (548, N'MNU', N'BOU', 2, 2, 2, 55)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (549, N'BRN', N'WOL', 3, 3, 2, 55)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (550, N'BUR', N'ASV', 0, 0, 2, 55)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (551, N'ASV', N'ARS', 0, 2, 2, 56)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (552, N'BRI', N'WHU', 1, 0, 2, 56)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (553, N'EVE', N'BUR', 1, 1, 2, 56)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (554, N'BOU', N'CRY', 1, 0, 2, 56)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (555, N'WOL', N'CHE', 3, 1, 2, 56)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (556, N'FUL', N'BRN', 4, 2, 2, 56)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (557, N'FOR', N'LIV', 1, 1, 2, 56)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (558, N'LEE', N'MNU', 2, 1, 2, 56)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (559, N'MNC', N'TOT', 2, 2, 2, 56)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (560, N'NWC', N'SUN', 1, 0, 2, 56)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (561, N'CHE', N'FUL', 3, 0, 2, 57)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (562, N'MNU', N'WOL', 2, 2, 2, 57)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (563, N'WHU', N'NWC', 5, 1, 2, 57)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (564, N'ARS', N'EVE', 5, 0, 2, 57)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (565, N'LIV', N'BOU', 2, 0, 2, 57)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (566, N'BUR', N'FOR', 1, 1, 2, 57)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (567, N'SUN', N'MNC', 1, 2, 2, 57)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (568, N'BRN', N'BRI', 4, 2, 2, 57)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (569, N'TOT', N'ASV', 0, 1, 2, 57)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (570, N'CRY', N'LEE', 0, 1, 2, 57)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (571, N'WHU', N'MNC', 3, 3, 2, 58)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (572, N'CHE', N'BRN', 1, 5, 2, 58)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (573, N'BUR', N'BOU', 1, 2, 2, 58)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (574, N'MNU', N'FUL', 5, 0, 2, 58)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (575, N'CRY', N'WOL', 1, 4, 2, 58)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (576, N'TOT', N'EVE', 2, 0, 2, 58)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (577, N'BRI', N'NWC', 1, 2, 2, 58)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (578, N'ARS', N'FOR', 4, 1, 2, 58)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (579, N'SUN', N'ASV', 2, 4, 2, 58)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (580, N'LIV', N'LEE', 3, 0, 2, 58)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (581, N'FUL', N'CRY', 0, 2, 2, 59)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (582, N'WOL', N'LIV', 2, 1, 2, 59)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (583, N'FOR', N'TOT', 0, 1, 2, 59)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (584, N'LEE', N'BUR', 3, 0, 2, 59)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (585, N'CHE', N'BRI', 1, 1, 2, 59)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (586, N'MNC', N'NWC', 2, 2, 2, 59)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (587, N'BRN', N'MNU', 0, 1, 2, 59)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (588, N'EVE', N'SUN', 4, 2, 2, 59)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (589, N'ASV', N'WHU', 1, 4, 2, 59)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (590, N'BOU', N'ARS', 0, 1, 2, 59)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (591, N'WHU', N'EVE', 3, 1, 2, 60)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (592, N'TOT', N'BOU', 3, 2, 2, 60)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (593, N'CRY', N'BRN', 5, 1, 2, 60)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (594, N'NWC', N'ASV', 4, 1, 2, 60)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (595, N'BUR', N'WOL', 2, 2, 2, 60)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (596, N'LIV', N'FUL', 1, 1, 2, 60)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (597, N'MNU', N'CHE', 1, 4, 2, 60)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (598, N'ARS', N'LEE', 2, 0, 2, 60)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (599, N'SUN', N'FOR', 1, 2, 2, 60)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (600, N'BRI', N'MNC', 1, 3, 2, 60)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (601, N'ASV', N'MNC', 0, 2, 2, 61)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (602, N'CHE', N'CRY', 3, 2, 2, 61)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (603, N'EVE', N'NWC', 1, 0, 2, 61)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (604, N'BRN', N'LIV', 2, 0, 2, 61)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (605, N'FUL', N'BUR', 2, 1, 2, 61)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (606, N'FOR', N'WHU', 1, 1, 2, 61)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (607, N'LEE', N'TOT', 1, 0, 2, 61)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (608, N'BOU', N'SUN', 1, 2, 2, 61)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (609, N'WOL', N'ARS', 1, 3, 2, 61)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (610, N'MNU', N'BRI', 4, 1, 2, 61)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (611, N'BUR', N'BRN', 1, 1, 2, 62)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (612, N'TOT', N'WOL', 1, 1, 2, 62)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (613, N'MNC', N'EVE', 0, 2, 2, 62)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (614, N'BRI', N'ASV', 1, 0, 2, 62)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (615, N'ARS', N'FUL', 0, 0, 2, 62)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (616, N'NWC', N'FOR', 1, 1, 2, 62)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (617, N'CRY', N'MNU', 0, 1, 2, 62)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (618, N'WHU', N'BOU', 3, 1, 2, 62)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (619, N'SUN', N'LEE', 0, 2, 2, 62)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (620, N'LIV', N'CHE', 0, 0, 2, 62)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (621, N'EVE', N'ASV', 3, 2, 2, 63)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (622, N'WOL', N'SUN', 3, 0, 2, 63)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (623, N'FOR', N'MNC', 0, 0, 2, 63)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (624, N'CRY', N'BRI', 2, 1, 2, 63)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (625, N'BOU', N'NWC', 2, 1, 2, 63)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (626, N'FUL', N'TOT', 1, 0, 2, 63)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (627, N'CHE', N'BUR', 2, 1, 2, 63)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (628, N'BRN', N'ARS', 0, 5, 2, 63)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (629, N'LEE', N'WHU', 0, 2, 2, 63)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (630, N'MNU', N'LIV', 0, 0, 2, 63)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (631, N'WHU', N'WOL', 0, 0, 2, 64)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (632, N'ASV', N'FOR', 3, 1, 2, 64)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (633, N'BUR', N'MNU', 0, 0, 2, 64)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (634, N'LIV', N'CRY', 1, 0, 2, 64)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (635, N'SUN', N'FUL', 3, 1, 2, 64)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (636, N'MNC', N'BOU', 2, 1, 2, 64)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (637, N'ARS', N'CHE', 2, 1, 2, 64)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (638, N'TOT', N'BRN', 3, 1, 2, 64)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (639, N'BRI', N'EVE', 1, 2, 2, 64)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (640, N'NWC', N'LEE', 1, 1, 2, 64)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (641, N'WOL', N'NWC', 1, 2, 2, 65)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (642, N'FOR', N'EVE', 1, 0, 2, 65)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (643, N'MNU', N'ARS', 5, 0, 2, 65)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (644, N'FUL', N'WHU', 0, 0, 2, 65)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (645, N'BRN', N'SUN', 2, 0, 2, 65)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (646, N'LEE', N'MNC', 1, 3, 2, 65)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (647, N'BOU', N'ASV', 4, 0, 2, 65)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (648, N'LIV', N'BRI', 0, 2, 2, 65)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (649, N'CHE', N'TOT', 0, 0, 2, 65)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (650, N'CRY', N'BUR', 1, 0, 2, 65)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (651, N'BUR', N'LIV', 2, 0, 2, 66)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (652, N'SUN', N'CHE', 1, 2, 2, 66)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (653, N'BRI', N'FOR', 1, 3, 2, 66)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (654, N'EVE', N'BOU', 1, 1, 2, 66)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (655, N'ARS', N'CRY', 2, 0, 2, 66)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (656, N'MNC', N'WOL', 4, 0, 2, 66)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (657, N'TOT', N'MNU', 3, 2, 2, 66)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (658, N'WHU', N'BRN', 4, 0, 2, 66)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (659, N'NWC', N'FUL', 1, 1, 2, 66)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (660, N'ASV', N'LEE', 0, 1, 2, 66)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (661, N'FUL', N'MNC', 2, 2, 2, 67)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (662, N'CHE', N'WHU', 0, 1, 2, 67)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (663, N'CRY', N'TOT', 0, 0, 2, 67)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (664, N'BOU', N'FOR', 0, 3, 2, 67)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (665, N'WOL', N'ASV', 2, 3, 2, 67)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (666, N'BRN', N'NWC', 0, 1, 2, 67)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (667, N'LEE', N'EVE', 0, 0, 2, 67)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (668, N'BUR', N'BRI', 2, 1, 2, 67)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (669, N'MNU', N'SUN', 4, 0, 2, 67)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (670, N'LIV', N'ARS', 2, 4, 2, 67)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (671, N'BRI', N'BOU', 2, 2, 2, 68)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (672, N'EVE', N'WOL', 0, 0, 2, 68)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (673, N'WHU', N'MNU', 1, 1, 2, 68)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (674, N'NWC', N'CHE', 3, 1, 2, 68)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (675, N'ARS', N'BUR', 3, 0, 2, 68)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (676, N'MNC', N'BRN', 3, 0, 2, 68)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (677, N'SUN', N'CRY', 1, 1, 2, 68)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (678, N'ASV', N'FUL', 1, 1, 2, 68)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (679, N'TOT', N'LIV', 1, 0, 2, 68)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (680, N'FOR', N'LEE', 1, 0, 2, 68)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (681, N'WOL', N'FOR', 0, 1, 2, 69)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (682, N'CHE', N'MNC', 3, 2, 2, 69)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (683, N'BRN', N'ASV', 0, 1, 2, 69)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (684, N'BUR', N'TOT', 2, 1, 2, 69)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (685, N'CRY', N'WHU', 1, 2, 2, 69)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (686, N'ARS', N'BRI', 1, 1, 2, 69)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (687, N'MNU', N'NWC', 0, 4, 2, 69)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (688, N'FUL', N'EVE', 1, 0, 2, 69)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (689, N'LIV', N'SUN', 1, 2, 2, 69)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (690, N'LEE', N'BOU', 1, 1, 2, 69)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (691, N'FOR', N'FUL', 2, 4, 2, 70)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (692, N'SUN', N'BUR', 3, 1, 2, 70)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (693, N'BOU', N'WOL', 0, 2, 2, 70)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (694, N'BRI', N'LEE', 2, 3, 2, 70)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (695, N'TOT', N'ARS', 0, 4, 2, 70)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (696, N'MNC', N'MNU', 4, 0, 2, 70)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (697, N'EVE', N'BRN', 1, 0, 2, 70)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (698, N'NWC', N'CRY', 3, 1, 2, 70)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (699, N'WHU', N'LIV', 0, 2, 2, 70)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (700, N'ASV', N'CHE', 3, 2, 2, 70)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (701, N'TOT', N'BRI', 1, 1, 2, 71)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (702, N'FUL', N'BOU', 1, 0, 2, 71)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (703, N'BRN', N'FOR', 2, 0, 2, 71)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (704, N'LIV', N'NWC', 1, 0, 2, 71)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (705, N'MNU', N'ASV', 2, 1, 2, 71)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (706, N'CHE', N'EVE', 2, 1, 2, 71)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (707, N'BUR', N'WHU', 2, 3, 2, 71)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (708, N'WOL', N'LEE', 1, 1, 2, 71)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (709, N'CRY', N'MNC', 0, 1, 2, 71)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (710, N'ARS', N'SUN', 4, 0, 2, 71)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (711, N'MNC', N'LIV', 2, 1, 2, 72)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (712, N'WHU', N'ARS', 1, 2, 2, 72)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (713, N'NWC', N'BUR', 2, 2, 2, 72)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (714, N'SUN', N'TOT', 1, 3, 2, 72)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (715, N'ASV', N'CRY', 0, 1, 2, 72)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (716, N'BRI', N'WOL', 0, 2, 2, 72)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (717, N'BOU', N'BRN', 1, 2, 2, 72)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (718, N'LEE', N'FUL', 0, 0, 2, 72)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (719, N'FOR', N'CHE', 3, 0, 2, 72)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (720, N'EVE', N'MNU', 3, 1, 2, 72)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (721, N'MNU', N'FOR', 2, 0, 2, 73)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (722, N'ARS', N'NWC', 1, 1, 2, 73)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (723, N'LIV', N'ASV', 1, 1, 2, 73)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (724, N'FUL', N'WOL', 0, 2, 2, 73)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (725, N'BRN', N'LEE', 2, 1, 2, 73)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (726, N'CRY', N'EVE', 2, 4, 2, 73)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (727, N'CHE', N'BOU', 3, 1, 2, 73)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (728, N'TOT', N'WHU', 1, 1, 2, 73)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (729, N'BUR', N'MNC', 0, 1, 2, 73)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (730, N'SUN', N'BRI', 2, 2, 2, 73)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (731, N'WHU', N'SUN', 1, 2, 2, 74)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (732, N'ASV', N'BUR', 4, 2, 2, 74)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (733, N'BRI', N'FUL', 3, 2, 2, 74)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (734, N'LEE', N'CHE', 1, 0, 2, 74)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (735, N'EVE', N'LIV', 0, 0, 2, 74)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (736, N'BOU', N'MNU', 2, 1, 2, 74)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (737, N'WOL', N'BRN', 1, 1, 2, 74)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (738, N'NWC', N'TOT', 1, 0, 2, 74)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (739, N'FOR', N'CRY', 1, 0, 2, 74)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (740, N'MNC', N'ARS', 3, 0, 2, 74)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (741, N'ARS', N'ASV', 4, 2, 2, 75)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (742, N'BUR', N'EVE', 3, 1, 2, 75)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (743, N'BRN', N'FUL', 0, 0, 2, 75)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (744, N'SUN', N'NWC', 2, 4, 2, 75)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (745, N'MNU', N'LEE', 2, 2, 2, 75)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (746, N'LIV', N'FOR', 3, 2, 2, 75)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (747, N'TOT', N'MNC', 1, 3, 2, 75)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (748, N'WHU', N'BRI', 1, 1, 2, 75)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (749, N'CHE', N'WOL', 0, 1, 2, 75)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (750, N'CRY', N'BOU', 3, 1, 2, 75)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (751, N'BRI', N'BRN', 1, 0, 2, 76)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (752, N'MNC', N'SUN', 5, 0, 2, 76)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (753, N'LEE', N'CRY', 1, 2, 2, 76)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (754, N'NWC', N'WHU', 3, 2, 2, 76)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (755, N'EVE', N'ARS', 1, 1, 2, 76)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (756, N'FOR', N'BUR', 3, 0, 2, 76)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (757, N'FUL', N'CHE', 0, 1, 2, 76)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (758, N'WOL', N'MNU', 1, 2, 2, 76)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (759, N'ASV', N'TOT', 3, 0, 2, 76)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (760, N'BOU', N'LIV', 1, 0, 2, 76)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (761, N'FOR', N'BRI', 1, 2, 3, 77)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (762, N'MNC', N'BUR', 4, 0, 3, 77)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (763, N'LIV', N'BRN', 0, 1, 3, 77)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (764, N'LEE', N'WHU', 2, 2, 3, 77)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (765, N'BOU', N'WOL', 1, 1, 3, 77)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (766, N'CHE', N'ASV', 0, 2, 3, 77)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (767, N'MNU', N'FUL', 2, 0, 3, 77)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (768, N'EVE', N'CRY', 0, 0, 3, 77)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (769, N'NWC', N'ARS', 0, 1, 3, 77)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (770, N'TOT', N'SUN', 3, 0, 3, 77)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (771, N'BRI', N'LEE', 2, 1, 3, 78)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (772, N'FUL', N'TOT', 1, 0, 3, 78)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (773, N'WHU', N'BOU', 0, 1, 3, 78)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (774, N'BRN', N'EVE', 2, 1, 3, 78)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (775, N'BUR', N'MNU', 2, 2, 3, 78)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (776, N'ASV', N'CRY', 1, 1, 3, 78)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (777, N'SUN', N'LIV', 1, 2, 3, 78)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (778, N'WOL', N'MNC', 0, 2, 3, 78)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (779, N'CHE', N'NWC', 1, 3, 3, 78)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (780, N'ARS', N'FOR', 0, 0, 3, 78)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (781, N'LEE', N'ARS', 3, 2, 3, 79)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (782, N'MNC', N'WHU', 4, 2, 3, 79)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (783, N'MNU', N'WOL', 2, 0, 3, 79)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (784, N'LIV', N'FUL', 1, 2, 3, 79)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (785, N'CRY', N'BRN', 0, 0, 3, 79)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (786, N'BOU', N'BRI', 2, 3, 3, 79)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (787, N'TOT', N'BUR', 4, 0, 3, 79)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (788, N'EVE', N'SUN', 2, 2, 3, 79)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (789, N'NWC', N'ASV', 1, 1, 3, 79)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (790, N'FOR', N'CHE', 0, 4, 3, 79)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (791, N'BUR', N'LIV', 0, 2, 3, 80)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (792, N'CHE', N'LEE', 1, 1, 3, 80)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (793, N'WHU', N'MNU', 2, 2, 3, 80)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (794, N'NWC', N'FOR', 2, 1, 3, 80)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (795, N'ASV', N'BRN', 3, 1, 3, 80)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (796, N'WOL', N'TOT', 0, 4, 3, 80)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (797, N'FUL', N'EVE', 4, 2, 3, 80)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (798, N'BRI', N'MNC', 2, 3, 3, 80)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (799, N'ARS', N'BOU', 3, 1, 3, 80)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (800, N'SUN', N'CRY', 2, 1, 3, 80)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (801, N'CRY', N'FUL', 2, 1, 3, 81)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (802, N'EVE', N'BUR', 2, 0, 3, 81)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (803, N'BOU', N'CHE', 1, 1, 3, 81)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (804, N'TOT', N'WHU', 2, 1, 3, 81)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (805, N'LIV', N'WOL', 2, 2, 3, 81)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (806, N'BRN', N'SUN', 2, 1, 3, 81)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (807, N'FOR', N'ASV', 1, 1, 3, 81)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (808, N'MNU', N'BRI', 0, 1, 3, 81)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (809, N'MNC', N'ARS', 4, 1, 3, 81)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (810, N'LEE', N'NWC', 2, 0, 3, 81)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (811, N'NWC', N'BOU', 2, 2, 3, 82)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (812, N'WHU', N'LIV', 3, 2, 3, 82)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (813, N'CHE', N'MNC', 1, 2, 3, 82)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (814, N'FUL', N'BRN', 1, 1, 3, 82)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (815, N'BRI', N'TOT', 2, 1, 3, 82)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (816, N'FOR', N'LEE', 3, 2, 3, 82)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (817, N'WOL', N'EVE', 4, 0, 3, 82)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (818, N'BUR', N'CRY', 3, 0, 3, 82)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (819, N'ARS', N'MNU', 2, 1, 3, 82)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (820, N'ASV', N'SUN', 1, 2, 3, 82)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (821, N'CRY', N'WOL', 4, 1, 3, 83)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (822, N'MNC', N'NWC', 4, 0, 3, 83)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (823, N'MNU', N'CHE', 1, 3, 3, 83)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (824, N'TOT', N'ARS', 1, 4, 3, 83)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (825, N'BRN', N'BUR', 0, 1, 3, 83)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (826, N'LIV', N'BRI', 3, 0, 3, 83)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (827, N'BOU', N'FOR', 2, 2, 3, 83)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (828, N'EVE', N'WHU', 3, 1, 3, 83)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (829, N'SUN', N'FUL', 1, 0, 3, 83)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (830, N'LEE', N'ASV', 2, 3, 3, 83)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (831, N'NWC', N'MNU', 5, 1, 3, 84)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (832, N'FOR', N'MNC', 2, 2, 3, 84)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (833, N'ASV', N'FUL', 2, 1, 3, 84)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (834, N'CHE', N'TOT', 0, 1, 3, 84)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (835, N'BUR', N'SUN', 1, 0, 3, 84)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (836, N'WOL', N'BRN', 1, 0, 3, 84)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (837, N'ARS', N'LIV', 4, 2, 3, 84)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (838, N'BRI', N'EVE', 4, 1, 3, 84)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (839, N'WHU', N'CRY', 1, 2, 3, 84)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (840, N'LEE', N'BOU', 3, 1, 3, 84)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (841, N'MNC', N'LEE', 3, 0, 3, 85)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (842, N'LIV', N'CHE', 1, 0, 3, 85)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (843, N'FUL', N'BUR', 0, 0, 3, 85)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (844, N'TOT', N'NWC', 1, 2, 3, 85)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (845, N'CRY', N'BRI', 3, 1, 3, 85)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (846, N'SUN', N'WOL', 0, 3, 3, 85)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (847, N'MNU', N'FOR', 3, 0, 3, 85)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (848, N'EVE', N'ARS', 1, 4, 3, 85)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (849, N'BOU', N'ASV', 2, 2, 3, 85)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (850, N'BRN', N'WHU', 1, 1, 3, 85)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (851, N'BRI', N'BRN', 4, 0, 3, 86)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (852, N'CHE', N'EVE', 1, 3, 3, 86)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (853, N'ASV', N'BUR', 4, 2, 3, 86)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (854, N'NWC', N'LIV', 1, 0, 3, 86)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (855, N'WHU', N'SUN', 2, 0, 3, 86)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (856, N'LEE', N'MNU', 0, 3, 3, 86)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (857, N'BOU', N'MNC', 0, 3, 3, 86)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (858, N'WOL', N'FUL', 1, 1, 3, 86)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (859, N'ARS', N'CRY', 1, 0, 3, 86)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (860, N'FOR', N'TOT', 3, 0, 3, 86)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (861, N'MNU', N'BOU', 4, 0, 3, 87)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (862, N'CRY', N'CHE', 0, 0, 3, 87)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (863, N'SUN', N'BRI', 0, 2, 3, 87)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (864, N'TOT', N'LEE', 3, 0, 3, 87)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (865, N'MNC', N'ASV', 1, 1, 3, 87)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (866, N'FUL', N'WHU', 3, 0, 3, 87)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (867, N'EVE', N'NWC', 2, 1, 3, 87)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (868, N'BUR', N'WOL', 0, 0, 3, 87)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (869, N'BRN', N'ARS', 2, 2, 3, 87)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (870, N'LIV', N'FOR', 4, 1, 3, 87)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (871, N'BOU', N'TOT', 1, 1, 3, 88)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (872, N'NWC', N'CRY', 1, 0, 3, 88)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (873, N'MNC', N'MNU', 0, 1, 3, 88)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (874, N'LEE', N'LIV', 3, 1, 3, 88)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (875, N'CHE', N'BRN', 1, 1, 3, 88)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (876, N'ASV', N'WOL', 1, 0, 3, 88)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (877, N'BRI', N'FUL', 2, 1, 3, 88)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (878, N'FOR', N'EVE', 3, 0, 3, 88)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (879, N'ARS', N'SUN', 0, 0, 3, 88)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (880, N'WHU', N'BUR', 0, 0, 3, 88)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (881, N'TOT', N'MNC', 2, 4, 3, 89)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (882, N'FUL', N'ARS', 1, 1, 3, 89)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (883, N'LIV', N'BOU', 0, 1, 3, 89)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (884, N'BUR', N'BRI', 2, 4, 3, 89)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (885, N'MNU', N'ASV', 5, 0, 3, 89)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (886, N'CRY', N'FOR', 2, 1, 3, 89)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (887, N'BRN', N'NWC', 3, 0, 3, 89)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (888, N'EVE', N'LEE', 1, 1, 3, 89)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (889, N'SUN', N'CHE', 0, 2, 3, 89)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (890, N'WOL', N'WHU', 0, 0, 3, 89)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (891, N'CHE', N'FUL', 4, 1, 3, 90)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (892, N'NWC', N'SUN', 3, 2, 3, 90)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (893, N'ASV', N'WHU', 2, 0, 3, 90)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (894, N'ARS', N'BUR', 3, 0, 3, 90)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (895, N'BOU', N'EVE', 0, 1, 3, 90)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (896, N'BRI', N'WOL', 3, 1, 3, 90)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (897, N'MNU', N'TOT', 0, 0, 3, 90)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (898, N'FOR', N'BRN', 1, 0, 3, 90)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (899, N'LEE', N'CRY', 1, 1, 3, 90)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (900, N'MNC', N'LIV', 1, 2, 3, 90)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (901, N'CRY', N'BOU', 2, 2, 3, 91)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (902, N'FUL', N'NWC', 1, 0, 3, 91)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (903, N'EVE', N'MNC', 0, 3, 3, 91)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (904, N'WHU', N'BRI', 1, 0, 3, 91)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (905, N'TOT', N'ASV', 2, 1, 3, 91)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (906, N'WOL', N'ARS', 1, 2, 3, 91)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (907, N'SUN', N'FOR', 2, 1, 3, 91)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (908, N'BRN', N'LEE', 1, 0, 3, 91)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (909, N'LIV', N'MNU', 2, 1, 3, 91)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (910, N'BUR', N'CHE', 1, 3, 3, 91)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (911, N'CHE', N'WOL', 2, 2, 3, 92)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (912, N'NWC', N'BUR', 1, 1, 3, 92)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (913, N'BOU', N'BRN', 0, 1, 3, 92)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (914, N'MNC', N'CRY', 3, 0, 3, 92)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (915, N'ARS', N'WHU', 2, 2, 3, 92)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (916, N'MNU', N'EVE', 5, 1, 3, 92)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (917, N'LEE', N'SUN', 1, 0, 3, 92)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (918, N'FOR', N'FUL', 0, 2, 3, 92)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (919, N'ASV', N'BRI', 1, 1, 3, 92)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (920, N'TOT', N'LIV', 1, 0, 3, 92)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (921, N'BUR', N'FOR', 1, 3, 3, 93)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (922, N'SUN', N'BOU', 0, 0, 3, 93)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (923, N'LIV', N'ASV', 2, 1, 3, 93)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (924, N'EVE', N'TOT', 2, 1, 3, 93)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (925, N'BRN', N'MNC', 1, 2, 3, 93)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (926, N'WOL', N'NWC', 0, 2, 3, 93)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (927, N'FUL', N'LEE', 2, 0, 3, 93)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (928, N'BRI', N'ARS', 0, 2, 3, 93)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (929, N'CRY', N'MNU', 3, 2, 3, 93)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (930, N'WHU', N'CHE', 0, 2, 3, 93)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (931, N'NWC', N'WHU', 2, 1, 3, 94)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (932, N'MNU', N'BRN', 2, 2, 3, 94)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (933, N'LEE', N'BUR', 2, 1, 3, 94)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (934, N'CHE', N'BRI', 1, 1, 3, 94)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (935, N'FOR', N'WOL', 2, 1, 3, 94)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (936, N'LIV', N'EVE', 1, 1, 3, 94)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (937, N'BOU', N'FUL', 5, 0, 3, 94)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (938, N'MNC', N'SUN', 1, 1, 3, 94)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (939, N'ASV', N'ARS', 1, 1, 3, 94)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (940, N'TOT', N'CRY', 0, 2, 3, 94)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (941, N'WHU', N'FOR', 3, 2, 3, 95)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (942, N'EVE', N'ASV', 1, 3, 3, 95)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (943, N'WOL', N'LEE', 2, 2, 3, 95)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (944, N'BRN', N'TOT', 0, 0, 3, 95)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (945, N'FUL', N'MNC', 1, 3, 3, 95)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (946, N'SUN', N'MNU', 0, 0, 3, 95)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (947, N'BUR', N'BOU', 1, 0, 3, 95)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (948, N'ARS', N'CHE', 2, 2, 3, 95)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (949, N'CRY', N'LIV', 0, 0, 3, 95)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (950, N'BRI', N'NWC', 2, 2, 3, 95)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (951, N'BUR', N'MNC', 1, 0, 3, 96)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (952, N'WHU', N'LEE', 3, 0, 3, 96)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (953, N'BRN', N'LIV', 0, 0, 3, 96)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (954, N'ARS', N'NWC', 1, 1, 3, 96)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (955, N'ASV', N'CHE', 0, 2, 3, 96)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (956, N'WOL', N'BOU', 0, 3, 3, 96)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (957, N'BRI', N'FOR', 2, 2, 3, 96)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (958, N'SUN', N'TOT', 2, 1, 3, 96)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (959, N'CRY', N'EVE', 2, 1, 3, 96)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (960, N'FUL', N'MNU', 1, 1, 3, 96)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (961, N'LEE', N'BRI', 1, 2, 3, 97)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (962, N'MNC', N'WOL', 2, 2, 3, 97)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (963, N'CRY', N'ASV', 2, 0, 3, 97)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (964, N'TOT', N'FUL', 0, 2, 3, 97)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (965, N'FOR', N'ARS', 3, 2, 3, 97)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (966, N'NWC', N'CHE', 0, 0, 3, 97)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (967, N'EVE', N'BRN', 4, 1, 3, 97)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (968, N'MNU', N'BUR', 3, 2, 3, 97)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (969, N'BOU', N'WHU', 1, 2, 3, 97)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (970, N'LIV', N'SUN', 2, 4, 3, 97)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (971, N'WOL', N'MNU', 2, 4, 3, 98)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (972, N'ASV', N'NWC', 0, 4, 3, 98)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (973, N'WHU', N'MNC', 0, 3, 3, 98)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (974, N'BRI', N'BOU', 2, 1, 3, 98)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (975, N'SUN', N'EVE', 0, 1, 3, 98)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (976, N'ARS', N'LEE', 0, 1, 3, 98)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (977, N'CHE', N'FOR', 3, 0, 3, 98)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (978, N'BUR', N'TOT', 3, 3, 3, 98)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (979, N'BRN', N'CRY', 0, 1, 3, 98)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (980, N'FUL', N'LIV', 3, 2, 3, 98)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (981, N'MNC', N'BRI', 4, 0, 3, 99)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (982, N'LEE', N'CHE', 0, 1, 3, 99)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (983, N'LIV', N'BUR', 3, 0, 3, 99)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (984, N'CRY', N'SUN', 2, 0, 3, 99)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (985, N'MNU', N'WHU', 1, 1, 3, 99)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (986, N'BOU', N'ARS', 2, 2, 3, 99)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (987, N'BRN', N'ASV', 1, 1, 3, 99)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (988, N'EVE', N'FUL', 1, 1, 3, 99)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (989, N'FOR', N'NWC', 3, 3, 3, 99)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (990, N'TOT', N'WOL', 6, 0, 3, 99)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (991, N'FUL', N'CRY', 0, 2, 3, 100)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (992, N'BUR', N'EVE', 0, 2, 3, 100)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (993, N'ASV', N'FOR', 6, 0, 3, 100)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (994, N'ARS', N'MNC', 1, 1, 3, 100)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (995, N'SUN', N'BRN', 0, 0, 3, 100)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (996, N'NWC', N'LEE', 1, 2, 3, 100)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (997, N'CHE', N'BOU', 2, 1, 3, 100)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (998, N'WOL', N'LIV', 2, 1, 3, 100)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (999, N'WHU', N'TOT', 4, 1, 3, 100)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1000, N'BRI', N'MNU', 0, 1, 3, 100)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1001, N'TOT', N'BRI', 0, 2, 3, 101)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1002, N'LIV', N'WHU', 1, 1, 3, 101)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1003, N'EVE', N'WOL', 1, 2, 3, 101)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1004, N'CRY', N'BUR', 4, 0, 3, 101)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1005, N'MNU', N'ARS', 2, 2, 3, 101)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1006, N'BRN', N'FUL', 2, 2, 3, 101)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1007, N'SUN', N'ASV', 2, 3, 3, 101)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1008, N'LEE', N'FOR', 1, 1, 3, 101)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1009, N'MNC', N'CHE', 2, 0, 3, 101)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1010, N'BOU', N'NWC', 1, 2, 3, 101)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1011, N'CHE', N'MNU', 2, 1, 3, 102)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1012, N'BRI', N'LIV', 0, 3, 3, 102)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1013, N'WOL', N'CRY', 0, 2, 3, 102)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1014, N'NWC', N'MNC', 1, 0, 3, 102)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1015, N'ARS', N'TOT', 1, 1, 3, 102)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1016, N'WHU', N'EVE', 3, 0, 3, 102)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1017, N'FOR', N'BOU', 2, 0, 3, 102)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1018, N'FUL', N'SUN', 1, 1, 3, 102)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1019, N'BUR', N'BRN', 0, 2, 3, 102)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1020, N'ASV', N'LEE', 1, 1, 3, 102)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1021, N'TOT', N'CHE', 2, 0, 3, 103)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1022, N'MNC', N'FOR', 3, 1, 3, 103)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1023, N'CRY', N'WHU', 0, 0, 3, 103)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1024, N'MNU', N'NWC', 1, 2, 3, 103)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1025, N'EVE', N'BRI', 2, 0, 3, 103)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1026, N'LIV', N'ARS', 2, 1, 3, 103)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1027, N'BOU', N'LEE', 0, 2, 3, 103)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1028, N'SUN', N'BUR', 1, 2, 3, 103)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1029, N'BRN', N'WOL', 4, 0, 3, 103)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1030, N'FUL', N'ASV', 3, 1, 3, 103)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1031, N'ARS', N'EVE', 3, 1, 3, 104)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1032, N'CHE', N'LIV', 4, 2, 3, 104)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1033, N'ASV', N'BOU', 5, 1, 3, 104)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1034, N'WOL', N'SUN', 1, 1, 3, 104)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1035, N'LEE', N'MNC', 1, 1, 3, 104)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1036, N'BUR', N'FUL', 0, 2, 3, 104)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1037, N'BRI', N'CRY', 1, 0, 3, 104)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1038, N'FOR', N'MNU', 0, 0, 3, 104)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1039, N'WHU', N'BRN', 2, 1, 3, 104)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1040, N'NWC', N'TOT', 2, 2, 3, 104)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1041, N'SUN', N'WHU', 3, 2, 3, 105)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1042, N'FUL', N'WOL', 1, 1, 3, 105)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1043, N'BRN', N'BRI', 1, 2, 3, 105)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1044, N'CRY', N'ARS', 2, 1, 3, 105)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1045, N'TOT', N'FOR', 4, 1, 3, 105)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1046, N'BUR', N'ASV', 1, 1, 3, 105)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1047, N'EVE', N'CHE', 0, 2, 3, 105)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1048, N'MNU', N'LEE', 3, 1, 3, 105)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1049, N'LIV', N'NWC', 2, 1, 3, 105)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1050, N'MNC', N'BOU', 3, 0, 3, 105)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1051, N'BRI', N'SUN', 1, 2, 3, 106)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1052, N'WOL', N'BUR', 0, 0, 3, 106)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1053, N'CHE', N'CRY', 1, 1, 3, 106)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1054, N'FOR', N'LIV', 1, 2, 3, 106)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1055, N'ASV', N'MNC', 0, 2, 3, 106)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1056, N'ARS', N'BRN', 1, 1, 3, 106)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1057, N'NWC', N'EVE', 0, 0, 3, 106)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1058, N'BOU', N'MNU', 1, 2, 3, 106)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1059, N'LEE', N'TOT', 0, 1, 3, 106)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1060, N'WHU', N'FUL', 2, 3, 3, 106)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1061, N'MNU', N'MNC', 2, 3, 3, 107)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1062, N'LIV', N'LEE', 2, 0, 3, 107)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1063, N'SUN', N'ARS', 0, 3, 3, 107)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1064, N'CRY', N'NWC', 0, 1, 3, 107)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1065, N'BUR', N'WHU', 0, 0, 3, 107)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1066, N'WOL', N'ASV', 3, 3, 3, 107)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1067, N'TOT', N'BOU', 1, 1, 3, 107)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1068, N'EVE', N'FOR', 0, 1, 3, 107)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1069, N'FUL', N'BRI', 1, 0, 3, 107)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1070, N'BRN', N'CHE', 0, 0, 3, 107)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1071, N'ASV', N'MNU', 0, 1, 3, 108)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1072, N'NWC', N'BRN', 1, 1, 3, 108)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1073, N'BOU', N'LIV', 0, 3, 3, 108)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1074, N'WHU', N'WOL', 2, 1, 3, 108)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1075, N'ARS', N'FUL', 2, 2, 3, 108)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1076, N'FOR', N'CRY', 1, 2, 3, 108)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1077, N'CHE', N'SUN', 0, 0, 3, 108)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1078, N'LEE', N'EVE', 2, 1, 3, 108)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1079, N'BRI', N'BUR', 2, 2, 3, 108)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1080, N'MNC', N'TOT', 5, 1, 3, 108)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1081, N'LIV', N'MNC', 1, 0, 3, 109)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1082, N'WHU', N'ASV', 2, 3, 3, 109)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1083, N'BUR', N'ARS', 1, 1, 3, 109)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1084, N'WOL', N'BRI', 0, 1, 3, 109)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1085, N'SUN', N'NWC', 3, 3, 3, 109)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1086, N'EVE', N'BOU', 0, 0, 3, 109)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1087, N'TOT', N'MNU', 1, 3, 3, 109)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1088, N'BRN', N'FOR', 5, 1, 3, 109)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1089, N'FUL', N'CHE', 3, 2, 3, 109)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1090, N'CRY', N'LEE', 1, 4, 3, 109)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1091, N'CHE', N'BUR', 1, 1, 3, 110)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1092, N'MNC', N'EVE', 0, 0, 3, 110)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1093, N'FOR', N'SUN', 1, 1, 3, 110)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1094, N'ASV', N'TOT', 1, 1, 3, 110)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1095, N'LEE', N'BRN', 0, 0, 3, 110)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1096, N'BOU', N'CRY', 0, 1, 3, 110)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1097, N'ARS', N'WOL', 1, 0, 3, 110)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1098, N'BRI', N'WHU', 0, 2, 3, 110)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1099, N'NWC', N'FUL', 3, 1, 3, 110)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1100, N'MNU', N'LIV', 2, 1, 3, 110)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1101, N'BRN', N'BOU', 3, 1, 3, 111)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1102, N'BRI', N'ASV', 2, 1, 3, 111)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1103, N'WHU', N'ARS', 1, 3, 3, 111)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1104, N'EVE', N'MNU', 1, 4, 3, 111)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1105, N'FUL', N'FOR', 0, 0, 3, 111)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1106, N'WOL', N'CHE', 1, 2, 3, 111)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1107, N'SUN', N'LEE', 2, 1, 3, 111)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1108, N'BUR', N'NWC', 2, 2, 3, 111)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1109, N'LIV', N'TOT', 0, 0, 3, 111)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1110, N'CRY', N'MNC', 1, 3, 3, 111)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1111, N'TOT', N'EVE', 0, 0, 3, 112)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1112, N'LEE', N'FUL', 0, 0, 3, 112)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1113, N'MNC', N'BRN', 2, 2, 3, 112)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1114, N'NWC', N'WOL', 1, 1, 3, 112)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1115, N'CHE', N'WHU', 0, 0, 3, 112)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1116, N'MNU', N'CRY', 0, 3, 3, 112)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1117, N'ARS', N'BRI', 2, 1, 3, 112)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1118, N'ASV', N'LIV', 1, 2, 3, 112)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1119, N'FOR', N'BUR', 0, 2, 3, 112)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1120, N'BOU', N'SUN', 0, 0, 3, 112)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1121, N'EVE', N'LIV', 0, 1, 3, 113)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1122, N'ARS', N'ASV', 1, 0, 3, 113)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1123, N'FUL', N'BOU', 1, 0, 3, 113)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1124, N'SUN', N'MNC', 1, 3, 3, 113)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1125, N'BUR', N'LEE', 2, 1, 3, 113)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1126, N'WOL', N'FOR', 1, 2, 3, 113)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1127, N'BRI', N'CHE', 2, 2, 3, 113)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1128, N'BRN', N'MNU', 3, 2, 3, 113)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1129, N'CRY', N'TOT', 1, 3, 3, 113)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1130, N'WHU', N'NWC', 2, 2, 3, 113)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1131, N'MNU', N'SUN', 2, 3, 3, 114)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1132, N'TOT', N'BRN', 0, 0, 3, 114)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1133, N'NWC', N'BRI', 2, 1, 3, 114)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1134, N'BOU', N'BUR', 2, 2, 3, 114)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1135, N'ASV', N'EVE', 1, 1, 3, 114)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1136, N'FOR', N'WHU', 1, 1, 3, 114)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1137, N'MNC', N'FUL', 1, 0, 3, 114)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1138, N'LEE', N'WOL', 3, 1, 3, 114)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1139, N'CHE', N'ARS', 1, 4, 3, 114)
GO
INSERT [dbo].[HistoricalResults] ([HistoricalResultId], [HomeTeamCode], [AwayTeamCode], [HomeScore], [AwayScore], [OriginalSeason], [OriginalMatchday]) VALUES (1140, N'LIV', N'CRY', 2, 1, 3, 114)
GO
SET IDENTITY_INSERT [dbo].[HistoricalResults] OFF
GO
SET IDENTITY_INSERT [dbo].[Seasons] ON 
GO
INSERT [dbo].[Seasons] ([SeasonId], [SeasonNumber], [SeasonName], [SimulatedDate]) VALUES (1, 1, N'Season 1', CAST(N'2025-12-24T23:15:57.9633594' AS DateTime2))
GO
INSERT [dbo].[Seasons] ([SeasonId], [SeasonNumber], [SeasonName], [SimulatedDate]) VALUES (2, 2, N'Season 2', CAST(N'2025-12-24T23:17:20.4171819' AS DateTime2))
GO
INSERT [dbo].[Seasons] ([SeasonId], [SeasonNumber], [SeasonName], [SimulatedDate]) VALUES (3, 3, N'Season 3', CAST(N'2025-12-24T23:17:44.9470649' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[Seasons] OFF
GO
SET IDENTITY_INSERT [dbo].[Teams] ON 
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (1, N'ARS', N'Arsenal')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (2, N'ASV', N'Aston Villa')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (3, N'BOU', N'Bournemouth')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (4, N'BRI', N'Brighton')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (5, N'BRN', N'Brentford')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (6, N'BUR', N'Burnley')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (7, N'CHE', N'Chelsea')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (8, N'CRY', N'Crystal Palace')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (9, N'EVE', N'Everton')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (10, N'FOR', N'Nottingham Forest')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (11, N'FUL', N'Fulham')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (12, N'LEE', N'Leeds United')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (13, N'LIV', N'Liverpool')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (14, N'MNC', N'Manchester City')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (15, N'MNU', N'Manchester United')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (16, N'NWC', N'Newcastle United')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (17, N'SUN', N'Sunderland')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (18, N'TOT', N'Tottenham Hotspur')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (19, N'WHU', N'West Ham United')
GO
INSERT [dbo].[Teams] ([TeamId], [TeamCode], [TeamName]) VALUES (20, N'WOL', N'Wolverhampton')
GO
SET IDENTITY_INSERT [dbo].[Teams] OFF
GO
/****** Object:  Index [IX_Fixtures_Matchday]    Script Date: 25/12/2025 15:51:34 ******/
CREATE NONCLUSTERED INDEX [IX_Fixtures_Matchday] ON [dbo].[Fixtures]
(
	[Matchday] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Fixtures_Season]    Script Date: 25/12/2025 15:51:34 ******/
CREATE NONCLUSTERED INDEX [IX_Fixtures_Season] ON [dbo].[Fixtures]
(
	[SeasonNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_HistoricalResults_Teams]    Script Date: 25/12/2025 15:51:34 ******/
CREATE NONCLUSTERED INDEX [IX_HistoricalResults_Teams] ON [dbo].[HistoricalResults]
(
	[HomeTeamCode] ASC,
	[AwayTeamCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ__Seasons__185D143083D74E34]    Script Date: 25/12/2025 15:51:34 ******/
ALTER TABLE [dbo].[Seasons] ADD UNIQUE NONCLUSTERED 
(
	[SeasonNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Teams__5501350890D61716]    Script Date: 25/12/2025 15:51:34 ******/
ALTER TABLE [dbo].[Teams] ADD UNIQUE NONCLUSTERED 
(
	[TeamCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Seasons] ADD  DEFAULT (getdate()) FOR [SimulatedDate]
GO
ALTER TABLE [dbo].[Fixtures]  WITH CHECK ADD  CONSTRAINT [FK_Fixtures_Season] FOREIGN KEY([SeasonNumber])
REFERENCES [dbo].[Seasons] ([SeasonNumber])
GO
ALTER TABLE [dbo].[Fixtures] CHECK CONSTRAINT [FK_Fixtures_Season]
GO
ALTER TABLE [dbo].[Fixtures]  WITH CHECK ADD CHECK  (([Matchday]>=(1) AND [Matchday]<=(38)))
GO
USE [master]
GO
ALTER DATABASE [VirtualSoccerLeague] SET  READ_WRITE 
GO
