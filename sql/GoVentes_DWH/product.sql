USE [GoVentes_DWH]
GO

/****** Object:  Table [dbo].[product]    Script Date: 12/17/2026 12:25:29 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[product](
	[PRODUCT_NUMBER] [int] NOT NULL,
	[BASE_PRODUCT_NUMBER] [int] NULL,
	[INTRODUCTION_DATE] [datetime] NULL,
	[DISCONTINUED_DATE] [datetime] NULL,
	[PRODUCT_TYPE_CODE] [int] NULL,
	[PRODUCT_COLOR_CODE] [int] NULL,
	[PRODUCT_SIZE_CODE] [int] NULL,
	[PRODUCT_BRAND_CODE] [int] NULL,
	[PRODUCTION_COST] [decimal](19, 2) NULL,
	[GROSS_MARGIN] [float] NULL,
	[PRODUCT_IMAGE] [nvarchar](20) NULL,
	[RowHash] [binary](32) NULL,
	[IsCurrent] [bit] NOT NULL,
	[DateDebutValidite] [datetime] NOT NULL,
	[DateFinValidite] [datetime] NULL,
	[DateChargementETL] [datetime] NOT NULL
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[product] ADD  DEFAULT ((1)) FOR [IsCurrent]
GO

ALTER TABLE [dbo].[product] ADD  DEFAULT (getdate()) FOR [DateDebutValidite]
GO

ALTER TABLE [dbo].[product] ADD  DEFAULT (getdate()) FOR [DateChargementETL]
GO


