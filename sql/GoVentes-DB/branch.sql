USE [goventes];
GO
SET NOCOUNT ON;
GO

IF OBJECT_ID(N'dbo.branch', N'U') IS NOT NULL DROP TABLE dbo.[branch];
GO
CREATE TABLE dbo.[branch] (
    [BRANCH_CODE] INT NOT NULL,
    [ADDRESS1] NVARCHAR(40) NULL,
    [ADDRESS1_MB] NVARCHAR(40) NULL,
    [ADDRESS2] NVARCHAR(40) NULL,
    [ADDRESS2_MB] NVARCHAR(40) NULL,
    [CITY] NVARCHAR(20) NULL,
    [CITY_MB] NVARCHAR(20) NULL,
    [PROV_STATE] NVARCHAR(20) NULL,
    [PROV_STATE_MB] NVARCHAR(20) NULL,
    [POSTAL_ZONE] NVARCHAR(10) NULL,
    [COUNTRY_CODE] INT NULL,
    [ORGANIZATION_CODE] NVARCHAR(10) NULL,
    [WAREHOUSE_BRANCH_CODE] INT NULL,
    CONSTRAINT [PK_branch] PRIMARY KEY ([BRANCH_CODE])
);
GO

INSERT INTO dbo.[branch] ([BRANCH_CODE], [ADDRESS1], [ADDRESS1_MB], [ADDRESS2], [ADDRESS2_MB], [CITY], [CITY_MB], [PROV_STATE], [PROV_STATE_MB], [POSTAL_ZONE], [COUNTRY_CODE], [ORGANIZATION_CODE], [WAREHOUSE_BRANCH_CODE]) VALUES
(6,N'75, rue du Faubourg St-Honoré',N'75, rue du Faubourg St-Honoré',NULL,NULL,N'Paris',N'Paris',NULL,NULL,N'F-75008',6001,N'006',38),
(7,N'Piazza Duomo, 1',N'Piazza Duomo, 1',NULL,NULL,N'Milano',N'Milano',NULL,NULL,N'I-20121',7006,N'007',7),
(9,N'Singelgravenplein 4',N'Singelgravenplein 4',N'4e verdieping',N'4e verdieping',N'Amsterdam',N'Amsterdam',N'Noord-Holland',N'Noord-Holland',N'1233 BW',5007,N'009',15),
(13,N'Schwabentor 35',N'Schwabentor 35',NULL,NULL,N'Hamburg',N'Hamburg',NULL,NULL,N'D-22529',6002,N'013',38),
(14,N'Leopoldstraße 36',N'Leopoldstraße 36',NULL,NULL,N'München',N'München',NULL,NULL,N'D-81241',6002,N'014',38),
(15,N'Isafjordsgatan 30 C',N'Isafjordsgatan 30 C',NULL,NULL,N'Kista',N'Kista',NULL,NULL,N'S-164 40',5010,N'015',15),
(17,N'7800, 756 - 6th Avenue. S.W.',N'7800, 756 - 6th Avenue. S.W.',NULL,NULL,N'Calgary',N'Calgary',N'Alberta',N'Alberta',N'T2P 3Z0',1004,N'017',17),
(18,N'789 Yonge Street',N'789 Yonge Street',NULL,NULL,N'Toronto',N'Toronto',N'Ontario',N'Ontario',N'M2M 4K8',1004,N'018',19),
(19,N'1288 Dorchester Avenue',N'1288 Dorchester Avenue',NULL,NULL,N'Boston',N'Boston',N'Massachusetts',N'Massachusetts',N'02133',1003,N'019',19),
(20,N'299 Yale Avenue',N'299 Yale Avenue',NULL,NULL,N'Seattle',N'Seattle',N'Washington',N'Washington',N'98139',1003,N'020',17),
(21,N'1288 South Barrington Ave.',N'1288 South Barrington Ave.',NULL,NULL,N'Los Angeles',N'Los Angeles',N'California',N'California',N'90072',1003,N'021',21),
(22,N'10032 NW 186th',N'10032 NW 186th',NULL,NULL,N'Miami',N'Miami',N'Florida',N'Florida',N'33024',1003,N'022',19),
(23,N'6c, rue de l''Église',N'6c, rue de l''Église',NULL,NULL,N'Lyon',N'Lyon',NULL,NULL,N'F-69002',6001,N'023',38),
(24,N'Prol. Paseo de la Reforma No. 51',N'Prol. Paseo de la Reforma No. 51',N'Lomas de Santa Fe',N'Lomas de Santa Fe',N'Distrito Federal',N'Distrito Federal',N'México',N'México',N'01219',1020,N'024',21),
(25,N'202-2-3 Hyakunincho',N'202-2-3 ???',N'Shinjuku-ku',N'???',N'Tokyo',N'???',N'Tokyo',N'???',N'681-3187',4011,N'025',26),
(26,N'543-225 Asahi',N'543-225 ?',N'Asahi-ku',N'??',N'Osaka City',N'???',N'Osaka',N'???',N'616-5698',4011,N'026',26),
(28,N'2315 Queen''s Ave',N'2315 Queen''s Ave',N'Level 2',N'Level 2',N'Melbourne',N'Melbourne',N'VIC',N'VIC',N'2088',4016,N'028',28),
(29,N'Plaza de la Constitución, s/n',N'Plaza de la Constitución, s/n',NULL,NULL,N'Bilbao',N'Bilbao',N'Vizcaya',N'Vizcaya',N'48223',7019,N'029',7),
(30,N'Avenida Paulista, 333',N'Avenida Paulista, 333',N'CJ 231 2o. Andar',N'CJ 231 2o. Andar',N'São Paulo',N'São Paulo',N'SP',N'SP',N'01403-090',1021,N'030',30),
(31,N'Kauppakatu 33',N'Kauppakatu 33',NULL,NULL,N'Kuopio',N'Kuopio',NULL,NULL,N'FIN-73100',5022,N'031',15),
(32,N'234-12, Kongdeok-Dong',N'??? 234-12',N'Mapo-Ku',N'???',N'Seoul',N'??',NULL,NULL,N'121-020',4013,N'032',34),
(33,N'10 Claymore Hill',N'???? 10 ?',NULL,NULL,N'Singapore',N'??????',NULL,NULL,N'229573',4012,N'033',34),
(34,N'No. 1277 Beijing Xi Road',N'???? 1277 ?',NULL,NULL,N'Shanghai',N'???',NULL,NULL,N'200040',4014,N'034',34),
(35,N'Victoria House',N'Victoria House',N'25 Ebury Street',N'25 Ebury Street',N'London',N'London',NULL,NULL,N'N17 7LX',6009,N'035',38),
(36,N'3 Albany Court',N'3 Albany Court',N'Market Street',N'Market Street',N'Birmingham',N'Birmingham',N'West Midlands',N'West Midlands',N'B43 7NP',6009,N'036',38),
(37,N'Birchstraße 13',N'Birchstraße 13',NULL,NULL,N'Zürich',N'Zürich',NULL,NULL,N'CH-8057',6008,N'037',38),
(38,N'Interleuvenlaan 2',N'Interleuvenlaan 2',NULL,NULL,N'Heverlee',N'Heverlee',NULL,NULL,N'B-3001',6017,N'038',38),
(39,N'Jedleser Straße 7',N'Jedleser Straße 7',NULL,NULL,N'Wien',N'Wien',NULL,NULL,N'A-1210',7005,N'039',7),
(40,N'55 Rue Rothschild',N'55 Rue Rothschild',NULL,NULL,N'Genève',N'Genève',NULL,NULL,N'CH-1202',6008,N'040',40);
GO

PRINT N'branch : 29 lignes insérées';
GO
