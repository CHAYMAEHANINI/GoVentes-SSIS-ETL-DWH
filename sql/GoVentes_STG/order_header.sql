USE [GoVentes_STG]
GO

/****** Object:  Table [dbo].[order_header]    Script Date: 12/17/2026 12:20:13 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[order_header](
	[RETAILER_CONTACT_CODE] [int] NULL,
	[RETAILER_SITE_CODE] [int] NULL,
	[ORDER_NUMBER] [int] NOT NULL,
	[RETAILER_NAME] [nvarchar](50) NULL,
	[RETAILER_NAME_MB] [nvarchar](50) NULL,
	[SALES_STAFF_CODE] [int] NULL,
	[SALES_BRANCH_CODE] [int] NULL,
	[ORDER_DATE] [datetime] NULL,
	[ORDER_CLOSE_DATE] [datetime] NULL,
	[ORDER_METHOD_CODE] [int] NULL,
	[RowHash] [binary](32) NULL
) ON [PRIMARY]
GO


