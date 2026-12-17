USE [GoVentes_DM]
GO

/****** Object:  Table [dbo].[FactSales]    Script Date: 12/17/2026 12:30:02 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[FactSales](
	[SaleID] [bigint] IDENTITY(1,1) NOT NULL,
	[sk_Branch] [int] NULL,
	[sk_Product] [int] NULL,
	[sk_RetailerContact] [int] NULL,
	[sk_Date] [int] NULL,
	[ORDER_NUMBER] [int] NULL,
	[ORDER_DETAIL_CODE] [int] NULL,
	[ORDER_DATE] [datetime] NULL,
	[Quantity] [int] NULL,
	[UnitPrice] [decimal](19, 2) NULL,
	[UnitSalePrice] [decimal](19, 2) NULL,
	[TotalAmount] [decimal](19, 2) NULL,
	[TotalCost] [decimal](19, 2) NULL,
	[Margin] [decimal](19, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[SaleID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[FactSales]  WITH CHECK ADD FOREIGN KEY([sk_Branch])
REFERENCES [dbo].[DimBranch] ([sk_Branch])
GO

ALTER TABLE [dbo].[FactSales]  WITH CHECK ADD FOREIGN KEY([sk_Date])
REFERENCES [dbo].[DimDate] ([sk_Date])
GO

ALTER TABLE [dbo].[FactSales]  WITH CHECK ADD FOREIGN KEY([sk_Product])
REFERENCES [dbo].[DimProduct] ([sk_Product])
GO

ALTER TABLE [dbo].[FactSales]  WITH CHECK ADD FOREIGN KEY([sk_RetailerContact])
REFERENCES [dbo].[DimRetailerContact] ([sk_RetailerContact])
GO


