USE [GoVentes_STG]
GO

/****** Object:  Table [dbo].[order_details]    Script Date: 12/17/2026 12:19:13 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[order_details](
	[ORDER_NUMBER] [int] NULL,
	[ORDER_DETAIL_CODE] [int] NOT NULL,
	[SHIP_DATE] [datetime] NULL,
	[PRODUCT_NUMBER] [int] NULL,
	[PROMOTION_CODE] [int] NULL,
	[QUANTITY] [int] NULL,
	[UNIT_COST] [decimal](19, 2) NULL,
	[UNIT_PRICE] [decimal](19, 2) NULL,
	[UNIT_SALE_PRICE] [decimal](19, 2) NULL,
	[RowHash] [binary](32) NULL
) ON [PRIMARY]
GO


