USE [GoVentes_STG]
GO

/****** Object:  Table [dbo].[branch]    Script Date: 12/17/2026 12:18:08 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[branch](
	[BRANCH_CODE] [int] NOT NULL,
	[ADDRESS1] [nvarchar](40) NULL,
	[ADDRESS1_MB] [nvarchar](40) NULL,
	[ADDRESS2] [nvarchar](40) NULL,
	[ADDRESS2_MB] [nvarchar](40) NULL,
	[CITY] [nvarchar](20) NULL,
	[CITY_MB] [nvarchar](20) NULL,
	[PROV_STATE] [nvarchar](20) NULL,
	[PROV_STATE_MB] [nvarchar](20) NULL,
	[POSTAL_ZONE] [nvarchar](10) NULL,
	[COUNTRY_CODE] [int] NULL,
	[ORGANIZATION_CODE] [nvarchar](10) NULL,
	[WAREHOUSE_BRANCH_CODE] [int] NULL,
	[RowHash] [binary](32) NULL
) ON [PRIMARY]
GO


