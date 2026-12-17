USE [GoVentes_DWH]
GO

/****** Object:  Table [dbo].[retailer_contact]    Script Date: 12/17/2026 12:25:55 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[retailer_contact](
	[RETAILER_CONTACT_CODE] [int] NOT NULL,
	[RETAILER_SITE_CODE] [int] NULL,
	[FIRST_NAME] [nvarchar](25) NULL,
	[LAST_NAME] [nvarchar](30) NULL,
	[FIRST_NAME_MB] [nvarchar](25) NULL,
	[LAST_NAME_MB] [nvarchar](30) NULL,
	[GENDER_CODE] [smallint] NULL,
	[JOB_POSITION_EN] [nvarchar](40) NULL,
	[JOB_POSITION_FR] [nvarchar](40) NULL,
	[JOB_POSITION_DE] [nvarchar](40) NULL,
	[JOB_POSITION_NL] [nvarchar](40) NULL,
	[JOB_POSITION_JA] [nvarchar](40) NULL,
	[JOB_POSITION_CS] [nvarchar](40) NULL,
	[JOB_POSITION_HU] [nvarchar](40) NULL,
	[JOB_POSITION_KO] [nvarchar](40) NULL,
	[JOB_POSITION_PT] [nvarchar](40) NULL,
	[JOB_POSITION_SC] [nvarchar](40) NULL,
	[JOB_POSITION_TC] [nvarchar](40) NULL,
	[JOB_POSITION_DA] [nvarchar](40) NULL,
	[JOB_POSITION_EL] [nvarchar](40) NULL,
	[JOB_POSITION_FI] [nvarchar](40) NULL,
	[JOB_POSITION_IT] [nvarchar](40) NULL,
	[JOB_POSITION_NO] [nvarchar](40) NULL,
	[JOB_POSITION_PL] [nvarchar](40) NULL,
	[JOB_POSITION_RU] [nvarchar](40) NULL,
	[JOB_POSITION_SV] [nvarchar](40) NULL,
	[JOB_POSITION_ES] [nvarchar](40) NULL,
	[JOB_POSITION_TH] [nvarchar](40) NULL,
	[JOB_POSITION_MS] [nvarchar](40) NULL,
	[JOB_POSITION_ID] [nvarchar](40) NULL,
	[PHONE_NUMBER] [nvarchar](20) NULL,
	[EXTENSION] [nvarchar](6) NULL,
	[FAX] [nvarchar](20) NULL,
	[EMAIL] [nvarchar](40) NULL,
	[RowHash] [binary](32) NULL,
	[IsCurrent] [bit] NOT NULL,
	[DateDebutValidite] [datetime] NOT NULL,
	[DateFinValidite] [datetime] NULL,
	[DateChargementETL] [datetime] NOT NULL
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[retailer_contact] ADD  DEFAULT ((1)) FOR [IsCurrent]
GO

ALTER TABLE [dbo].[retailer_contact] ADD  DEFAULT (getdate()) FOR [DateDebutValidite]
GO

ALTER TABLE [dbo].[retailer_contact] ADD  DEFAULT (getdate()) FOR [DateChargementETL]
GO


