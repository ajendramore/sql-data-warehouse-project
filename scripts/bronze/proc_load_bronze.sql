/*
==========================================================================================
Stored Procedure: Load Bronze Layer (Souce -> Bronze)
==========================================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    it performs the following actions:
    - Truncate the bronze table before loading data.
    - Uses the 'BULK INSERT' command to load data from CSV file to bronze tables.

Parameters:
    None.
    This stored procedure does not accept any parameter or return any value.

Usage Example:
    EXEC bronze.load_bronze;
==========================================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME
    SET @batch_start_time = GETDATE();
    BEGIN TRY
        PRINT '============================================================';
        PRINT 'Loading Bronze Layer';
        PRINT '============================================================';

        PRINT '------------------------------------------------------------';
        PRINT 'Loading CRM Table';
        PRINT '------------------------------------------------------------';

        -- Load data into 'CRM Table'
        -- Load data into 'bronze.crm_cust_info'
        
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table : bronze.crm_cust_info';
        TRUNCATE TABLE bronze.crm_cust_info;
   
        PRINT '>> Inserting Into : bronze.crm_cust_info';
        BULK INSERT bronze.crm_cust_info
        FROM 'D:\Project\SQL Full Course - Data With Baraa\sql-data-warehouse-project - Ajendra\datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT 'Load Duration ' + CAST (DATEDIFF (SECOND,@start_time,@end_time) AS NVARCHAR) + ' Seconds';
        PRINT '------------------------------------------------------------'

        -- Load data into 'bronze.crm_sales_details'

        SET @start_time = GETDATE();   
        PRINT '>> Truncating Table : bronze.crm_sales_details';
        TRUNCATE TABLE bronze.crm_sales_details;
   
        PRINT '>> Inserting Into : bronze.crm_sales_details';
        BULK INSERT bronze.crm_sales_details
        FROM 'D:\Project\SQL Full Course - Data With Baraa\sql-data-warehouse-project - Ajendra\datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT 'Load Duration ' + CAST (DATEDIFF (SECOND,@start_time,@end_time) AS NVARCHAR) + ' Seconds';
        PRINT '------------------------------------------------------------'

        -- Load data into 'bronze.crm_pdr_info'

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table : bronze.crm_pdr_info';
        TRUNCATE TABLE bronze.crm_pdr_info;

        PRINT '>> Inserting Into : bronze.crm_pdr_info';

        BULK INSERT bronze.crm_pdr_info
        FROM 'D:\Project\SQL Full Course - Data With Baraa\sql-data-warehouse-project - Ajendra\datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT 'Load Duration ' + CAST (DATEDIFF (SECOND,@start_time,@end_time) AS NVARCHAR) + ' Seconds';
        PRINT '------------------------------------------------------------'
        
        PRINT '------------------------------------------------------------';
        PRINT 'Loading ERP Table';
        PRINT '------------------------------------------------------------';

        -- Load data into 'ERP Table'
        -- Load data into 'bronze.erp_cust_az12'

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table : bronze.erp_cust_az12';
        TRUNCATE TABLE bronze.erp_cust_az12;
    
        PRINT '>> Inserting Into : bronze.erp_cust_az12';
        BULK INSERT bronze.erp_cust_az12
        FROM 'D:\Project\SQL Full Course - Data With Baraa\sql-data-warehouse-project - Ajendra\datasets\source_erp\cust_az12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT 'Load Duration ' + CAST (DATEDIFF (SECOND,@start_time,@end_time) AS NVARCHAR) + ' Seconds';
        PRINT '------------------------------------------------------------'

        -- Load data into 'bronze.erp_loc_a101'

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table : bronze.erp_loc_a101';
        TRUNCATE TABLE bronze.erp_loc_a101;
    
        PRINT '>> Inserting Into : bronze.erp_loc_a101';
        BULK INSERT bronze.erp_loc_a101
        FROM 'D:\Project\SQL Full Course - Data With Baraa\sql-data-warehouse-project - Ajendra\datasets\source_erp\loc_a101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT 'Load Duration ' + CAST (DATEDIFF (SECOND,@start_time,@end_time) AS NVARCHAR) + ' Seconds';
        PRINT '------------------------------------------------------------'

        -- Load data into 'bronze.erp_px_cat_g1v2'

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table : bronze.erp_px_cat_g1v2';
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        
        PRINT '>> Inserting Into : bronze.erp_px_cat_g1v2';
        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'D:\Project\SQL Full Course - Data With Baraa\sql-data-warehouse-project - Ajendra\datasets\source_erp\px_cat_g1v2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT 'Load Duration ' + CAST (DATEDIFF (SECOND,@start_time,@end_time) AS NVARCHAR) + ' Seconds';
        PRINT '------------------------------------------------------------'
    
    SET @batch_end_time = GETDATE();

    PRINT '============================================================';
    PRINT 'Loading Bronze Layer is Completed';
    PRINT ' - Total Load Duration ' + CAST (DATEDIFF (SECOND,@batch_start_time,@batch_end_time) AS NVARCHAR) + ' Seconds';
    PRINT '============================================================';

    END TRY
    BEGIN CATCH
        PRINT '============================================================';
        PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER';
        PRINT CONCAT('Error Message ',ERROR_MESSAGE());
        PRINT CONCAT('Error Number ', ERROR_NUMBER());
        PRINT '============================================================';
    END CATCH
END
